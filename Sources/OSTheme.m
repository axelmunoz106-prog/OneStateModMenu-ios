#import "OSTheme.h"

#import "OSSettings.h"

UIColor *OSAccentColor(void) {
    NSInteger accent = [[OSSettings shared] integerForKey:@"menu.accent" defaultValue:0];
    switch (accent) {
        case 1:
            return [UIColor colorWithRed:0.18 green:0.84 blue:0.55 alpha:1.0];
        case 2:
            return [UIColor colorWithRed:0.30 green:0.60 blue:1.00 alpha:1.0];
        case 3:
            return [UIColor colorWithRed:1.00 green:0.32 blue:0.36 alpha:1.0];
        default:
            return [UIColor colorWithRed:0.64 green:0.42 blue:1.00 alpha:1.0];
    }
}

UIColor *OSCardColor(void) {
    return [UIColor colorWithWhite:1.0 alpha:0.08];
}
