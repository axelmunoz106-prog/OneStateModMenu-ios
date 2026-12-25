# One State Mod Menu

Mod menu para **One State RP** (iOS, Unity con il2cpp) hecho como dylib en
Objective-C++ que se inyecta en el IPA desencriptado
`com.Chillgaming.oneState-1.5.1-Decrypted.ipa`.

Estado actual: **fase 1 — menú base y pipeline**. El menú, las pestañas, los
ajustes persistentes, el buscador y el catálogo de coches y motos ya funcionan;
las funciones de juego (aimbot, ESP, mods, anti ban) se conectan en las
siguientes fases.

## Qué incluye

- **Ventana flotante** arrastrable (burbuja `OS`) que se ancla al borde de la
  pantalla; los toques fuera del menú siguen llegando al juego.
- **Panel oscuro con blur** y esquinas redondeadas con:
  - cabecera y botón de cerrar (minimiza a la burbuja),
  - buscador de funciones y vehículos,
  - pestañas con icono: Aimbot, ESP, Jugador, Vehículo, Mundo, Cuenta, Ajustes,
  - interruptores estilo iOS, deslizadores con valor, selectores segmentados y
    botones de acción.
- **Ajustes persistentes** en su propio dominio de `NSUserDefaults`
  (`com.onestate.osmenu`).
- **Gesto de tres dedos** para ocultar y mostrar todo el menú.
- **Catálogo de coches y motos**: la pestaña Vehículo lista todos los vehículos
  de `assets/vehicles.json` (buscables desde el buscador) y cada fila encola la
  aparición del vehículo en `OSVehicleSpawner`, que es el punto donde se
  enganchará el spawn real en la fase de il2cpp.
- **Lector de nombres il2cpp** (`Sources/OSIL2CPP.h/.mm`): resuelve por `dlsym`
  las funciones de UnityFramework (`il2cpp_domain_get`, `class_from_name`,
  `field_get_offset`, `class_get_method_from_name`, `resolve_icall`, etc.) y
  busca clases a partir de las listas de candidatos de
  `Sources/Generated/GameNames.h`. Al arrancar registra en el log qué clase
  encuentra para jugador, vehículo, cámara, armas, salud, dinero, cuenta y ban.
- **Trabajos y eventos automáticos** (`Sources/OSSJobs.h/.m`): el dump mostró
  que los trabajos (job types como `Miner`, `Logger`, `SmugglingFarm` para las
  gemas/cristales, `Courier`, `TaxiDriver`, etc.) avanzan con checkpoints al
  entrar en ellos; el mod lleva al jugador en secuencia por los objetos de la
  escena que coinciden con las palabras clave (gemas: crystal/gem/diamond/
  smuggling; todos los trabajos: además ore/mine/checkpoint/job/work/log/tree…)
  y hace el evento militar desde lejos (army/military/war/battle/conquest/
  event), devolviéndote a donde estabas al apagarlo. El botón «Contar puntos
  encontrados» avisa cuántos objetos ve de cada tipo.
- **Sección Mundo y economía** (`Sources/OSMods.h/.m`): escala de tiempo y
  cámara lenta con `Time.timeScale`, hora del día y clima sobre los componentes
  del entorno, congelar NPCs por su `Animator`, vista libre con el componente
  `FreeCamera`, teletransporte por coordenadas y economía (dinero, nivel, XP en
  los campos del jugador local y desbloqueo de objetos) avisando por toast de
  que los cambios de economía pueden sincronizarse con el servidor.
- **Perfiles, personalización e informe** (`Sources/OSSettings.h/.m`,
  `Sources/OSDebugReport.h/.m`): perfiles de ajustes con
  nombre (guardar con diálogo, cargar y borrar todos), escala y opacidad del
  panel aplicadas al instante, color de acento, gesto de tres dedos para ocultar
  y botón de cerrar que minimiza a la burbuja, y botón que escribe
  `Documents/OneStateMenu-debug.txt` con las clases resueltas y las que faltan
  (más el diagnóstico de il2cpp, mundo y mods).
