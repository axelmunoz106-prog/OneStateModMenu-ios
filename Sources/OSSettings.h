#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// Se publica en el hilo principal cada vez que cambia un ajuste.
extern NSString *const OSSettingsDidChangeNotification;

/// Almacén de ajustes del menú. Persiste en su propio dominio de NSUserDefaults
/// para no mezclarse con los datos del juego.
@interface OSSettings : NSObject

+ (instancetype)shared;

- (BOOL)boolForKey:(NSString *)key defaultValue:(BOOL)def;
- (void)setBool:(BOOL)value forKey:(NSString *)key;

- (double)doubleForKey:(NSString *)key defaultValue:(double)def;
- (void)setDouble:(double)value forKey:(NSString *)key;

- (NSInteger)integerForKey:(NSString *)key defaultValue:(NSInteger)def;
- (void)setInteger:(NSInteger)value forKey:(NSString *)key;

- (NSString *)stringForKey:(NSString *)key defaultValue:(NSString *)def;
- (void)setString:(NSString *)value forKey:(NSString *)key;

- (void)resetAll;

/// Instantánea de todos los ajustes (clave -> NSNumber/NSString).
- (NSDictionary *)snapshot;
- (void)applySnapshot:(NSDictionary *)values;

/// Perfiles de configuración con nombre.
- (NSArray<NSString *> *)profileNames;
- (BOOL)saveCurrentAsProfile:(NSString *)name;
- (BOOL)loadProfileNamed:(NSString *)name;
- (void)deleteAllProfiles;

@end

NS_ASSUME_NONNULL_END
