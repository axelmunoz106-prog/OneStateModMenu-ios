#!/usr/bin/env python3
"""Busca en dumps/dump.cs.gz las clases de trabajos, gemas y evento militar y
los componentes candidatos de jugador y vehículo, y escribe un informe.

Uso:
    python3 scripts/search_dump.py dumps/dump.cs.gz dumps/search-jobs.md
"""

import gzip
import re
import sys
from collections import Counter
from pathlib import Path

TYPE_RE = re.compile(
    r"^(?:\[[^\]]*\]\s*)*(?:public|internal|private|protected)\s+"
    r"(?:(?:sealed|abstract|static|readonly|ref|unsafe)\s+)*"
    r"(class|struct|enum|interface)\s+([^\s:{<]+)"
)
NS_RE = re.compile(r"^//\s*Namespace:\s*(.*)$")
FIELD_RE = re.compile(r"^\t(.*?)\s+([A-Za-z_<][A-Za-z0-9_<>`\.\[\]]*)\s*;\s*//\s*0x([0-9A-Fa-f]+)")
METHOD_RE = re.compile(r"^\t.*?\s([A-Za-z0-9_<>`\.]+)\s*\(([^)]*)\)\s*\{")
WORD_RE = re.compile(r"[A-Z]?[a-z]+|[A-Z]+(?=[A-Z][a-z])|[0-9]+")

GROUPS = [
    ("Trabajos", {"job", "jobs", "work", "worker", "task", "shift", "mining", "mine", "miner", "ore",
                  "fisher", "fishing", "farmer", "farm", "delivery", "deliver", "taxi", "trucker",
                  "courier", "mail", "quest"}, ("jobfeature", "jobsfeature", "questsfeature")),
    ("Gemas", {"gem", "gems", "crystal", "crystals", "smuggling", "diamond", "mined"}, ("jobfeature",)),
    ("Evento militar", {"military", "army", "soldier", "war", "warbase", "conquest", "battle",
                        "checkpoint", "raid", "event", "worldevent", "globalevent"}, ("military", "event")),
]

HINT_FIELDS = ("health", "hp", "nickname", "team", "faction", "stamina", "fuel", "wheels", "engine", "gear", "seat")


def tokens(name):
    return {t.lower() for t in WORD_RE.findall(name)}


def scan(dump_path):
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
                        "members": 0,
                    }
                    classes.append(current)
                    pending_ns = ""
                continue
            if current is None or not line.startswith("\t"):
                continue
            stripped = line.strip()
            if stripped.startswith("//") or stripped in ("{", "}"):
                continue
            current["members"] += 1
            if stripped.endswith(";") and "(" not in stripped:
                field = stripped.split(";")[0].split()[-1].lower()
                for hint in HINT_FIELDS:
                    if hint in field:
                        current["hints"].add(hint)
    return classes


def collect_members(dump_path, wanted):
    members = {name: {"fields": [], "methods": [], "enums": []} for name in wanted}
    current = None
    in_enum = False
    with gzip.open(dump_path, "rt", encoding="utf-8", errors="ignore") as handle:
        for raw in handle:
            line = raw.rstrip("\n")
            if not line:
                continue
            if line.startswith("//"):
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
                    members[current]["enums"].append(stripped.replace(" ", "").split("=")[0])
                continue
            field_match = FIELD_RE.match(line)
            if field_match and len(members[current]["fields"]) < 40:
                members[current]["fields"].append(
                    (field_match.group(1).strip(), field_match.group(2), field_match.group(3)))
                continue
            method_match = METHOD_RE.match(line)
            if method_match and len(members[current]["methods"]) < 40:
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

    classes = scan(dump_path)
    print("Clases: %d" % len(classes))

    namespace_counts = Counter(cls["namespace"] for cls in classes if cls["namespace"])
    interesting_namespaces = [
        (ns, count) for ns, count in namespace_counts.most_common()
        if any(word in ns.lower() for word in ("job", "event", "military", "army", "quest", "work"))
    ]

    selected = {}
    for title, words, ns_hints in GROUPS:
        matches = []
        for cls in classes:
            name_tokens = tokens(cls["name"])
            namespace = (cls["namespace"] or "").lower()
            hits = len(name_tokens & words)
            if any(ns_hint in namespace for ns_hint in ns_hints):
                hits += 2
            if hits > 0:
                score = hits * 10 - min(len(cls["name"]), 40) * 0.1
                matches.append((score, cls))
        matches.sort(key=lambda item: (-item[0], item[1]["name"]))
        selected[title] = [cls for _score, cls in matches]

    player_candidates = sorted(
        [cls for cls in classes
         if cls["kind"] == "class" and "monobehaviour" in cls["base"].lower()
         and len(cls["hints"] & {"health", "hp", "nickname", "team", "faction"}) >= 2],
        key=lambda cls: (-len(cls["hints"]), len(cls["name"])))
    vehicle_candidates = sorted(
        [cls for cls in classes
         if cls["kind"] == "class" and "monobehaviour" in cls["base"].lower()
         and len(cls["hints"] & {"fuel", "wheels", "engine", "gear", "seat"}) >= 2],
        key=lambda cls: (-len(cls["hints"]), len(cls["name"])))

    wanted = set()
    for title in selected:
        for cls in selected[title][:60]:
            wanted.add(cls["name"])
    for cls in (player_candidates + vehicle_candidates)[:60]:
        wanted.add(cls["name"])
    members = collect_members(dump_path, wanted)

    lines = ["# Búsqueda en el dump: trabajos, gemas y evento militar", ""]
    lines.append("- Clases analizadas: %d" % len(classes))
    lines.append("")
    lines.append("## Espacios de nombres de trabajos y eventos")
    lines.append("")
    for ns, count in interesting_namespaces[:60]:
        lines.append("- `%s` (%d clases)" % (ns, count))
    lines.append("")

    def section(title, items, limit):
        lines.append("## %s (%d)" % (title, len(items)))
        lines.append("")
        for cls in items[:limit]:
            data = members.get(cls["name"], {"fields": [], "methods": [], "enums": []})
            lines.append("### `%s`" % cls["name"])
            lines.append("- namespace: `%s` · tipo: %s · base: `%s` · miembros: %d" % (
                cls["namespace"] or "-", cls["kind"], cls["base"] or "-", cls["members"]))
            if data["fields"]:
                lines.append("- campos: %s" % ", ".join("%s %s @0x%s" % (t, n, o) for t, n, o in data["fields"][:14]))
            if data["methods"]:
                lines.append("- métodos: %s" % ", ".join("%s/%d" % (n, a) for n, a in data["methods"][:14]))
            if data["enums"]:
                lines.append("- valores: %s" % ", ".join(data["enums"][:40]))
            lines.append("")
        lines.append("")

    for title, _words, _hints in GROUPS:
        section(title, selected[title], 60)
    section("Componentes candidatos de jugador (MonoBehaviour con 2+ pistas)", player_candidates, 40)
    section("Componentes candidatos de vehículo (MonoBehaviour con 2+ pistas)", vehicle_candidates, 40)

    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text("\n".join(lines), encoding="utf-8")
    print("Informe: %s (%d líneas)" % (out_path, len(lines)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
