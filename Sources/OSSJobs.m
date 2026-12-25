#import "OSSJobs.h"

#import <QuartzCore/QuartzCore.h>
#import <math.h>

#import "OSSettings.h"
#import "OSWorld.h"

static NSArray<NSString *> *OSGemKeywords(void) {
    return @[@"crystal", @"gem", @"diamond", @"smuggling"];
}

static NSArray<NSString *> *OSJobKeywords(void) {
    return @[
        @"crystal", @"gem", @"diamond", @"smuggling",
        @"ore", @"mine", @"checkpoint", @"job", @"work", @"log", @"tree",
        @"extract", @"deliver", @"company", @"taxi", @"bus", @"truck",
        @"cargo", @"passenger", @"deposit"
    ];
}

static NSArray<NSString *> *OSMilitaryKeywords(void) {
    return @[@"army", @"military", @"war", @"battle", @"conquest", @"event"];
}

@interface OSSJobs ()
@property (nonatomic, strong) CADisplayLink *link;
@property (nonatomic, copy) NSArray<NSValue *> *points;
@property (nonatomic, assign) NSInteger pointIndex;
@property (nonatomic, assign) CFTimeInterval lastStep;
@property (nonatomic, assign) CFTimeInterval lastScan;
@property (nonatomic, assign) NSInteger currentMode;
@property (nonatomic, assign) BOOL hasReturnPoint;
@property (nonatomic, assign) OSVec3 returnPoint;
@end

@implementation OSSJobs

+ (instancetype)shared {
    static OSSJobs *instance;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        instance = [[OSSJobs alloc] init];
    });
    return instance;
}

- (void)start {
    if (self.link) return;
    self.link = [CADisplayLink displayLinkWithTarget:self selector:@selector(tick)];
    if ([self.link respondsToSelector:@selector(setPreferredFramesPerSecond:)]) {
        self.link.preferredFramesPerSecond = 5;
    }
    [self.link addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes];
}

#pragma mark - Bucle

- (NSInteger)activeModeWithSettings:(OSSettings *)settings {
    if ([settings boolForKey:@"jobs.military" defaultValue:NO]) return 3;
    if ([settings boolForKey:@"jobs.autoAll" defaultValue:NO]) return 2;
    if ([settings boolForKey:@"jobs.autoGems" defaultValue:NO]) return 1;
    return 0;
}

- (void)tick {
    OSSettings *settings = [OSSettings shared];
    NSInteger mode = [self activeModeWithSettings:settings];
    CFTimeInterval now = CACurrentMediaTime();

    if (mode == 0) {
        if (self.currentMode == 3 && self.hasReturnPoint) {
            [self teleportBack];
        }
        self.currentMode = 0;
        self.points = @[];
        return;
    }

    OSWorld *world = [OSWorld shared];
    if (![world prepare]) return;

    if (mode != self.currentMode) {
        self.currentMode = mode;
        self.points = @[];
        self.pointIndex = 0;
        NSArray<NSString *> *keywords = mode == 1 ? OSGemKeywords() : (mode == 2 ? OSJobKeywords() : OSMilitaryKeywords());
        [world refresh];
        if (mode == 3 && world.localPlayer) {
            self.returnPoint = [world positionOf:world.localPlayer];
            self.hasReturnPoint = YES;
        }
        NSLog(@"[OneState] Trabajos: modo %ld · %lu palabras clave",
              (long)mode, (unsigned long)keywords.count);
    }

    if (self.points.count == 0 || now - self.lastScan > 4.0) {
        self.lastScan = now;
        NSArray<NSString *> *keywords = mode == 1 ? OSGemKeywords() : (mode == 2 ? OSJobKeywords() : OSMilitaryKeywords());
        self.points = [world transformsWithNamesContaining:keywords limit:48];
        self.pointIndex = 0;
        if (self.points.count == 0) {
            static NSInteger warnings = 0;
            if (warnings < 3) {
                warnings++;
                NSLog(@"[OneState] Trabajos: no se encontraron objetos que coincidan con las palabras clave");
            }
            return;
        }
    }

    if (now - self.lastStep < 0.9) return;
    self.lastStep = now;

    OSWorldEntity *local = world.localPlayer;
    if (!local) return;

    if (self.pointIndex >= (NSInteger)self.points.count) self.pointIndex = 0;
    void *transform = self.points[(NSUInteger)self.pointIndex].pointerValue;
    self.pointIndex++;

    OSVec3 point = [world positionOfTransform:transform];
    point.y += 0.2f;
    [world setPosition:point of:local.transform];
}

- (void)teleportBack {
    OSWorld *world = [OSWorld shared];
    if (![world prepare]) return;
    [world refresh];
    OSWorldEntity *local = world.localPlayer;
    if (local) {
        OSVec3 back = self.returnPoint;
        back.y += 0.2f;
        [world setPosition:back of:local.transform];
        NSLog(@"[OneState] Trabajos: de vuelta al punto de partida");
    }
    self.hasReturnPoint = NO;
}

#pragma mark - Resumen

- (NSString *)scanSummary {
    OSWorld *world = [OSWorld shared];
    if (![world prepare]) return @"il2cpp no disponible";
    [world refresh];
    NSUInteger gems = [world transformsWithNamesContaining:OSGemKeywords() limit:200].count;
    NSUInteger jobs = [world transformsWithNamesContaining:OSJobKeywords() limit:200].count;
    NSUInteger military = [world transformsWithNamesContaining:OSMilitaryKeywords() limit:200].count;
    return [NSString stringWithFormat:@"gemas %lu · trabajos %lu · eventos %lu",
            (unsigned long)gems, (unsigned long)jobs, (unsigned long)military];
}

@end
