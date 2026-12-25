#import "OSMods.h"

#import <QuartzCore/QuartzCore.h>
#import <float.h>
#import <math.h>
#import <string.h>

#import "Generated/GameNames.h"
#import "OSIL2CPP.h"
#import "OSSettings.h"
#import "OSVehicleSpawner.h"
#import "OSWorld.h"

static const char *const OSSpeedFields[] = {"movementSpeed", "MovementSpeed", "moveSpeed", "MoveSpeed", "speed", "Speed", "walkSpeed", "runSpeed", "maxSpeed", NULL};
static const char *const OSJumpFields[] = {"jumpForce", "JumpForce", "jumpPower", "JumpPower", "jumpHeight", "jumpSpeed", "jumpVelocity", NULL};
static const char *const OSAmmoFields[] = {"ammo", "Ammo", "currentAmmo", "CurrentAmmo", "clipAmmo", "bullets", "magazineAmmo", "ammoCount", NULL};
static const char *const OSRecoilFields[] = {"recoil", "Recoil", "recoilForce", "recoilAmount", "recoilModifier", NULL};
static const char *const OSReloadFields[] = {"reloadTime", "ReloadTime", "reloadDuration", "ReloadDuration", "reloadDelay", NULL};
static const char *const OSLockedFields[] = {"isLocked", "IsLocked", "locked", "isClosed", "isDoorLocked", NULL};
static const char *const OSEnterMethods[] = {"Enter", "EnterVehicle", "GetIn", "Sit", "Use", "Interact", "EnterCar", NULL};
static const char *const OSWeaponExtraClasses[] = {"WeaponItem", "WeaponController", "WeaponView", NULL};
static const char *const OSMarkerCandidates[] = {"WaypointMarker", "MapMarker", "Waypoint", "GPSMarker", "NavigationMarker", "PinMarker", "Marker", NULL};

// Mundo y economía.
static const char *const OSEnvironmentClasses[] = {"TimeCycle", "DayNightCycle", "TimeOfDay", "WorldTime", "TimeManager", "WeatherManager", "EnvironmentManager", "WorldManager", NULL};
static const char *const OSTimeOfDayFields[] = {"timeOfDay", "TimeOfDay", "hour", "Hour", "gameTime", NULL};
static const char *const OSWeatherFields[] = {"weather", "Weather", "weatherType", "WeatherType", "weatherId", NULL};
static const char *const OSWeatherMethods[] = {"SetWeather", "ChangeWeather", NULL};
static const char *const OSFreeCameraClasses[] = {"FreeCamera", "FreeCam", "CameraController", "SpectatorCamera", NULL};
static const char *const OSEnabledFields[] = {"enabled", "Enabled", "isActive", "IsActive", "active", NULL};
static const char *const OSAnimatorSpeedFields[] = {"speed", "Speed", NULL};
static const char *const OSMoneyPlayerFields[] = {"money", "Money", "cash", "Cash", "balance", "Balance", "coins", "Coins", "moneyAmount", NULL};
static const char *const OSLevelPlayerFields[] = {"level", "Level", "playerLevel", "PlayerLevel", "rank", NULL};
static const char *const OSXPPlayerFields[] = {"xp", "XP", "experience", "Experience", "exp", "Exp", NULL};
static const char *const OSUnlockMethods[] = {"UnlockAll", "UnlockAllItems", "UnlockEverything", "UnlockAllObjects", NULL};
static const char *const OSItemManagerClasses[] = {"ItemUnlocker", "Inventory", "ItemManager", "ItemsManager", "ShopManager", NULL};

typedef struct {
    void *klass;
    long offset;
    BOOL searched;
} OSFieldCache;

typedef struct {
    void *klass;
    long offset;
    float base;
    float applied;
    BOOL searched;
    BOOL found;
} OSScaler;

static OSScaler gSpeedScaler;
static OSScaler gJumpScaler;
static OSScaler gReloadScaler;
static OSFieldCache gAmmoCache;
static OSFieldCache gRecoilCache;
static OSFieldCache gLockedCache;

