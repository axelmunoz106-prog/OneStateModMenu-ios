#import "OSESP.h"

#import <QuartzCore/QuartzCore.h>
#import <math.h>
#import <string.h>

#import "Generated/GameNames.h"
#import "OSIL2CPP.h"
#import "OSSettings.h"

typedef struct {
    float x;
    float y;
    float z;
} OSVec3;

typedef struct {
    void *klass;
    long nameOffset;
    long healthOffset;
    long maxHealthOffset;
    long teamOffset;
    long localOffset;
    BOOL isPlayer;
} OSTargetClass;

static const int OSMaxTargetClasses = 24;
static OSTargetClass gTargetClasses[24];
static int gTargetClassCount = 0;

// Funciones de Unity resueltas desde il2cpp.
static BOOL gApiResolved = NO;
static void *(*gGetMainCamera)(void) = NULL;
static OSVec3 (*gWorldToScreen)(void *, OSVec3) = NULL;
static OSVec3 (*gTransformPosition)(void *) = NULL;
static void *(*gGetTransform)(void *) = NULL;
static void *(*gGetObjectName)(void *) = NULL;
static void *(*gFindObjectsOfType)(void *) = NULL;
static int32_t (*gScreenWidth)(void) = NULL;
static int32_t (*gScreenHeight)(void) = NULL;

static const char *const OSHealthFields[] = {"health", "Health", "hp", "HP", "_health", "currentHealth", "CurrentHealth", NULL};
static const char *const OSMaxHealthFields[] = {"maxHealth", "MaxHealth", "_maxHealth", "maxHp", "MaxHp", NULL};
static const char *const OSTeamFields[] = {"team", "Team", "teamId", "TeamId", "faction", "Faction", "factionId", "FactionId", "side", NULL};
static const char *const OSLocalFields[] = {"isLocal", "IsLocal", "isLocalPlayer", "IsLocalPlayer", "isMine", "IsMine", "isOwner", "localPlayer", NULL};
static const char *const OSNameFields[] = {"nickname", "Nickname", "nickName", "playerName", "PlayerName", "name", "Name", "username", "UserName", NULL};

// Clases extra que el dump mostró como componentes de escena del juego.
static const char *const OSExtraPlayerClasses[] = {"CharacterBody", "PedView", "Ped", "PlayerView", NULL};
static const char *const OSExtraVehicleClasses[] = {"VehicleView", "VehicleBody", "VehicleGraphics", NULL};

@interface OSEntity : NSObject
@property (nonatomic, assign) void *object;
@property (nonatomic, assign) void *transform;
@property (nonatomic, assign) OSTargetClass *info;
@end

@implementation OSEntity
@end

@class OSESPOverlayView;
static void OSESPDrawFrame(OSESP *engine, CGContextRef context, CGRect bounds);

@interface OSESP ()
@property (nonatomic, strong) OSESPOverlayView *overlay;
@property (nonatomic, strong) CADisplayLink *link;
@property (nonatomic, copy) NSArray<OSEntity *> *targets;
@property (nonatomic, assign) CFTimeInterval lastRefresh;
@property (nonatomic, assign) BOOL drawing;
@property (nonatomic, assign) BOOL hidden;
@property (nonatomic, assign) BOOL hasLocalTeam;
@property (nonatomic, assign) int32_t localTeam;
@end

@interface OSESPOverlayView : UIView
@property (nonatomic, weak) OSESP *engine;
@end

@implementation OSESPOverlayView

- (void)drawRect:(CGRect)rect {
    CGContextRef context = UIGraphicsGetCurrentContext();
    if (!context) return;
    OSESPDrawFrame(self.engine, context, self.bounds);
}

- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event {
    return NO;
}

@end

@implementation OSESP

+ (instancetype)shared {
    static OSESP *instance;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        instance = [[OSESP alloc] init];
    });
    return instance;
}

#pragma mark - API de Unity

static void *OSMethodPointer(const char *className, const char *methodName, int argc) {
    void *klass = os_il2cpp_class_any_namespace(className);
    if (!klass) return NULL;
    return os_il2cpp_method_pointer(klass, methodName, argc);
}

