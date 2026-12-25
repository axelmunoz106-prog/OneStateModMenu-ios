#import "OSMenuWindow.h"
#import "OSAimbot.h"
#import "OSActions.h"
#import "OSControls.h"
#import "OSESP.h"
#import "OSMenuViewController.h"
#import "OSMods.h"
#import "OSSettings.h"
#import "OSSJobs.h"

@interface OSMenuWindow ()
@property (nonatomic, strong) UIButton *bubbleButton;
@property (nonatomic, strong) OSMenuViewController *menu;
@property (nonatomic, strong) UIView *panelContainer;
@property (nonatomic, strong) NSMutableDictionary<NSString *, OSControlListView *> *categoryWindows;
@property (nonatomic, assign) BOOL panelVisible;
@property (nonatomic, assign) BOOL overlayHidden;
@property (nonatomic, assign) BOOL appearanceObserved;
@property (nonatomic, strong) UIPanGestureRecognizer *bubblePan;
@end

@implementation OSMenuWindow

+ (instancetype)shared {
    static OSMenuWindow *window;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        window = [[OSMenuWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
        window.windowLevel = UIWindowLevelAlert + 20.0;
        window.backgroundColor = [UIColor clearColor];
        window.opaque = NO;
    });
    return window;
}

- (void)installAndShow {
    if (!self.rootViewController) {
        UIViewController *root = [UIViewController new];
        root.view.backgroundColor = [UIColor clearColor];
        root.view.userInteractionEnabled = YES;
        self.rootViewController = root;
    }

    [[OSESP shared] attachToRootView:self.rootViewController.view];
    [[OSAimbot shared] attachToRootView:self.rootViewController.view];
    [[OSMods shared] start];
    [[OSSJobs shared] start];

    if (!self.categoryWindows) {
        self.categoryWindows = [NSMutableDictionary dictionary];
        [OSControlListView setExtraSectionsProvider:^NSArray<OSSection *> *(NSString *tabKey) {
            return OSDynamicSectionsForTab(tabKey);
        }];
    }

    if (!self.bubbleButton) {
        UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
        button.frame = CGRectMake(0, 0, 56, 56);
        button.backgroundColor = [UIColor colorWithWhite:0.08 alpha:0.92];
        button.layer.cornerRadius = 28;
        button.layer.borderWidth = 1.0;
        button.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.22].CGColor;
        button.layer.shadowColor = [UIColor blackColor].CGColor;
        button.layer.shadowOpacity = 0.45;
        button.layer.shadowRadius = 10;
        button.layer.shadowOffset = CGSizeMake(0, 4);
        [button setTitle:@"OS" forState:UIControlStateNormal];
        [button setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        button.titleLabel.font = [UIFont systemFontOfSize:18 weight:UIFontWeightHeavy];
        [button addTarget:self action:@selector(bubbleTapped) forControlEvents:UIControlEventTouchUpInside];
        self.bubbleButton = button;

        self.bubblePan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(bubblePanned:)];
        [button addGestureRecognizer:self.bubblePan];
        [self.rootViewController.view addSubview:button];

        CGSize screen = self.bounds.size;
        self.bubbleButton.center = CGPointMake(screen.width - 44, screen.height - 130);
    }

    if (!self.menu) {
        self.menu = [OSMenuViewController new];
        __weak OSMenuWindow *weakSelf = self;
        self.menu.onClose = ^{
            [weakSelf setPanelVisible:NO animated:YES];
        };
        self.menu.onOpenTab = ^(OSTab *tab) {
            [weakSelf openTab:tab];
        };
        [self.rootViewController addChildViewController:self.menu];
        UIView *panel = self.menu.view;
        panel.translatesAutoresizingMaskIntoConstraints = NO;
        panel.alpha = 0.0;
        panel.hidden = YES;
        [self.rootViewController.view addSubview:panel];
        [self.menu didMoveToParentViewController:self.rootViewController];
        self.panelContainer = panel;

        UIView *rootView = self.rootViewController.view;
        [NSLayoutConstraint activateConstraints:@[
            [panel.centerXAnchor constraintEqualToAnchor:rootView.centerXAnchor],
            [panel.centerYAnchor constraintEqualToAnchor:rootView.centerYAnchor],
            [panel.widthAnchor constraintLessThanOrEqualToConstant:560],
            [panel.heightAnchor constraintLessThanOrEqualToConstant:640],
            [panel.leadingAnchor constraintGreaterThanOrEqualToAnchor:rootView.leadingAnchor constant:16],
            [panel.trailingAnchor constraintLessThanOrEqualToAnchor:rootView.trailingAnchor constant:-16],
            [panel.topAnchor constraintGreaterThanOrEqualToAnchor:rootView.safeAreaLayoutGuide.topAnchor constant:12],
            [panel.bottomAnchor constraintLessThanOrEqualToAnchor:rootView.safeAreaLayoutGuide.bottomAnchor constant:-12],
        ]];

        NSLayoutConstraint *width = [panel.widthAnchor constraintEqualToAnchor:rootView.widthAnchor constant:-32];
        width.priority = UILayoutPriorityDefaultHigh;
        width.active = YES;

        NSLayoutConstraint *height = [panel.heightAnchor constraintEqualToAnchor:rootView.heightAnchor constant:-96];
        height.priority = UILayoutPriorityDefaultHigh;
        height.active = YES;
    }

    self.hidden = NO;
    self.overlayHidden = NO;
    self.bubbleButton.hidden = NO;

    if (!self.appearanceObserved) {
        self.appearanceObserved = YES;
        __weak OSMenuWindow *weakSelf = self;
        [[NSNotificationCenter defaultCenter]
            addObserverForName:OSSettingsDidChangeNotification
                        object:nil
                         queue:[NSOperationQueue mainQueue]
                    usingBlock:^(NSNotification *note) {
                        NSString *key = note.userInfo[@"key"];
                        if ([key isEqualToString:@"menu.scale"] ||
                            [key isEqualToString:@"menu.opacity"] ||
                            [key isEqualToString:@"menu.accent"] || [key isEqualToString:@"*"]) {
                            [weakSelf applyMenuAppearance];
                        }
                        if ([key isEqualToString:@"menu.accent"] || [key isEqualToString:@"*"]) {
                            for (OSControlListView *window in weakSelf.categoryWindows.allValues) {
                                [window reloadValues];
                            }
                        }
                    }];
    }
}

