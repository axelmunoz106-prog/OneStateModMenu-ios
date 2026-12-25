#import "OSActions.h"

#import "OSAccount.h"
#import "OSDebugReport.h"
#import "OSMods.h"
#import "OSSettings.h"
#import "OSSJobs.h"
#import "OSVehicleSpawner.h"

static OSRow *OSMakeButton(NSString *key, NSString *title, NSString *subtitle, NSString *action) {
    OSRow *row = [OSRow new];
    row.kind = OSRowKindButton;
    row.key = key;
    row.title = title;
    row.subtitle = subtitle ?: @"";
    row.action = action;
    return row;
}

NSArray<OSSection *> *OSDynamicSectionsForTab(NSString *tabKey) {
    NSMutableArray<OSSection *> *sections = [NSMutableArray array];

    if ([tabKey isEqualToString:@"account"]) {
        NSArray<OSAccountKeychainEntry *> *entries = [[OSAccount shared] keychainEntries];
        OSSection *section = [OSSection new];
        section.title = @"Claves del keychain";
        NSMutableArray<OSRow *> *rows = [NSMutableArray array];
        [rows addObject:OSMakeButton(@"account.refreshKeychain", @"Actualizar lista del keychain",
                                     [NSString stringWithFormat:@"%lu claves guardadas", (unsigned long)entries.count],
                                     @"refreshKeychain")];
        NSInteger limit = MIN((NSInteger)entries.count, 40);
        for (NSInteger i = 0; i < limit; i++) {
            OSAccountKeychainEntry *entry = entries[i];
            [rows addObject:OSMakeButton([NSString stringWithFormat:@"account.keychain.%ld", (long)i],
                                         entry.account.length > 0 ? entry.account : @"(sin cuenta)",
                                         entry.service.length > 0 ? entry.service : @"sin servicio",
                                         [NSString stringWithFormat:@"deleteKeychain:%ld", (long)i])];
        }
        section.rows = rows;
        [sections addObject:section];
    }

    if ([tabKey isEqualToString:@"settings"]) {
        NSArray<NSString *> *profiles = [[OSSettings shared] profileNames];
        OSSection *section = [OSSection new];
        section.title = @"Perfiles";
        NSMutableArray<OSRow *> *rows = [NSMutableArray array];
        [rows addObject:OSMakeButton(@"profile.save", @"Guardar perfil actual…",
                                     [NSString stringWithFormat:@"%lu perfiles guardados", (unsigned long)profiles.count],
                                     @"saveProfile")];
        for (NSString *name in profiles) {
            [rows addObject:OSMakeButton([@"profile." stringByAppendingString:name], name, @"Cargar perfil",
                                         [@"loadProfile:" stringByAppendingString:name])];
        }
        if (profiles.count > 0) {
            [rows addObject:OSMakeButton(@"profile.deleteAll", @"Borrar todos los perfiles", @"", @"deleteProfiles")];
        }
        section.rows = rows;
        [sections addObject:section];
    }

    return sections;
}

@implementation OSActions

+ (void)promptNumberWithTitle:(NSString *)title
                      message:(NSString *)message
                    presenter:(UIViewController *)presenter
                    onConfirm:(void (^)(double value))onConfirm {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:title
                                                                   message:message
                                                            preferredStyle:UIAlertControllerStyleAlert];
    [alert addTextFieldWithConfigurationHandler:^(UITextField *textField) {
        textField.keyboardType = UIKeyboardTypeNumbersAndPunctuation;
        textField.placeholder = @"Valor";
        textField.textAlignment = NSTextAlignmentCenter;
    }];
    [alert addAction:[UIAlertAction actionWithTitle:@"Cancelar" style:UIAlertActionStyleCancel handler:nil]];
    [alert addAction:[UIAlertAction actionWithTitle:@"Aplicar" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        NSString *text = [alert.textFields.firstObject.text ?: @"" stringByTrimmingCharactersInSet:
                          [NSCharacterSet whitespaceAndNewlineCharacterSet]];
        onConfirm(text.doubleValue);
    }]];
    [presenter presentViewController:alert animated:YES completion:nil];
}

