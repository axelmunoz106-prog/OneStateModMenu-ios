#!/usr/bin/env python3
"""Genera Sources/OSVehicleCatalog.h a partir de assets/vehicles.json.

El header resultante es una tabla C estatica que el mod menu compila dentro de
la dylib, de modo que el catalogo de coches y motos esta disponible sin leer
ningun archivo en tiempo de ejecucion.

Uso:
    python3 scripts/gen_catalog.py assets/vehicles.json Sources/OSVehicleCatalog.h
"""

import json
import sys
from pathlib import Path


def c_escape(text: str) -> str:
    return (
        text.replace("\\", "\\\\")
        .replace('"', '\\"')
        .replace("\n", " ")
        .strip()
    )


def main() -> int:
    if len(sys.argv) != 3:
        print(__doc__)
        return 1

    src = Path(sys.argv[1])
    dst = Path(sys.argv[2])

    data = json.loads(src.read_text(encoding="utf-8"))
    vehicles = [v for v in data.get("vehicles", []) if v.get("name")]

    seen = set()
    rows = []
    for vehicle in vehicles:
        name = str(vehicle["name"]).strip()
        key = name.lower()
        if key in seen:
            continue
        seen.add(key)
        category = str(vehicle.get("category", "")).strip() or "Vehículo"
        rows.append((name, category))

    if not rows:
        print("assets/vehicles.json no contiene vehículos", file=sys.stderr)
        return 1

    lines = [
        "// Generado por scripts/gen_catalog.py. No editar a mano.",
        "// Fuente: " + src.as_posix(),
        "#ifndef OS_VEHICLE_CATALOG_H",
        "#define OS_VEHICLE_CATALOG_H",
        "",
        "typedef struct {",
        "    const char *name;",
        "    const char *category;",
        "} OSVehicleEntry;",
        "",
        "static const OSVehicleEntry OSVehicleCatalog[] = {",
    ]
    for name, category in rows:
        lines.append('    { "%s", "%s" },' % (c_escape(name), c_escape(category)))
    lines += [
        "};",
        "",
        "static const int OSVehicleCatalogCount = %d;" % len(rows),
        "",
        "#endif",
        "",
    ]

    dst.parent.mkdir(parents=True, exist_ok=True)
    dst.write_text("\n".join(lines), encoding="utf-8")
    print("Catálogo generado: %d vehículos -> %s" % (len(rows), dst))
    return 0


if __name__ == "__main__":
    sys.exit(main())
