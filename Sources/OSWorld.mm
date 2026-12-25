#import "OSWorld.h"

#import <float.h>
#import <math.h>
#import <string.h>

#import "Generated/GameNames.h"
#import "OSIL2CPP.h"

OSVec3 (*osw_transform_position)(void *transform) = NULL;
OSVec3 (*osw_world_to_screen)(void *camera, OSVec3 position) = NULL;

static void *(*gGetMainCamera)(void) = NULL;
static void *(*gGetTransform)(void *) = NULL;
static void *(*gGetObjectName)(void *) = NULL;
static void *(*gFindObjectsOfType)(void *) = NULL;
static int32_t (*gScreenWidth)(void) = NULL;
static int32_t (*gScreenHeight)(void) = NULL;
static OSVec3 (*gGetEulerAngles)(void *) = NULL;
static void (*gSetEulerAngles)(void *, OSVec3) = NULL;
static void *(*gFindChild)(void *, void *) = NULL;
static int32_t (*gChildCount)(void *) = NULL;
static void *(*gGetChild)(void *, int32_t) = NULL;
static bool (*gLinecast)(OSVec3, OSVec3) = NULL;
static void (*gSetPosition)(void *, OSVec3) = NULL;
static OSVec3 (*gGetForward)(void *) = NULL;
static void *gPhysicsClass = NULL;
static void *gTransformClass = NULL;

static BOOL gApiResolved = NO;

typedef struct {
    void *klass;
    long nameOffset;
    long healthOffset;
    long maxHealthOffset;
    long teamOffset;
    long localOffset;
    long npcOffset;
    BOOL isPlayer;
} OSTargetClass;

static const int OSMaxTargetClasses = 24;
static OSTargetClass gTargetClasses[24];
static int gTargetClassCount = 0;
static BOOL gClassesCollected = NO;

static const char *const OSHealthFields[] = {"health", "Health", "hp", "HP", "_health", "currentHealth", "CurrentHealth", NULL};
static const char *const OSMaxHealthFields[] = {"maxHealth", "MaxHealth", "_maxHealth", "maxHp", "MaxHp", NULL};
static const char *const OSTeamFields[] = {"team", "Team", "teamId", "TeamId", "faction", "Faction", "factionId", "FactionId", "side", NULL};
static const char *const OSLocalFields[] = {"isLocal", "IsLocal", "isLocalPlayer", "IsLocalPlayer", "isMine", "IsMine", "isOwner", "localPlayer", NULL};
static const char *const OSNPCFields[] = {"isNPC", "IsNPC", "isNpc", "isBot", "IsBot", "isAI", "IsAi", "bot", NULL};
static const char *const OSNameFields[] = {"nickname", "Nickname", "nickName", "playerName", "PlayerName", "name", "Name", "username", "UserName", NULL};

static const char *const OSHeadBones[] = {"Head", "head", "mixamorig:Head", "HeadBone", "Bip01 Head", NULL};
static const char *const OSNeckBones[] = {"Neck", "neck", "mixamorig:Neck", "NeckBone", "Bip01 Neck", NULL};
static const char *const OSChestBones[] = {"Chest", "chest", "Spine2", "Spine1", "UpperChest", "Torso", "mixamorig:Spine2", NULL};
static const char *const OSPelvisBones[] = {"Hips", "hips", "Pelvis", "mixamorig:Hips", "Bip01 Pelvis", NULL};

// Clases extra que el dump mostró como componentes de escena del juego.
static const char *const OSExtraPlayerClasses[] = {"CharacterBody", "PedView", "Ped", "PlayerView", NULL};
static const char *const OSExtraVehicleClasses[] = {"VehicleView", "VehicleBody", "VehicleGraphics", NULL};

@implementation OSWorldEntity
@end

@interface OSWorld ()
@property (nonatomic, copy, readwrite) NSArray<OSWorldEntity *> *entities;
@property (nonatomic, assign, readwrite) BOOL hasLocalTeam;
@property (nonatomic, assign, readwrite) int32_t localTeam;
@property (nonatomic, strong, readwrite, nullable) OSWorldEntity *localPlayer;
@end

