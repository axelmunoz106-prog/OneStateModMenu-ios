#!/usr/bin/env python3
"""Dump automático de nombres il2cpp de un IPA de Unity (iOS).

Pasos:
  1. Lee el IPA sin extraerlo entero y saca el binario de UnityFramework y
     global-metadata.dat (si el binario es fat, se queda con el trozo arm64).
  2. Ejecuta Il2CppDumper (Perfare) para obtener dump.cs.
  3. Analiza dump.cs y genera:
       - un informe con las clases relevantes de jugador, vehículo, cámara,
         armas, salud, dinero, cuenta y ban,
       - Sources/Generated/GameNames.h con listas de nombres candidatos que
         consume el resolvedor il2cpp de la dylib,
       - names.json con lo mismo en formato máquina,
       - dump.cs.gz (copia comprimida del dump para revisarlo o abrirlo con REA).

Uso:
    python3 scripts/dump.py original.ipa \\
        --dumper build/dumper/Il2CppDumper.dll \\
        --workdir build/dump \\
        --report dumps/report.md \\
        --names Sources/Generated/GameNames.h \\
        --names-json dumps/names.json \\
        --dump-gz dumps/dump.cs.gz

También se puede analizar un dump.cs ya hecho sin tocar el IPA:
    python3 scripts/dump.py --dump-cs build/dump/dump.cs --report ... --names ...
"""

import argparse
import gzip
import json
import os
import re
import shutil
import struct
import subprocess
import sys
import zipfile
from collections import Counter
from pathlib import Path

# ---------------------------------------------------------------------------
# Categorías: palabras clave de clase y de miembros (campos / métodos)
# ---------------------------------------------------------------------------

CATEGORIES = [
    {
        "key": "Player",
        "title": "Jugador",
        "class_keywords": ["player", "character", "human", "pawn", "avatar", "entity", "ragdoll"],
        "class_prefer": ["Player", "PlayerController", "PlayerCharacter", "LocalPlayer", "Human"],
        "member_keywords": ["health", "hp", "stamina", "armor", "team", "faction", "nickname", "speed"],
    },
    {
        "key": "Vehicle",
        "title": "Vehículo",
        "class_keywords": ["vehicle", "car", "bike", "motorcycle", "moto", "truck", "helicopter", "boat", "wheel"],
        "class_prefer": ["Vehicle", "VehicleController", "CarController", "VehicleBase"],
        "member_keywords": ["speed", "fuel", "engine", "rpm", "wheel", "seat", "driver", "gear"],
    },
    {
        "key": "Camera",
        "title": "Cámara",
        "class_keywords": ["camera", "freecam", "spectator", "view"],
        "class_prefer": ["Camera", "CameraController", "FreeCamera"],
        "member_keywords": ["fieldofview", "fov", "position", "rotation", "transform"],
    },
    {
        "key": "Weapon",
        "title": "Armas",
        "class_keywords": ["weapon", "gun", "firearm", "ammo", "bullet", "melee", "inventory", "item"],
        "class_prefer": ["Weapon", "Gun", "WeaponController", "Inventory"],
        "member_keywords": ["damage", "ammo", "reload", "firerate", "recoil", "magazine", "clip"],
    },
    {
        "key": "Health",
        "title": "Salud",
        "class_keywords": ["health", "damage", "hurt", "vital", "hp"],
        "class_prefer": ["Health", "HealthSystem", "Damageable", "IDamageable"],
        "member_keywords": ["health", "hp", "maxhealth", "currenthealth", "damage", "die", "heal"],
    },
    {
        "key": "Money",
        "title": "Dinero",
        "class_keywords": ["money", "cash", "wallet", "bank", "currency", "economy", "balance"],
        "class_prefer": ["Money", "Wallet", "BankAccount", "Economy"],
        "member_keywords": ["money", "cash", "balance", "bank", "coins", "currency"],
    },
    {
        "key": "Account",
        "title": "Cuenta",
        "class_keywords": ["account", "user", "login", "auth", "session", "profile", "playersdata", "playfab", "photon"],
        "class_prefer": ["Account", "User", "AccountManager", "AuthManager", "PlayerData", "Session"],
        "member_keywords": ["login", "logout", "token", "userid", "deviceid", "password", "register"],
    },
    {
        "key": "Ban",
        "title": "Ban",
        "class_keywords": ["ban", "banned", "block", "moderation", "punish", "detect", "anticheat", "cheat", "report"],
        "class_prefer": ["Ban", "BanSystem", "BanManager", "Moderation", "AntiCheat"],
        "member_keywords": ["banned", "ban", "kick", "isbanned", "checkban", "reason", "unban"],
    },
]

