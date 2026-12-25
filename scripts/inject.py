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
import time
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


def entry_for(info: zipfile.ZipInfo, compress_type: int) -> zipfile.ZipInfo:
    """Copia los metadatos de una entrada para escribirla en el zip nuevo."""
    new_info = zipfile.ZipInfo(info.filename, date_time=info.date_time)
    new_info.compress_type = compress_type
    new_info.external_attr = info.external_attr
    new_info.internal_attr = info.internal_attr
    new_info.create_system = info.create_system
    return new_info


def stream_into(zout: zipfile.ZipFile, zinfo: zipfile.ZipInfo, source) -> None:
    force_zip64 = zinfo.compress_type == zipfile.ZIP_STORED
    with zout.open(zinfo, "w", force_zip64=force_zip64) as fout:
        shutil.copyfileobj(source, fout, length=4 * 1024 * 1024)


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
                        new_info = entry_for(info, zipfile.ZIP_STORED)
                        with open(tmp_binary, "rb") as fin:
                            stream_into(zout, new_info, fin)
                    elif info.is_dir():
                        zout.writestr(entry_for(info, zipfile.ZIP_STORED), b"")
                    else:
                        new_info = entry_for(info, info.compress_type)
                        with zsrc.open(info) as fin:
                            stream_into(zout, new_info, fin)

                if dylib_entry not in names:
                    new_info = zipfile.ZipInfo(dylib_entry, date_time=time.localtime()[:6])
                    new_info.compress_type = zipfile.ZIP_DEFLATED
                    new_info.external_attr = 0o100755 << 16
                    with open(dylib_path, "rb") as fin:
                        stream_into(zout, new_info, fin)

        with zipfile.ZipFile(out_ipa) as check:
            names_out = check.namelist()
            if dylib_entry not in names_out:
                raise RuntimeError("La dylib no quedó dentro del IPA")
            if "Payload/" not in "".join(names_out):
                raise RuntimeError("El IPA de salida no contiene Payload/")

        print("IPA modificado: " + out_ipa)
        print("Dylib añadida en: " + dylib_entry)
        return 0
    finally:
        shutil.rmtree(tmpdir, ignore_errors=True)


if __name__ == "__main__":
    sys.exit(main())