static BOOL OSResolveUnityApi(void) {
    if (gApiResolved) return YES;
    if (!os_il2cpp_available()) return NO;

    void *cameraClass = os_il2cpp_class_any_namespace("Camera");
    void *transformClass = os_il2cpp_class_any_namespace("Transform");
    void *componentClass = os_il2cpp_class_any_namespace("Component");
    void *objectClass = os_il2cpp_class_any_namespace("Object");
    void *screenClass = os_il2cpp_class_any_namespace("Screen");

    if (cameraClass) {
        gGetMainCamera = (void *(*)(void))os_il2cpp_method_pointer(cameraClass, "get_main", 0);
        gWorldToScreen = (OSVec3 (*)(void *, OSVec3))os_il2cpp_method_pointer(cameraClass, "WorldToScreenPoint", 1);
    }
    if (transformClass) {
        gTransformPosition = (OSVec3 (*)(void *))os_il2cpp_method_pointer(transformClass, "get_position", 0);
    }
    if (componentClass) {
        gGetTransform = (void *(*)(void *))os_il2cpp_method_pointer(componentClass, "get_transform", 0);
    }
    if (objectClass) {
        gGetObjectName = (void *(*)(void *))os_il2cpp_method_pointer(objectClass, "get_name", 0);
        gFindObjectsOfType = (void *(*)(void *))os_il2cpp_method_pointer(objectClass, "FindObjectsOfType", 1);
        if (!gFindObjectsOfType) {
            gFindObjectsOfType = (void *(*)(void *))os_il2cpp_method_pointer(objectClass, "FindObjectsOfTypeAll", 1);
        }
    }
    if (screenClass) {
        gScreenWidth = (int32_t (*)(void))os_il2cpp_method_pointer(screenClass, "get_width", 0);
        gScreenHeight = (int32_t (*)(void))os_il2cpp_method_pointer(screenClass, "get_height", 0);
    }
    if (!gScreenWidth) {
        gScreenWidth = (int32_t (*)(void))os_il2cpp_resolve_icall("UnityEngine.Screen::get_width");
        gScreenHeight = (int32_t (*)(void))os_il2cpp_resolve_icall("UnityEngine.Screen::get_height");
    }
    if (!gGetMainCamera) {
        gGetMainCamera = (void *(*)(void))os_il2cpp_resolve_icall("UnityEngine.Camera::get_main");
    }

    gApiResolved = gGetMainCamera && gWorldToScreen && gTransformPosition && gGetTransform && gFindObjectsOfType;
    if (!gApiResolved) {
        NSLog(@"[OneState] ESP: faltan funciones de Unity (cam=%d w2s=%d pos=%d tr=%d find=%d)",
              gGetMainCamera != NULL, gWorldToScreen != NULL, gTransformPosition != NULL,
              gGetTransform != NULL, gFindObjectsOfType != NULL);
    }
    return gApiResolved;
}

static BOOL OSIsUnityComponent(void *klass) {
    void *parent = klass;
    for (int i = 0; i < 12 && parent; i++) {
        const char *name = os_il2cpp_class_name(parent);
        if (name && (strcmp(name, "Component") == 0 || strcmp(name, "MonoBehaviour") == 0)) return YES;
        parent = os_il2cpp_class_parent(parent);
    }
    return NO;
}

static long OSFindField(void *klass, const char *const *names) {
    for (int i = 0; names[i]; i++) {
        long offset = os_il2cpp_field_offset(klass, names[i]);
        if (offset >= 0) return offset;
    }
    return -1;
}

static void OSAddTargetClass(void *klass, BOOL isPlayer) {
    if (!klass || gTargetClassCount >= OSMaxTargetClasses) return;
    for (int i = 0; i < gTargetClassCount; i++) {
        if (gTargetClasses[i].klass == klass) return;
    }
    OSTargetClass info;
    memset(&info, 0, sizeof(info));
    info.klass = klass;
    info.isPlayer = isPlayer;
    info.nameOffset = OSFindField(klass, OSNameFields);
    info.healthOffset = OSFindField(klass, OSHealthFields);
    info.maxHealthOffset = OSFindField(klass, OSMaxHealthFields);
    info.teamOffset = OSFindField(klass, OSTeamFields);
    info.localOffset = OSFindField(klass, OSLocalFields);
    gTargetClasses[gTargetClassCount++] = info;
}

