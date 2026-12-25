#import "OSAccount.h"

#import <AdSupport/AdSupport.h>
#import <Security/Security.h>
#import <mach/mach.h>
#import <objc/runtime.h>
#import <string.h>

#import "Generated/GameNames.h"
#import "OSIL2CPP.h"
#import "OSSettings.h"

static NSString *const OSAccountSuite = @"com.onestate.osmenu";

static const char *const OSBanMethodNames[] = {
    "IsBanned", "isBanned", "CheckBan", "CheckBanned", "IsPlayerBanned",
    "HasBan", "IsBlocked", "get_IsBanned", "IsBannedWithMessage", NULL
};

static const char *const OSBanExtraClasses[] = {"BanSystem", "BanManager", "ModerationSystem", "AntiCheat", "Ban", NULL};

@implementation OSAccountKeychainEntry
@end

static NSUUID *OSStoredIdentifier(NSString *key) {
    NSUserDefaults *own = [[NSUserDefaults alloc] initWithSuiteName:OSAccountSuite];
    NSString *stored = [own stringForKey:key];
    if (stored.length == 0) {
        stored = [NSUUID UUID].UUIDString;
        [own setObject:stored forKey:key];
        [own synchronize];
    }
    NSUUID *uuid = [[NSUUID alloc] initWithUUIDString:stored];
    return uuid ?: [NSUUID UUID];
}

@interface UIDevice (OSAccount)
- (NSUUID *)os_identifierForVendor;
@end

@implementation UIDevice (OSAccount)
- (NSUUID *)os_identifierForVendor {
    return OSStoredIdentifier(@"account.vendorUUID");
}
@end

@interface ASIdentifierManager (OSAccount)
- (NSUUID *)os_advertisingIdentifier;
@end

@implementation ASIdentifierManager (OSAccount)
- (NSUUID *)os_advertisingIdentifier {
    return OSStoredIdentifier(@"account.advertisingUUID");
}
@end

static void OSSwizzleInstance(Class cls, SEL original, SEL replacement) {
    Method methodOriginal = class_getInstanceMethod(cls, original);
    Method methodReplacement = class_getInstanceMethod(cls, replacement);
    if (!methodOriginal || !methodReplacement) return;
    method_exchangeImplementations(methodOriginal, methodReplacement);
}

static BOOL OSReturnFalse(void) {
    return NO;
}

static void OSPatchMethodPointer(void *methodInfo, void *replacement) {
    if (!methodInfo || !replacement) return;
    // El primer campo de MethodInfo es el puntero de código.
    void **slot = (void **)methodInfo;
    uintptr_t page = (uintptr_t)slot & ~(uintptr_t)0xFFF;
    vm_protect(mach_task_self(), (vm_address_t)page, 0x1000, false, VM_PROT_READ | VM_PROT_WRITE | VM_PROT_COPY);
    *slot = replacement;
}

@interface OSAccount ()
@property (nonatomic, assign, readwrite) NSInteger hookedBanMethods;
@property (nonatomic, strong) NSMutableArray<NSValue *> *hookedMethods;
@property (nonatomic, strong) dispatch_source_t retryTimer;
@end

@implementation OSAccount

+ (instancetype)shared {
    static OSAccount *instance;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        instance = [[OSAccount alloc] init];
    });
    return instance;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _hookedMethods = [NSMutableArray array];
    }
    return self;
}

#pragma mark - Identificadores

- (void)installIdentifierOverrides {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        OSSwizzleInstance([UIDevice class], @selector(identifierForVendor), @selector(os_identifierForVendor));
        Class advertisingClass = NSClassFromString(@"ASIdentifierManager");
        if (advertisingClass) {
            OSSwizzleInstance(advertisingClass, @selector(advertisingIdentifier), @selector(os_advertisingIdentifier));
        }
        NSLog(@"[OneState] Cuenta: identificadores sustituidos (IDFV%s)",
              advertisingClass ? @" e IDFA" : @"");
    });
}

