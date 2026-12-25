#!/usr/bin/env python3
"""Busca en dumps/dump.cs.gz las clases y métodos de trabajos, gemas y evento
militar, y candidatos de componentes de jugador/vehículo.

Genera un informe Markdown con las clases encontradas, sus campos (tipo y
offset) y métodos, para poder escribir las funciones del mod menu con nombres
reales del juego.

Uso:
    python3 scripts/search_dump.py dumps/dump.cs.gz dumps/search-jobs.md
"""

import gzip
import re
import sys
from pathlib import Path

TYPE_RE = re.compile(
    r"^(?:\[[^\]]*\]\s*)*(?:public|internal|private|protected)\s+"
    r"(?:(?:sealed|abstract|static|readonly|ref|unsafe)\s+)*"
    r"(class|struct|enum|interface)\s+([^\s:{<]+)"
)
NS_RE = re.compile(r"^//\s*Namespace:\s*(.*)$")
FIELD_RE = re.compile(r"^\t(.*?)\s+([A-Za-z_<][A-Za-z0-9_<>`\.\[\]]*)\s*;\s*//\s*0x([0-9A-Fa-f]+)")
METHOD_RE = re.compile(r"^\t.*?\s([A-Za-z0-9_<>`\.]+)\s*\(([^)]*)\)\s*\{")

GROUPS = [
    ("Gemas", ["gem", "gemas", "gemstone", "crystal", "diamond", "ruby", "emerald", "sapphire"]),
    ("Trabajos", ["job", "work", "task", "quest", "mission", "miner", "mining", "delivery", "taxi",
                  "trucker", "truck", "fisher", "fishing", "farm", "farmer", "mail", "courier", "jobboard"]),
    ("Evento militar", ["military", "army", "soldier", "warfare", "warz", "conquest", "warbase",
                        "checkpoint", "battle", "war"]),
    ("Eventos", ["event", "raidevent", "worldevent", "globalevent", "arena"]),
]

PLAYER_HINT_FIELDS = ("health", "hp", "nickname", "team", "faction", "stamina")
VEHICLE_HINT_FIELDS = ("fuel", "wheels", "engine", "gear", "seat")


def scan_classes(dump_path):
    """Primera pasada: nombre, espacio de nombres, tipo, base y pistas de campos."""
    classes = []
    pending_ns = ""
    current = None
    with gzip.open(dump_path, "rt", encoding="utf-8", errors="ignore") as handle:
        for raw in handle:
            line = raw.rstrip("\n")
            if not line:
                continue
            if line.startswith("//"):
                match = NS_RE.match(line)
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
                        "hints": set(),
                        "fields": 0,
                        "methods": 0,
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
                name = stripped.split(";")[0].split()[-1].lower()
                for hint in PLAYER_HINT_FIELDS + VEHICLE_HINT_FIELDS:
                    if hint in name:
                        current["hints"].add(hint)
            elif "(" in stripped and ")" in stripped:
                current["methods"] += 1
    return classes


def collect_members(dump_path, wanted):
    """Segunda pasada: campos y métodos solo de las clases de `wanted`."""
    members = {name: {"fields": [], "methods": [], "enums": []} for name in wanted}
    pending_ns = ""
    current = None
    in_enum = False
    with gzip.open(dump_path, "rt", encoding="utf-8", errors="ignore") as handle:
        for raw in handle:
            line = raw.rstrip("\n")
            if not line:
                continue
            if line.startswith("//"):
                match = NS_RE.match(line)
                if match:
                    pending_ns = match.group(1).strip()
                continue
            if line[0] not in ("\t", " ", "{", "}"):
                match = TYPE_RE.match(line)
                if match:
                    name = match.group(2)
                    current = name if name in members else None
                    in_enum = match.group(1) == "enum"
                    continue
                current = None
                continue
            if current is None or not line.startswith("\t"):
                continue
            stripped = line.strip()
            if stripped.startswith("//") or stripped in ("{", "}"):
                continue
            if in_enum:
                if len(members[current]["enums"]) < 60:
                    members[current]["enums"].append(stripped.split(" ")[0].split("=")[0])
                continue
            field_match = FIELD_RE.match(line)
            if field_match and len(members[current]["fields"]) < 60:
                members[current]["fields"].append((field_match.group(1).strip(), field_match.group(2), field_match.group(3)))
                continue
            method_match = METHOD_RE.match(line)
            if method_match and len(members[current]["methods"]) < 60:
                args = method_match.group(2).strip()
                argc = 0 if not args else len([a for a in args.split(",") if a.strip()])
                members[current]["methods"].append((method_match.group(1), argc))
    return members


def main():
    if len(sys.argv) != 3:
        print(__doc__)
        return 1
    dump_path = sys.argv[1]
    out_path = Path(sys.argv[2])

    classes = scan_classes(dump_path)
    print("Clases: %d" % len(classes))

    selected = {title: [] for title, _ in GROUPS}
    for title, keywords in GROUPS:
        for cls in classes:
            lower = cls["name"].lower()
            for keyword in keywords:
                if keyword in lower:
                    selected[title].append(cls)
                    break

    player_candidates = [
        cls for cls in classes
        if cls["kind"] == "class" and "monobehaviour" in cls["base"].lower()
        and "health" in cls["hints"] and ("player" in cls["name"].lower() or "ped" in cls["name"].lower() or "character" in cls["name"].lower())
    ]
    vehicle_candidates = [
        cls for cls in classes
        if cls["kind"] == "class" and "monobehaviour" in cls["base"].lower()
        and "fuel" in cls["hints"] and ("vehicle" in cls["name"].lower() or "car" in cls["name"].lower())
    ]

    wanted = set()
    for title in selected:
        for cls in selected[title][:40]:
            wanted.add(cls["name"])
    for cls in (player_candidates + vehicle_candidates)[:40]:
        wanted.add(cls["name"])
    members = collect_members(dump_path, wanted)

    lines = ["# Búsqueda en el dump: trabajos, gemas y evento militar", ""]
    lines.append("- Clases analizadas: %d" % len(classes))
    lines.append("")

    def section(title, items, limit=30):
        lines.append("## %s (%d)" % (title, len(items)))
        lines.append("")
        for cls in items[:limit]:
            data = members.get(cls["name"], {"fields": [], "methods": [], "enums": []})
            lines.append("### `%s`" % cls["name"])
            lines.append("- namespace: `%s` · tipo: %s · base: `%s` · campos: %d · métodos: %d" % (
                cls["namespace"] or "-", cls["kind"], cls["base"] or "-", cls["fields"], cls["methods"]))
            if data["fields"]:
                rendered = ", ".join("%s %s @0x%s" % (t, n, o) for t, n, o in data["fields"][:18])
                lines.append("- campos: %s" % rendered)
            if data["methods"]:
                rendered = ", ".join("%s/%d" % (n, a) for n, a in data["methods"][:18])
                lines.append("- métodos: %s" % rendered)
            if data["enums"]:
                lines.append("- valores: %s" % ", ".join(data["enums"][:40]))
            lines.append("")
        lines.append("")

    for title, _ in GROUPS:
        section(title, selected[title])
    section("Componentes candidatos de jugador (MonoBehaviour con health)", player_candidates)
    section("Componentes candidatos de vehículo (MonoBehaviour con fuel)", vehicle_candidates)

    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text("\n".join(lines), encoding="utf-8")
    print("Informe: %s (%d líneas)" % (out_path, len(lines)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
