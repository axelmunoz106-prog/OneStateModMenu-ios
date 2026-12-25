#import "OSAimbot.h"

#import <QuartzCore/QuartzCore.h>
#import <float.h>
#import <math.h>

#import "OSSettings.h"
#import "OSWorld.h"

@class OSAimOverlayView;
static void OSAimDrawFrame(OSAimbot *engine, CGContextRef context, CGRect bounds);

@interface OSAimbot ()
@property (nonatomic, strong) OSAimOverlayView *overlay;
@property (nonatomic, strong) CADisplayLink *link;
@property (nonatomic, assign) CFTimeInterval lastRefresh;
@property (nonatomic, assign) BOOL drawing;
@property (nonatomic, assign) BOOL hidden;
@property (nonatomic, assign) BOOL hasSavedRotation;
@property (nonatomic, assign) void *savedTransform;
@property (nonatomic, assign) OSVec3 savedEuler;
@property (nonatomic, assign) BOOL loggedNoWorld;
@property (nonatomic, assign) BOOL loggedNoTrigger;
@end

@interface OSAimOverlayView : UIView
@property (nonatomic, weak) OSAimbot *engine;
@end

@implementation OSAimOverlayView

- (void)drawRect:(CGRect)rect {
    CGContextRef context = UIGraphicsGetCurrentContext();
    if (!context) return;
    OSAimDrawFrame(self.engine, context, self.bounds);
}

- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event {
    return NO;
}

@end

@implementation OSAimbot

+ (instancetype)shared {
    static OSAimbot *instance;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        instance = [[OSAimbot alloc] init];
    });
    return instance;
}

- (void)attachToRootView:(UIView *)rootView {
    if (self.overlay || !rootView) return;
    OSAimOverlayView *overlay = [[OSAimOverlayView alloc] initWithFrame:rootView.bounds];
    overlay.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    overlay.backgroundColor = [UIColor clearColor];
    overlay.opaque = NO;
    overlay.userInteractionEnabled = NO;
    overlay.engine = self;
    [rootView insertSubview:overlay atIndex:MIN(1, (NSInteger)rootView.subviews.count)];
    self.overlay = overlay;

    self.link = [CADisplayLink displayLinkWithTarget:self selector:@selector(tick)];
    if ([self.link respondsToSelector:@selector(setPreferredFramesPerSecond:)]) {
        self.link.preferredFramesPerSecond = 60;
    }
    [self.link addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes];
}

- (void)setHidden:(BOOL)hidden {
    self.hidden = hidden;
    self.overlay.hidden = hidden;
    if (hidden) {
        [self restoreSavedRotation];
    }
}

#pragma mark - Silencioso

- (void)restoreSavedRotation {
    if (!self.hasSavedRotation) return;
    [OSWorld.shared setEulerAngles:self.savedEuler of:self.savedTransform];
    self.hasSavedRotation = NO;
    self.savedTransform = NULL;
}

#pragma mark - Bucle

- (void)tick {
    OSSettings *settings = [OSSettings shared];
    BOOL enabled = [settings boolForKey:@"aim.enabled" defaultValue:NO];

    if (!enabled) {
        if (self.drawing) {
            self.drawing = NO;
            [self restoreSavedRotation];
            [self.overlay setNeedsDisplay];
        }
        return;
    }

    OSWorld *world = [OSWorld shared];
    if (![world prepare]) {
        if (!self.loggedNoWorld) {
            self.loggedNoWorld = YES;
            NSLog(@"[OneState] Aimbot en espera: il2cpp o las funciones de Unity no están disponibles");
        }
        return;
    }
    self.loggedNoWorld = NO;

    CFTimeInterval now = CACurrentMediaTime();
    if (now - self.lastRefresh > 0.4) {
        self.lastRefresh = now;
        [world refresh];
    }

    [self updateAimWithSettings:settings world:world];

    self.drawing = YES;
    [self.overlay setNeedsDisplay];
}

#pragma mark - Selección y apuntado

static float OSWrapDegrees(float value) {
    while (value > 180.0f) value -= 360.0f;
    while (value < -180.0f) value += 360.0f;
    return value;
}

static const char *const OSFireFields[] = {"isFiring", "IsFiring", "isShooting", "isAttacking", "isFire", "firing", "attack", NULL};
static const char *const OSAimFields[] = {"isAiming", "IsAiming", "isADS", "isAds", "aiming", "isAim", NULL};

