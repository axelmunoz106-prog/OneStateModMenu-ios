#import "OSSchema.h"
#import "OSVehicleSpawner.h"

@implementation OSRow
@end

@implementation OSSection
@end

@implementation OSTab
@end

static OSRow *OSToggle(NSString *key, NSString *title, NSString *subtitle, BOOL def) {
    OSRow *row = [OSRow new];
    row.kind = OSRowKindToggle;
    row.key = key;
    row.title = title;
    row.subtitle = subtitle;
    row.defaultBool = def;
    return row;
}

static OSRow *OSSlider(NSString *key, NSString *title, double minV, double maxV, double def,
                       NSString *unit, NSInteger precision) {
    OSRow *row = [OSRow new];
    row.kind = OSRowKindSlider;
    row.key = key;
    row.title = title;
    row.minValue = minV;
    row.maxValue = maxV;
    row.defaultNumber = def;
    row.unit = unit;
    row.precision = precision;
    return row;
}

static OSRow *OSChoice(NSString *key, NSString *title, NSArray<NSString *> *options, double def) {
    OSRow *row = [OSRow new];
    row.kind = OSRowKindChoice;
    row.key = key;
    row.title = title;
    row.choices = options;
    row.defaultNumber = def;
    return row;
}

static OSRow *OSButton(NSString *key, NSString *title, NSString *subtitle, NSString *action) {
    OSRow *row = [OSRow new];
    row.kind = OSRowKindButton;
    row.key = key;
    row.title = title;
    row.subtitle = subtitle;
    row.action = action;
    return row;
}

static OSSection *OSMakeSection(NSString *title, NSArray<OSRow *> *rows) {
    OSSection *section = [OSSection new];
    section.title = title;
    section.rows = rows;
    return section;
}

static OSTab *OSMakeTab(NSString *key, NSString *title, NSString *symbol, NSArray<OSSection *> *sections) {
    OSTab *tab = [OSTab new];
    tab.key = key;
    tab.title = title;
    tab.symbol = symbol;
    tab.sections = sections;
    return tab;
}

@implementation OSSchema

+ (NSArray<OSTab *> *)tabs {
    static NSArray<OSTab *> *tabs;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        tabs = [self buildTabs];
    });
    return tabs;
}

