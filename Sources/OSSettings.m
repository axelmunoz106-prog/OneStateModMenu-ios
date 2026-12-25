#import "OSSettings.h"

NSString *const OSSettingsDidChangeNotification = @"OSSettingsDidChangeNotification";
static NSString *const OSSettingsSuite = @"com.onestate.osmenu";

@implementation OSSettings {
    NSUserDefaults *_defaults;
}

+ (instancetype)shared {
    static OSSettings *instance;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        instance = [[OSSettings alloc] init];
    });
    return instance;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _defaults = [[NSUserDefaults alloc] initWithSuiteName:OSSettingsSuite];
    }
    return self;
}

- (void)notifyChangeForKey:(NSString *)key {
    void (^post)(void) = ^{
        [[NSNotificationCenter defaultCenter] postNotificationName:OSSettingsDidChangeNotification
                                                            object:self
                                                          userInfo:@{@"key": key}];
    };
    if ([NSThread isMainThread]) {
        post();
    } else {
        dispatch_async(dispatch_get_main_queue(), post);
    }
}

- (BOOL)boolForKey:(NSString *)key defaultValue:(BOOL)def {
    if ([_defaults objectForKey:key] == nil) return def;
    return [_defaults boolForKey:key];
}

- (void)setBool:(BOOL)value forKey:(NSString *)key {
    [_defaults setBool:value forKey:key];
    [self notifyChangeForKey:key];
}

- (double)doubleForKey:(NSString *)key defaultValue:(double)def {
    if ([_defaults objectForKey:key] == nil) return def;
    return [_defaults doubleForKey:key];
}

- (void)setDouble:(double)value forKey:(NSString *)key {
    [_defaults setDouble:value forKey:key];
    [self notifyChangeForKey:key];
}

- (NSInteger)integerForKey:(NSString *)key defaultValue:(NSInteger)def {
    if ([_defaults objectForKey:key] == nil) return def;
    return [_defaults integerForKey:key];
}

- (void)setInteger:(NSInteger)value forKey:(NSString *)key {
    [_defaults setInteger:value forKey:key];
    [self notifyChangeForKey:key];
}

- (NSString *)stringForKey:(NSString *)key defaultValue:(NSString *)def {
    NSString *value = [_defaults stringForKey:key];
    return value ?: def;
}

- (void)setString:(NSString *)value forKey:(NSString *)key {
    [_defaults setObject:value forKey:key];
    [self notifyChangeForKey:key];
}

- (void)resetAll {
    NSDictionary *domain = [_defaults persistentDomainForName:OSSettingsSuite] ?: @{};
    for (NSString *key in domain) {
        [_defaults removeObjectForKey:key];
    }
    [_defaults synchronize];
    [self notifyChangeForKey:@"*"];
}

@end