@implementation OSWorld

+ (instancetype)shared {
    static OSWorld *instance;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        instance = [[OSWorld alloc] init];
    });
    return instance;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _entities = @[];
    }
    return self;
}

#pragma mark - Resolución

static void *OSClass(const char *name) {
    return os_il2cpp_class_any_namespace(name);
}

- (BOOL)prepare {
    if (gApiResolved) return YES;
    if (!os_il2cpp_available()) return NO;

    void *cameraClass = OSClass("Camera");
    void *transformClass = OSClass("Transform");
    gTransformClass = transformClass;
    void *componentClass = OSClass("Component");
    void *objectClass = OSClass("Object");
    void *screenClass = OSClass("Screen");
    gPhysicsClass = OSClass("Physics");

    if (cameraClass) {
        gGetMainCamera = (void *(*)(void))os_il2cpp_method_pointer(cameraClass, "get_main", 0);
        osw_world_to_screen = (OSVec3 (*)(void *, OSVec3))os_il2cpp_method_pointer(cameraClass, "WorldToScreenPoint", 1);
    }
    if (transformClass) {
        osw_transform_position = (OSVec3 (*)(void *))os_il2cpp_method_pointer(transformClass, "get_position", 0);
        gGetEulerAngles = (OSVec3 (*)(void *))os_il2cpp_method_pointer(transformClass, "get_eulerAngles", 0);
        gSetPosition = (void (*)(void *, OSVec3))os_il2cpp_method_pointer(transformClass, "set_position", 1);
        gGetForward = (OSVec3 (*)(void *))os_il2cpp_method_pointer(transformClass, "get_forward", 0);
        gSetEulerAngles = (void (*)(void *, OSVec3))os_il2cpp_method_pointer(transformClass, "set_eulerAngles", 1);
        gChildCount = (int32_t (*)(void *))os_il2cpp_method_pointer(transformClass, "get_childCount", 0);
        gGetChild = (void *(*)(void *, int32_t))os_il2cpp_method_pointer(transformClass, "GetChild", 1);
        gFindChild = (void *(*)(void *, void *))os_il2cpp_method_pointer(transformClass, "Find", 1);
    }
    if (componentClass) {
        gGetTransform = (void *(*)(void *))os_il2cpp_method_pointer(componentClass, "get_transform", 0);
    }
    if (objectClass) {
        gGetObjectName = (void *(*)(void *))os_il2cpp_method_pointer(objectClass, "get_name", 0);
        gFindObjectsOfType = (void *(*)(void *))os_il2cpp_method_pointer(objectClass, "FindObjectsOfType", 1);
        if (!gFindObjectsOfType) {
            gFindObjectsOfType = (void *(*)(void *))os_il2cpp_method_pointer(objectClass, "FindObjectsOfTypeAll", 1);
        }
    }
    if (screenClass) {
        gScreenWidth = (int32_t (*)(void))os_il2cpp_method_pointer(screenClass, "get_width", 0);
        gScreenHeight = (int32_t (*)(void))os_il2cpp_method_pointer(screenClass, "get_height", 0);
    }
    if (!gScreenWidth) {
        gScreenWidth = (int32_t (*)(void))os_il2cpp_resolve_icall("UnityEngine.Screen::get_width");
        gScreenHeight = (int32_t (*)(void))os_il2cpp_resolve_icall("UnityEngine.Screen::get_height");
    }
    if (!gGetMainCamera) {
        gGetMainCamera = (void *(*)(void))os_il2cpp_resolve_icall("UnityEngine.Camera::get_main");
    }
    if (gPhysicsClass) {
        gLinecast = (bool (*)(OSVec3, OSVec3))os_il2cpp_method_pointer(gPhysicsClass, "Linecast", 2);
    }

    gApiResolved = gGetMainCamera && osw_world_to_screen && osw_transform_position && gGetTransform && gFindObjectsOfType;
    if (!gApiResolved) {
        NSLog(@"[OneState] Mundo: faltan funciones de Unity (cam=%d w2s=%d pos=%d tr=%d find=%d)",
              gGetMainCamera != NULL, osw_world_to_screen != NULL, osw_transform_position != NULL,
              gGetTransform != NULL, gFindObjectsOfType != NULL);
    }
    return gApiResolved;
}

