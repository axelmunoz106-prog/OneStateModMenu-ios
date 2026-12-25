#import "OSVehicleSpawner.h"
#import "OSVehicleCatalog.h"

NSString *const OSVehicleSpawnRequestNotification = @"OSVehicleSpawnRequestNotification";

@implementation OSVehicleSpawner {
    NSMutableArray<NSString *> *_pending;
}

+ (instancetype)shared {
    static OSVehicleSpawner *instance;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        instance = [[OSVehicleSpawner alloc] init];
    });
    return instance;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _pending = [NSMutableArray array];
    }
    return self;
}

+ (NSInteger)vehicleCount {
    return (NSInteger)OSVehicleCatalogCount;
}

+ (NSString *)vehicleNameAtIndex:(NSInteger)index {
    if (index < 0 || index >= OSVehicleCatalogCount) return @"";
    return [NSString stringWithUTF8String:OSVehicleCatalog[index].name];
}

+ (NSString *)vehicleCategoryAtIndex:(NSInteger)index {
    if (index < 0 || index >= OSVehicleCatalogCount) return @"";
    return [NSString stringWithUTF8String:OSVehicleCatalog[index].category];
}

- (void)requestSpawnWithName:(NSString *)name {
    if (name.length == 0) return;
    @synchronized (self) {
        [_pending addObject:[name copy]];
    }
    NSLog(@"[OneState] spawn de vehículo solicitado: %@", name);
    [[NSNotificationCenter defaultCenter] postNotificationName:OSVehicleSpawnRequestNotification
                                                        object:self
                                                      userInfo:@{@"name": [name copy]}];
}

- (NSArray<NSString *> *)pendingRequests {
    @synchronized (self) {
        return [_pending copy];
    }
}

@end