+ (NSArray<OSTab *> *)buildTabs {
    OSTab *aimbot = OSMakeTab(@"aimbot", @"Aimbot", @"scope", @[
        OSMakeSection(@"Aimbot", @[
            OSToggle(@"aim.enabled", @"Activar aimbot", @"Encuadra al objetivo más cercano", NO),
            OSSlider(@"aim.fov", @"Radio de FOV", 20, 400, 120, @"px", 0),
            OSSlider(@"aim.smooth", @"Suavizado", 1, 20, 5, @"x", 1),
            OSChoice(@"aim.bone", @"Hueso objetivo", @[@"Cabeza", @"Cuello", @"Pecho", @"Pelvis"], 0),
            OSToggle(@"aim.silent", @"Silent aim", @"Dispara sin mover la cámara", NO),
        ]),
        OSMakeSection(@"Opciones", @[
            OSToggle(@"aim.vehicles", @"Apuntar a vehículos", @"", NO),
            OSToggle(@"aim.ignoreNPC", @"Ignorar NPCs", @"", YES),
            OSToggle(@"aim.visibility", @"Comprobar visibilidad", @"No apuntar a través de paredes", NO),
            OSToggle(@"aim.showFOV", @"Mostrar círculo FOV", @"", YES),
            OSChoice(@"aim.trigger", @"Disparar con", @[@"Siempre", @"Botón de disparo", @"Mira"], 0),
        ]),
    ]);

    OSTab *esp = OSMakeTab(@"esp", @"ESP", @"viewfinder", @[
        OSMakeSection(@"Jugadores", @[
            OSToggle(@"esp.enabled", @"Activar ESP", @"", NO),
            OSToggle(@"esp.boxes", @"Cajas", @"", YES),
            OSToggle(@"esp.names", @"Nombres", @"", YES),
            OSToggle(@"esp.health", @"Barras de vida", @"", YES),
            OSToggle(@"esp.distance", @"Distancia", @"", YES),
            OSToggle(@"esp.skeleton", @"Esqueleto", @"", NO),
            OSToggle(@"esp.snaplines", @"Líneas al centro", @"", NO),
            OSToggle(@"esp.enemiesOnly", @"Solo enemigos", @"", YES),
        ]),
        OSMakeSection(@"Vehículos y escena", @[
            OSToggle(@"esp.vehicles", @"ESP de vehículos", @"", NO),
            OSToggle(@"esp.vehicleNames", @"Nombres de vehículos", @"", YES),
            OSSlider(@"esp.maxDistance", @"Distancia máxima", 10, 500, 150, @"m", 0),
            OSSlider(@"esp.opacity", @"Opacidad", 0.1, 1.0, 0.85, @"", 2),
        ]),
    ]);

    OSTab *player = OSMakeTab(@"player", @"Jugador", @"figure.walk", @[
        OSMakeSection(@"Movimiento", @[
            OSToggle(@"player.godMode", @"Modo dios", @"", NO),
            OSToggle(@"player.infiniteStamina", @"Estamina infinita", @"", NO),
            OSSlider(@"player.speed", @"Velocidad", 0.5, 5.0, 1.0, @"x", 1),
            OSSlider(@"player.jump", @"Fuerza de salto", 0.5, 5.0, 1.0, @"x", 1),
            OSToggle(@"player.fly", @"Volar", @"", NO),
            OSToggle(@"player.noclip", @"Noclip", @"", NO),
        ]),
        OSMakeSection(@"Combate y utilidades", @[
            OSToggle(@"player.infiniteAmmo", @"Munición infinita", @"", NO),
            OSToggle(@"player.noRecoil", @"Sin retroceso", @"", NO),
            OSToggle(@"player.fastReload", @"Recarga rápida", @"", NO),
            OSButton(@"player.teleportMarker", @"Teletransporte al marcador", @"", @"teleportMarker"),
        ]),
    ]);

    OSTab *vehicle = OSMakeTab(@"vehicle", @"Vehículo", @"car.fill", @[
        OSMakeSection(@"Ajustes", @[
            OSSlider(@"vehicle.speed", @"Multiplicador de velocidad", 0.5, 5.0, 1.0, @"x", 1),
            OSToggle(@"vehicle.accelerate", @"Acelerar", @"Avanza el vehículo automáticamente", NO),
            OSToggle(@"vehicle.brake", @"Frenar", @"Detiene el vehículo", NO),
            OSToggle(@"vehicle.repair", @"Reparar siempre", @"", NO),
            OSToggle(@"vehicle.unlockAll", @"Desbloquear todos", @"", NO),
            OSToggle(@"vehicle.instantEnter", @"Entrar al instante", @"", NO),
        ]),
        OSMakeSection(@"Catálogo", @[
            OSButton(@"vehicle.catalog.all", @"Abrir catálogo de coches y motos", @"Todos los vehículos del juego", @"focusCatalog"),
        ]),
    ]);

    OSTab *world = OSMakeTab(@"world", @"Mundo", @"globe", @[
        OSMakeSection(@"Tiempo", @[
            OSSlider(@"world.timeScale", @"Escala de tiempo", 0.1, 5.0, 1.0, @"x", 2),
            OSSlider(@"world.timeOfDay", @"Hora del día", 0, 24, 12, @"h", 0),
            OSChoice(@"world.weather", @"Clima", @[@"Despejado", @"Lluvia", @"Niebla", @"Tormenta", @"Nieve"], 0),
        ]),
        OSMakeSection(@"Escena", @[
            OSToggle(@"world.freezeNPCs", @"Congelar NPCs", @"", NO),
            OSToggle(@"world.freeCamera", @"Cámara libre", @"", NO),
            OSButton(@"world.teleportCoords", @"Teletransporte a coordenadas", @"", @"teleportCoords"),
        ]),
        OSMakeSection(@"Economía", @[
            OSButton(@"world.setMoney", @"Establecer dinero", @"Se sincroniza con el servidor", @"setMoney"),
            OSButton(@"world.setLevel", @"Establecer nivel", @"Se sincroniza con el servidor", @"setLevel"),
            OSButton(@"world.setXP", @"Establecer XP", @"Se sincroniza con el servidor", @"setXP"),
            OSButton(@"world.unlockItems", @"Desbloquear objetos", @"Puede sincronizarse con el servidor", @"unlockItems"),
        ]),
        OSMakeSection(@"Trabajos y eventos", @[
            OSToggle(@"jobs.autoGems", @"Auto trabajo de gemas", @"Recorre los cristales del trabajo de gemas", NO),
            OSToggle(@"jobs.autoAll", @"Auto todos los trabajos", @"Recorre los puntos de todos los trabajos", NO),
            OSToggle(@"jobs.military", @"Evento militar desde lejos", @"Te lleva a sus puntos y te devuelve", NO),
            OSButton(@"jobs.scan", @"Contar puntos encontrados", @"", @"jobsScan"),
        ]),
    ]);

    OSTab *account = OSMakeTab(@"account", @"Cuenta", @"person.crop.circle", @[
        OSMakeSection(@"Anti ban", @[
            OSToggle(@"account.newAccountMode", @"Modo cuenta nueva", @"Limpia el dispositivo al arrancar", NO),
            OSToggle(@"account.banBypass", @"Saltar comprobación de ban", @"", NO),
            OSButton(@"account.clearKeychain", @"Limpiar keychain", @"", @"clearKeychain"),
            OSButton(@"account.clearDefaults", @"Borrar NSUserDefaults", @"", @"clearDefaults"),
            OSButton(@"account.clearCaches", @"Borrar cachés y cookies", @"", @"clearCaches"),
            OSButton(@"account.clearGroups", @"Borrar contenedores de grupo", @"", @"clearGroups"),
            OSButton(@"account.randomizeIDs", @"Aleatorizar identificadores", @"", @"randomizeIDs"),
        ]),
        OSMakeSection(@"Sesión", @[
            OSButton(@"account.forceLogout", @"Cerrar sesión", @"", @"forceLogout"),
        ]),
    ]);

    OSTab *settings = OSMakeTab(@"settings", @"Ajustes", @"gearshape.fill", @[
        OSMakeSection(@"Menú", @[
            OSSlider(@"menu.scale", @"Escala del menú", 0.7, 1.3, 1.0, @"x", 2),
            OSSlider(@"menu.opacity", @"Opacidad del panel", 0.5, 1.0, 0.95, @"", 2),
            OSChoice(@"menu.accent", @"Color de acento", @[@"Morado", @"Verde", @"Azul", @"Rojo"], 0),
            OSToggle(@"menu.threeFinger", @"Ocultar con tres dedos", @"", YES),
        ]),
        OSMakeSection(@"Aplicación", @[
            OSButton(@"menu.debugReport", @"Guardar informe de depuración", @"Clases resueltas y pendientes", @"debugReport"),
            OSButton(@"menu.resetSettings", @"Restablecer ajustes", @"", @"resetSettings"),
            OSButton(@"menu.about", @"Acerca de", @"One State Mod Menu 1.0.0", @"about"),
        ]),
    ]);

    // Catálogo de vehículos: una fila por coche o moto, filtrable con el buscador.
    NSMutableArray<OSRow *> *vehicleRows = [NSMutableArray array];
    NSInteger count = [OSVehicleSpawner vehicleCount];
    for (NSInteger i = 0; i < count; i++) {
        NSString *name = [OSVehicleSpawner vehicleNameAtIndex:i];
        NSString *category = [OSVehicleSpawner vehicleCategoryAtIndex:i];
        [vehicleRows addObject:OSButton([@"veh." stringByAppendingString:name], name, category,
                                        [@"spawnVehicle:" stringByAppendingString:name])];
    }
    if (vehicleRows.count > 0) {
        vehicle.sections = @[
            vehicle.sections.firstObject,
            vehicle.sections.lastObject,
            OSMakeSection(@"Catálogo de vehículos", vehicleRows),
        ];
    }

    return @[aimbot, esp, player, vehicle, world, account, settings];
}

@end