static void *gRigidbodyClass = NULL;
static void *(*gGetComponent)(void *, void *) = NULL;
static OSVec3 (*gRbGetVelocity)(void *) = NULL;
static void (*gRbSetVelocity)(void *, OSVec3) = NULL;
static void *(*gGetGameObject)(void *) = NULL;
static void (*gSetActive)(void *, bool) = NULL;
static void *gAnimatorClass = NULL;
static void *gAnimatorTypeObject = NULL;
static void (*gSetTimeScale)(float) = NULL;
static BOOL gRigidbodyResolved = NO;

@interface OSMods ()
@property (nonatomic, strong) CADisplayLink *link;
@property (nonatomic, assign) CFTimeInterval lastTick;
@property (nonatomic, assign) CFTimeInterval lastRefresh;
@property (nonatomic, assign) BOOL prevInstantEnter;
@property (nonatomic, assign) BOOL prevUnlockAll;
@property (nonatomic, assign) BOOL loggedNoPlayer;
@property (nonatomic, assign) BOOL prevFreeCamera;
@property (nonatomic, assign) float appliedTimeScale;
@property (nonatomic, assign) float lastTimeOfDay;
@property (nonatomic, assign) NSInteger lastWeather;
@end

@implementation OSMods

+ (instancetype)shared {
    static OSMods *instance;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        instance = [[OSMods alloc] init];
    });
    return instance;
}

- (void)start {
    if (self.link) return;
    self.lastTick = CACurrentMediaTime();
    self.link = [CADisplayLink displayLinkWithTarget:self selector:@selector(tick)];
    if ([self.link respondsToSelector:@selector(setPreferredFramesPerSecond:)]) {
        self.link.preferredFramesPerSecond = 60;
    }
    [self.link addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes];
}

#pragma mark - Campos

static BOOL OSFieldIsType(void *klass, const char *name, const char *expected, long *outOffset) {
    void *field = os_il2cpp_field_from_name(klass, name);
    if (!field) return NO;
    const char *typeName = os_il2cpp_field_type_name(field);
    if (!typeName || strcmp(typeName, expected) != 0) return NO;
    long offset = os_il2cpp_field_offset(klass, name);
    if (offset < 0) return NO;
    *outOffset = offset;
    return YES;
}

static long OSFindTypedField(void *klass, const char *const *names, const char *expected) {
    for (int i = 0; names[i]; i++) {
        long offset = -1;
        if (OSFieldIsType(klass, names[i], expected, &offset)) return offset;
    }
    return -1;
}

static BOOL OSCachedField(OSFieldCache *cache, void *klass, const char *const *names, const char *expected, long *outOffset) {
    if (cache->klass != klass) {
        cache->klass = klass;
        cache->searched = NO;
        cache->offset = -1;
    }
    if (!cache->searched) {
        cache->searched = YES;
        cache->offset = OSFindTypedField(klass, names, expected);
    }
    *outOffset = cache->offset;
    return cache->offset >= 0;
}

static float OSReadFloat(void *object, long offset) {
    return *(float *)((char *)object + offset);
}

static void OSWriteFloat(void *object, long offset, float value) {
    *(float *)((char *)object + offset) = value;
}

static int32_t OSReadInt(void *object, long offset) {
    return *(int32_t *)((char *)object + offset);
}

static void OSWriteInt(void *object, long offset, int32_t value) {
    *(int32_t *)((char *)object + offset) = value;
}

static void OSWriteBool(void *object, long offset, BOOL value) {
    *(uint8_t *)((char *)object + offset) = value ? 1 : 0;
}

static BOOL OSInvokeMethod(void *object, const char *const *names) {
    if (!object) return NO;
    void *klass = os_il2cpp_object_class(object);
    if (!klass) return NO;
    for (int i = 0; names[i]; i++) {
        void *method = os_il2cpp_method_pointer(klass, names[i], 0);
        if (method) {
            try {
                ((void (*)(void *))method)(object);
            } catch (...) {
                return NO;
            }
            return YES;
        }
    }
    return NO;
}

// Llamadas administradas protegidas: una excepción de il2cpp no debe tumbar la app.
static void *OSModsGetComponent(void *object, void *type) {
    if (!object || !type || !gGetComponent) return NULL;
    try {
        return gGetComponent(object, type);
    } catch (...) {
        return NULL;
    }
}

static BOOL OSModsGetVelocity(void *rigidbody, OSVec3 *out) {
    if (!rigidbody || !gRbGetVelocity) return NO;
    try {
        *out = gRbGetVelocity(rigidbody);
        return YES;
    } catch (...) {
        return NO;
    }
}