- (BOOL)identifiersOverridden {
    Method original = class_getInstanceMethod([UIDevice class], @selector(identifierForVendor));
    Method replacement = class_getInstanceMethod([UIDevice class], @selector(os_identifierForVendor));
    return original != NULL && replacement != NULL;
}

- (void)randomizeIdentifiers {
    NSUserDefaults *own = [[NSUserDefaults alloc] initWithSuiteName:OSAccountSuite];
    [own setObject:[NSUUID UUID].UUIDString forKey:@"account.vendorUUID"];
    [own setObject:[NSUUID UUID].UUIDString forKey:@"account.advertisingUUID"];

    // UUID propios: reemplaza los valores con forma de UUID que guarda el juego.
    NSMutableDictionary<NSString *, NSString *> *map =
        [NSMutableDictionary dictionaryWithDictionary:[own dictionaryForKey:@"account.uuidMap"] ?: @{}];
    NSString *bundleID = [NSBundle mainBundle].bundleIdentifier ?: @"";
    NSUserDefaults *standard = [NSUserDefaults standardUserDefaults];
    NSDictionary *domain = [standard persistentDomainForName:bundleID];
    NSInteger replaced = 0;

    for (NSString *key in domain) {
        id value = domain[key];
        if (![value isKindOfClass:[NSString class]]) continue;
        NSString *lowerKey = key.lowercaseString;
        if ([lowerKey containsString:@"token"] || [lowerKey containsString:@"session"] || [lowerKey containsString:@"auth"]) continue;
        if ([self looksLikeUUID:(NSString *)value]) {
            NSString *mapped = map[value];
            if (!mapped) {
                mapped = [NSUUID UUID].UUIDString;
                map[value] = mapped;
            }
            [standard setObject:mapped forKey:key];
            replaced++;
        }
    }
    [standard synchronize];
    [own setObject:map forKey:@"account.uuidMap"];
    [own synchronize];
    NSLog(@"[OneState] Cuenta: identificadores nuevos (%ld UUID propios reemplazados)", (long)replaced);
}

- (BOOL)looksLikeUUID:(NSString *)value {
    if (value.length != 36) return NO;
    return [value characterAtIndex:8] == '-' && [value characterAtIndex:13] == '-' && [value characterAtIndex:18] == '-';
}

#pragma mark - Limpieza

- (void)clearKeychain {
    NSArray *classes = @[
        (__bridge id)kSecClassGenericPassword,
        (__bridge id)kSecClassInternetPassword,
        (__bridge id)kSecClassKey,
        (__bridge id)kSecClassCertificate,
    ];
    NSInteger removed = 0;
    for (id itemClass in classes) {
        NSDictionary *query = @{(__bridge id)kSecClass : itemClass};
        if (SecItemDelete((__bridge CFDictionaryRef)query) == errSecSuccess) removed++;
    }
    NSLog(@"[OneState] Cuenta: keychain limpiado (%ld clases)", (long)removed);
}

- (void)clearDefaults {
    NSString *bundleID = [NSBundle mainBundle].bundleIdentifier ?: @"";
    NSUserDefaults *standard = [NSUserDefaults standardUserDefaults];
    NSDictionary *domain = [standard persistentDomainForName:bundleID] ?: @{};
    NSInteger removed = 0;
    for (NSString *key in domain) {
        [standard removeObjectForKey:key];
        removed++;
    }
    [standard synchronize];

    NSString *preferences = [NSHomeDirectory() stringByAppendingPathComponent:@"Library/Preferences"];
    NSString *plist = [preferences stringByAppendingPathComponent:[bundleID stringByAppendingString:@".plist"]];
    [[NSFileManager defaultManager] removeItemAtPath:plist error:nil];
    NSLog(@"[OneState] Cuenta: NSUserDefaults limpiado (%ld claves)", (long)removed);
}

- (void)removeContentsOfDirectory:(NSString *)path {
    if (path.length == 0) return;
    NSFileManager *manager = [NSFileManager defaultManager];
    NSArray<NSString *> *items = [manager contentsOfDirectoryAtPath:path error:nil];
    for (NSString *item in items) {
        [manager removeItemAtPath:[path stringByAppendingPathComponent:item] error:nil];
    }
}