ALL_MEMBER_KEYWORDS = sorted({kw for cat in CATEGORIES for kw in cat["member_keywords"]})

MAX_CLASSES_PER_CATEGORY = 24
MAX_MEMBERS_PER_CATEGORY = 24
MAX_STORED_MEMBERS_PER_CLASS = 40

# ---------------------------------------------------------------------------
# Lectura del IPA
# ---------------------------------------------------------------------------

FAT_MAGIC = 0xCAFEBABE
FAT_CIGAM = 0xBEBAFECA
CPU_TYPE_ARM64 = 0x0100000C


def find_ipa_entries(names):
    """Devuelve (entrada_metadatos, entrada_binario, app)."""
    metadata = None
    for name in names:
        lower = name.lower()
        if lower.endswith("/metadata/global-metadata.dat"):
            metadata = name
            if "/managed/" in lower:
                break
    if metadata is None:
        for name in names:
            if name.lower().endswith("global-metadata.dat"):
                metadata = name
                break

    app = None
    for name in names:
        parts = name.split("/")
        if len(parts) >= 3 and parts[0] == "Payload" and parts[1].endswith(".app"):
            app = "Payload/" + parts[1]
            break

    binary = None
    if app:
        unity = app + "/Frameworks/UnityFramework.framework/UnityFramework"
        if unity in names:
            binary = unity
    if binary is None:
        for name in names:
            if name.endswith("Frameworks/UnityFramework.framework/UnityFramework"):
                binary = name
                break
    if binary is None and app:
        for name in names:
            if not name.startswith(app + "/"):
                continue
            rel = name[len(app) + 1 :]
            if "/" in rel or rel.endswith(".plist") or rel.endswith("/"):
                continue
            binary = name
            break

    return metadata, binary, app


def thin_binary(data):
    """Si el Mach-O es fat, devuelve el trozo arm64."""
    if len(data) < 8:
        return data
    magic_be = struct.unpack(">I", data[:4])[0]
    if magic_be == FAT_MAGIC:
        count = struct.unpack(">I", data[4:8])[0]
        best = None
        for index in range(count):
            offset = 8 + index * 20
            if offset + 20 > len(data):
                break
            cputype, _sub, file_off, size, _align = struct.unpack(">iiIII", data[offset : offset + 20])
            if cputype == CPU_TYPE_ARM64:
                return data[file_off : file_off + size]
            if best is None:
                best = (file_off, size)
        if best:
            return data[best[0] : best[0] + best[1]]
    return data


def extract_from_ipa(ipa_path, workdir):
    workdir = Path(workdir)
    workdir.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(ipa_path) as zf:
        names = zf.namelist()
        metadata_entry, binary_entry, app = find_ipa_entries(names)
        if metadata_entry is None:
            sample = ", ".join(n for n in names if "metadata" in n.lower())[:400]
            raise RuntimeError("No se encontró global-metadata.dat en el IPA: " + sample)
        if binary_entry is None:
            raise RuntimeError("No se encontró el binario de UnityFramework en el IPA")

        metadata_path = workdir / "global-metadata.dat"
        with zf.open(metadata_entry) as fin, open(metadata_path, "wb") as fout:
            shutil.copyfileobj(fin, fout, length=1024 * 1024 * 8)

        binary_path = workdir / "UnityFramework"
        with zf.open(binary_entry) as fin:
            data = fin.read()
        with open(binary_path, "wb") as fout:
            fout.write(thin_binary(data))

    version = read_metadata_version(metadata_path)
    print("Entrada de metadatos: %s" % metadata_entry)
    print("Binario: %s" % binary_entry)
    print("Versión de global-metadata: %s" % version)
    return binary_path, metadata_path, version


