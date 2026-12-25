#import <UIKit/UIKit.h>
#import <objc/runtime.h>

#import "OSAccount.h"
#import "OSIL2CPP.h"
#import "OSMenuWindow.h"

static const void *OSThreeFingerKey = &OSThreeFingerKey;

/// Añade el gesto de tres dedos a una ventana de la app (no a la nuestra).
static void OSAttachThreeFingerRecognizer(UIWindow *window) {
    if (!window) return;
    if ([window isKindOfClass:[OSMenuWindow class]]) return;
    if (objc_getAssociatedObject(window, OSThreeFingerKey)) return;

    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:[OSMenuWindow shared]
                                                                         action:@selector(handleThreeFingerTap:)];
    tap.numberOfTouchesRequired = 3;
    tap.numberOfTapsRequired = 1;
    tap.cancelsTouchesInView = NO;
    tap.delaysTouchesEnded = NO;
    [window addGestureRecognizer:tap];
    objc_setAssociatedObject(window, OSThreeFingerKey, tap, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

@interface OSBootstrap : NSObject
+ (void)start;
@end

@implementation OSBootstrap

+ (void)start {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        [[NSNotificationCenter defaultCenter]
            addObserverForName:UIApplicationDidBecomeActiveNotification
                        object:nil
                         queue:[NSOperationQueue mainQueue]
                    usingBlock:^(NSNotification *note) {
                        [OSBootstrap attachToAllWindows];
                        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.0 * NSEC_PER_SEC)),
                                       dispatch_get_main_queue(), ^{
                                           [OSBootstrap installOverlay];
                                       });
                        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(8.0 * NSEC_PER_SEC)),
                                       dispatch_get_main_queue(), ^{
                                           os_il2cpp_log_status();
                                       });
                        [[OSAccount shared] startBanBypass];
                    }];

        [[NSNotificationCenter defaultCenter]
            addObserverForName:UIWindowDidBecomeKeyNotification
                        object:nil
                         queue:[NSOperationQueue mainQueue]
                    usingBlock:^(NSNotification *note) {
                        if ([note.object isKindOfClass:[UIWindow class]]) {
                            OSAttachThreeFingerRecognizer((UIWindow *)note.object);
                        }
                    }];
    });
}

+ (void)attachToAllWindows {
    for (UIWindow *window in [UIApplication sharedApplication].windows) {
        OSAttachThreeFingerRecognizer(window);
    }
}

+ (void)installOverlay {
    OSMenuWindow *overlay = [OSMenuWindow shared];
    UIWindowScene *scene = nil;
    for (UIScene *candidate in [UIApplication sharedApplication].connectedScenes) {
        if (![candidate isKindOfClass:[UIWindowScene class]]) continue;
        if (candidate.activationState == UISceneActivationStateForegroundActive) {
            scene = (UIWindowScene *)candidate;
            break;
        }
    }
    if (!scene) {
        for (UIScene *candidate in [UIApplication sharedApplication].connectedScenes) {
            if ([candidate isKindOfClass:[UIWindowScene class]]) {
                scene = (UIWindowScene *)candidate;
                break;
            }
        }
    }
    if (scene && overlay.windowScene != scene) {
        overlay.windowScene = scene;
    }
    [overlay installAndShow];
}

@end

__attribute__((constructor)) static void OSEntryPoint(void) {
    @autoreleasepool {
        // Antes del login: identificadores y limpieza de cuenta nueva.
        [[OSAccount shared] installIdentifierOverrides];
        [[OSAccount shared] applyNewAccountCleanupIfNeeded];
        dispatch_async(dispatch_get_main_queue(), ^{
            [OSBootstrap start];
        });
    }
}