#pragma mark - Ventanas de categoría

- (void)openTab:(OSTab *)tab {
    if (!tab || !self.rootViewController) return;
    UIView *rootView = self.rootViewController.view;
    OSControlListView *window = self.categoryWindows[tab.key];
    if (!window) {
        window = [[OSControlListView alloc] initWithTab:tab];
        __weak OSMenuWindow *weakSelf = self;
        window.onClose = ^{
            [weakSelf closeTabWithKey:tab.key];
        };
        window.onAction = ^(OSRow *row) {
            [OSActions performRow:row
                        presenter:weakSelf.rootViewController
                       completion:^(NSString *message) {
                [weakSelf showToast:message];
                for (OSControlListView *open in weakSelf.categoryWindows.allValues) {
                    [open reloadValues];
                }
            }];
        };
        self.categoryWindows[tab.key] = window;
        [rootView addSubview:window];
        [window restorePositionInBounds:rootView.bounds];
        window.alpha = 0.0;
        [UIView animateWithDuration:0.18 animations:^{
            window.alpha = 1.0;
        }];
    } else {
        [window.superview bringSubviewToFront:window];
        [window reloadValues];
    }
    [self showToast:[NSString stringWithFormat:@"%@ abierto", tab.title]];
}

- (void)closeTabWithKey:(NSString *)key {
    OSControlListView *window = self.categoryWindows[key];
    if (!window) return;
    [self.categoryWindows removeObjectForKey:key];
    [UIView animateWithDuration:0.15 animations:^{
        window.alpha = 0.0;
    } completion:^(BOOL finished) {
        [window removeFromSuperview];
    }];
}

- (void)showToast:(NSString *)message {
    if (message.length == 0) return;
    NSLog(@"[OneState] %@", message);
    [self.menu showToast:message];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    if (!self.bubbleButton) return;
    CGSize screen = self.bounds.size;
    CGPoint center = self.bubbleButton.center;
    center.x = MIN(MAX(center.x, 38), screen.width - 38);
    center.y = MIN(MAX(center.y, 60), screen.height - 60);
    self.bubbleButton.center = center;
}

- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    if (self.overlayHidden) return nil;
    UIView *view = [super hitTest:point withEvent:event];
    if (view == self.rootViewController.view) {
        // Zona vacía: el toque sigue hasta la ventana del juego.
        return nil;
    }
    return view;
}

