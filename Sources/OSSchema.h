#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, OSRowKind) {
    OSRowKindToggle = 0,
    OSRowKindSlider,
    OSRowKindChoice,
    OSRowKindButton,
};

/// Una fila del menú. `key` es la clave con la que se guarda en OSSettings y
/// `action` el identificador para las filas de tipo botón.
@interface OSRow : NSObject
@property (nonatomic, copy) NSString *key;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *subtitle;
@property (nonatomic, assign) OSRowKind kind;
@property (nonatomic, assign) double minValue;
@property (nonatomic, assign) double maxValue;
@property (nonatomic, copy) NSString *unit;
@property (nonatomic, assign) NSInteger precision;
@property (nonatomic, copy) NSArray<NSString *> *choices;
@property (nonatomic, assign) BOOL defaultBool;
@property (nonatomic, assign) double defaultNumber;
@property (nonatomic, copy) NSString *action;
@end

@interface OSSection : NSObject
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSArray<OSRow *> *rows;
@end

@interface OSTab : NSObject
@property (nonatomic, copy) NSString *key;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *symbol;
@property (nonatomic, copy) NSArray<OSSection *> *sections;
@end

@interface OSSchema : NSObject

/// Todas las pestañas con sus secciones y filas, en orden.
+ (NSArray<OSTab *> *)tabs;

@end

NS_ASSUME_NONNULL_END