- (BOOL)triggerActiveWithSettings:(OSSettings *)settings world:(OSWorld *)world {
    NSInteger trigger = [settings integerForKey:@"aim.trigger" defaultValue:0];
    if (trigger == 0) return YES;  // Siempre

    OSWorldEntity *localPlayer = world.localPlayer;
    if (!localPlayer) return YES;

    const char *const *names = trigger == 1 ? OSFireFields : OSAimFields;
    BOOL value = NO;
    if ([world readBool:&value fromObject:localPlayer.object names:names]) {
        return value;
    }
    if (!self.loggedNoTrigger) {
        self.loggedNoTrigger = YES;
        NSLog(@"[OneState] Aimbot: el jugador local no expone el campo de disparo/mira; se apunta siempre");
    }
    return YES;
}

- (void)updateAimWithSettings:(OSSettings *)settings world:(OSWorld *)world {
    if (![self triggerActiveWithSettings:settings world:world]) {
        [self restoreSavedRotation];
        return;
    }

    NSArray<OSWorldEntity *> *entities = world.entities;
    if (entities.count == 0) {
        [self restoreSavedRotation];
        return;
    }

    void *cameraTransform = [world cameraTransform];
    if (!cameraTransform) return;

    OSVec3 cameraPosition = [world cameraPosition];
    CGSize unitySize = [world unityScreenSize];
    CGRect bounds = self.overlay.bounds;
    if (bounds.size.width < 1.0 || bounds.size.height < 1.0) return;

    CGFloat scaleX = bounds.size.width / unitySize.width;
    CGFloat scaleY = bounds.size.height / unitySize.height;
    CGFloat centerX = CGRectGetMidX(bounds);
    CGFloat centerY = CGRectGetMidY(bounds);

    float fovRadius = (float)[settings doubleForKey:@"aim.fov" defaultValue:120.0];
    if (fovRadius < 5.0f) fovRadius = 5.0f;
    NSInteger boneIndex = [settings integerForKey:@"aim.bone" defaultValue:0];
    BOOL vehiclesPriority = [settings boolForKey:@"aim.vehicles" defaultValue:NO];
    BOOL ignoreNPC = [settings boolForKey:@"aim.ignoreNPC" defaultValue:YES];
    BOOL checkVisibility = [settings boolForKey:@"aim.visibility" defaultValue:NO];
    BOOL silent = [settings boolForKey:@"aim.silent" defaultValue:NO];
    float smooth = (float)[settings doubleForKey:@"aim.smooth" defaultValue:5.0];
    if (smooth < 1.0f) smooth = 1.0f;

    OSWorldEntity *bestPlayer = nil;
    OSVec3 bestPlayerPoint = (OSVec3){0, 0, 0};
    float bestPlayerScore = FLT_MAX;
    OSWorldEntity *bestVehicle = nil;
    OSVec3 bestVehiclePoint = (OSVec3){0, 0, 0};
    float bestVehicleScore = FLT_MAX;

    for (OSWorldEntity *entity in entities) {
        if (entity.isPlayer && entity.isLocal) continue;

        if (entity.isPlayer) {
            if (ignoreNPC && entity.hasNPCFlag && entity.isNPC) continue;
            if (world.hasLocalTeam && entity.hasTeam && entity.team == world.localTeam) continue;
        } else {
            if (!vehiclesPriority) continue;
        }

        OSVec3 position = [world positionOf:entity];
        float dx = position.x - cameraPosition.x;
        float dy = position.y - cameraPosition.y;
        float dz = position.z - cameraPosition.z;
        float distance = sqrtf(dx * dx + dy * dy + dz * dz);
        if (distance > 250.0f || distance < 1.0f) continue;

        OSBone bone = OSBoneHead;
        switch (boneIndex) {
            case 1: bone = OSBoneNeck; break;
            case 2: bone = OSBoneChest; break;
            case 3: bone = OSBonePelvis; break;
            default: bone = OSBoneHead; break;
        }
        OSVec3 aimPoint = [world aimPointOf:entity bone:bone];

        OSVec3 screen = [world worldToScreen:aimPoint];
        if (screen.z <= 0.05f) continue;

        CGFloat screenX = screen.x * scaleX;
        CGFloat screenY = bounds.size.height - screen.y * scaleY;
        float screenDistance = (float)hypot(screenX - centerX, screenY - centerY);
        if (screenDistance > fovRadius) continue;

        if (checkVisibility) {
            float length = sqrtf((aimPoint.x - cameraPosition.x) * (aimPoint.x - cameraPosition.x) +
                                 (aimPoint.y - cameraPosition.y) * (aimPoint.y - cameraPosition.y) +
                                 (aimPoint.z - cameraPosition.z) * (aimPoint.z - cameraPosition.z));
            OSVec3 checkPoint = aimPoint;
            if (length > 0.01f) {
                // Se queda un poco antes del objetivo para no chocar con su propio colisionador.
                float pull = 0.4f / length;
                checkPoint.x = aimPoint.x + (cameraPosition.x - aimPoint.x) * pull;
                checkPoint.y = aimPoint.y + (cameraPosition.y - aimPoint.y) * pull;
                checkPoint.z = aimPoint.z + (cameraPosition.z - aimPoint.z) * pull;
            }
            if (![world hasLineOfSightFrom:cameraPosition to:checkPoint]) continue;
        }

        if (entity.isPlayer) {
            if (screenDistance < bestPlayerScore) {
                bestPlayerScore = screenDistance;
                bestPlayer = entity;
                bestPlayerPoint = aimPoint;
            }
        } else {
            if (screenDistance < bestVehicleScore) {
                bestVehicleScore = screenDistance;
                bestVehicle = entity;
                bestVehiclePoint = aimPoint;
            }
        }
    }

    OSVec3 targetPoint = (OSVec3){0, 0, 0};
    BOOL hasTarget = NO;
    if (vehiclesPriority && bestVehicle) {
        targetPoint = bestVehiclePoint;
        hasTarget = YES;
    } else if (bestPlayer) {
        targetPoint = bestPlayerPoint;
        hasTarget = YES;
    } else if (bestVehicle) {
        targetPoint = bestVehiclePoint;
        hasTarget = YES;
    }

    if (!hasTarget) {
        [self restoreSavedRotation];
        return;
    }

    float dirX = targetPoint.x - cameraPosition.x;
    float dirY = targetPoint.y - cameraPosition.y;
    float dirZ = targetPoint.z - cameraPosition.z;
    float horizontal = sqrtf(dirX * dirX + dirZ * dirZ);
    if (horizontal < 0.001f) return;

    float desiredYaw = atan2f(dirX, dirZ) * 180.0f / (float)M_PI;
    float desiredPitch = -atan2f(dirY, horizontal) * 180.0f / (float)M_PI;

    if (silent) {
        // Modo silencioso: se devuelve la rotación del jugador y se aplica la
        // del objetivo solo durante este fotograma.
        if (self.hasSavedRotation && self.savedTransform == cameraTransform) {
            [world setEulerAngles:self.savedEuler of:cameraTransform];
        }
        OSVec3 current = [world eulerAnglesOf:cameraTransform];
        self.savedEuler = current;
        self.savedTransform = cameraTransform;
        self.hasSavedRotation = YES;
        [world setEulerAngles:(OSVec3){desiredPitch, desiredYaw, current.z} of:cameraTransform];
        return;
    }

    if (self.hasSavedRotation) {
        [self restoreSavedRotation];
    }

    OSVec3 current = [world eulerAnglesOf:cameraTransform];
    float deltaYaw = OSWrapDegrees(desiredYaw - current.y);
    float deltaPitch = OSWrapDegrees(desiredPitch - current.x);
    float newYaw = current.y + deltaYaw / smooth;
    float newPitch = current.x + deltaPitch / smooth;
    [world setEulerAngles:(OSVec3){newPitch, newYaw, current.z} of:cameraTransform];
}

