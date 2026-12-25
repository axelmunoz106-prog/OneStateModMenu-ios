#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// Aimbot con círculo de FOV visible, suavizado, elección de hueso, modo
/// silencioso, prioridad de vehículos, ignorar NPCs y comprobación de
/// visibilidad. Usa el resolvedor de nombres (OSWorld) para cámara, jugadores
/// y huesos, y se apaga solo si no encuentra lo que necesita.
@interface OSAimbot : NSObject

+ (instancetype)shared;

- (void)attachToRootView:(UIView *)rootView;
- (void)setHidden:(BOOL)hidden;

@end

NS_ASSUME_NONNULL_END
