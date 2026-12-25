#import "OSESP.h"

#import <QuartzCore/QuartzCore.h>
#import <math.h>

#import "OSSettings.h"
#import "OSWorld.h"

@class OSESPOverlayView;
static void OSESPDrawFrame(OSESP *engine, CGContextRef context, CGRect bounds);

@interface OSESP ()
@property (nonatomic, strong) OSESPOverlayView *overlay;
@property (nonatomic, strong) CADisplayLink *link;
@property (nonatomic, assign) CFTimeInterval lastRefresh;
@property (nonatomic, assign) BOOL drawing;
@property (nonatomic, assign) BOOL hidden;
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

- (void)tick {
    BOOL enabled = [[OSSettings shared] boolForKey:@"esp.enabled" defaultValue:NO];
    if (!enabled) {
        if (self.drawing) {
            self.drawing = NO;
            [self.overlay setNeedsDisplay];
        }
        return;
    }

    OSWorld *world = [OSWorld shared];
    if (![world prepare]) return;

    CFTimeInterval now = CACurrentMediaTime();
    if (now - self.lastRefresh > 0.4) {
        self.lastRefresh = now;
        [world refresh];
    }

    self.drawing = YES;
    [self.overlay setNeedsDisplay];
}

@end

static void OSESPDrawFrame(OSESP *self, CGContextRef context, CGRect bounds) {
    if (!self.drawing || self.hidden) return;

    OSWorld *world = [OSWorld shared];
    NSArray<OSWorldEntity *> *entities = world.entities;
    if (entities.count == 0) return;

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

    if (![world camera]) return;
    OSVec3 cameraPosition = [world cameraPosition];
    CGSize unitySize = [world unityScreenSize];
    CGFloat scaleX = bounds.size.width / unitySize.width;
    CGFloat scaleY = bounds.size.height / unitySize.height;

    UIColor *enemyColor = [UIColor colorWithRed:1.00 green:0.28 blue:0.32 alpha:alpha];
    UIColor *teamColor = [UIColor colorWithRed:0.22 green:0.90 blue:0.52 alpha:alpha];
    UIColor *shadowColor = [UIColor colorWithWhite:0.0 alpha:0.65 * alpha];

    UIFont *font = [UIFont systemFontOfSize:11 weight:UIFontWeightHeavy];
    NSDictionary *baseAttributes = @{
        NSFontAttributeName : font,
        NSForegroundColorAttributeName : [UIColor colorWithWhite:1.0 alpha:alpha],
    };

    NSMutableArray<NSValue *> *drawnVehicles = [NSMutableArray array];
    CGPoint center = CGPointMake(CGRectGetMidX(bounds), CGRectGetMidY(bounds));

    for (OSWorldEntity *entity in entities) {
        if (!entity.isPlayer && !showVehicles) continue;
        if (entity.isPlayer && entity.isLocal) continue;

        OSVec3 position = [world positionOf:entity];
        float dx = position.x - cameraPosition.x;
        float dy = position.y - cameraPosition.y;
        float dz = position.z - cameraPosition.z;
        float distance = sqrtf(dx * dx + dy * dy + dz * dz);
        if (distance > maxDistance || distance < 0.5f) continue;

        OSVec3 top = position;
        top.y += entity.isPlayer ? 1.8f : 1.6f;

        OSVec3 feetScreen = [world worldToScreen:position];
        OSVec3 topScreen = [world worldToScreen:top];
        if (feetScreen.z <= 0.05f || topScreen.z <= 0.05f) continue;

        CGFloat feetX = feetScreen.x * scaleX;
        CGFloat feetY = bounds.size.height - feetScreen.y * scaleY;
        CGFloat topY = bounds.size.height - topScreen.y * scaleY;
        CGFloat boxHeight = fabs(feetY - topY);
        if (boxHeight < 6.0 || boxHeight > bounds.size.height * 1.5) continue;
        if (feetX < -80 || feetX > bounds.size.width + 80) continue;

        if (!entity.isPlayer) {
            // Evita dibujar varias veces el mismo vehículo (uno por rueda).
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
                if (showVehicleNames && entity.hasName && entity.name.length > 0) {
                    [label appendString:entity.name];
                }
                if (showDistance) {
                    if (label.length > 0) [label appendString:@" "];
                    [label appendFormat:@"%.0fm", distance];
                }
                if (label.length > 0) {
                    CGSize textSize = [label sizeWithAttributes:baseAttributes];
                    CGRect textRect = CGRectMake(feetX - textSize.width / 2.0, feetY - 4.0, textSize.width, textSize.height);
                    CGContextSetFillColorWithColor(context, shadowColor.CGColor);
                    CGContextFillRect(context, CGRectInset(textRect, -3.0, -1.0));
                    [label drawInRect:textRect withAttributes:baseAttributes];
                }
            }
            continue;
        }

        // --- Jugador ---
        UIColor *color = enemyColor;
        BOOL isEnemy = YES;
        if (entity.hasTeam && world.hasLocalTeam) {
            isEnemy = (entity.team != world.localTeam);
            color = isEnemy ? enemyColor : teamColor;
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

        if (showHealth && entity.hasHealth) {
            float health = entity.health;
            float maxHealth = entity.maxHealth > 0.01f ? entity.maxHealth : 100.0f;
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

        if (showNames && entity.hasName && entity.name.length > 0) {
            NSDictionary *attributes = @{
                NSFontAttributeName : font,
                NSForegroundColorAttributeName : color,
            };
            CGSize textSize = [entity.name sizeWithAttributes:attributes];
            CGRect textRect = CGRectMake(feetX - textSize.width / 2.0,
                                         CGRectGetMinY(box) - textSize.height - 3.0,
                                         textSize.width, textSize.height);
            CGContextSetFillColorWithColor(context, shadowColor.CGColor);
            CGContextFillRect(context, CGRectInset(textRect, -3.0, -1.0));
            [entity.name drawInRect:textRect withAttributes:attributes];
        }

        if (showDistance) {
            NSString *distanceText = [NSString stringWithFormat:@"%.0fm", distance];
            NSDictionary *attributes = @{
                NSFontAttributeName : font,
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