static BOOL OSIsUnityComponent(void *klass) {
    void *parent = klass;
    for (int i = 0; i < 12 && parent; i++) {
        const char *name = os_il2cpp_class_name(parent);
        if (name && (strcmp(name, "Component") == 0 || strcmp(name, "MonoBehaviour") == 0)) return YES;
        parent = os_il2cpp_class_parent(parent);
    }
    return NO;
}

static long OSFindField(void *klass, const char *const *names) {
    for (int i = 0; names[i]; i++) {
        long offset = os_il2cpp_field_offset(klass, names[i]);
        if (offset >= 0) return offset;
    }
    return -1;
}

static void OSAddTargetClass(void *klass, BOOL isPlayer) {
    if (!klass || gTargetClassCount >= OSMaxTargetClasses) return;
    for (int i = 0; i < gTargetClassCount; i++) {
        if (gTargetClasses[i].klass == klass) return;
    }
    OSTargetClass info;
    memset(&info, 0, sizeof(info));
    info.klass = klass;
    info.isPlayer = isPlayer;
    info.nameOffset = OSFindField(klass, OSNameFields);
    info.healthOffset = OSFindField(klass, OSHealthFields);
    info.maxHealthOffset = OSFindField(klass, OSMaxHealthFields);
    info.teamOffset = OSFindField(klass, OSTeamFields);
    info.localOffset = OSFindField(klass, OSLocalFields);
    info.npcOffset = OSFindField(klass, OSNPCFields);
    gTargetClasses[gTargetClassCount++] = info;
}

static void OSCollectTargetClasses(const char *const *generated, const char *const *extras, BOOL isPlayer) {
    // Solo los primeros nombres de cada lista: buscar cada nombre recorre todas
    // las clases del juego y se hace en el hilo principal.
    for (int i = 0; generated[i] && i < 8; i++) {
        void *klass = OSClass(generated[i]);
        if (klass && OSIsUnityComponent(klass)) {
            OSAddTargetClass(klass, isPlayer);
        }
    }
    for (int i = 0; extras[i]; i++) {
        void *klass = OSClass(extras[i]);
        if (klass && OSIsUnityComponent(klass)) {
            OSAddTargetClass(klass, isPlayer);
        }
    }
}

static NSString *OSReadManagedString(void *stringObject) {
    if (!stringObject) return nil;
    // Il2CppString: cabecera de 16 bytes, longitud int32 en 16, caracteres en 20.
    int32_t length = *(int32_t *)((char *)stringObject + 16);
    if (length <= 0 || length > 48) return nil;
    const uint16_t *chars = (const uint16_t *)((char *)stringObject + 20);
    unichar buffer[48];
    for (int32_t i = 0; i < length; i++) buffer[i] = (unichar)chars[i];
    return [NSString stringWithCharacters:buffer length:(NSUInteger)length];
}

static BOOL OSReadFloat(void *object, long offset, float *out) {
    if (!object || offset < 0) return NO;
    float value = *(float *)((char *)object + offset);
    if (isnan(value) || isinf(value) || value < -100000.0f || value > 1000000.0f) return NO;
    *out = value;
    return YES;
}

static BOOL OSReadInt(void *object, long offset, int32_t *out) {
    if (!object || offset < 0) return NO;
    *out = *(int32_t *)((char *)object + offset);
    return YES;
}

static BOOL OSReadBool(void *object, long offset, BOOL *out) {
    if (!object || offset < 0) return NO;
    if (out) *out = *(uint8_t *)((char *)object + offset) != 0;
    return YES;
}

// Llamadas a métodos administrados (il2cpp) envueltas en try/catch: si Unity
// lanza una excepción (objeto destruido, etc.) no debe tumbar la app.
static OSVec3 OSSafeTransformPosition(void *transform) {
    if (!transform || !osw_transform_position) return (OSVec3){0, 0, 0};
    try {
        return osw_transform_position(transform);
    } catch (...) {
        return (OSVec3){0, 0, 0};
    }
}