static void OSModsSetVelocity(void *rigidbody, OSVec3 velocity) {
    if (!rigidbody || !gRbSetVelocity) return;
    try {
        gRbSetVelocity(rigidbody, velocity);
    } catch (...) {
    }
}

static void OSModsSetTimeScale(float scale) {
    if (!gSetTimeScale) return;
    try {
        gSetTimeScale(scale);
    } catch (...) {
    }
}

static void OSModsCallMethodInt(void *object, void *method, int32_t value) {
    if (!object || !method) return;
    try {
        ((void (*)(void *, int32_t))method)(object, value);
    } catch (...) {
    }
}

static void *OSModsGetGameObject(void *component) {
    if (!component || !gGetGameObject) return NULL;
    try {
        return gGetGameObject(component);
    } catch (...) {
        return NULL;
    }
}

static void OSModsSetActive(void *gameObject, bool active) {
    if (!gameObject || !gSetActive) return;
    try {
        gSetActive(gameObject, active);
    } catch (...) {
    }
}

/// Aplica un multiplicador recordando el valor original del juego.
static void OSScaleFloat(OSScaler *scaler, void *object, void *klass, const char *const *names, float multiplier) {
    if (!object || !klass) return;
    if (scaler->klass != klass) {
        memset(scaler, 0, sizeof(*scaler));
        scaler->klass = klass;
        scaler->offset = -1;
    }
    if (!scaler->searched) {
        scaler->searched = YES;
        scaler->offset = OSFindTypedField(klass, names, "System.Single");
        scaler->found = scaler->offset >= 0;
        if (scaler->found) {
            scaler->base = OSReadFloat(object, scaler->offset);
            scaler->applied = scaler->base;
        }
    }
    if (!scaler->found) return;

    float current = OSReadFloat(object, scaler->offset);
    if (fabsf(current - scaler->applied) > 0.001f) {
        scaler->base = current;  // el juego lo cambió por su cuenta
    }
    float wanted = scaler->base * multiplier;
    if (fabsf(current - wanted) > 0.0001f) {
        OSWriteFloat(object, scaler->offset, wanted);
    }
    scaler->applied = wanted;
}

static const char *const *OSWeaponCandidates(void) {
    static const char *candidates[12];
    static BOOL built = NO;
    if (!built) {
        built = YES;
        int n = 0;
        for (int i = 0; OSWeaponClassNames[i] && n < 8; i++) candidates[n++] = OSWeaponClassNames[i];
        for (int i = 0; OSWeaponExtraClasses[i] && n < 11; i++) candidates[n++] = OSWeaponExtraClasses[i];
        candidates[n] = NULL;
    }
    return candidates;
}

static void OSResolveRigidbody(void) {
    if (gRigidbodyResolved) return;
    gRigidbodyResolved = YES;
    gRigidbodyClass = os_il2cpp_class_any_namespace("Rigidbody");
    void *componentClass = os_il2cpp_class_any_namespace("Component");
    if (componentClass) {
        gGetComponent = (void *(*)(void *, void *))os_il2cpp_method_pointer(componentClass, "GetComponent", 1);
        gGetGameObject = (void *(*)(void *))os_il2cpp_method_pointer(componentClass, "get_gameObject", 0);
    }
    if (gRigidbodyClass) {
        gRbGetVelocity = (OSVec3 (*)(void *))os_il2cpp_method_pointer(gRigidbodyClass, "get_velocity", 0);
        gRbSetVelocity = (void (*)(void *, OSVec3))os_il2cpp_method_pointer(gRigidbodyClass, "set_velocity", 1);
    }
    void *gameObjectClass = os_il2cpp_class_any_namespace("GameObject");
    if (gameObjectClass) {
        gSetActive = (void (*)(void *, bool))os_il2cpp_method_pointer(gameObjectClass, "SetActive", 1);
    }
    gAnimatorClass = os_il2cpp_class_any_namespace("Animator");
    void *timeClass = os_il2cpp_class_any_namespace("Time");
    if (timeClass) {
        gSetTimeScale = (void (*)(float))os_il2cpp_method_pointer(timeClass, "set_timeScale", 1);
    }
}

#pragma mark - Bucle

