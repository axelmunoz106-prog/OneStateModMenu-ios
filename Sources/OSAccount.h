#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// Entrada del keychain de la app (para listarla y borrarla una a una).
@interface OSAccountKeychainEntry : NSObject
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) NSString *service;
@property (nonatomic, assign) NSInteger itemClass;
@end

/// Reseteo de ban y cuenta nueva: limpieza de keychain, NSUserDefaults, cachés,
/// cookies y contenedores de grupo, aleatorización de identificadores y hooks a
/// los métodos de ban del juego.
@interface OSAccount : NSObject

+ (instancetype)shared;

/// Instala los swizzles de identifierForVendor y advertisingIdentifier.
- (void)installIdentifierOverrides;
- (BOOL)identifiersOverridden;

/// Si "Modo cuenta nueva" está activo, limpia todo antes del login y lo apaga.
- (void)applyNewAccountCleanupIfNeeded;

- (void)clearKeychain;
- (void)clearDefaults;
- (void)clearCachesAndCookies;
- (void)clearGroupContainers;
- (void)randomizeIdentifiers;

- (NSArray<OSAccountKeychainEntry *> *)keychainEntries;
- (void)deleteKeychainEntry:(OSAccountKeychainEntry *)entry;

/// Arranca la vigilancia del bypass de ban y aplica los hooks si está activo.
- (void)startBanBypass;
- (void)applyBanHooksIfNeeded;
@property (nonatomic, assign, readonly) NSInteger hookedBanMethods;

@end

NS_ASSUME_NONNULL_END