- **Sección Cuenta: reseteo de ban y cuenta nueva** (`Sources/OSAccount.h/.m`):
  botones para limpiar el keychain, borrar `NSUserDefaults`, cachés y cookies,
  contenedores de grupo de la app y aleatorizar identificadores (swizzle de
  `UIDevice.identifierForVendor` y `ASIdentifierManager.advertisingIdentifier`
  más reemplazo de los UUID propios guardados en los ajustes del juego). El
  toggle «Modo cuenta nueva» aplica la limpieza al arrancar, antes del login.
  «Saltar comprobación de ban» engancha los métodos `IsBanned`, `CheckBan`,
  `HasBan`… de las clases de ban del dump para devolver `false`, y la lista del
  keychain muestra las claves que guarda la app y permite borrarlas una a una.
- **Mods de jugador y vehículo** (`Sources/OSMods.h/.m`): velocidad y salto
  como multiplicador sobre el valor original del juego, modo dios, munición
  infinita, sin retroceso, recarga rápida, volar y teletransporte al marcador;
  en vehículos: acelerar y frenar (con `Rigidbody` si existe o moviendo el
  Transform), reparar, entrar al instante y desbloquear todos. Todo se aplica
  sobre campos y métodos con nombre candidato comprobando el tipo del campo
  (`il2cpp_field_get_type`), y el catálogo de coches y motos encola la aparición.
- **Aimbot** (`Sources/OSAimbot.h/.m`): elige el objetivo más cercano al centro
  dentro del círculo de FOV (visible cuando «Mostrar círculo FOV» está activo),
  con radio deslizable, suavizado, hueso objetivo (cabeza, cuello, pecho o
  pelvis; usa los huesos reales del rig si los encuentra por nombre y si no una
  altura proporcional), modo silencioso (aplica la rotación solo en el
  fotograma del disparo y devuelve la vista del jugador), prioridad de
  vehículos, ignorar NPCs y comprobación de visibilidad con `Physics.Linecast`.
  Se apaga sola si el resolvedor no encuentra cámara, jugadores o huesos.
- **Mundo compartido** (`Sources/OSWorld.h/.m`): cámara principal, proyección a
  pantalla, enumeración de jugadores y vehículos con sus campos (vida, equipo,
  nombre, NPC) y búsqueda de huesos, usado por el ESP y por el aimbot.
- **ESP de jugadores y vehículos** (`Sources/OSESP.h/.m`): capa transparente a
  pantalla completa sobre el juego que no bloquea los toques, con un
  `CADisplayLink` a 30 fps. Con la cámara principal (`Camera.get_main`) y
  `WorldToScreenPoint` dibuja cajas o figura de palo, nombre, barra de vida,
  distancia, color por equipo/enemigo y líneas al centro para jugadores, y
  nombre y distancia para vehículos. Respeta los ajustes de la pestaña ESP
  (interruptores, distancia máxima y opacidad) y se apaga sola al desactivar
  la función o con el gesto de tres dedos.
- **Dump automático** (`scripts/dump.py`): saca del IPA `UnityFramework` y
  `global-metadata.dat` (troceando el binario si es fat), ejecuta Il2CppDumper,
  analiza `dump.cs` y escribe `dumps/report.md`, `dumps/names.json`,
  `dumps/dump.cs.gz` y `Sources/Generated/GameNames.h`. El workflow
  **Dump il2cpp** hace todo eso y commitea el resultado.

## Estructura