- (void)clearCachesAndCookies {
    NSArray<NSString *> *caches = NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES);
    for (NSString *path in caches) [self removeContentsOfDirectory:path];
    [self removeContentsOfDirectory:NSTemporaryDirectory()];
    [self removeContentsOfDirectory:[NSHomeDirectory() stringByAppendingPathComponent:@"Library/Caches"]];
    [self removeContentsOfDirectory:[NSHomeDirectory() stringByAppendingPathComponent:@"Library/Cookies"]];

    NSError *error = nil;
    NSHTTPCookieStorage *storage = [NSHTTPCookieStorage sharedHTTPCookieStorage];
    for (NSHTTPCookie *cookie in storage.cookies) {
        [storage deleteCookie:cookie];
    }
    [[NSURLCache sharedURLCache] removeAllCachedResponses];
    (void)error;
    NSLog(@"[OneState] Cuenta: cachés y cookies borradas");
}

- (void)clearGroupContainers {
    NSString *bundleID = [NSBundle mainBundle].bundleIdentifier ?: @"";
    NSArray<NSString *> *groups = @[
        [@"group." stringByAppendingString:bundleID],
        [@"group." stringByAppendingString:bundleID.lowercaseString],
    ];
    NSFileManager *manager = [NSFileManager defaultManager];
    NSInteger cleared = 0;
    for (NSString *group in groups) {
        NSURL *url = [manager containerURLForSecurityApplicationGroupIdentifier:group];
        if (!url) continue;
        [self removeContentsOfDirectory:url.path];
        [[NSUserDefaults standardUserDefaults] removePersistentDomainForName:group];
        cleared++;
    }
    NSLog(@"[OneState] Cuenta: contenedores de grupo borrados (%ld)", (long)cleared);
}

- (void)applyNewAccountCleanupIfNeeded {
    OSSettings *settings = [OSSettings shared];
    if (![settings boolForKey:@"account.newAccountMode" defaultValue:NO]) return;

    [self installIdentifierOverrides];
    [self clearKeychain];
    [self clearDefaults];
    [self clearCachesAndCookies];
    [self clearGroupContainers];
    [self randomizeIdentifiers];
    [settings setBool:NO forKey:@"account.newAccountMode"];
    NSLog(@"[OneState] Cuenta: limpieza de cuenta nueva aplicada antes del login");
}

#pragma mark - Keychain

- (NSArray<OSAccountKeychainEntry *> *)keychainEntries {
    NSMutableArray<OSAccountKeychainEntry *> *entries = [NSMutableArray array];
    NSArray *classes = @[
        (__bridge id)kSecClassGenericPassword,
        (__bridge id)kSecClassInternetPassword,
        (__bridge id)kSecClassKey,
        (__bridge id)kSecClassCertificate,
    ];
    for (id itemClass in classes) {
        NSDictionary *query = @{
            (__bridge id)kSecClass : itemClass,
            (__bridge id)kSecReturnAttributes : @YES,
            (__bridge id)kSecMatchLimit : (__bridge id)kSecMatchLimitAll,
        };
        CFTypeRef result = NULL;
        OSStatus status = SecItemCopyMatching((__bridge CFDictionaryRef)query, &result);
        if (status != errSecSuccess || result == NULL) continue;
        NSArray *items = CFBridgingRelease(result);
        if (![items isKindOfClass:[NSArray class]]) continue;
        for (NSDictionary *attributes in items) {
            if (![attributes isKindOfClass:[NSDictionary class]]) continue;
            OSAccountKeychainEntry *entry = [OSAccountKeychainEntry new];
            id account = attributes[(__bridge id)kSecAttrAccount];
            id service = attributes[(__bridge id)kSecAttrService];
            entry.account = [account isKindOfClass:[NSString class]] ? account : @"(sin cuenta)";
            entry.service = [service isKindOfClass:[NSString class]] ? service : @"";
            entry.itemClass = (NSInteger)[classes indexOfObject:itemClass];
            [entries addObject:entry];
        }
    }
    return entries;
}

