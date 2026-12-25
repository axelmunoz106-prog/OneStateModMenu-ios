#import "OSDebugReport.h"

#import <UIKit/UIKit.h>

#import "Generated/GameNames.h"
#import "OSAccount.h"
#import "OSIL2CPP.h"
#import "OSMods.h"
#import "OSSettings.h"
#import "OSWorld.h"

@implementation OSDebugReport

static int OSNamesCount(const char *const *names) {
    int count = 0;
    while (names && names[count]) count++;
    return count;
}

static void OSAppendCategory(NSMutableString *text, const char *label, const char *const *classes, const char *const *members) {
    int classCount = OSNamesCount(classes);
    int memberCount = OSNamesCount(members);
    if (classCount == 0 && memberCount == 0) {
        [text appendFormat:@"- %s: sin candidatos en GameNames.h\n", label];
        return;
    }

    void *klass = os_il2cpp_class_from_candidates(classes);
    if (klass) {
        const char *name = os_il2cpp_class_name(klass);
        [text appendFormat:@"- %s: RESUELTA %s (de %d clases candidatas, %d miembros)\n",
         label, name ? name : "?", classCount, memberCount];
    } else {
        [text appendFormat:@"- %s: SIN COINCIDENCIA (%d clases candidatas, %d miembros)\n",
         label, classCount, memberCount];
        NSMutableArray<NSString *> *tried = [NSMutableArray array];
        for (int i = 0; classes[i] && i < 6; i++) {
            [tried addObject:[NSString stringWithUTF8String:classes[i]]];
        }
        if (tried.count > 0) {
            [text appendFormat:@"    probadas: %@\n", [tried componentsJoinedByString:@", "]];
        }
    }
}

+ (NSString *)buildReport {
    NSMutableString *text = [NSMutableString string];

    [text appendString:@"One State Mod Menu · informe de depuración\n"];
    [text appendFormat:@"Fecha: %@\n", [NSDate date]];
    [text appendFormat:@"App: %@ %@\n",
     [NSBundle mainBundle].bundleIdentifier ?: @"?",
     [[NSBundle mainBundle] objectForInfoDictionaryKey:@"CFBundleShortVersionString"] ?: @"?"];
    [text appendFormat:@"iOS: %@ · dispositivo: %@\n",
     [[UIDevice currentDevice] systemVersion], [[UIDevice currentDevice] model]];
    [text appendFormat:@"il2cpp: %s · ensamblados: %d\n\n",
     os_il2cpp_available() ? "disponible" : "no disponible", os_il2cpp_assembly_count()];

    [text appendString:@"Clases candidatas por categoría:\n"];
    OSAppendCategory(text, "Player", OSPlayerClassNames, OSPlayerMemberNames);
    OSAppendCategory(text, "Vehicle", OSVehicleClassNames, OSVehicleMemberNames);
    OSAppendCategory(text, "Camera", OSCameraClassNames, OSCameraMemberNames);
    OSAppendCategory(text, "Weapon", OSWeaponClassNames, OSWeaponMemberNames);
    OSAppendCategory(text, "Health", OSHealthClassNames, OSHealthMemberNames);
    OSAppendCategory(text, "Money", OSMoneyClassNames, OSMoneyMemberNames);
    OSAppendCategory(text, "Account", OSAccountClassNames, OSAccountMemberNames);
    OSAppendCategory(text, "Ban", OSBanClassNames, OSBanMemberNames);

    [text appendString:@"\nMundo:\n"];
    [text appendString:[[OSWorld shared] diagnostics]];

    [text appendString:@"\nMods:\n"];
    [text appendString:[[OSMods shared] diagnostics]];

    [text appendFormat:@"\nCuenta: métodos de ban enganchados: %ld · identificadores sustituidos: %s\n",
     (long)[OSAccount shared].hookedBanMethods,
     [[OSAccount shared] identifiersOverridden] ? "sí" : "no"];

    [text appendString:@"\nAjustes activos:\n"];
    NSDictionary *snapshot = [[OSSettings shared] snapshot];
    NSArray<NSString *> *keys = [[snapshot allKeys] sortedArrayUsingSelector:@selector(compare:)];
    for (NSString *key in keys) {
        [text appendFormat:@"  %@ = %@\n", key, snapshot[key]];
    }

    return text;
}

+ (NSString *)writeReport {
    NSString *report = [self buildReport];
    NSLog(@"[OneState] Informe de depuración:\n%@", report);

    NSString *documents = [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES) firstObject];
    if (documents.length == 0) return @"";
    NSString *path = [documents stringByAppendingPathComponent:@"OneStateMenu-debug.txt"];
    NSError *error = nil;
    BOOL written = [report writeToFile:path atomically:YES encoding:NSUTF8StringEncoding error:&error];
    if (!written) {
        NSLog(@"[OneState] No se pudo escribir el informe: %@", error);
        return @"";
    }
    return path;
}

@end