- (BOOL)anyPlayerModActive:(OSSettings *)settings {
    if ([settings boolForKey:@"player.godMode" defaultValue:NO]) return YES;
    if ([settings boolForKey:@"player.infiniteAmmo" defaultValue:NO]) return YES;
    if ([settings boolForKey:@"player.noRecoil" defaultValue:NO]) return YES;
    if ([settings boolForKey:@"player.fastReload" defaultValue:NO]) return YES;
    if ([settings boolForKey:@"player.fly" defaultValue:NO]) return YES;
    if ([settings doubleForKey:@"player.speed" defaultValue:1.0] != 1.0) return YES;
    if ([settings doubleForKey:@"player.jump" defaultValue:1.0] != 1.0) return YES;
    return NO;
}

- (BOOL)anyVehicleModActive:(OSSettings *)settings {
    if ([settings boolForKey:@"vehicle.repair" defaultValue:NO]) return YES;
    if ([settings boolForKey:@"vehicle.unlockAll" defaultValue:NO]) return YES;
    if ([settings boolForKey:@"vehicle.instantEnter" defaultValue:NO]) return YES;
    if ([settings boolForKey:@"vehicle.accelerate" defaultValue:NO]) return YES;
    if ([settings boolForKey:@"vehicle.brake" defaultValue:NO]) return YES;
    return NO;
}

- (BOOL)anyWorldModActive:(OSSettings *)settings {
    if ([settings doubleForKey:@"world.timeScale" defaultValue:1.0] != 1.0) return YES;
    if ([settings boolForKey:@"world.freezeNPCs" defaultValue:NO]) return YES;
    if ([settings boolForKey:@"world.freeCamera" defaultValue:NO]) return YES;
    float timeOfDay = (float)[settings doubleForKey:@"world.timeOfDay" defaultValue:12.0];
    if (fabsf(timeOfDay - self.lastTimeOfDay) > 0.01f) return YES;
    NSInteger weather = [settings integerForKey:@"world.weather" defaultValue:0];
    if (weather != self.lastWeather) return YES;
    return NO;
}

- (void)tick {
    CFTimeInterval now = CACurrentMediaTime();
    float dt = (float)(now - self.lastTick);
    self.lastTick = now;
    if (dt < 0.0f || dt > 0.25f) dt = 1.0f / 60.0f;

    OSSettings *settings = [OSSettings shared];
    if (![self anyPlayerModActive:settings] && ![self anyVehicleModActive:settings] && ![self anyWorldModActive:settings]) {
        self.prevInstantEnter = NO;
        self.prevUnlockAll = NO;
        return;
    }

    OSWorld *world = [OSWorld shared];
    if (![world prepare]) return;

    if (now - self.lastRefresh > 0.4) {
        self.lastRefresh = now;
        [world refresh];
    }

    [self applyPlayerWithSettings:settings world:world dt:dt];
    [self applyVehicleWithSettings:settings world:world dt:dt];
    [self applyWorldWithSettings:settings world:world];
}

#pragma mark - Jugador

