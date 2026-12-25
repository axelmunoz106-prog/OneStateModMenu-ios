#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// Mods de jugador, vehículo, mundo y economía: aplica los ajustes de las
/// pestañas sobre los campos y métodos que encuentra el resolvedor il2cpp.
@interface OSMods : NSObject

+ (instancetype)shared;

/// Arranca el bucle que aplica los mods (cada fotograma, solo si hay alguno activo).
- (void)start;

/// Teletransporta al jugador local al marcador del mapa. NO si no lo encuentra.
- (BOOL)teleportToMarker;

/// Teletransporta el jugador local a unas coordenadas del mundo.
- (BOOL)teleportToX:(float)x y:(float)y z:(float)z;

/// Economía: escribe el valor en los campos del jugador local.
- (BOOL)setMoney:(double)value;
- (BOOL)setLevel:(double)value;
- (BOOL)setXP:(double)value;

/// Llama al método de desbloqueo de objetos si el juego lo expone.
- (BOOL)unlockAllItems;

/// Informe de depuración: campos encontrados para cada mod.
- (NSString *)diagnostics;

@end

NS_ASSUME_NONNULL_END