static void OSCollectTargetClasses(const char *const *generated, const char *const *extras, BOOL isPlayer) {
    // Solo los primeros nombres de cada lista: buscar cada nombre recorre todas
    // las clases del juego y se hace en el hilo principal.
    for (int i = 0; generated[i] && i < 8; i++) {
        void *klass = os_il2cpp_class_any_namespace(generated[i]);
        if (klass && OSIsUnityComponent(klass)) {
            OSAddTargetClass(klass, isPlayer);
        }
    }
    for (int i = 0; extras[i]; i++) {
        void *klass = os_il2cpp_class_any_namespace(extras[i]);
        if (klass && OSIsUnityComponent(klass)) {
            OSAddTargetClass(klass, isPlayer);
        }
    }
}

static NSString *OSReadString(void *stringObject) {
    if (!stringObject) return nil;
    // Il2CppString: cabecera de 16 bytes, longitud int32 en 16, caracteres en 20.
    int32_t length = *(int32_t *)((char *)stringObject + 16);
    if (length <= 0 || length > 48) return nil;
    const uint16_t *chars = (const uint16_t *)((char *)stringObject + 20);
    unichar buffer[48];
    for (int32_t i = 0; i < length; i++) buffer[i] = (unichar)chars[i];
    return [NSString stringWithCharacters:buffer length:(NSUInteger)length];
}

static BOOL OSReadFloat(void *object, long offset, float *out) {
    if (!object || offset < 0) return NO;
    float value = *(float *)((char *)object + offset);
    if (isnan(value) || isinf(value) || value < -100000.0f || value > 1000000.0f) return NO;
    *out = value;
    return YES;
}

static BOOL OSReadInt(void *object, long offset, int32_t *out) {
    if (!object || offset < 0) return NO;
    *out = *(int32_t *)((char *)object + offset);
    return YES;
}

static BOOL OSReadBool(void *object, long offset) {
    if (!object || offset < 0) return NO;
    return *(uint8_t *)((char *)object + offset) != 0;
}

#pragma mark - Montaje

- (void)attachToRootView:(UIView *)rootView {
    if (self.overlay || !rootView) return;
    OSESPOverlayView *overlay = [[OSESPOverlayView alloc] initWithFrame:rootView.bounds];
    overlay.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    overlay.backgroundColor = [UIColor clearColor];
    overlay.opaque = NO;
    overlay.userInteractionEnabled = NO;
    overlay.engine = self;
    [rootView insertSubview:overlay atIndex:0];
    self.overlay = overlay;

    self.link = [CADisplayLink displayLinkWithTarget:self selector:@selector(tick)];
    if ([self.link respondsToSelector:@selector(setPreferredFramesPerSecond:)]) {
        self.link.preferredFramesPerSecond = 30;
    }
    [self.link addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes];
}

- (void)setHidden:(BOOL)hidden {
    self.hidden = hidden;
    self.overlay.hidden = hidden;
}

#pragma mark - Bucle

- (void)tick {
    OSSettings *settings = [OSSettings shared];
    BOOL enabled = [settings boolForKey:@"esp.enabled" defaultValue:NO];

    if (!enabled) {
        if (self.drawing) {
            self.drawing = NO;
            self.targets = @[];
            [self.overlay setNeedsDisplay];
        }
        return;
    }

    if (!OSResolveUnityApi()) return;

    CFTimeInterval now = CACurrentMediaTime();
    if (now - self.lastRefresh > 0.4) {
        self.lastRefresh = now;
        [self refreshTargets];
    }

    self.drawing = YES;
    [self.overlay setNeedsDisplay];
}

- (void)refreshTargets {
    static BOOL collected = NO;
    if (!collected) {
        collected = YES;
        OSCollectTargetClasses(OSPlayerClassNames, OSExtraPlayerClasses, YES);
        OSCollectTargetClasses(OSVehicleClassNames, OSExtraVehicleClasses, NO);
        NSLog(@"[OneState] ESP: %d clases de escena encontradas", gTargetClassCount);
    }

    NSMutableArray<OSEntity *> *found = [NSMutableArray array];
    BOOL hasLocalTeam = NO;
    int32_t localTeam = 0;

    for (int i = 0; i < gTargetClassCount; i++) {
        OSTargetClass *info = &gTargetClasses[i];
        void *type = os_il2cpp_type_object(info->klass);
        if (!type || !gFindObjectsOfType) continue;

        void *array = gFindObjectsOfType(type);
        int count = os_il2cpp_array_length(array);
        if (count <= 0) continue;
        if (count > 256) count = 256;

        for (int j = 0; j < count; j++) {
            void *object = os_il2cpp_array_get(array, j);
            if (!object) continue;
            void *transform = gGetTransform ? gGetTransform(object) : NULL;
            if (!transform) continue;

            OSEntity *entity = [OSEntity new];
            entity.object = object;
            entity.transform = transform;
            entity.info = info;
            [found addObject:entity];

            if (info->isPlayer && info->localOffset >= 0 && OSReadBool(object, info->localOffset) && info->teamOffset >= 0) {
                int32_t team = 0;
                if (OSReadInt(object, info->teamOffset, &team)) {
                    hasLocalTeam = YES;
                    localTeam = team;
                }
            }
        }
    }

    self.targets = found;
    self.hasLocalTeam = hasLocalTeam;
    self.localTeam = localTeam;
}