- (id)securityClassForIndex:(NSInteger)index {
    switch (index) {
        case 0: return (__bridge id)kSecClassGenericPassword;
        case 1: return (__bridge id)kSecClassInternetPassword;
        case 2: return (__bridge id)kSecClassKey;
        default: return (__bridge id)kSecClassCertificate;
    }
}

- (void)deleteKeychainEntry:(OSAccountKeychainEntry *)entry {
    if (!entry) return;
    NSMutableDictionary *query = [NSMutableDictionary dictionary];
    query[(__bridge id)kSecClass] = [self securityClassForIndex:entry.itemClass];
    if (entry.account.length > 0 && ![entry.account isEqualToString:@"(sin cuenta)"]) {
        query[(__bridge id)kSecAttrAccount] = entry.account;
    }
    if (entry.service.length > 0) {
        query[(__bridge id)kSecAttrService] = entry.service;
    }
    SecItemDelete((__bridge CFDictionaryRef)query);
}

#pragma mark - Ban

- (void)startBanBypass {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        [[NSNotificationCenter defaultCenter]
            addObserverForName:OSSettingsDidChangeNotification
                        object:nil
                         queue:[NSOperationQueue mainQueue]
                    usingBlock:^(NSNotification *note) {
                        NSString *key = note.userInfo[@"key"];
                        if ([key isEqualToString:@"account.banBypass"]) {
                            [self applyBanHooksIfNeeded];
                        }
                    }];

        dispatch_source_t timer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, dispatch_get_main_queue());
        dispatch_source_set_timer(timer, dispatch_time(DISPATCH_TIME_NOW, 5 * NSEC_PER_SEC), 5 * NSEC_PER_SEC, NSEC_PER_SEC);
        __weak OSAccount *weakSelf = self;
        dispatch_source_set_event_handler(timer, ^{
            [weakSelf applyBanHooksIfNeeded];
        });
        dispatch_resume(timer);
        self.retryTimer = timer;
    });
}

- (void)applyBanHooksIfNeeded {
    if (![[OSSettings shared] boolForKey:@"account.banBypass" defaultValue:NO]) return;
    if (!os_il2cpp_available()) return;

    NSMutableArray<NSString *> *classes = [NSMutableArray array];
    for (int i = 0; OSBanClassNames[i] && i < 8; i++) {
        [classes addObject:[NSString stringWithUTF8String:OSBanClassNames[i]]];
    }
    for (int i = 0; OSBanExtraClasses[i]; i++) {
        [classes addObject:[NSString stringWithUTF8String:OSBanExtraClasses[i]]];
    }

    NSInteger patched = 0;
    for (NSString *className in classes) {
        void *klass = os_il2cpp_class_any_namespace(className.UTF8String);
        if (!klass) continue;
        for (int nameIndex = 0; OSBanMethodNames[nameIndex]; nameIndex++) {
            for (int argc = 0; argc <= 2; argc++) {
                void *methodInfo = os_il2cpp_method_from_name(klass, OSBanMethodNames[nameIndex], argc);
                if (!methodInfo) continue;
                NSValue *value = [NSValue valueWithPointer:methodInfo];
                if ([self.hookedMethods containsObject:value]) continue;
                OSPatchMethodPointer(methodInfo, (void *)OSReturnFalse);
                [self.hookedMethods addObject:value];
                patched++;
                NSLog(@"[OneState] Ban: hook en %@.%@ (%d args)", className,
                      [NSString stringWithUTF8String:OSBanMethodNames[nameIndex]], argc);
            }
        }
    }
    if (patched > 0) {
        self.hookedBanMethods = self.hookedMethods.count;
        NSLog(@"[OneState] Ban: %ld métodos forzados a no estar baneado", (long)self.hookedBanMethods);
    }
}

@end