- (void)applyPlayerWithSettings:(OSSettings *)settings world:(OSWorld *)world dt:(float)dt {
    OSWorldEntity *local = world.localPlayer;
    if (!local || !local.object) {
        if (!self.loggedNoPlayer) {
            self.loggedNoPlayer = YES;
            NSLog(@"[OneState] Mods: aún no se encontró el jugador local (¿clase candidata?)");
        }
        return;
    }
    self.loggedNoPlayer = NO;

    void *klass = os_il2cpp_object_class(local.object);
    if (!klass) return;

    // Velocidad y salto: multiplicador sobre el valor original del juego.
    float speedMultiplier = (float)[settings doubleForKey:@"player.speed" defaultValue:1.0];
    OSScaleFloat(&gSpeedScaler, local.object, klass, OSSpeedFields, speedMultiplier);

    float jumpMultiplier = (float)[settings doubleForKey:@"player.jump" defaultValue:1.0];
    OSScaleFloat(&gJumpScaler, local.object, klass, OSJumpFields, jumpMultiplier);

    // Modo dios: mantiene la vida al máximo.
    if ([settings boolForKey:@"player.godMode" defaultValue:NO] && local.hasHealth && local.healthOffset >= 0) {
        float maxHealth = local.maxHealth > 0.01f ? local.maxHealth : 100.0f;
        OSWriteFloat(local.object, local.healthOffset, maxHealth);
    }

    // Volar: sube al jugador suavemente mientras está activo.
    if ([settings boolForKey:@"player.fly" defaultValue:NO]) {
        OSVec3 position = [world positionOf:local];
        position.y += 3.5f * dt;
        [world setPosition:position of:local.transform];
    }

    // Armas del jugador.
    BOOL infiniteAmmo = [settings boolForKey:@"player.infiniteAmmo" defaultValue:NO];
    BOOL noRecoil = [settings boolForKey:@"player.noRecoil" defaultValue:NO];
    BOOL fastReload = [settings boolForKey:@"player.fastReload" defaultValue:NO];
    if (infiniteAmmo || noRecoil || fastReload) {
        NSArray<NSValue *> *weapons = [world componentsForCandidates:OSWeaponCandidates()];
        for (NSValue *value in weapons) {
            void *weapon = value.pointerValue;
            if (!weapon) continue;
            void *weaponClass = os_il2cpp_object_class(weapon);
            if (!weaponClass) continue;

            if (infiniteAmmo) {
                long offset = -1;
                if (OSCachedField(&gAmmoCache, weaponClass, OSAmmoFields, "System.Int32", &offset)) {
                    if (OSReadInt(weapon, offset) < 999) OSWriteInt(weapon, offset, 999);
                } else if (OSCachedField(&gAmmoCache, weaponClass, OSAmmoFields, "System.Single", &offset)) {
                    if (OSReadFloat(weapon, offset) < 999.0f) OSWriteFloat(weapon, offset, 999.0f);
                }
            }
            if (noRecoil) {
                long offset = -1;
                if (OSCachedField(&gRecoilCache, weaponClass, OSRecoilFields, "System.Single", &offset)) {
                    OSWriteFloat(weapon, offset, 0.0f);
                }
            }
            if (fastReload) {
                OSScaleFloat(&gReloadScaler, weapon, weaponClass, OSReloadFields, 0.05f);
            }
        }
    }
}

#pragma mark - Vehículos

- (OSWorldEntity *)nearestVehicleInWorld:(OSWorld *)world toPoint:(OSVec3)point {
    OSWorldEntity *best = nil;
    float bestDistance = FLT_MAX;
    for (OSWorldEntity *entity in world.entities) {
        if (entity.isPlayer) continue;
        OSVec3 position = [world positionOf:entity];
        float dx = position.x - point.x;
        float dy = position.y - point.y;
        float dz = position.z - point.z;
        float distance = dx * dx + dy * dy + dz * dz;
        if (distance < bestDistance) {
            bestDistance = distance;
            best = entity;
        }
    }
    return best;
}

