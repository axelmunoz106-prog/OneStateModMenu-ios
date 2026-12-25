#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// Informe de depuración: clases candidatas resueltas y no resueltas, módulos
/// de juego y datos del dispositivo. Se guarda en Documents del juego.
@interface OSDebugReport : NSObject

+ (NSString *)buildReport;

/// Escribe el informe en Documents/OneStateMenu-debug.txt y devuelve la ruta
/// (cadena vacía si no se pudo escribir).
+ (NSString *)writeReport;

@end

NS_ASSUME_NONNULL_END
