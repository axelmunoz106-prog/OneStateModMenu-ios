#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// Panel principal del mod menu: cabecera, buscador, pestañas y lista de ajustes.
@interface OSMenuViewController : UIViewController

/// Se llama al pulsar la X; el propietario decide si minimiza a la burbuja.
@property (nonatomic, copy, nullable) void (^onClose)(void);

/// Vuelve a leer los ajustes y repinta el panel.
- (void)reloadFromSettings;

@end

NS_ASSUME_NONNULL_END
