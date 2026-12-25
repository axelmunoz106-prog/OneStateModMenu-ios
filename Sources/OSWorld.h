#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef struct {
    float x;
    float y;
    float z;
} OSVec3;

typedef NS_ENUM(NSInteger, OSBone) {
    OSBoneHead = 0,
    OSBoneNeck,
    OSBoneChest,
    OSBonePelvis,
};

/// Funciones de Unity resueltas por il2cpp que usan los módulos de juego.
extern OSVec3 (*osw_transform_position)(void *transform);
extern OSVec3 (*osw_world_to_screen)(void *camera, OSVec3 position);

/// Entidad de la escena (jugador o vehículo) con los datos leídos del juego.
@interface OSWorldEntity : NSObject
@property (nonatomic, assign) void *object;
@property (nonatomic, assign) void *transform;
@property (nonatomic, assign) BOOL isPlayer;
@property (nonatomic, assign) BOOL isLocal;
@property (nonatomic, assign) BOOL hasTeam;
@property (nonatomic, assign) int32_t team;
@property (nonatomic, assign) BOOL hasHealth;
@property (nonatomic, assign) float health;
@property (nonatomic, assign) float maxHealth;
@property (nonatomic, assign) long healthOffset;
@property (nonatomic, assign) BOOL hasName;
@property (nonatomic, copy) NSString *name;
@property (nonatomic, assign) BOOL hasNPCFlag;
@property (nonatomic, assign) BOOL isNPC;
@property (nonatomic, assign) BOOL bonesSearched;
@property (nonatomic, assign) void *headBone;
@property (nonatomic, assign) void *neckBone;
@property (nonatomic, assign) void *chestBone;
@property (nonatomic, assign) void *pelvisBone;
@end

/// Acceso al mundo del juego: cámara principal, proyección a pantalla,
/// enumeración de jugadores y vehículos, huesos y línea de visión.
@interface OSWorld : NSObject

+ (instancetype)shared;

/// Resuelve il2cpp y las funciones de Unity. Devuelve NO si aún no están.
- (BOOL)prepare;

/// Vuelve a leer la lista de entidades y sus campos (llamar cada ~0.4 s).
- (void)refresh;

@property (nonatomic, copy, readonly) NSArray<OSWorldEntity *> *entities;
@property (nonatomic, assign, readonly) BOOL hasLocalTeam;
@property (nonatomic, assign, readonly) int32_t localTeam;
@property (nonatomic, strong, readonly, nullable) OSWorldEntity *localPlayer;

- (void *)camera;
- (void *)cameraTransform;
- (OSVec3)cameraPosition;
- (OSVec3)worldToScreen:(OSVec3)position;
- (CGSize)unityScreenSize;

/// Posición actual de la entidad (se lee en vivo cada fotograma).
- (OSVec3)positionOf:(OSWorldEntity *)entity;

/// Transform de un componente y posición a partir de un Transform.
- (void *)transformOfObject:(void *)object;
- (OSVec3)positionOfTransform:(void *)transform;
- (void)setPosition:(OSVec3)position of:(void *)transform;
- (OSVec3)forwardOf:(void *)transform;

/// Componentes de la primera clase candidata que exista y tenga objetos en la
/// escena; devuelve NSValue con los punteros a los objetos (máximo 64).
- (NSArray<NSValue *> *)componentsForCandidates:(const char *const *)candidates;

/// Transforms de la escena cuyo GameObject contiene alguna de las palabras
/// clave en su nombre (para localizar gemas, checkpoints y eventos).
- (NSArray<NSValue *> *)transformsWithNamesContaining:(NSArray<NSString *> *)keywords limit:(NSInteger)limit;

/// Punto del hueso pedido: usa el hueso real si se encuentra por nombre y,
/// si no, una altura proporcional sobre la posición de la entidad.
- (OSVec3)aimPointOf:(OSWorldEntity *)entity bone:(OSBone)bone;

/// Orientación de un Transform en ángulos de Euler de Unity.
- (OSVec3)eulerAnglesOf:(void *)transform;
- (void)setEulerAngles:(OSVec3)euler of:(void *)transform;

/// Línea de visión entre dos puntos (Physics.Linecast).
- (BOOL)hasLineOfSightFrom:(OSVec3)from to:(OSVec3)to;

/// Lee un campo booleano por lista de nombres candidatos; NO si no existe.
- (BOOL)readBool:(BOOL *)outValue fromObject:(void *)object names:(const char *const *)names;

/// Informe de depuración: funciones de Unity resueltas y clases de escena
/// encontradas con los campos que se localizaron en cada una.
- (NSString *)diagnostics;

@end

NS_ASSUME_NONNULL_END