- (void)applyVehicleWithSettings:(OSSettings *)settings world:(OSWorld *)world dt:(float)dt {
    OSWorldEntity *anchor = world.localPlayer;
    OSVec3 reference = anchor ? [world positionOf:anchor] : [world cameraPosition];
    OSWorldEntity *vehicle = [self nearestVehicleInWorld:world toPoint:reference];
    if (!vehicle) return;

    // Reparar: vida del vehículo al máximo.
    if ([settings boolForKey:@"vehicle.repair" defaultValue:NO] && vehicle.hasHealth && vehicle.healthOffset >= 0) {
        float maxHealth = vehicle.maxHealth > 0.01f ? vehicle.maxHealth : 100.0f;
        OSWriteFloat(vehicle.object, vehicle.healthOffset, maxHealth);
    }

    // Desbloquear: quita los bloqueos de todos los vehículos de la escena.
    BOOL unlockAll = [settings boolForKey:@"vehicle.unlockAll" defaultValue:NO];
    if (unlockAll) {
        for (OSWorldEntity *entity in world.entities) {
            if (entity.isPlayer || !entity.object) continue;
            void *klass = os_il2cpp_object_class(entity.object);
            if (!klass) continue;
            long offset = -1;
            if (OSCachedField(&gLockedCache, klass, OSLockedFields, "System.Boolean", &offset)) {
                OSWriteBool(entity.object, offset, NO);
            }
        }
    }
    self.prevUnlockAll = unlockAll;

    // Entrar al instante: llama al método de entrar una vez al activarlo.
    BOOL instantEnter = [settings boolForKey:@"vehicle.instantEnter" defaultValue:NO];
    if (instantEnter && !self.prevInstantEnter) {
        if (!OSInvokeMethod(vehicle.object, OSEnterMethods)) {
            NSLog(@"[OneState] Mods: no se encontró método para entrar al vehículo");
        }
    }
    self.prevInstantEnter = instantEnter;

    // Acelerar y frenar.
    BOOL accelerate = [settings boolForKey:@"vehicle.accelerate" defaultValue:NO];
    BOOL brake = [settings boolForKey:@"vehicle.brake" defaultValue:NO];
    if (!accelerate && !brake) return;

    OSResolveRigidbody();
    OSVec3 forward = [world forwardOf:vehicle.transform];

    void *rigidbody = NULL;
    if (gGetComponent && gRigidbodyClass) {
        void *type = os_il2cpp_type_object(gRigidbodyClass);
        if (type) rigidbody = OSModsGetComponent(vehicle.object, type);
    }

    if (rigidbody && gRbGetVelocity && gRbSetVelocity) {
        OSVec3 velocity = (OSVec3){0, 0, 0};
        if (!OSModsGetVelocity(rigidbody, &velocity)) return;
        if (accelerate) {
            velocity.x = forward.x * 12.0f;
            velocity.z = forward.z * 12.0f;
            OSModsSetVelocity(rigidbody, velocity);
        } else if (brake) {
            velocity.x = 0.0f;
            velocity.z = 0.0f;
            OSModsSetVelocity(rigidbody, velocity);
        }
        return;
    }

    // Sin Rigidbody: se mueve el Transform directamente al acelerar.
    if (accelerate) {
        OSVec3 position = [world positionOf:vehicle];
        position.x += forward.x * 6.0f * dt;
        position.z += forward.z * 6.0f * dt;
        [world setPosition:position of:vehicle.transform];
    }
}

#pragma mark - Mundo y economía

- (instancetype)init {
    self = [super init];
    if (self) {
        _appliedTimeScale = 1.0f;
        _lastTimeOfDay = 12.0f;
        _lastWeather = 0;
    }
    return self;
}

- (void)applyWorldWithSettings:(OSSettings *)settings world:(OSWorld *)world {
    OSResolveRigidbody();

    // Escala de tiempo y cámara lenta (Time.timeScale).
    float timeScale = (float)[settings doubleForKey:@"world.timeScale" defaultValue:1.0];
    if (gSetTimeScale) {
        if (fabsf(timeScale - self.appliedTimeScale) > 0.001f || timeScale != 1.0f) {
            OSModsSetTimeScale(timeScale);
            self.appliedTimeScale = timeScale;
        }
    }

    // Hora del día: se aplica solo cuando se mueve el deslizador.
    float timeOfDay = (float)[settings doubleForKey:@"world.timeOfDay" defaultValue:12.0];
    if (fabsf(timeOfDay - self.lastTimeOfDay) > 0.01f) {
        self.lastTimeOfDay = timeOfDay;
        [self applyEnvironmentValue:timeOfDay fieldNames:OSTimeOfDayFields world:world label:"la hora del día"];
    }

    // Clima: se aplica solo cuando cambia el selector.
    NSInteger weather = [settings integerForKey:@"world.weather" defaultValue:0];
    if (weather != self.lastWeather) {
        self.lastWeather = weather;
        [self applyWeatherIndex:(int32_t)weather world:world];
    }

    // Congelar NPCs.
    if ([settings boolForKey:@"world.freezeNPCs" defaultValue:NO]) {
        [self freezeNPCsInWorld:world];
    }

    // Vista libre: se activa al encender el interruptor.
    BOOL freeCamera = [settings boolForKey:@"world.freeCamera" defaultValue:NO];
    if (freeCamera && !self.prevFreeCamera) {
        [self activateFreeCamera:world];
    }
    self.prevFreeCamera = freeCamera;
}