@end

static void OSAimDrawFrame(OSAimbot *self, CGContextRef context, CGRect bounds) {
    if (!self.drawing || self.hidden) return;

    OSSettings *settings = [OSSettings shared];
    if (![settings boolForKey:@"aim.showFOV" defaultValue:YES]) return;

    float radius = (float)[settings doubleForKey:@"aim.fov" defaultValue:120.0];
    if (radius < 5.0f) radius = 5.0f;

    CGPoint center = CGPointMake(CGRectGetMidX(bounds), CGRectGetMidY(bounds));
    CGFloat alpha = (CGFloat)[settings doubleForKey:@"esp.opacity" defaultValue:0.85];
    if (alpha < 0.3) alpha = 0.3;

    CGContextSetStrokeColorWithColor(context, [UIColor colorWithRed:0.95 green:0.95 blue:1.0 alpha:0.75 * alpha].CGColor);
    CGContextSetLineWidth(context, 1.5);
    CGContextStrokeEllipseInRect(context, CGRectMake(center.x - radius, center.y - radius, radius * 2.0, radius * 2.0));

    CGContextSetFillColorWithColor(context, [UIColor colorWithRed:1.0 green:0.35 blue:0.35 alpha:0.9 * alpha].CGColor);
    CGContextFillEllipseInRect(context, CGRectMake(center.x - 2.0, center.y - 2.0, 4.0, 4.0));
}
