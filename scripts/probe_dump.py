#!/usr/bin/env python3
"""Sondea dumps/dump.cs.gz y escribe dumps/probe.md con los nombres reales que
necesita cada hack:

- MonoBehaviours de los espacios de nombres de jugador, vehículo, cámara...
- Clases con campos de vida, equipo, nombre, dinero, nivel, XP, velocidad,
  salto, munición, retroceso, recarga, combustible, hora y clima.
- Clases con métodos de ban, desbloqueo y clima.

Uso:
    python3 scripts/probe_dump.py dumps/dump.cs.gz dumps/probe.md
"""

import gzip
import re
import sys
from collections import defaultdict
from pathlib import Path

TYPE_RE = re.compile(
    r"^(?:\[[^\]]*\]\s*)*(?:public|internal|private|protected)\s+"
    r"(?:(?:sealed|abstract|static|readonly|ref|unsafe)\s+)*"
    r"(class|struct|enum|interface)\s+([^\s:{<]+)"
)
NS_RE = re.compile(r"^//\s*Namespace:\s*(.*)$")
FIELD_RE = re.compile(r"^\t(.*?)\s+([A-Za-z_<][A-Za-z0-9_<>`\.\[\]]*)\s*;\s*//\s*0x([0-9A-Fa-f]+)")
METHOD_RE = re.compile(r"^\t.*?\s([A-Za-z0-9_<>`\.]+)\s*\(([^)]*)\)\s*\{")

MEMBER_KEYWORDS = {
    "vida": ["health", "hp"],
    "equipo": ["team", "faction", "side"],
    "nombre": ["nickname", "playerName", "username", "name"],
    "dinero": ["money", "cash", "balance", "coins"],
    "nivel": ["level", "rank"],
    "xp": ["xp", "experience", "exp"],
    "velocidad": ["speed", "velocity", "movementSpeed"],
    "salto": ["jump"],
    "armas": ["ammo", "recoil", "reload", "magazine", "clip"],
    "vehiculo": ["fuel", "wheels", "engine", "gear", "seat"],
    "mundo": ["timeOfDay", "weather", "hour"],
}

BAN_METHODS = ["isbanned", "checkban", "hasban", "isblocked", "unban"]


def parse(dump_path):
    classes = {}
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
                    key = (pending_ns + "|" + match.group(2))
                    current = {
                        "name": match.group(2),
                        "namespace": pending_ns,
                        "kind": match.group(1),
                        "base": base,
                        "fields": [],
                        "methods": [],
                        "values": [],
                    }
                    classes[key] = current
                    pending_ns = ""
                continue
            if current is None or not line.startswith("\t"):
                continue
            stripped = line.strip()
            if stripped.startswith("//") or stripped in ("{", "}"):
                continue
            if current["kind"] == "enum":
                value = stripped.replace(" ", "").split("=")[0]
                if len(current["values"]) < 40:
                    current["values"].append(value)
                continue
            field = FIELD_RE.match(line)
            if field and len(current["fields"]) < 60:
                current["fields"].append((field.group(1).strip(), field.group(2), field.group(3)))
                continue
            method = METHOD_RE.match(line)
            if method and len(current["methods"]) < 60:
                args = method.group(2).strip()
                argc = 0 if not args else len([a for a in args.split(",") if a.strip()])
                current["methods"].append((method.group(1), argc))
    return classes


def main():
    if len(sys.argv) != 3:
        print(__doc__)
        return 1
    dump_path, out_path = sys.argv[1], Path(sys.argv[2])
    classes = parse(dump_path)
    print("Clases: %d" % len(classes))

    behaviours = [c for c in classes.values() if c["kind"] == "class" and "monobehaviour" in c["base"].lower()]

    field_hits = defaultdict(list)
    for cls in classes.values():
        for ftype, fname, offset in cls["fields"]:
            lower = fname.lower()
            for group, words in MEMBER_KEYWORDS.items():
                if any(word.lower() in lower for word in words):
                    field_hits[group].append((cls, ftype, fname, offset))
                    break

    method_hits = []
    for cls in classes.values():
        for name, argc in cls["methods"]:
            if name.lower() in BAN_METHODS or "unlockall" in name.lower() or "setweather" in name.lower():
                method_hits.append((cls, name, argc))

    lines = ["# Sondeo del dump: nombres reales por hack", ""]
    lines.append("- Clases: %d · MonoBehaviours: %d" % (len(classes), len(behaviours)))
    lines.append("")

    lines.append("## MonoBehaviours de jugador, vehículo, cámara y eventos")
    lines.append("")
    for cls in sorted(behaviours, key=lambda c: (c["namespace"], c["name"])):
        namespace = cls["namespace"].lower()
        interesting = any(word in namespace for word in ("pedview", "vehic", "player", "camera", "checkpoint", "event", "job"))
        if not interesting:
            continue
        lines.append("### `%s|%s`" % (cls["namespace"], cls["name"]))
        if cls["fields"]:
            lines.append("- campos: %s" % ", ".join("%s %s @0x%s" % (t, n, o) for t, n, o in cls["fields"][:20]))
        if cls["methods"]:
            lines.append("- métodos: %s" % ", ".join("%s/%d" % (n, a) for n, a in cls["methods"][:20]))
        lines.append("")

    lines.append("## Clases clave del controlador de personaje y vehículos (Lightbug, ruedas, cámara)")
    lines.append("")
    for key, cls in classes.items():
        namespace = cls["namespace"].lower()
        name = cls["name"].lower()
        if "lightbug" in namespace or "wheel" in name or name in ("camerabehaviour", "vehiclevelocity", "vehicleview", "pedview"):
            lines.append("### `%s|%s` · base `%s`" % (cls["namespace"], cls["name"], cls["base"] or "-"))
            if cls["fields"]:
                lines.append("- campos: %s" % ", ".join("%s %s @0x%s" % (t, n, o) for t, n, o in cls["fields"][:24]))
            if cls["methods"]:
                lines.append("- métodos: %s" % ", ".join("%s/%d" % (n, a) for n, a in cls["methods"][:24]))
            lines.append("")

    for group in ("vida", "equipo", "nombre", "dinero", "nivel", "xp", "velocidad", "salto", "armas", "vehiculo", "mundo"):
        hits = field_hits.get(group, [])
        lines.append("## Campos de %s (%d)" % (group, len(hits)))
        lines.append("")
        shown = 0
        seen = set()
        for cls, ftype, fname, offset in hits:
            key = (cls["namespace"], cls["name"], fname)
            if key in seen:
                continue
            seen.add(key)
            lines.append("- `%s|%s` · %s %s @0x%s · base `%s`" % (cls["namespace"], cls["name"], ftype, fname, offset, cls["base"] or "-"))
            shown += 1
            if shown >= 30:
                break
        lines.append("")
        if shown == 0:
            lines.append("- nada")
            lines.append("")

    lines.append("## Métodos de ban, desbloqueo y clima (%d)" % len(method_hits))
    lines.append("")
    seen = set()
    for cls, name, argc in method_hits[:60]:
        key = (cls["name"], name)
        if key in seen:
            continue
        seen.add(key)
        lines.append("- `%s|%s` · %s/%d" % (cls["namespace"], cls["name"], name, argc))
    lines.append("")

    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text("\n".join(lines), encoding="utf-8")
    print("Informe: %s (%d líneas)" % (out_path, len(lines)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