static bool OSIsTransformAlive(void *transform) {
    if (!transform || !osw_transform_position) return false;
    try {
        osw_transform_position(transform);
        return true;
    } catch (...) {
        return false;
    }
}

static OSVec3 OSSafeWorldToScreen(void *camera, OSVec3 position) {
    if (!camera || !osw_world_to_screen) return (OSVec3){0, 0, -1};
    try {
        return osw_world_to_screen(camera, position);
    } catch (...) {
        return (OSVec3){0, 0, -1};
    }
}

static void *OSSafeGetTransform(void *object) {
    if (!object || !gGetTransform) return NULL;
    try {
        return gGetTransform(object);
    } catch (...) {
        return NULL;
    }
}

static NSString *OSSafeObjectName(void *object) {
    if (!object || !gGetObjectName) return nil;
    try {
        return OSReadManagedString(gGetObjectName(object));
    } catch (...) {
        return nil;
    }
}

static void *OSSafeGetMainCamera(void) {
    if (!gGetMainCamera) return NULL;
    try {
        return gGetMainCamera();
    } catch (...) {
        return NULL;
    }
}

static void *OSSafeFindObjectsOfType(void *type) {
    if (!gFindObjectsOfType || !type) return NULL;
    try {
        return gFindObjectsOfType(type);
    } catch (...) {
        return NULL;
    }
}

static OSVec3 OSSafeEulerAngles(void *transform) {
    if (!transform || !gGetEulerAngles) return (OSVec3){0, 0, 0};
    try {
        return gGetEulerAngles(transform);
    } catch (...) {
        return (OSVec3){0, 0, 0};
    }
}

static void OSSafeSetEulerAngles(void *transform, OSVec3 euler) {
    if (!transform || !gSetEulerAngles) return;
    try {
        gSetEulerAngles(transform, euler);
    } catch (...) {
    }
}

static void OSSafeSetPosition(void *transform, OSVec3 position) {
    if (!transform || !gSetPosition) return;
    try {
        gSetPosition(transform, position);
    } catch (...) {
    }
}

static OSVec3 OSSafeForward(void *transform) {
    if (!transform || !gGetForward) return (OSVec3){0, 0, 1};
    try {
        return gGetForward(transform);
    } catch (...) {
        return (OSVec3){0, 0, 1};
    }
}

static bool OSSafeLinecast(OSVec3 from, OSVec3 to) {
    if (!gLinecast) return false;
    try {
        return gLinecast(from, to);
    } catch (...) {
        return false;
    }
}

static int32_t OSSafeChildCount(void *transform) {
    if (!transform || !gChildCount) return 0;
    try {
        return gChildCount(transform);
    } catch (...) {
        return 0;
    }
}

static void *OSSafeGetChild(void *transform, int32_t index) {
    if (!transform || !gGetChild) return NULL;
    try {
        return gGetChild(transform, index);
    } catch (...) {
        return NULL;
    }
}

static void *OSSafeFindChild(void *transform, void *managedName) {
    if (!transform || !gFindChild || !managedName) return NULL;
    try {
        return gFindChild(transform, managedName);
    } catch (...) {
        return NULL;
    }
}

static void *OSFindBoneRecursive(void *transform, const char *name, int depth) {
    if (!transform || !name || depth < 0 || !gChildCount || !gGetChild) return NULL;

    void *found = NULL;
    if (gFindChild) {
        void *managedName = os_il2cpp_string_new(name);
        if (managedName) {
            found = OSSafeFindChild(transform, managedName);
            if (found) return found;
        }
    }

    int32_t count = OSSafeChildCount(transform);
    if (count > 64) count = 64;
    for (int32_t i = 0; i < count; i++) {
        void *child = OSSafeGetChild(transform, i);
        if (!child) continue;
        found = OSFindBoneRecursive(child, name, depth - 1);
        if (found) return found;
    }
    return NULL;
}

