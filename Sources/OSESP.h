#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// ESP de jugadores y vehículos: capa transparente a pantalla completa que no
/// intercepta toques y se apaga cuando la función está desactivada.
@interface OSESP : NSObject

+ (instancetype)shared;

/// Añade la capa de dibujo al fondo de la vista raíz de la ventana superpuesta.
- (void)attachToRootView:(UIView *)rootView;

/// Oculta o muestra la capa (gesto de tres dedos).
- (void)setHidden:(BOOL)hidden;

@end

NS_ASSUME_NONNULL_END