#pragma mark - Burbuja

- (void)bubbleTapped {
    [self setPanelVisible:!self.panelVisible animated:YES];
}

- (void)bubblePanned:(UIPanGestureRecognizer *)gesture {
    UIView *button = self.bubbleButton;
    CGPoint translation = [gesture translationInView:self];
    CGPoint center = button.center;
    center.x += translation.x;
    center.y += translation.y;
    CGSize screen = self.bounds.size;
    center.x = MIN(MAX(center.x, 38), screen.width - 38);
    center.y = MIN(MAX(center.y, 60), screen.height - 60);
    button.center = center;
    [gesture setTranslation:CGPointZero inView:self];

    if (gesture.state == UIGestureRecognizerStateEnded ||
        gesture.state == UIGestureRecognizerStateCancelled) {
        CGFloat margin = 16;
        CGFloat targetX = center.x < screen.width / 2.0 ? 38 + margin : screen.width - 38 - margin;
        [UIView animateWithDuration:0.25
                              delay:0
                            options:UIViewAnimationOptionCurveEaseOut
                         animations:^{
                             button.center = CGPointMake(targetX, center.y);
                         }
                         completion:nil];
    }
}

#pragma mark - Panel

- (CGFloat)menuScale {
    double value = [[OSSettings shared] doubleForKey:@"menu.scale" defaultValue:1.0];
    if (value < 0.7) value = 0.7;
    if (value > 1.3) value = 1.3;
    return (CGFloat)value;
}

- (CGFloat)menuOpacity {
    double value = [[OSSettings shared] doubleForKey:@"menu.opacity" defaultValue:0.95];
    if (value < 0.5) value = 0.5;
    if (value > 1.0) value = 1.0;
    return (CGFloat)value;
}

- (CGAffineTransform)scaledTransform:(CGFloat)factor {
    CGFloat scale = [self menuScale] * factor;
    return CGAffineTransformMakeScale(scale, scale);
}

/// Aplica escala y opacidad del menú cuando cambian sus ajustes.
- (void)applyMenuAppearance {
    if (self.panelVisible) {
        self.panelContainer.transform = [self scaledTransform:1.0];
        self.panelContainer.alpha = [self menuOpacity];
    }
    [self.menu reloadFromSettings];
}

- (void)setPanelVisible:(BOOL)visible animated:(BOOL)animated {
    if (visible == self.panelVisible) return;
    self.panelVisible = visible;

    if (visible) {
        [self.menu reloadFromSettings];
        self.panelContainer.hidden = NO;
        self.panelContainer.transform = [self scaledTransform:0.94];
        [UIView animateWithDuration:animated ? 0.22 : 0.0
                              delay:0
                            options:UIViewAnimationOptionCurveEaseOut
                         animations:^{
                             self.panelContainer.alpha = [self menuOpacity];
                             self.panelContainer.transform = [self scaledTransform:1.0];
                         }
                         completion:nil];
    } else {
        [self.menu.view endEditing:YES];
        [UIView animateWithDuration:animated ? 0.18 : 0.0
                              delay:0
                            options:UIViewAnimationOptionCurveEaseIn
                         animations:^{
                             self.panelContainer.alpha = 0.0;
                             self.panelContainer.transform = [self scaledTransform:0.94];
                         }
                         completion:^(BOOL finished) {
                             if (!self.panelVisible) self.panelContainer.hidden = YES;
                         }];
    }
}

#pragma mark - Tres dedos

- (void)handleThreeFingerTap:(UIGestureRecognizer *)recognizer {
    if (![[OSSettings shared] boolForKey:@"menu.threeFinger" defaultValue:YES]) return;
    [self toggleVisibility];
}

- (void)toggleVisibility {
    self.overlayHidden = !self.overlayHidden;
    [[OSESP shared] setHidden:self.overlayHidden];
    [[OSAimbot shared] setHidden:self.overlayHidden];
    if (self.overlayHidden) {
        self.bubbleButton.hidden = YES;
        self.panelContainer.hidden = YES;
        for (OSControlListView *window in self.categoryWindows.allValues) {
            window.hidden = YES;
        }
    } else {
        self.bubbleButton.hidden = NO;
        self.panelContainer.hidden = !self.panelVisible;
        for (OSControlListView *window in self.categoryWindows.allValues) {
            window.hidden = NO;
        }
    }
}

@end