static void *OSFindBone(void *root, const char *const *names) {
    for (int i = 0; names[i]; i++) {
        void *bone = OSFindBoneRecursive(root, names[i], 5);
        if (bone) return bone;
    }
    return NULL;
}

#pragma mark - Entidades

- (void)refresh {
    if (![self prepare]) return;
    if (!gClassesCollected) {
        gClassesCollected = YES;
        OSCollectTargetClasses(OSPlayerClassNames, OSExtraPlayerClasses, YES);
        OSCollectTargetClasses(OSVehicleClassNames, OSExtraVehicleClasses, NO);
        NSLog(@"[OneState] Mundo: %d clases de escena encontradas", gTargetClassCount);
    }

    NSMutableArray<OSWorldEntity *> *found = [NSMutableArray array];
    BOOL hasLocalTeam = NO;
    int32_t localTeam = 0;
    OSWorldEntity *localPlayer = nil;

    for (int i = 0; i < gTargetClassCount; i++) {
        OSTargetClass *info = &gTargetClasses[i];
        void *type = os_il2cpp_type_object(info->klass);
        if (!type || !gFindObjectsOfType) continue;

        void *array = OSSafeFindObjectsOfType(type);
        int count = os_il2cpp_array_length(array);
        if (count <= 0) continue;
        if (count > 256) count = 256;

        for (int j = 0; j < count; j++) {
            void *object = os_il2cpp_array_get(array, j);
            if (!object) continue;
            void *transform = OSSafeGetTransform(object);
            if (!transform) continue;
            if (!OSIsTransformAlive(transform)) continue;

            OSWorldEntity *entity = [OSWorldEntity new];
            entity.object = object;
            entity.transform = transform;
            entity.isPlayer = info->isPlayer;

            BOOL flag = NO;
            if (info->localOffset >= 0 && OSReadBool(object, info->localOffset, &flag)) {
                entity.isLocal = flag;
            }
            if (info->teamOffset >= 0) {
                int32_t team = 0;
                if (OSReadInt(object, info->teamOffset, &team)) {
                    entity.hasTeam = YES;
                    entity.team = team;
                }
            }
            if (info->healthOffset >= 0) {
                float health = 0.0f;
                if (OSReadFloat(object, info->healthOffset, &health)) {
                    entity.hasHealth = YES;
                    entity.health = health;
                    entity.healthOffset = info->healthOffset;
                }
            }
            if (info->maxHealthOffset >= 0) {
                float maxHealth = 0.0f;
                if (OSReadFloat(object, info->maxHealthOffset, &maxHealth) && maxHealth > 0.01f) {
                    entity.maxHealth = maxHealth;
                }
            }
            if (entity.hasHealth && entity.maxHealth <= 0.01f) {
                entity.maxHealth = entity.health > 100.0f ? entity.health : 100.0f;
            }
            if (info->npcOffset >= 0 && OSReadBool(object, info->npcOffset, &flag)) {
                entity.hasNPCFlag = YES;
                entity.isNPC = flag;
            }
            if (info->nameOffset >= 0) {
                NSString *name = OSReadManagedString(*(void **)((char *)object + info->nameOffset));
                if (name.length > 0) {
                    entity.hasName = YES;
                    entity.name = name;
                }
            }
            if (!entity.hasName && gGetObjectName) {
                NSString *name = OSSafeObjectName(object);
                if (name.length > 0) {
                    entity.hasName = YES;
                    entity.name = name;
                }
            }

            [found addObject:entity];

            if (entity.isPlayer && entity.isLocal) {
                localPlayer = entity;
                if (entity.hasTeam) {
                    hasLocalTeam = YES;
                    localTeam = entity.team;
                }
            }
        }
    }

    self.entities = found;
    self.hasLocalTeam = hasLocalTeam;
    self.localTeam = localTeam;
    self.localPlayer = localPlayer;

    // Si no hay componentes de juego enumerables (el juego es ECS y sus datos
    // viven en datagramas), se usan los objetos de la escena por su nombre.
    if (found.count == 0) {
        NSMutableArray<OSWorldEntity *> *byName = [NSMutableArray array];
        [byName addObjectsFromArray:[self entitiesFromTransformsWithKeywords:@[@"ped", @"player"]
                                                                    isPlayer:YES limit:64]];
        [byName addObjectsFromArray:[self entitiesFromTransformsWithKeywords:@[@"vehicle", @"car", @"moto", @"bike", @"truck"]
                                                                    isPlayer:NO limit:64]];
        if (byName.count > 0) {
            self.entities = byName;
            static BOOL logged = NO;
            if (!logged) {
                logged = YES;
                NSLog(@"[OneState] Mundo: %lu entidades por nombre de objeto (sin clases de juego)",
                      (unsigned long)byName.count);
            }
        }
    }

    // Si ninguna entidad de jugador se marca como local, se toma la más
    // cercana a la cámara como jugador local.
    if (!self.localPlayer && self.entities.count > 0) {
        OSVec3 cameraPosition = [self cameraPosition];
        OSWorldEntity *nearest = nil;
        float bestDistance = FLT_MAX;
        for (OSWorldEntity *entity in self.entities) {
            if (!entity.isPlayer) continue;
            OSVec3 position = [self positionOf:entity];
            float dx = position.x - cameraPosition.x;
            float dy = position.y - cameraPosition.y;
            float dz = position.z - cameraPosition.z;
            float distance = dx * dx + dy * dy + dz * dz;
            if (distance < bestDistance) {
                bestDistance = distance;
                nearest = entity;
            }
        }
        if (nearest) {
            nearest.isLocal = YES;
            self.localPlayer = nearest;
            if (nearest.hasTeam) {
                self.hasLocalTeam = YES;
                self.localTeam = nearest.team;
            }
        }
    }
}