@end

#pragma mark - Dibujo

static void OSESPDrawFrame(OSESP *self, CGContextRef context, CGRect bounds) {
    if (!self.drawing || self.hidden) return;

    OSSettings *settings = [OSSettings shared];
    CGFloat alpha = (CGFloat)[settings doubleForKey:@"esp.opacity" defaultValue:0.85];
    if (alpha < 0.05) alpha = 0.05;
    float maxDistance = (float)[settings doubleForKey:@"esp.maxDistance" defaultValue:150.0];
    if (maxDistance < 5.0f) maxDistance = 5.0f;

    BOOL showBoxes = [settings boolForKey:@"esp.boxes" defaultValue:YES];
    BOOL showNames = [settings boolForKey:@"esp.names" defaultValue:YES];
    BOOL showHealth = [settings boolForKey:@"esp.health" defaultValue:YES];
    BOOL showDistance = [settings boolForKey:@"esp.distance" defaultValue:YES];
    BOOL showSkeleton = [settings boolForKey:@"esp.skeleton" defaultValue:NO];
    BOOL showSnaplines = [settings boolForKey:@"esp.snaplines" defaultValue:NO];
    BOOL enemiesOnly = [settings boolForKey:@"esp.enemiesOnly" defaultValue:YES];
    BOOL showVehicles = [settings boolForKey:@"esp.vehicles" defaultValue:NO];
    BOOL showVehicleNames = [settings boolForKey:@"esp.vehicleNames" defaultValue:YES];

    void *camera = gGetMainCamera ? gGetMainCamera() : NULL;
    if (!camera) return;
    void *cameraTransform = gGetTransform ? gGetTransform(camera) : NULL;
    if (!cameraTransform) return;
    OSVec3 cameraPosition = gTransformPosition(cameraTransform);

    float unityWidth = gScreenWidth ? (float)gScreenWidth() : 0.0f;
    float unityHeight = gScreenHeight ? (float)gScreenHeight() : 0.0f;
    if (unityWidth < 1.0f || unityHeight < 1.0f) {
        unityWidth = (float)bounds.size.width;
        unityHeight = (float)bounds.size.height;
    }
    CGFloat scaleX = bounds.size.width / unityWidth;
    CGFloat scaleY = bounds.size.height / unityHeight;

    UIColor *enemyColor = [UIColor colorWithRed:1.00 green:0.28 blue:0.32 alpha:alpha];
    UIColor *teamColor = [UIColor colorWithRed:0.22 green:0.90 blue:0.52 alpha:alpha];
    UIColor *vehicleColor = [UIColor colorWithRed:0.45 green:0.82 blue:1.00 alpha:alpha];
    UIColor *shadowColor = [UIColor colorWithWhite:0.0 alpha:0.65 * alpha];

    NSDictionary *textAttributes = @{
        NSFontAttributeName : [UIFont systemFontOfSize:11 weight:UIFontWeightHeavy],
        NSForegroundColorAttributeName : [UIColor colorWithWhite:1.0 alpha:alpha],
    };

    NSMutableArray<NSValue *> *drawnVehicles = [NSMutableArray array];
    CGPoint center = CGPointMake(CGRectGetMidX(bounds), CGRectGetMidY(bounds));

    for (OSEntity *entity in self.targets) {
        OSTargetClass *info = entity.info;
        if (!info) continue;
        if (!info->isPlayer && !showVehicles) continue;

        OSVec3 position = gTransformPosition(entity.transform);
        float dx = position.x - cameraPosition.x;
        float dy = position.y - cameraPosition.y;
        float dz = position.z - cameraPosition.z;
        float distance = sqrtf(dx * dx + dy * dy + dz * dz);
        if (distance > maxDistance || distance < 0.5f) continue;

        OSVec3 top = position;
        top.y += info->isPlayer ? 1.8f : 1.6f;

        OSVec3 feetScreen = gWorldToScreen(camera, position);
        OSVec3 topScreen = gWorldToScreen(camera, top);
        if (feetScreen.z <= 0.05f || topScreen.z <= 0.05f) continue;

        CGFloat feetX = feetScreen.x * scaleX;
        CGFloat feetY = bounds.size.height - feetScreen.y * scaleY;
        CGFloat topY = bounds.size.height - topScreen.y * scaleY;
        CGFloat boxHeight = fabs(feetY - topY);
        if (boxHeight < 6.0 || boxHeight > bounds.size.height * 1.5) continue;
        if (feetX < -80 || feetX > bounds.size.width + 80) continue;

        if (!info->isPlayer) {
            // Evita dibujar varias veces el mismo vehículo (una por rueda).
            BOOL duplicate = NO;
            for (NSValue *value in drawnVehicles) {
                CGPoint other = value.CGPointValue;
                if (fabs(other.x - feetX) < 24.0 && fabs(other.y - feetY) < 24.0) {
                    duplicate = YES;
                    break;
                }
            }
            if (duplicate) continue;
            [drawnVehicles addObject:[NSValue valueWithCGPoint:CGPointMake(feetX, feetY)]];

            if (showVehicleNames || showDistance) {
                NSMutableString *label = [NSMutableString string];
                if (showVehicleNames && gGetObjectName) {
                    NSString *name = OSReadString(gGetObjectName(entity.object));
                    if (name.length > 0) [label appendString:name];
                }
                if (showDistance) {
                    if (label.length > 0) [label appendString:@" "];
                    [label appendFormat:@"%.0fm", distance];
                }
                if (label.length > 0) {
                    CGSize textSize = [label sizeWithAttributes:textAttributes];
                    CGRect textRect = CGRectMake(feetX - textSize.width / 2.0, feetY - 4.0, textSize.width, textSize.height);
                    CGContextSetFillColorWithColor(context, shadowColor.CGColor);
                    CGContextFillRect(context, CGRectInset(textRect, -3.0, -1.0));
                    [label drawInRect:textRect withAttributes:textAttributes];
                }
            }
            continue;
        }

        // --- Jugador ---
        UIColor *color = enemyColor;
        BOOL isEnemy = YES;
        if (info->teamOffset >= 0 && self.hasLocalTeam) {
            int32_t team = 0;
            if (OSReadInt(entity.object, info->teamOffset, &team)) {
                isEnemy = (team != self.localTeam);
                color = isEnemy ? enemyColor : teamColor;
            }
        }
        if (info->localOffset >= 0 && OSReadBool(entity.object, info->localOffset)) {
            // Es el jugador local: no se dibuja ESP sobre uno mismo.
            continue;
        }
        if (enemiesOnly && !isEnemy) continue;

        CGFloat boxWidth = boxHeight * 0.55;
        if (boxWidth < 6.0) boxWidth = 6.0;
        CGRect box = CGRectMake(feetX - boxWidth / 2.0, topY, boxWidth, boxHeight);
        if (CGRectGetMaxY(box) < 0 || CGRectGetMinY(box) > bounds.size.height) continue;

        if (showSnaplines) {
            CGContextSetStrokeColorWithColor(context, color.CGColor);
            CGContextSetLineWidth(context, 1.0);
            CGContextMoveToPoint(context, center.x, bounds.size.height);
            CGContextAddLineToPoint(context, feetX, feetY);
            CGContextStrokePath(context);
        }

        if (showBoxes && !showSkeleton) {
            CGContextSetStrokeColorWithColor(context, color.CGColor);
            CGContextSetLineWidth(context, 1.5);
            CGContextStrokeRect(context, box);
        }

        if (showSkeleton) {
            // Figura de palo proporcional a la caja.
            CGContextSetStrokeColorWithColor(context, color.CGColor);
            CGContextSetLineWidth(context, 1.5);
            CGFloat headRadius = boxWidth * 0.22;
            CGFloat headCenterY = CGRectGetMinY(box) + headRadius + 2.0;
            CGContextStrokeEllipseInRect(context, CGRectMake(feetX - headRadius, headCenterY - headRadius, headRadius * 2, headRadius * 2));
            CGFloat neckY = headCenterY + headRadius;
            CGFloat hipY = CGRectGetMinY(box) + boxHeight * 0.58;
            CGFloat shoulderY = CGRectGetMinY(box) + boxHeight * 0.22;
            CGFloat armSpan = boxWidth * 0.45;
            CGContextMoveToPoint(context, feetX, neckY);
            CGContextAddLineToPoint(context, feetX, hipY);
            CGContextMoveToPoint(context, feetX - armSpan, shoulderY + boxHeight * 0.16);
            CGContextAddLineToPoint(context, feetX, shoulderY);
            CGContextAddLineToPoint(context, feetX + armSpan, shoulderY + boxHeight * 0.16);
            CGContextMoveToPoint(context, feetX, hipY);
            CGContextAddLineToPoint(context, feetX - boxWidth * 0.26, CGRectGetMaxY(box));
            CGContextMoveToPoint(context, feetX, hipY);
            CGContextAddLineToPoint(context, feetX + boxWidth * 0.26, CGRectGetMaxY(box));
            CGContextStrokePath(context);
        }

        if (showHealth && info->healthOffset >= 0) {
            float health = 0.0f;
            float maxHealth = 0.0f;
            if (OSReadFloat(entity.object, info->healthOffset, &health)) {
                if (info->maxHealthOffset >= 0 && OSReadFloat(entity.object, info->maxHealthOffset, &maxHealth)) {
                    if (maxHealth <= 0.01f) maxHealth = 100.0f;
                } else {
                    maxHealth = health > 100.0f ? health : 100.0f;
                }
                float ratio = health / maxHealth;
                if (ratio < 0.0f) ratio = 0.0f;
                if (ratio > 1.0f) ratio = 1.0f;

                CGFloat barWidth = 3.0;
                CGFloat barX = CGRectGetMinX(box) - barWidth - 3.0;
                CGRect barRect = CGRectMake(barX, CGRectGetMinY(box), barWidth, boxHeight);
                CGContextSetFillColorWithColor(context, shadowColor.CGColor);
                CGContextFillRect(context, barRect);
                CGRect fillRect = CGRectMake(barX, CGRectGetMaxY(barRect) - boxHeight * ratio, barWidth, boxHeight * ratio);
                CGContextSetFillColorWithColor(context, color.CGColor);
                CGContextFillRect(context, fillRect);
            }
        }

        if (showNames) {
            NSString *name = nil;
            if (info->nameOffset >= 0) {
                name = OSReadString(*(void **)((char *)entity.object + info->nameOffset));
            }
            if (name.length == 0 && gGetObjectName) {
                name = OSReadString(gGetObjectName(entity.object));
            }
            if (name.length > 0) {
                NSDictionary *attributes = @{
                    NSFontAttributeName : textAttributes[NSFontAttributeName],
                    NSForegroundColorAttributeName : color,
                };
                CGSize textSize = [name sizeWithAttributes:attributes];
                CGRect textRect = CGRectMake(feetX - textSize.width / 2.0,
                                             CGRectGetMinY(box) - textSize.height - 3.0,
                                             textSize.width, textSize.height);
                CGContextSetFillColorWithColor(context, shadowColor.CGColor);
                CGContextFillRect(context, CGRectInset(textRect, -3.0, -1.0));
                [name drawInRect:textRect withAttributes:attributes];
            }
        }

        if (showDistance) {
            NSString *distanceText = [NSString stringWithFormat:@"%.0fm", distance];
            NSDictionary *attributes = @{
                NSFontAttributeName : textAttributes[NSFontAttributeName],
                NSForegroundColorAttributeName : color,
            };
            CGSize textSize = [distanceText sizeWithAttributes:attributes];
            CGRect textRect = CGRectMake(feetX - textSize.width / 2.0,
                                         CGRectGetMaxY(box) + 2.0,
                                         textSize.width, textSize.height);
            CGContextSetFillColorWithColor(context, shadowColor.CGColor);
            CGContextFillRect(context, CGRectInset(textRect, -3.0, -1.0));
            [distanceText drawInRect:textRect withAttributes:attributes];
        }
    }
}