- (void)applyEnvironmentValue:(double)value
                   fieldNames:(const char *const *)fieldNames
                        world:(OSWorld *)world
                        label:(const char *)label {
    NSArray<NSValue *> *objects = [world componentsForCandidates:OSEnvironmentClasses];
    if (objects.count == 0) {
        NSLog(@"[OneState] Mundo: no se encontró componente para %s", label);
        return;
    }
    for (NSValue *entry in objects) {
        void *object = entry.pointerValue;
        void *klass = os_il2cpp_object_class(object);
        if (!klass) continue;
        long offset = OSFindTypedField(klass, fieldNames, "System.Single");
        if (offset >= 0) {
            OSWriteFloat(object, offset, (float)value);
            NSLog(@"[OneState] Mundo: %s aplicada (%.2f)", label, value);
            return;
        }
        offset = OSFindTypedField(klass, fieldNames, "System.Int32");
        if (offset >= 0) {
            OSWriteInt(object, offset, (int32_t)value);
            NSLog(@"[OneState] Mundo: %s aplicada (%d)", label, (int32_t)value);
            return;
        }
    }
    NSLog(@"[OneState] Mundo: ningún campo reconocible para %s", label);
}

- (void)applyWeatherIndex:(int32_t)index world:(OSWorld *)world {
    NSArray<NSValue *> *objects = [world componentsForCandidates:OSEnvironmentClasses];
    for (NSValue *value in objects) {
        void *object = value.pointerValue;
        void *klass = os_il2cpp_object_class(object);
        if (!klass) continue;
        long offset = OSFindTypedField(klass, OSWeatherFields, "System.Int32");
        if (offset >= 0) {
            OSWriteInt(object, offset, index);
            NSLog(@"[OneState] Mundo: clima aplicado (%d)", index);
            return;
        }
        for (int i = 0; OSWeatherMethods[i]; i++) {
            void *method = os_il2cpp_method_pointer(klass, OSWeatherMethods[i], 1);
            if (method) {
                OSModsCallMethodInt(object, method, index);
                NSLog(@"[OneState] Mundo: clima aplicado con %s(%d)", OSWeatherMethods[i], index);
                return;
            }
        }
    }
    NSLog(@"[OneState] Mundo: no se encontró cómo cambiar el clima");
}

- (void)freezeNPCsInWorld:(OSWorld *)world {
    if (!gGetComponent || !gAnimatorClass) return;
    if (!gAnimatorTypeObject) {
        gAnimatorTypeObject = os_il2cpp_type_object(gAnimatorClass);
    }
    if (!gAnimatorTypeObject) return;
    for (OSWorldEntity *entity in world.entities) {
        if (!entity.isPlayer || !entity.hasNPCFlag || !entity.isNPC || !entity.object) continue;
        void *animator = OSModsGetComponent(entity.object, gAnimatorTypeObject);
        if (!animator) continue;
        void *klass = os_il2cpp_object_class(animator);
        if (!klass) continue;
        long offset = OSFindTypedField(klass, OSAnimatorSpeedFields, "System.Single");
        if (offset >= 0) OSWriteFloat(animator, offset, 0.0f);
    }
}

- (void)activateFreeCamera:(OSWorld *)world {
    NSArray<NSValue *> *objects = [world componentsForCandidates:OSFreeCameraClasses];
    if (objects.count == 0) {
        NSLog(@"[OneState] Mundo: no se encontró componente de vista libre");
        return;
    }
    void *component = objects.firstObject.pointerValue;
    if (gGetGameObject && gSetActive) {
        void *gameObject = OSModsGetGameObject(component);
        if (gameObject) {
            OSModsSetActive(gameObject, true);
            NSLog(@"[OneState] Mundo: vista libre activada");
            return;
        }
    }
    void *klass = os_il2cpp_object_class(component);
    if (klass) {
        long offset = OSFindTypedField(klass, OSEnabledFields, "System.Boolean");
        if (offset >= 0) {
            OSWriteBool(component, offset, YES);
            NSLog(@"[OneState] Mundo: vista libre activada por campo enabled");
            return;
        }
    }
}

- (BOOL)teleportToX:(float)x y:(float)y z:(float)z {
    OSWorld *world = [OSWorld shared];
    if (![world prepare]) return NO;
    [world refresh];
    OSWorldEntity *local = world.localPlayer;
    if (!local) return NO;
    [world setPosition:(OSVec3){x, y, z} of:local.transform];
    NSLog(@"[OneState] Mundo: teletransporte a (%.1f, %.1f, %.1f)", x, y, z);
    return YES;
}

