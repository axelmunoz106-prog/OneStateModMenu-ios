#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// Se publica cada vez que se encola una petición de aparición de vehículo.
extern NSString *const OSVehicleSpawnRequestNotification;

/// Catálogo de coches y motos incluido en la dylib (generado en compilación) y
/// cola de peticiones de aparición. La cola queda lista para que la capa de
/// il2cpp la consuma cuando el juego esté enlazado.
@interface OSVehicleSpawner : NSObject

+ (instancetype)shared;

+ (NSInteger)vehicleCount;
+ (NSString *)vehicleNameAtIndex:(NSInteger)index;
+ (NSString *)vehicleCategoryAtIndex:(NSInteger)index;

- (void)requestSpawnWithName:(NSString *)name;
@property (nonatomic, copy, readonly) NSArray<NSString *> *pendingRequests;

@end

NS_ASSUME_NONNULL_END
