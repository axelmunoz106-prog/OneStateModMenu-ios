#import <UIKit/UIKit.h>

#import "OSSchema.h"

NS_ASSUME_NONNULL_BEGIN

/// Ventana independiente y arrastrable para una categoría del menú (Aimbot,
/// ESP, Jugador, Vehículo, Mundo, Cuenta, Ajustes) con su lista de controles.
@interface OSControlListView : UIView

@property (nonatomic, copy, readonly) NSString *tabKey;
@property (nonatomic, copy, null_resettable) void (^onAction)(OSRow *row);
@property (nonatomic, copy, null_resettable) void (^onClose)(void);

/// Secciones extra que dependen de datos vivos (keychain, perfiles).
@property (nonatomic, class, copy, nullable) NSArray<OSSection *> *(^extraSectionsProvider)(NSString *tabKey);

- (instancetype)initWithTab:(OSTab *)tab;

/// Vuelve a leer los ajustes y repinta los controles.
- (void)reloadValues;

/// Restaura la posición guardada de la ventana dentro de `bounds`.
- (void)restorePositionInBounds:(CGRect)bounds;

@end

NS_ASSUME_NONNULL_END
