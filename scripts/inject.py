#!/usr/bin/env python3
"""Inyecta una dylib en un IPA desencriptado sin extraerlo entero.

Lee el IPA original, localiza el binario de UnityFramework, le añade el load
command LC_LOAD_DYLIB con lief, copia OneStateMenu.dylib dentro de
Payload/<App>.app/Frameworks y reempaqueta en streaming para no llenar el disco.

Uso:
    python3 scripts/inject.py original.ipa OneStateMenu.dylib salida.ipa
"""

import os
import shutil
import sys
import tempfile
import zipfile

import lief


DYLIB_NAME = "OneStateMenu.dylib"
LOAD_PATH = "@executable_path/Frameworks/" + DYLIB_NAME


def patch_macho(binary) -> None:
    """Añade LC_LOAD_DYLIB a un Mach-O concreto y quita la firma vieja."""
    try:
        binary.remove_signature()
    except Exception:
        pass
    binary.add_library(LOAD_PATH)


def add_dylib_load_command(path: str) -> None:
    """Añade LC_LOAD_DYLIB al Mach-O (thin o fat) indicado por path."""
    binary = lief.parse(path)
    if binary is None:
        raise RuntimeError("lief no pudo leer " + path)

    if isinstance(binary, lief.MachO.FatBinary):
        for macho in binary:
            patch_macho(macho)
    else:
        patch_macho(binary)

    binary.write(path)

    check = lief.parse(path)
    if check is not None and not isinstance(check, lief.MachO.FatBinary):
        if DYLIB_NAME not in " ".join(str(lib) for lib in check.libraries):
            raise RuntimeError("La dylib no quedó registrada en el binario")


def find_targets(names):
    """Devuelve (ruta del binario de UnityFramework, ruta del .app)."""
    app = None
    for name in names:
        parts = name.split("/")
        if len(parts) >= 3 and parts[0] == "Payload" and parts[1].endswith(".app"):
            app = "Payload/" + parts[1]
            break
    if app is None:
        sample = ", ".join(sorted(names)[:12])
        raise RuntimeError("No se encontró Payload/<App>.app en el IPA (primeras entradas: %s)" % sample)

    unity = app + "/Frameworks/UnityFramework.framework/UnityFramework"
    if unity in names:
        return unity, app

    # Respaldo: el binario más grande dentro de .app/ (juegos Unity sin framework aparte).
    biggest = None
    for info in names:
        if not info.startswith(app + "/"):
            continue
        rel = info[len(app) + 1 :]
        if "/" in rel or rel.endswith(".plist") or rel.endswith("/"):
            continue
        biggest = info
    if biggest is None:
        raise RuntimeError("No se encontró el binario principal de la app")
    return biggest, app


def main() -> int:
    if len(sys.argv) != 4:
        print(__doc__)
        return 1

    src_ipa, dylib_path, out_ipa = sys.argv[1], sys.argv[2], sys.argv[3]
    if not os.path.isfile(src_ipa):
        print("No existe el IPA: " + src_ipa, file=sys.stderr)
        return 1
    if not os.path.isfile(dylib_path):
        print("No existe la dylib: " + dylib_path, file=sys.stderr)
        return 1

    tmpdir = tempfile.mkdtemp(prefix="os-inject-")
    tmp_binary = os.path.join(tmpdir, "binary")
    dylib_dest = "Frameworks/" + DYLIB_NAME

    try:
        with zipfile.ZipFile(src_ipa) as zsrc:
            infos = zsrc.infolist()
            names = [i.filename for i in infos]
            target, app = find_targets(names)
            dylib_entry = app + "/" + dylib_dest

            print("App: " + app)
            print("Binario a parchear: " + target)

            with zsrc.open(target) as fin, open(tmp_binary, "wb") as fout:
                shutil.copyfileobj(fin, fout, length=1024 * 1024 * 8)

            add_dylib_load_command(tmp_binary)

            with zipfile.ZipFile(out_ipa, "w", zipfile.ZIP_DEFLATED, allowZip64=True) as zout:
                for info in infos:
                    if info.filename == target:
                        with open(tmp_binary, "rb") as fin:
                            zout.writestr(info, fin, compress_type=zipfile.ZIP_STORED)
                    elif info.is_dir():
                        zout.writestr(info, b"")
                    else:
                        with zsrc.open(info) as fin:
                            zout.writestr(info, fin, compress_type=info.compress_type)

                if dylib_entry not in names:
                    zout.write(dylib_path, dylib_entry, compress_type=zipfile.ZIP_DEFLATED)

                if "Payload/" not in "".join(zout.namelist()):
                    raise RuntimeError("El IPA de salida no contiene Payload/")

        print("IPA modificado: " + out_ipa)
        print("Dylib añadida en: " + dylib_entry)
        return 0
    finally:
        shutil.rmtree(tmpdir, ignore_errors=True)


if __name__ == "__main__":
    sys.exit(main())