- (NSArray<OSWorldEntity *> *)entitiesFromTransformsWithKeywords:(NSArray<NSString *> *)keywords
                                                        isPlayer:(BOOL)isPlayer
                                                           limit:(NSInteger)limit {
    NSArray<NSValue *> *transforms = [self transformsWithNamesContaining:keywords limit:limit];
    NSMutableArray<OSWorldEntity *> *result = [NSMutableArray arrayWithCapacity:transforms.count];
    for (NSValue *value in transforms) {
        void *transform = value.pointerValue;
        if (!transform) continue;
        OSWorldEntity *entity = [OSWorldEntity new];
        entity.object = transform;
        entity.transform = transform;
        entity.isPlayer = isPlayer;
        NSString *name = OSSafeObjectName(transform);
        if (name.length > 0) {
            entity.hasName = YES;
            entity.name = name;
        }
        [result addObject:entity];
    }
    return result;
}

#pragma mark - Cámara y proyección

- (void *)camera {
    if (![self prepare] || !gGetMainCamera) return NULL;
    return OSSafeGetMainCamera();
}

- (void *)cameraTransform {
    void *camera = [self camera];
    if (!camera || !gGetTransform) return NULL;
    return OSSafeGetTransform(camera);
}

- (OSVec3)cameraPosition {
    void *camera = [self camera];
    if (!camera || !gGetTransform) return (OSVec3){0, 0, 0};
    void *transform = OSSafeGetTransform(camera);
    if (!transform || !osw_transform_position) return (OSVec3){0, 0, 0};
    return OSSafeTransformPosition(transform);
}

- (OSVec3)worldToScreen:(OSVec3)position {
    void *camera = [self camera];
    if (!camera || !osw_world_to_screen) return (OSVec3){0, 0, -1};
    return OSSafeWorldToScreen(camera, position);
}

- (CGSize)unityScreenSize {
    float width = gScreenWidth ? (float)gScreenWidth() : 0.0f;
    float height = gScreenHeight ? (float)gScreenHeight() : 0.0f;
    if (width < 1.0f || height < 1.0f) {
        CGSize bounds = [UIScreen mainScreen].bounds.size;
        return CGSizeMake(bounds.width, bounds.height);
    }
    return CGSizeMake(width, height);
}

