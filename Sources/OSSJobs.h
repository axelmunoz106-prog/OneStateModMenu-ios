#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// Trabajos y eventos automáticos: lleva al jugador por los puntos del trabajo
/// (gemas/cristales del SmugglingFarm, mena del minero, checkpoints de cualquier
/// trabajo) para que los checkpoints se activen solos, y hace el evento militar
/// desde lejos teletransportando al jugador a sus puntos y devolviéndolo luego.
@interface OSSJobs : NSObject

+ (instancetype)shared;

- (void)start;

/// Resumen de puntos encontrados en la escena (para el aviso del menú).
- (NSString *)scanSummary;

@end

NS_ASSUME_NONNULL_END
