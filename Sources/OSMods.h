#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// Mods de jugador y vehículo: aplica los ajustes de las pestañas Jugador y
/// Vehículo sobre los campos y métodos que encuentra el resolvedor il2cpp.
@interface OSMods : NSObject

+ (instancetype)shared;

/// Arranca el bucle que aplica los mods (cada fotograma, solo si hay alguno activo).
- (void)start;

/// Teletransporta al jugador local al marcador del mapa. NO si no lo encuentra.
- (BOOL)teleportToMarker;

/// Informe de depuración: campos encontrados para cada mod.
- (NSString *)diagnostics;

@end

NS_ASSUME_NONNULL_END