- (OSVec3)positionOf:(OSWorldEntity *)entity {
    if (!entity || !entity.transform || !osw_transform_position) return (OSVec3){0, 0, 0};
    return OSSafeTransformPosition(entity.transform);
}

- (void *)transformOfObject:(void *)object {
    if (!object || !gGetTransform) return NULL;
    return OSSafeGetTransform(object);
}

- (OSVec3)positionOfTransform:(void *)transform {
    if (!transform || !osw_transform_position) return (OSVec3){0, 0, 0};
    return OSSafeTransformPosition(transform);
}

- (void)setPosition:(OSVec3)position of:(void *)transform {
    if (!transform || !gSetPosition) return;
    OSSafeSetPosition(transform, position);
}

- (OSVec3)forwardOf:(void *)transform {
    if (!transform || !gGetForward) return (OSVec3){0, 0, 1};
    return OSSafeForward(transform);
}

- (NSArray<NSValue *> *)componentsForCandidates:(const char *const *)candidates {
    if (![self prepare] || !candidates || !gFindObjectsOfType) return @[];

    static const char *const *sKeys[16];
    static void *sClasses[16];
    static int sCount = 0;

    void *klass = NULL;
    for (int i = 0; i < sCount; i++) {
        if (sKeys[i] == candidates) {
            klass = sClasses[i];
            break;
        }
    }
    if (!klass) {
        for (int i = 0; candidates[i] && i < 12; i++) {
            void *candidate = OSClass(candidates[i]);
            if (candidate && OSIsUnityComponent(candidate)) {
                klass = candidate;
                break;
            }
        }
        if (sCount < 16) {
            sKeys[sCount] = candidates;
            sClasses[sCount] = klass;
            sCount++;
        }
    }
    if (!klass) return @[];

    void *type = os_il2cpp_type_object(klass);
    if (!type) return @[];
    void *array = OSSafeFindObjectsOfType(type);
    int count = os_il2cpp_array_length(array);
    if (count <= 0) return @[];
    if (count > 64) count = 64;

    NSMutableArray<NSValue *> *result = [NSMutableArray arrayWithCapacity:(NSUInteger)count];
    for (int i = 0; i < count; i++) {
        void *object = os_il2cpp_array_get(array, i);
        if (object) [result addObject:[NSValue valueWithPointer:object]];
    }
    return result;
}

#pragma mark - Huesos

- (OSVec3)aimPointOf:(OSWorldEntity *)entity bone:(OSBone)bone {
    if (!entity) return (OSVec3){0, 0, 0};
    OSVec3 position = [self positionOf:entity];

    if (!entity.bonesSearched) {
        entity.bonesSearched = YES;
        entity.headBone = OSFindBone(entity.transform, OSHeadBones);
        entity.neckBone = OSFindBone(entity.transform, OSNeckBones);
        entity.chestBone = OSFindBone(entity.transform, OSChestBones);
        entity.pelvisBone = OSFindBone(entity.transform, OSPelvisBones);
    }

    void *boneTransform = NULL;
    float fallbackHeight = 1.7f;
    switch (bone) {
        case OSBoneHead:
            boneTransform = entity.headBone;
            fallbackHeight = entity.isPlayer ? 1.75f : 1.10f;
            break;
        case OSBoneNeck:
            boneTransform = entity.neckBone;
            fallbackHeight = entity.isPlayer ? 1.55f : 1.00f;
            break;
        case OSBoneChest:
            boneTransform = entity.chestBone;
            fallbackHeight = entity.isPlayer ? 1.25f : 0.85f;
            break;
        case OSBonePelvis:
        default:
            boneTransform = entity.pelvisBone;
            fallbackHeight = entity.isPlayer ? 0.95f : 0.60f;
            break;
    }

    if (boneTransform && osw_transform_position) {
        return OSSafeTransformPosition(boneTransform);
    }
    position.y += fallbackHeight;
    return position;
}

#pragma mark - Rotación, visión y campos

- (OSVec3)eulerAnglesOf:(void *)transform {
    if (!transform || !gGetEulerAngles) return (OSVec3){0, 0, 0};
    return OSSafeEulerAngles(transform);
}

