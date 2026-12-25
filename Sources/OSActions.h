#import <UIKit/UIKit.h>

#import "OSSchema.h"

NS_ASSUME_NONNULL_BEGIN

/// Secciones que se generan al abrir la ventana (claves del keychain y perfiles).
NSArray<OSSection *> *OSDynamicSectionsForTab(NSString *tabKey);

/// Ejecuta la acción de una fila del menú y devuelve el texto del aviso.
@interface OSActions : NSObject

+ (void)performRow:(OSRow *)row
         presenter:(nullable UIViewController *)presenter
        completion:(void (^)(NSString *message))completion;

@end

NS_ASSUME_NONNULL_END