| Ruta | Qué es |
| --- | --- |
| `Sources/OSEntry.mm` | Constructor de la dylib: arranca la ventana, el gesto de tres dedos y el diagnóstico de il2cpp. |
| `Sources/OSMenuWindow.h/.m` | Ventana superpuesta, burbuja flotante, apertura del panel. |
| `Sources/OSMenuViewController.h/.m` | Interfaz del panel: celdas, pestañas, buscador, avisos. |
| `Sources/OSSchema.h/.m` | Definición de pestañas, secciones y filas (ajustes). |
| `Sources/OSSettings.h/.m` | Persistencia de ajustes en `NSUserDefaults`. |
| `Sources/OSVehicleSpawner.h/.m` | Catálogo y cola de peticiones de aparición. |
| `Sources/OSESP.h/.m` | ESP de jugadores y vehículos sobre la escena. |
| `Sources/OSAimbot.h/.m` | Aimbot con FOV, suavizado, huesos y modo silencioso. |
| `Sources/OSMods.h/.m` | Mods de jugador y vehículo. |
| `Sources/OSSJobs.h/.m` | Trabajos (gemas y todos) y evento militar automáticos. |
| `Sources/OSAccount.h/.m` | Limpieza de cuenta, keychain, identificadores y bypass de ban. |
| `Sources/OSDebugReport.h/.m` | Informe de depuración con clases resueltas y pendientes. |
| `Sources/OSWorld.h/.m` | Acceso al mundo del juego (cámara, entidades, huesos, visión). |
| `Sources/OSIL2CPP.h/.mm` | Resolvedor il2cpp por dlsym y diagnóstico de nombres. |
| `Sources/Generated/GameNames.h` | Listas de clases y miembros candidatos (lo genera el dump). |
| `assets/vehicles.json` | Lista de coches y motos que genera el catálogo. |
| `scripts/gen_catalog.py` | Convierte el JSON en `Sources/OSVehicleCatalog.h`. |
| `scripts/dump.py` | Dump de il2cpp: extrae del IPA, ejecuta Il2CppDumper y genera informe y nombres. |
| `scripts/gofile_download.mjs` | Descarga el IPA de Gofile con Playwright. |
| `scripts/inject.py` | Añade el `LC_LOAD_DYLIB` con lief y reempaqueta el IPA. |
| `.github/workflows/build.yml` | Compila la dylib con clang contra el SDK de iPhoneOS. |
| `.github/workflows/dump.yml` | Ejecuta el dump y guarda informe, dump.cs y GameNames.h. |
| `.github/workflows/package.yml` | Compila, descarga el IPA, inyecta y publica el IPA. |

## Compilar e instalar

Repositorio: https://github.com/axelmunoz106-prog/OneStateModMenu-ios (público,
porque Actions en un repo privado de esta cuenta está bloqueado por facturación).

1. Entra en Actions → **Package IPA** → **Run workflow**.
2. Al terminar (~6 min), descarga el artefacto **OneStateRP-ModMenu-IPA** (el IPA
   ya con la dylib dentro) y la dylib suelta en **OneStateMenu-dylib-final**.
3. Instala el IPA con TrollStore, ESign, Sideloader o AltStore. El IPA original
   está desencriptado y sin firmar, así que la herramienta de instalación debe
   volver a firmarlo.

Para solo compilar la dylib: ejecuta **Build dylib** y descarga
**OneStateMenu-dylib** (compila en Linux con clang + SDK de iPhoneOS de
theos/sdks; una pasada tarda ~20 s).

Para el dump de nombres: ejecuta **Dump il2cpp** en Actions. Descarga el IPA,
descomprime solo lo necesario, corre Il2CppDumper, deja en el repo
`dumps/report.md`, `dumps/names.json`, `dumps/dump.cs.gz` y
`Sources/Generated/GameNames.h`, y publica además `dump.cs` como artefacto
(`il2cpp-dump-cs`). En local, si ya tienes el IPA y `dotnet`:

```bash
python3 scripts/dump.py original.ipa --dumper build/dumper/Il2CppDumper.dll
```

Y para reanalizar un `dump.cs` ya existente sin tocar el IPA:

```bash
python3 scripts/dump.py --dump-cs dumps/dump.cs
```

## Notas técnicas

- La dylib se compila con `xcrun --sdk iphoneos clang++` para arm64, iOS 15 o
  superior, y se enlaza contra Foundation, UIKit, QuartzCore y CoreGraphics.
- El desenlace de la dylib va en `@executable_path/Frameworks/OneStateMenu.dylib`,
  que es donde `scripts/inject.py` la copia dentro de
  `Payload/<App>.app/Frameworks/`.
- Gofile ya solo da el listado de archivos por API a cuentas Premium, por eso
  `scripts/gofile_download.mjs` abre la página con Playwright y captura el
  enlace de descarga que la web recibe.
- `OSVehicleCatalog.h` no se versiona: lo generan tanto `build.yml` como el
  script local `python3 scripts/gen_catalog.py assets/vehicles.json
  Sources/OSVehicleCatalog.h`.
- La lista de vehículos de `assets/vehicles.json` es una lista semilla: se
  substituirá por el catálogo exacto de prefabs cuando se ejecute el dump de
  il2cpp.
- `dumps/dump.cs.gz` y el artefacto `il2cpp-dump-cs` sirven para revisar clases
  y para abrirlos con REA, que lee el mismo dump que produce Il2CppDumper.
- `Sources/Generated/GameNames.h` se versiona con listas vacías: el workflow del
  dump lo sustituye por los candidatos reales, y el resolvedor acepta listas
  vacías sin fallar.