- (void)setEulerAngles:(OSVec3)euler of:(void *)transform {
    if (!transform || !gSetEulerAngles) return;
    OSSafeSetEulerAngles(transform, euler);
}

- (BOOL)hasLineOfSightFrom:(OSVec3)from to:(OSVec3)to {
    if (!gLinecast) return YES;
    bool blocked = OSSafeLinecast(from, to);
    return !blocked;
}

- (BOOL)readBool:(BOOL *)outValue fromObject:(void *)object names:(const char *const *)names {
    if (!object || !names) return NO;
    void *klass = os_il2cpp_object_class(object);
    if (!klass) return NO;
    for (int i = 0; names[i]; i++) {
        long offset = os_il2cpp_field_offset(klass, names[i]);
        if (offset >= 0) {
            BOOL value = NO;
            if (OSReadBool(object, offset, &value)) {
                if (outValue) *outValue = value;
                return YES;
            }
        }
    }
    return NO;
}

- (NSArray<NSValue *> *)transformsWithNamesContaining:(NSArray<NSString *> *)keywords limit:(NSInteger)limit {
    if (![self prepare] || keywords.count == 0 || !gFindObjectsOfType || !gTransformClass || !gGetObjectName) {
        return @[];
    }
    void *type = os_il2cpp_type_object(gTransformClass);
    if (!type) return @[];
    void *array = OSSafeFindObjectsOfType(type);
    int count = os_il2cpp_array_length(array);
    if (count <= 0) return @[];
    if (count > 8000) count = 8000;

    NSMutableArray<NSValue *> *result = [NSMutableArray array];
    for (int i = 0; i < count && (NSInteger)result.count < limit; i++) {
        void *transform = os_il2cpp_array_get(array, i);
        if (!transform) continue;
        NSString *name = OSSafeObjectName(transform);
        if (name.length == 0) continue;
        NSString *lower = name.lowercaseString;
        for (NSString *keyword in keywords) {
            if ([lower containsString:keyword]) {
                [result addObject:[NSValue valueWithPointer:transform]];
                break;
            }
        }
    }
    return result;
}

- (NSString *)diagnostics {
    NSMutableString *text = [NSMutableString string];
    [text appendFormat:@"il2cpp disponible: %s · ensamblados: %d\n",
     os_il2cpp_available() ? "sí" : "no", os_il2cpp_assembly_count()];
    [text appendFormat:@"Unity API: cam=%d w2s=%d pos=%d transform=%d find=%d euler=%d setEuler=%d setPos=%d forward=%d linecast=%d\n",
     gGetMainCamera != NULL, osw_world_to_screen != NULL, osw_transform_position != NULL,
     gGetTransform != NULL, gFindObjectsOfType != NULL, gGetEulerAngles != NULL,
     gSetEulerAngles != NULL, gSetPosition != NULL, gGetForward != NULL, gLinecast != NULL];
    [text appendFormat:@"Cámara: %s · entidades: %lu · jugador local: %s · equipo local: %s\n",
     [self camera] ? "sí" : "no", (unsigned long)self.entities.count,
     self.localPlayer ? "sí" : "no", self.hasLocalTeam ? "sí" : "no"];

    [text appendFormat:@"Clases de escena encontradas: %d\n", gTargetClassCount];
    for (int i = 0; i < gTargetClassCount; i++) {
        OSTargetClass *info = &gTargetClasses[i];
        const char *name = os_il2cpp_class_name(info->klass);
        [text appendFormat:@"  %s%s · nombre=%ld vida=%ld vidaMax=%ld equipo=%ld local=%ld npc=%ld\n",
         name ? name : "?", info->isPlayer ? " (jugador)" : " (vehículo)",
         info->nameOffset, info->healthOffset, info->maxHealthOffset, info->teamOffset,
         info->localOffset, info->npcOffset];
    }
    if (gTargetClassCount == 0) {
        [text appendString:@"  ninguna: revisa las listas de GameNames.h\n"];
    }
    return text;
}

@end