+ (void)promptTeleport:(UIViewController *)presenter completion:(void (^)(NSString *))completion {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Teletransporte"
                                                                   message:@"Coordenadas del mundo (X, Y, Z)"
                                                            preferredStyle:UIAlertControllerStyleAlert];
    for (NSString *placeholder in @[@"X", @"Y", @"Z"]) {
        [alert addTextFieldWithConfigurationHandler:^(UITextField *textField) {
            textField.keyboardType = UIKeyboardTypeNumbersAndPunctuation;
            textField.placeholder = placeholder;
            textField.textAlignment = NSTextAlignmentCenter;
        }];
    }
    [alert addAction:[UIAlertAction actionWithTitle:@"Cancelar" style:UIAlertActionStyleCancel handler:nil]];
    [alert addAction:[UIAlertAction actionWithTitle:@"Ir" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        double x = [alert.textFields[0].text ?: @"0" doubleValue];
        double y = [alert.textFields[1].text ?: @"0" doubleValue];
        double z = [alert.textFields[2].text ?: @"0" doubleValue];
        BOOL ok = [[OSMods shared] teleportToX:(float)x y:(float)y z:(float)z];
        completion(ok ? [NSString stringWithFormat:@"Teletransporte a %.1f, %.1f, %.1f", x, y, z]
                      : @"No se encontró el jugador local");
    }]];
    [presenter presentViewController:alert animated:YES completion:nil];
}

+ (void)promptSaveProfile:(UIViewController *)presenter completion:(void (^)(NSString *))completion {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Guardar perfil"
                                                                   message:@"Ponle un nombre a la configuración actual"
                                                            preferredStyle:UIAlertControllerStyleAlert];
    [alert addTextFieldWithConfigurationHandler:^(UITextField *textField) {
        textField.placeholder = @"Nombre del perfil";
        textField.autocapitalizationType = UITextAutocapitalizationTypeNone;
    }];
    [alert addAction:[UIAlertAction actionWithTitle:@"Cancelar" style:UIAlertActionStyleCancel handler:nil]];
    [alert addAction:[UIAlertAction actionWithTitle:@"Guardar" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        NSString *name = alert.textFields.firstObject.text ?: @"";
        BOOL ok = [[OSSettings shared] saveCurrentAsProfile:name];
        completion(ok ? [NSString stringWithFormat:@"Perfil guardado: %@", name] : @"Nombre vacío");
    }]];
    [presenter presentViewController:alert animated:YES completion:nil];
}

