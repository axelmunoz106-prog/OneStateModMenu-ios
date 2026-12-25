#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// Ventana superpuesta al juego con la burbuja flotante y el panel del menú.
/// Los toques fuera de la burbuja y del panel pasan al juego.
@interface OSMenuWindow : UIWindow

+ (instancetype)shared;

- (void)installAndShow;

/// Alterna entre mostrar y ocultar todo el menú (gesto de tres dedos).
- (void)toggleVisibility;

- (void)handleThreeFingerTap:(UIGestureRecognizer *)recognizer;

@end

NS_ASSUME_NONNULL_END