def read_metadata_version(path):
    try:
        with open(path, "rb") as handle:
            head = handle.read(8)
        if len(head) == 8:
            return struct.unpack("<I", head[4:8])[0]
    except OSError:
        pass
    return None


# ---------------------------------------------------------------------------
# Il2CppDumper
# ---------------------------------------------------------------------------

def run_dumper(dumper, binary_path, metadata_path, out_dir):
    out_dir = Path(out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    dumper_path = Path(dumper)
    if not dumper_path.exists():
        raise RuntimeError("No existe Il2CppDumper: %s" % dumper)

    if dumper_path.suffix.lower() == ".dll":
        command = ["dotnet", str(dumper_path), str(binary_path), str(metadata_path), str(out_dir)]
    else:
        command = [str(dumper_path), str(binary_path), str(metadata_path), str(out_dir)]

    print("Ejecutando: %s" % " ".join(command))
    result = subprocess.run(command, capture_output=True, text=True)
    if result.stdout:
        print(result.stdout[-4000:])

    dump_cs = out_dir / "dump.cs"
    if result.returncode != 0:
        # Il2CppDumper termina con "Press any key to exit..." y falla al leer una
        # tecla si no hay consola; el dump ya está escrito para entonces.
        if dump_cs.exists():
            print("Il2CppDumper terminó con código %d tras escribir dump.cs; se continúa" % result.returncode)
        else:
            if result.stderr:
                print(result.stderr[-4000:], file=sys.stderr)
            raise RuntimeError("Il2CppDumper terminó con código %d" % result.returncode)

    if not dump_cs.exists():
        raise RuntimeError("Il2CppDumper no generó dump.cs en %s" % out_dir)
    return dump_cs


# ---------------------------------------------------------------------------
# Analizador de dump.cs
# ---------------------------------------------------------------------------

TYPE_RE = re.compile(
    r"^(?:\[[^\]]*\]\s*)*(?:public|internal|private|protected)\s+"
    r"(?:(?:sealed|abstract|static|readonly|ref|unsafe)\s+)*"
    r"(class|struct|enum|interface)\s+([^\s:{<]+)"
)
NAMESPACE_RE = re.compile(r"^//\s*Namespace:\s*(.*)$")


def member_interesting(name):
    lower = name.lower()
    for keyword in ALL_MEMBER_KEYWORDS:
        if keyword in lower:
            return True
    return False


def parse_dump(dump_path):
    classes = []
    pending_ns = ""
    current = None
    total_fields = 0
    total_methods = 0

    with open(dump_path, "r", encoding="utf-8", errors="ignore") as handle:
        for raw in handle:
            line = raw.rstrip("\n")
            if not line:
                continue

            if line.startswith("//"):
                match = NAMESPACE_RE.match(line)
                if match:
                    pending_ns = match.group(1).strip()
                continue

            if line[0] not in ("\t", " ", "{", "}"):
                match = TYPE_RE.match(line)
                if match:
                    base = ""
                    if " : " in line:
                        base = line.split(" : ", 1)[1].split(" //")[0].strip()
                    current = {
                        "name": match.group(2),
                        "namespace": pending_ns,
                        "kind": match.group(1),
                        "base": base,
                        "fields": 0,
                        "methods": 0,
                        "interesting": [],
                    }
                    classes.append(current)
                    pending_ns = ""
                continue

            if current is None or not line.startswith("\t"):
                continue

            stripped = line.strip()
            if stripped.startswith("//") or stripped in ("{", "}"):
                continue

            if stripped.endswith(";") and "(" not in stripped:
                current["fields"] += 1
                total_fields += 1
                name = stripped.split(";")[0].split()[-1]
                if member_interesting(name) and len(current["interesting"]) < MAX_STORED_MEMBERS_PER_CLASS:
                    current["interesting"].append(name)
                continue

            if "(" in stripped and ")" in stripped:
                current["methods"] += 1
                total_methods += 1
                head = stripped.split("(", 1)[0].strip()
                if head:
                    name = head.split()[-1].split(".")[-1]
                    if member_interesting(name) and len(current["interesting"]) < MAX_STORED_MEMBERS_PER_CLASS:
                        current["interesting"].append(name)

    return classes, total_fields, total_methods


# ---------------------------------------------------------------------------
# Selección de candidatos
# ---------------------------------------------------------------------------

def score_class(cls, category):
    name = cls["name"].lower()
    score = 0.0
    for preferred in category["class_prefer"]:
        if name == preferred.lower():
            score += 50
    for keyword in category["class_keywords"]:
        if name == keyword:
            score += 20
        elif name.startswith(keyword):
            score += 8
        elif keyword in name:
            score += 4
    if score == 0:
        return 0.0

    members = [m.lower() for m in cls["interesting"]]
    hits = 0
    for keyword in category["member_keywords"]:
        if any(keyword in member for member in members):
            hits += 1
    score += hits * 3
    if "monobehaviour" in cls["base"].lower():
        score += 2
    if cls["kind"] == "enum":
        score *= 0.3
    if cls["kind"] == "struct":
        score *= 0.6
    if cls["name"].startswith("<"):
        score *= 0.2

    namespaze = (cls["namespace"] or "").lower()
    for noisy in ("system", "cysharp", "chillui", "fmod", "facebook", "animancer", "textcore", "unityengine.uielements"):
        if namespaze.startswith(noisy):
            score *= 0.5
            break
    return score


def pick_classes(classes, category):
    scored = []
    for cls in classes:
        score = score_class(cls, category)
        if score > 0:
            scored.append((score, cls))
    scored.sort(key=lambda item: (-item[0], len(item[1]["name"]), item[1]["name"]))
    return scored[:MAX_CLASSES_PER_CATEGORY]


def pick_members(scored, category):
    names = Counter()
    exact = {}
    for _score, cls in scored:
        for member in cls["interesting"]:
            lower = member.lower()
            gain = 0
            for keyword in category["member_keywords"]:
                if lower == keyword:
                    gain = max(gain, 12)
                elif lower.startswith(keyword) or lower.endswith(keyword):
                    gain = max(gain, 6)
                elif keyword in lower:
                    gain = max(gain, 3)
            if gain == 0:
                continue
            names[member] += gain
            exact.setdefault(member.lower(), member)

    ordered = sorted(names.items(), key=lambda item: (-item[1], len(item[0]), item[0]))
    result = []
    seen = set()
    for name, _score in ordered:
        lower = name.lower()
        if lower in seen:
            continue
        seen.add(lower)
        result.append(exact[lower])
        if len(result) >= MAX_MEMBERS_PER_CATEGORY:
            break
    return result


# ---------------------------------------------------------------------------
# Salidas: header C, JSON e informe
# ---------------------------------------------------------------------------

def c_string(value):
    return '"' + value.replace("\\", "\\\\").replace('"', '\\"') + '"'


def c_array(name, items):
    lines = ["static const char *const %s[] = {" % name]
    if not items:
        lines.append("    NULL")
    else:
        for index in range(0, len(items), 3):
            chunk = ", ".join(c_string(item) for item in items[index : index + 3])
            lines.append("    " + chunk + ",")
        lines.append("    NULL")
    lines.append("};")
    return "\n".join(lines)


def namespaced(classes):
    """Nombres de clase como 'Espacio|Nombre' para que el resolvedor no tenga
    que recorrer todas las clases del juego."""
    result = []
    for cls in classes:
        name = cls.get("name") or ""
        if not name:
            continue
        namespace = cls.get("namespace") or ""
        result.append(namespace + "|" + name if namespace else name)
    return result


def write_names_header(path, result, metadata_version, class_count):
    parts = [
        "// Generado por scripts/dump.py. No editar a mano.",
        "// Fuente: dump.cs de One State RP (global-metadata %s, %s clases)."
        % (metadata_version, class_count if class_count else "?"),
        "#ifndef OS_GAME_NAMES_H",
        "#define OS_GAME_NAMES_H",
        "",
    ]
    for category in result["categories"]:
        key = category["key"]
        parts.append("// %s: %d clases, %d miembros candidatos" % (category["title"], len(category["classes"]), len(category["members"])))
        parts.append(c_array("OS%sClassNames" % key, namespaced(category["classes"])))
        parts.append(c_array("OS%sMemberNames" % key, category["members"]))
        parts.append("")
    parts.append("#endif")
    parts.append("")
    Path(path).parent.mkdir(parents=True, exist_ok=True)
    Path(path).write_text("\n".join(parts), encoding="utf-8")


def load_names_json(path):
    data = json.loads(Path(path).read_text(encoding="utf-8"))
    return data, {"categories": data.get("categories", [])}


def write_report(path, result, metadata_version, class_count, field_count, method_count, dump_cs_path=None):
    lines = [
        "# Dump il2cpp de One State RP",
        "",
        "- Versión de global-metadata: `%s`" % metadata_version,
        "- Clases analizadas: %d" % class_count,
        "- Campos: %d · Métodos: %d" % (field_count, method_count),
        "- Header generado: `Sources/Generated/GameNames.h`",
    ]
    if dump_cs_path:
        lines.append("- dump.cs: `%s` (también en el artefacto del workflow)" % dump_cs_path)
    lines.append("")

    for category in result["categories"]:
        lines.append("## %s" % category["title"])
        lines.append("")
        if category["classes"]:
            lines.append("| Clase | Espacio de nombres | Base | Campos | Métodos | Puntuación |")
            lines.append("| --- | --- | --- | --- | --- | --- |")
            for cls in category["classes"][:12]:
                lines.append(
                    "| `%s` | `%s` | `%s` | %d | %d | %.1f |"
                    % (
                        cls["name"],
                        cls["namespace"] or "-",
                        cls["base"] or "-",
                        cls["fields"],
                        cls["methods"],
                        cls["score"],
                    )
                )
            lines.append("")
            lines.append("Candidatos para `OS%sClassNames`: %s" % (category["key"], ", ".join("`%s`" % c["name"] for c in category["classes"])))
        else:
            lines.append("Sin coincidencias en el dump.")
        lines.append("")
        members = category["members"]
        lines.append("Candidatos para `OS%sMemberNames`: %s" % (category["key"], ", ".join("`%s`" % m for m in members) if members else "ninguno"))
        lines.append("")

    Path(path).parent.mkdir(parents=True, exist_ok=True)
    Path(path).write_text("\n".join(lines), encoding="utf-8")


def write_names_json(path, result, metadata_version):
    payload = {
        "metadataVersion": metadata_version,
        "categories": [
            {
                "key": category["key"],
                "title": category["title"],
                "classes": category["classes"],
                "members": category["members"],
            }
            for category in result["categories"]
        ],
    }
    Path(path).parent.mkdir(parents=True, exist_ok=True)
    Path(path).write_text(json.dumps(payload, ensure_ascii=False, indent=2), encoding="utf-8")


# ---------------------------------------------------------------------------
# Programa principal
# ---------------------------------------------------------------------------

def analyse(classes, metadata_version):
    result = {"categories": []}
    for category in CATEGORIES:
        scored = pick_classes(classes, category)
        members = pick_members(scored, category)
        entries = []
        for score, cls in scored:
            entries.append(
                {
                    "name": cls["name"],
                    "namespace": cls["namespace"],
                    "kind": cls["kind"],
                    "base": cls["base"],
                    "fields": cls["fields"],
                    "methods": cls["methods"],
                    "interesting": cls["interesting"],
                    "score": round(score, 1),
                }
            )
        result["categories"].append(
            {
                "key": category["key"],
                "title": category["title"],
                "classes": entries,
                "members": members,
            }
        )
    return result


def main():
    parser = argparse.ArgumentParser(description="Dump de nombres il2cpp de un IPA de Unity")
    parser.add_argument("ipa", nargs="?", help="IPA a analizar")
    parser.add_argument("--dumper", help="Ruta a Il2CppDumper (ejecutable o Il2CppDumper.dll)")
    parser.add_argument("--dump-cs", help="dump.cs ya generado (evita extraer el IPA y ejecutar el dumper)")
    parser.add_argument("--from-json", help="names.json ya generado: solo regenera GameNames.h")
    parser.add_argument("--workdir", default="build/dump", help="Carpeta de trabajo")
    parser.add_argument("--report", default="dumps/report.md", help="Informe Markdown de salida")
    parser.add_argument("--names", default="Sources/Generated/GameNames.h", help="Header C de salida")
    parser.add_argument("--names-json", default="dumps/names.json", help="JSON de salida")
    parser.add_argument("--dump-gz", default="dumps/dump.cs.gz", help="Copia comprimida de dump.cs")
    args = parser.parse_args()

    metadata_version = None
    dump_cs = None
    if args.from_json:
        data, result = load_names_json(args.from_json)
        metadata_version = data.get("metadataVersion")
        write_names_header(args.names, result, metadata_version, 0)
        print("GameNames.h regenerado desde %s" % args.from_json)
        for category in result["categories"]:
            listed = ", ".join(c.get("name", "?") for c in category.get("classes", [])[:4]) or "-"
            print("%-9s %s" % (category["key"], listed))
        return 0
    if args.dump_cs:
        dump_cs = Path(args.dump_cs)
        if not dump_cs.exists():
            print("No existe dump.cs: %s" % dump_cs, file=sys.stderr)
            return 1
    else:
        if not args.ipa or not os.path.isfile(args.ipa):
            parser.error("hace falta el IPA (o --dump-cs)")
        if not args.dumper:
            parser.error("hace falta --dumper (o --dump-cs)")
        binary_path, metadata_path, metadata_version = extract_from_ipa(args.ipa, Path(args.workdir) / "extract")
        dump_cs = run_dumper(args.dumper, binary_path, metadata_path, args.workdir)

    classes, field_count, method_count = parse_dump(dump_cs)
    if not classes:
        print("dump.cs no contiene clases reconocibles", file=sys.stderr)
        return 1
    print("Clases: %d · campos: %d · métodos: %d" % (len(classes), field_count, method_count))

    result = analyse(classes, metadata_version)
    write_names_header(args.names, result, metadata_version, len(classes))
    write_names_json(args.names_json, result, metadata_version)
    write_report(args.report, result, metadata_version, len(classes), field_count, method_count, str(dump_cs))

    if args.dump_gz and not args.dump_cs:
        Path(args.dump_gz).parent.mkdir(parents=True, exist_ok=True)
        with open(dump_cs, "rb") as fin, gzip.open(args.dump_gz, "wb", compresslevel=6) as fout:
            shutil.copyfileobj(fin, fout, length=1024 * 1024 * 4)
        print("dump.cs comprimido: %s (%.1f MB)" % (args.dump_gz, Path(args.dump_gz).stat().st_size / 1048576.0))

    for category in result["categories"]:
        names = ", ".join(c["name"] for c in category["classes"][:5]) or "-"
        print("%-9s %s" % (category["key"], names))
    return 0


if __name__ == "__main__":
    sys.exit(main())