+ (void)performRow:(OSRow *)row
         presenter:(UIViewController *)presenter
        completion:(void (^)(NSString *message))completion {
    NSString *action = row.action ?: @"";

    if ([action hasPrefix:@"spawnVehicle:"]) {
        NSString *name = [action substringFromIndex:[@"spawnVehicle:" length]];
        [[OSVehicleSpawner shared] requestSpawnWithName:name];
        completion([NSString stringWithFormat:@"Vehículo solicitado: %@", name]);
        return;
    }
    if ([action isEqualToString:@"resetSettings"]) {
        [[OSSettings shared] resetAll];
        completion(@"Ajustes restablecidos");
        return;
    }
    if ([action isEqualToString:@"about"]) {
        completion(@"One State Mod Menu 1.0.0");
        return;
    }
    if ([action isEqualToString:@"teleportMarker"]) {
        BOOL done = [[OSMods shared] teleportToMarker];
        completion(done ? @"Teletransporte al marcador" : @"No se encontró el marcador");
        return;
    }
    if ([action isEqualToString:@"clearKeychain"]) {
        [[OSAccount shared] clearKeychain];
        completion(@"Keychain limpiado");
        return;
    }
    if ([action isEqualToString:@"clearDefaults"]) {
        [[OSAccount shared] clearDefaults];
        completion(@"NSUserDefaults borrado");
        return;
    }
    if ([action isEqualToString:@"clearCaches"]) {
        [[OSAccount shared] clearCachesAndCookies];
        completion(@"Cachés y cookies borradas");
        return;
    }
    if ([action isEqualToString:@"clearGroups"]) {
        [[OSAccount shared] clearGroupContainers];
        completion(@"Contenedores de grupo borrados");
        return;
    }
    if ([action isEqualToString:@"randomizeIDs"]) {
        [[OSAccount shared] randomizeIdentifiers];
        completion(@"Identificadores aleatorizados");
        return;
    }
    if ([action isEqualToString:@"refreshKeychain"]) {
        completion(@"Lista del keychain actualizada");
        return;
    }
    if ([action hasPrefix:@"deleteKeychain:"]) {
        NSInteger index = [[action substringFromIndex:[@"deleteKeychain:" length]] integerValue];
        NSArray<OSAccountKeychainEntry *> *entries = [[OSAccount shared] keychainEntries];
        if (index >= 0 && index < (NSInteger)entries.count) {
            OSAccountKeychainEntry *entry = entries[index];
            [[OSAccount shared] deleteKeychainEntry:entry];
            completion([NSString stringWithFormat:@"Clave borrada: %@", entry.account]);
        } else {
            completion(@"La clave ya no existe");
        }
        return;
    }
    if ([action isEqualToString:@"saveProfile"]) {
        if (!presenter) {
            completion(@"No hay ventana para el diálogo");
            return;
        }
        [self promptSaveProfile:presenter completion:completion];
        return;
    }
    if ([action hasPrefix:@"loadProfile:"]) {
        NSString *name = [action substringFromIndex:[@"loadProfile:" length]];
        BOOL ok = [[OSSettings shared] loadProfileNamed:name];
        completion(ok ? [NSString stringWithFormat:@"Perfil cargado: %@", name] : @"No se encontró el perfil");
        return;
    }
    if ([action isEqualToString:@"deleteProfiles"]) {
        [[OSSettings shared] deleteAllProfiles];
        completion(@"Perfiles borrados");
        return;
    }
    if ([action isEqualToString:@"debugReport"]) {
        NSString *path = [OSDebugReport writeReport];
        completion(path.length > 0 ? [NSString stringWithFormat:@"Informe guardado: %@", path.lastPathComponent]
                                   : @"No se pudo guardar el informe");
        return;
    }
    if ([action isEqualToString:@"teleportCoords"]) {
        if (!presenter) {
            completion(@"No hay ventana para el diálogo");
            return;
        }
        [self promptTeleport:presenter completion:completion];
        return;
    }
    if ([action isEqualToString:@"setMoney"] || [action isEqualToString:@"setLevel"] || [action isEqualToString:@"setXP"]) {
        NSString *title = [action isEqualToString:@"setMoney"] ? @"Dinero" : ([action isEqualToString:@"setLevel"] ? @"Nivel" : @"XP");
        NSString *missing = [action isEqualToString:@"setMoney"] ? @"No se encontró el campo de dinero"
                            : ([action isEqualToString:@"setLevel"] ? @"No se encontró el campo de nivel" : @"No se encontró el campo de XP");
        [self promptNumberWithTitle:title
                            message:@"Se escribe en el jugador local; puede sincronizarse con el servidor"
                          presenter:presenter
                          onConfirm:^(double value) {
            BOOL ok = NO;
            if ([action isEqualToString:@"setMoney"]) ok = [[OSMods shared] setMoney:value];
            else if ([action isEqualToString:@"setLevel"]) ok = [[OSMods shared] setLevel:value];
            else ok = [[OSMods shared] setXP:value];
            completion(ok ? [NSString stringWithFormat:@"%@: %.0f (sincroniza con el servidor)", title, value] : missing);
        }];
        return;
    }
    if ([action isEqualToString:@"unlockItems"]) {
        BOOL ok = [[OSMods shared] unlockAllItems];
        completion(ok ? @"Objetos desbloqueados (sincroniza con el servidor)" : @"No se encontró método para desbloquear");
        return;
    }
    if ([action isEqualToString:@"jobsScan"]) {
        completion([NSString stringWithFormat:@"Puntos: %@", [[OSSJobs shared] scanSummary]]);
        return;
    }
    completion(@"Acción sin conectar");
}

@end