- (BOOL)writePlayerNumber:(double)value names:(const char *const *)names {
    OSWorld *world = [OSWorld shared];
    if (![world prepare]) return NO;
    [world refresh];
    OSWorldEntity *local = world.localPlayer;
    if (!local || !local.object) return NO;
    void *klass = os_il2cpp_object_class(local.object);
    if (!klass) return NO;

    long offset = OSFindTypedField(klass, names, "System.Int32");
    if (offset >= 0) {
        OSWriteInt(local.object, offset, (int32_t)value);
        return YES;
    }
    offset = OSFindTypedField(klass, names, "System.Single");
    if (offset >= 0) {
        OSWriteFloat(local.object, offset, (float)value);
        return YES;
    }
    return NO;
}

- (BOOL)setMoney:(double)value {
    return [self writePlayerNumber:value names:OSMoneyPlayerFields];
}

- (BOOL)setLevel:(double)value {
    return [self writePlayerNumber:value names:OSLevelPlayerFields];
}

- (BOOL)setXP:(double)value {
    return [self writePlayerNumber:value names:OSXPPlayerFields];
}

- (BOOL)unlockAllItems {
    OSWorld *world = [OSWorld shared];
    if (![world prepare]) return NO;
    [world refresh];

    OSWorldEntity *local = world.localPlayer;
    if (local && local.object && OSInvokeMethod(local.object, OSUnlockMethods)) return YES;

    NSArray<NSValue *> *managers = [world componentsForCandidates:OSItemManagerClasses];
    for (NSValue *value in managers) {
        if (OSInvokeMethod(value.pointerValue, OSUnlockMethods)) return YES;
    }
    return NO;
}

#pragma mark - Diagnóstico

- (NSString *)diagnostics {
    NSMutableString *text = [NSMutableString string];
    [text appendFormat:@"Jugador local: %s\n", self.loggedNoPlayer ? "no encontrado" : "encontrado (o aún sin comprobar)"];
    [text appendFormat:@"Campo velocidad: %s (offset %ld)\n",
     gSpeedScaler.found ? "sí" : "no", gSpeedScaler.offset];
    [text appendFormat:@"Campo salto: %s (offset %ld)\n",
     gJumpScaler.found ? "sí" : "no", gJumpScaler.offset];
    [text appendFormat:@"Campo munición: %s (offset %ld)\n",
     gAmmoCache.searched && gAmmoCache.offset >= 0 ? "sí" : "no", gAmmoCache.offset];
    [text appendFormat:@"Campo retroceso: %s (offset %ld)\n",
     gRecoilCache.searched && gRecoilCache.offset >= 0 ? "sí" : "no", gRecoilCache.offset];
    [text appendFormat:@"Campo recarga: %s (offset %ld)\n",
     gReloadScaler.found ? "sí" : "no", gReloadScaler.offset];
    [text appendFormat:@"Campo bloqueo de vehículo: %s (offset %ld)\n",
     gLockedCache.searched && gLockedCache.offset >= 0 ? "sí" : "no", gLockedCache.offset];
    [text appendFormat:@"Rigidbody: clase=%d getVelocity=%d setVelocity=%d\n",
     gRigidbodyClass != NULL, gRbGetVelocity != NULL, gRbSetVelocity != NULL];
    return text;
}

#pragma mark - Marcador

- (BOOL)teleportToMarker {
    OSWorld *world = [OSWorld shared];
    if (![world prepare]) return NO;
    [world refresh];

    OSWorldEntity *local = world.localPlayer;
    if (!local) return NO;

    NSArray<NSValue *> *markers = [world componentsForCandidates:OSMarkerCandidates];
    if (markers.count == 0) return NO;

    void *markerObject = markers.firstObject.pointerValue;
    void *markerTransform = [world transformOfObject:markerObject];
    if (!markerTransform) return NO;

    OSVec3 point = [world positionOfTransform:markerTransform];
    point.y += 1.0f;
    [world setPosition:point of:local.transform];

    // Si hay apariciones en cola, se reintentan en el siguiente ciclo.
    if ([OSVehicleSpawner shared].pendingRequests.count > 0) {
        NSLog(@"[OneState] Mods: %lu vehículos esperando aparición",
              (unsigned long)[OSVehicleSpawner shared].pendingRequests.count);
    }
    return YES;
}

@end
