#import <UIKit/UIKit.h>

#import "OSSchema.h"

NS_ASSUME_NONNULL_BEGIN

/// Inicio del menú: rejilla de categorías que abren cada una su propia ventana
/// y buscador de funciones.
@interface OSMenuViewController : UIViewController

@property (nonatomic, copy, nullable) void (^onClose)(void);
@property (nonatomic, copy, nullable) void (^onOpenTab)(OSTab *tab);

- (void)reloadFromSettings;
- (void)showToast:(NSString *)text;

@end

NS_ASSUME_NONNULL_END
