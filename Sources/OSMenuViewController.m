#import "OSMenuViewController.h"
#import "OSAccount.h"
#import "OSDebugReport.h"
#import "OSMods.h"
#import "OSSchema.h"
#import "OSSettings.h"
#import "OSSJobs.h"
#import "OSVehicleSpawner.h"

static UIColor *OSAccentColor(void) {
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

static NSString *OSFormatValue(OSRow *row, double value) {
    NSString *unit = row.unit ?: @"";
    if (row.precision <= 0) {
        return [NSString stringWithFormat:@"%.0f%@", value, unit];
    }
    return [NSString stringWithFormat:@"%.*f%@", (int)row.precision, value, unit];
}

static UIColor *OSRowBackground(void) {
    return [UIColor colorWithWhite:1.0 alpha:0.07];
}

#pragma mark - Celdas

@interface OSToggleCell : UITableViewCell
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *subtitleLabel;
@property (nonatomic, strong) UISwitch *toggle;
@property (nonatomic, copy) void (^onChange)(BOOL on);
@end

@implementation OSToggleCell
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = OSRowBackground();
        self.contentView.backgroundColor = [UIColor clearColor];
        _titleLabel = [UILabel new];
        _titleLabel.textColor = [UIColor whiteColor];
        _titleLabel.font = [UIFont systemFontOfSize:15 weight:UIFontWeightSemibold];
        _titleLabel.numberOfLines = 1;
        _subtitleLabel = [UILabel new];
        _subtitleLabel.textColor = [UIColor colorWithWhite:1 alpha:0.5];
        _subtitleLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightRegular];
        _subtitleLabel.numberOfLines = 1;
        _toggle = [UISwitch new];
        _toggle.onTintColor = OSAccentColor();
        [_toggle addTarget:self action:@selector(valueChanged) forControlEvents:UIControlEventValueChanged];
        [self.contentView addSubview:_titleLabel];
        [self.contentView addSubview:_subtitleLabel];
        [self.contentView addSubview:_toggle];
    }
    return self;
}

- (void)configureWithRow:(OSRow *)row value:(BOOL)on {
    self.titleLabel.text = row.title;
    self.subtitleLabel.text = row.subtitle ?: @"";
    [self.toggle setOn:on animated:NO];
    self.toggle.onTintColor = OSAccentColor();
}

- (void)valueChanged {
    if (self.onChange) self.onChange(self.toggle.isOn);
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat width = self.contentView.bounds.size.width;
    CGFloat height = self.contentView.bounds.size.height;
    CGSize switchSize = self.toggle.bounds.size;
    self.toggle.frame = CGRectMake(width - switchSize.width - 16, (height - switchSize.height) / 2.0,
                                   switchSize.width, switchSize.height);
    CGFloat textWidth = width - switchSize.width - 48;
    if (self.subtitleLabel.text.length == 0) {
        self.titleLabel.frame = CGRectMake(16, (height - 20) / 2.0, textWidth, 20);
        self.subtitleLabel.frame = CGRectZero;
    } else {
        self.titleLabel.frame = CGRectMake(16, 10, textWidth, 20);
        self.subtitleLabel.frame = CGRectMake(16, 31, textWidth, 16);
    }
}
@end

@interface OSSliderCell : UITableViewCell
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *valueLabel;
@property (nonatomic, strong) UISlider *slider;
@property (nonatomic, assign) double precision;
@property (nonatomic, copy) NSString *unit;
@property (nonatomic, copy) void (^onChange)(double value);
@end

@implementation OSSliderCell
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = OSRowBackground();
        self.contentView.backgroundColor = [UIColor clearColor];
        _titleLabel = [UILabel new];
        _titleLabel.textColor = [UIColor whiteColor];
        _titleLabel.font = [UIFont systemFontOfSize:15 weight:UIFontWeightSemibold];
        _valueLabel = [UILabel new];
        _valueLabel.textColor = [UIColor colorWithWhite:1 alpha:0.65];
        _valueLabel.font = [UIFont monospacedDigitSystemFontOfSize:13 weight:UIFontWeightMedium];
        _valueLabel.textAlignment = NSTextAlignmentRight;
        _slider = [UISlider new];
        _slider.minimumTrackTintColor = OSAccentColor();
        [_slider addTarget:self action:@selector(valueChanged) forControlEvents:UIControlEventValueChanged];
        [self.contentView addSubview:_titleLabel];
        [self.contentView addSubview:_valueLabel];
        [self.contentView addSubview:_slider];
    }
    return self;
}

- (void)configureWithRow:(OSRow *)row value:(double)value {
    self.titleLabel.text = row.title;
    self.precision = row.precision;
    self.unit = row.unit ?: @"";
    self.slider.minimumValue = (float)row.minValue;
    self.slider.maximumValue = (float)row.maxValue;
    self.slider.value = (float)value;
    self.slider.minimumTrackTintColor = OSAccentColor();
    [self updateValueLabel];
}

- (void)updateValueLabel {
    OSRow *proxy = [OSRow new];
    proxy.precision = self.precision;
    proxy.unit = self.unit;
    self.valueLabel.text = OSFormatValue(proxy, self.slider.value);
}

- (void)valueChanged {
    [self updateValueLabel];
    if (self.onChange) self.onChange(self.slider.value);
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat width = self.contentView.bounds.size.width;
    self.titleLabel.frame = CGRectMake(16, 10, width - 110, 20);
    self.valueLabel.frame = CGRectMake(width - 110, 10, 94, 20);
    self.slider.frame = CGRectMake(12, 38, width - 24, 28);
}
@end

@interface OSChoiceCell : UITableViewCell
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UISegmentedControl *segmented;
@property (nonatomic, copy) void (^onChange)(NSInteger index);
@end

@implementation OSChoiceCell
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = OSRowBackground();
        self.contentView.backgroundColor = [UIColor clearColor];
        _titleLabel = [UILabel new];
        _titleLabel.textColor = [UIColor whiteColor];
        _titleLabel.font = [UIFont systemFontOfSize:15 weight:UIFontWeightSemibold];
        _segmented = [[UISegmentedControl alloc] initWithItems:@[]];
        _segmented.selectedSegmentTintColor = OSAccentColor();
        [_segmented addTarget:self action:@selector(valueChanged) forControlEvents:UIControlEventValueChanged];
        [self.contentView addSubview:_titleLabel];
        [self.contentView addSubview:_segmented];
    }
    return self;
}

- (void)configureWithRow:(OSRow *)row value:(NSInteger)value {
    self.titleLabel.text = row.title;
    [self.segmented removeAllSegments];
    for (NSInteger i = 0; i < row.choices.count; i++) {
        [self.segmented insertSegmentWithTitle:row.choices[i] atIndex:i animated:NO];
    }
    self.segmented.selectedSegmentTintColor = OSAccentColor();
    self.segmented.apportionsSegmentWidthsByContent = YES;
    if (value >= 0 && value < row.choices.count) {
        self.segmented.selectedSegmentIndex = value;
    }
}

- (void)valueChanged {
    if (self.onChange) self.onChange(self.segmented.selectedSegmentIndex);
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat width = self.contentView.bounds.size.width;
    self.titleLabel.frame = CGRectMake(16, 10, width - 32, 20);
    self.segmented.frame = CGRectMake(12, 34, width - 24, 32);
}
@end

@interface OSButtonCell : UITableViewCell
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *subtitleLabel;
@property (nonatomic, strong) UILabel *trailingLabel;
@end

@implementation OSButtonCell
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleDefault;
        self.backgroundColor = OSRowBackground();
        self.contentView.backgroundColor = [UIColor clearColor];
        UIView *selected = [UIView new];
        selected.backgroundColor = [UIColor colorWithWhite:1 alpha:0.12];
        self.selectedBackgroundView = selected;
        _titleLabel = [UILabel new];
        _titleLabel.textColor = [UIColor whiteColor];
        _titleLabel.font = [UIFont systemFontOfSize:15 weight:UIFontWeightMedium];
        _subtitleLabel = [UILabel new];
        _subtitleLabel.textColor = [UIColor colorWithWhite:1 alpha:0.5];
        _subtitleLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightRegular];
        _trailingLabel = [UILabel new];
        _trailingLabel.textColor = OSAccentColor();
        _trailingLabel.font = [UIFont systemFontOfSize:13 weight:UIFontWeightSemibold];
        _trailingLabel.textAlignment = NSTextAlignmentRight;
        [self.contentView addSubview:_titleLabel];
        [self.contentView addSubview:_subtitleLabel];
        [self.contentView addSubview:_trailingLabel];
    }
    return self;
}

- (void)configureWithRow:(OSRow *)row {
    self.titleLabel.text = row.title;
    self.subtitleLabel.text = row.subtitle ?: @"";
    self.trailingLabel.text = [row.action hasPrefix:@"spawnVehicle:"] ? @"Aparecer" : @"";
    self.trailingLabel.textColor = OSAccentColor();
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat width = self.contentView.bounds.size.width;
    CGFloat height = self.contentView.bounds.size.height;
    CGFloat trailingWidth = 78;
    CGFloat textWidth = width - 32 - trailingWidth;
    if (self.subtitleLabel.text.length == 0) {
        self.titleLabel.frame = CGRectMake(16, (height - 20) / 2.0, textWidth, 20);
        self.subtitleLabel.frame = CGRectZero;
    } else {
        self.titleLabel.frame = CGRectMake(16, 9, textWidth, 20);
        self.subtitleLabel.frame = CGRectMake(16, 29, textWidth, 16);
    }
    self.trailingLabel.frame = CGRectMake(width - trailingWidth - 16, (height - 18) / 2.0, trailingWidth, 18);
}
@end

@interface OSTabButton : UIControl
@property (nonatomic, strong) UIImageView *iconView;
@property (nonatomic, strong) UILabel *captionLabel;
@property (nonatomic, copy) NSString *tabKey;
- (instancetype)initWithTitle:(NSString *)title symbol:(NSString *)symbol;
@end

@implementation OSTabButton
- (instancetype)initWithTitle:(NSString *)title symbol:(NSString *)symbol {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        _iconView = [UIImageView new];
        _iconView.contentMode = UIViewContentModeScaleAspectFit;
        UIImage *image = [UIImage systemImageNamed:symbol];
        _iconView.image = image;
        _captionLabel = [UILabel new];
        _captionLabel.text = title;
        _captionLabel.font = [UIFont systemFontOfSize:10 weight:UIFontWeightSemibold];
        _captionLabel.textAlignment = NSTextAlignmentCenter;
        _captionLabel.adjustsFontSizeToFitWidth = YES;
        [self addSubview:_iconView];
        [self addSubview:_captionLabel];
        [self applySelectedAppearance];
    }
    return self;
}

- (void)setSelected:(BOOL)selected {
    [super setSelected:selected];
    [self applySelectedAppearance];
}

- (void)applySelectedAppearance {
    UIColor *color = self.selected ? OSAccentColor() : [UIColor colorWithWhite:1 alpha:0.5];
    self.iconView.tintColor = color;
    self.captionLabel.textColor = color;
    self.backgroundColor = self.selected ? [UIColor colorWithWhite:1 alpha:0.08] : [UIColor clearColor];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat width = self.bounds.size.width;
    self.iconView.frame = CGRectMake((width - 24) / 2.0, 7, 24, 24);
    self.captionLabel.frame = CGRectMake(2, 33, width - 4, 14);
    self.layer.cornerRadius = 12;
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    self.alpha = 0.6;
}

- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    self.alpha = 1.0;
    [self sendActionsForControlEvents:UIControlEventTouchUpInside];
}

- (void)touchesCancelled:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    self.alpha = 1.0;
}
@end

#pragma mark - Controlador

@interface OSMenuViewController () <UITableViewDataSource, UITableViewDelegate, UITextFieldDelegate>
@property (nonatomic, strong) UIVisualEffectView *blurView;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *versionLabel;
@property (nonatomic, strong) UIButton *closeButton;
@property (nonatomic, strong) UISearchTextField *searchField;
@property (nonatomic, strong) UIScrollView *tabBar;
@property (nonatomic, strong) NSMutableArray<OSTabButton *> *tabButtons;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, copy) NSArray<OSTab *> *tabs;
@property (nonatomic, assign) NSInteger selectedTab;
@property (nonatomic, copy) NSArray<NSDictionary *> *sections;
@property (nonatomic, strong) UILabel *toastLabel;
@property (nonatomic, assign) NSInteger toastGeneration;
@property (nonatomic, copy) NSArray<OSAccountKeychainEntry *> *keychainSnapshot;
@property (nonatomic, copy) NSArray<NSString *> *profileSnapshot;
@end

@implementation OSMenuViewController

- (void)viewDidLoad {
    [super viewDidLoad];

    self.tabs = [OSSchema tabs];
    self.selectedTab = 0;
    self.tabButtons = [NSMutableArray array];

    self.view.backgroundColor = [UIColor clearColor];
    self.view.layer.cornerRadius = 28;
    self.view.layer.masksToBounds = YES;
    self.view.layer.borderWidth = 1.0;
    self.view.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.14].CGColor;

    self.blurView = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemChromeMaterialDark]];
    self.blurView.userInteractionEnabled = NO;
    [self.view addSubview:self.blurView];

    self.titleLabel = [UILabel new];
    self.titleLabel.text = @"ONE STATE";
    self.titleLabel.textColor = [UIColor whiteColor];
    self.titleLabel.font = [UIFont systemFontOfSize:19 weight:UIFontWeightHeavy];
    [self.view addSubview:self.titleLabel];

    self.versionLabel = [UILabel new];
    self.versionLabel.text = @"MOD MENU · v1.0.0";
    self.versionLabel.textColor = [UIColor colorWithWhite:1 alpha:0.45];
    self.versionLabel.font = [UIFont systemFontOfSize:11 weight:UIFontWeightSemibold];
    [self.view addSubview:self.versionLabel];

    self.closeButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [self.closeButton setImage:[UIImage systemImageNamed:@"xmark"] forState:UIControlStateNormal];
    self.closeButton.tintColor = [UIColor colorWithWhite:1 alpha:0.8];
    self.closeButton.backgroundColor = [UIColor colorWithWhite:1 alpha:0.08];
    self.closeButton.layer.cornerRadius = 20;
    [self.closeButton addTarget:self action:@selector(closeTapped) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.closeButton];

    self.searchField = [UISearchTextField new];
    self.searchField.placeholder = @"Buscar función o vehículo";
    self.searchField.textColor = [UIColor whiteColor];
    self.searchField.tintColor = OSAccentColor();
    self.searchField.backgroundColor = [UIColor colorWithWhite:1 alpha:0.08];
    self.searchField.font = [UIFont systemFontOfSize:14 weight:UIFontWeightMedium];
    self.searchField.returnKeyType = UIReturnKeySearch;
    self.searchField.autocorrectionType = UITextAutocorrectionTypeNo;
    self.searchField.autocapitalizationType = UITextAutocapitalizationTypeNone;
    self.searchField.delegate = self;
    self.searchField.layer.cornerRadius = 12;
    self.searchField.layer.masksToBounds = YES;
    self.searchField.clearButtonMode = UITextFieldViewModeWhileEditing;
    [self.searchField addTarget:self action:@selector(searchChanged)
               forControlEvents:UIControlEventEditingChanged];
    [self.view addSubview:self.searchField];

    self.tabBar = [UIScrollView new];
    self.tabBar.showsHorizontalScrollIndicator = NO;
    self.tabBar.alwaysBounceHorizontal = YES;
    [self.view addSubview:self.tabBar];

    for (NSInteger i = 0; i < self.tabs.count; i++) {
        OSTab *tab = self.tabs[i];
        OSTabButton *button = [[OSTabButton alloc] initWithTitle:tab.title symbol:tab.symbol];
        button.tabKey = tab.key;
        button.tag = i;
        [button addTarget:self action:@selector(tabTapped:) forControlEvents:UIControlEventTouchUpInside];
        [self.tabBar addSubview:button];
        [self.tabButtons addObject:button];
    }

    self.tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleInsetGrouped];
    self.tableView.backgroundColor = [UIColor clearColor];
    self.tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.tableView.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;
    self.tableView.dataSource = self;
    self.tableView.delegate = self;
    self.tableView.keyboardDismissMode = UIScrollViewKeyboardDismissModeOnDrag;
    self.tableView.indicatorStyle = UIScrollViewIndicatorStyleWhite;
    [self.tableView registerClass:[OSToggleCell class] forCellReuseIdentifier:@"toggle"];
    [self.tableView registerClass:[OSSliderCell class] forCellReuseIdentifier:@"slider"];
    [self.tableView registerClass:[OSChoiceCell class] forCellReuseIdentifier:@"choice"];
    [self.tableView registerClass:[OSButtonCell class] forCellReuseIdentifier:@"button"];
    [self.view addSubview:self.tableView];

    self.toastLabel = [UILabel new];
    self.toastLabel.textColor = [UIColor whiteColor];
    self.toastLabel.font = [UIFont systemFontOfSize:13 weight:UIFontWeightSemibold];
    self.toastLabel.textAlignment = NSTextAlignmentCenter;
    self.toastLabel.numberOfLines = 2;
    self.toastLabel.backgroundColor = [UIColor colorWithWhite:0 alpha:0.75];
    self.toastLabel.layer.cornerRadius = 14;
    self.toastLabel.layer.masksToBounds = YES;
    self.toastLabel.alpha = 0.0;
    [self.view addSubview:self.toastLabel];

    [self selectTabAtIndex:0];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];

    CGFloat width = self.view.bounds.size.width;
    CGFloat height = self.view.bounds.size.height;
    const CGFloat pad = 16;
    const CGFloat headerHeight = 62;
    const CGFloat tabsHeight = 58;

    self.blurView.frame = self.view.bounds;
    self.titleLabel.frame = CGRectMake(pad + 4, 17, width - 110, 24);
    self.versionLabel.frame = CGRectMake(pad + 4, 41, width - 110, 14);
    self.closeButton.frame = CGRectMake(width - 54, 14, 40, 40);
    self.searchField.frame = CGRectMake(pad, headerHeight, width - pad * 2, 36);

    CGFloat tabsY = headerHeight + 44;
    self.tabBar.frame = CGRectMake(0, tabsY, width, tabsHeight);

    CGFloat buttonWidth = 80;
    for (NSInteger i = 0; i < self.tabButtons.count; i++) {
        self.tabButtons[i].frame = CGRectMake(8 + i * (buttonWidth + 4), 0, buttonWidth, 52);
    }
    self.tabBar.contentSize = CGSizeMake(16 + self.tabButtons.count * (buttonWidth + 4), tabsHeight);

    CGFloat tableY = tabsY + tabsHeight + 2;
    self.tableView.frame = CGRectMake(0, tableY, width, MAX(0, height - tableY));

    CGSize toastSize = [self.toastLabel sizeThatFits:CGSizeMake(width - 64, 60)];
    CGFloat toastWidth = MIN(width - 64, toastSize.width + 32);
    self.toastLabel.frame = CGRectMake((width - toastWidth) / 2.0, height - 58, toastWidth, 34);
}

#pragma mark - Acciones de cabecera

- (void)closeTapped {
    if (self.onClose) self.onClose();
}

- (void)searchChanged {
    [self rebuildSections];
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    [textField resignFirstResponder];
    return YES;
}

- (void)tabTapped:(OSTabButton *)sender {
    [self selectTabAtIndex:sender.tag];
}

- (void)selectTabAtIndex:(NSInteger)index {
    if (index < 0 || index >= self.tabs.count) return;
    self.selectedTab = index;
    for (OSTabButton *button in self.tabButtons) {
        button.selected = (button.tag == index);
    }
    [self rebuildSections];
    [self.tableView setContentOffset:CGPointZero animated:NO];
}

- (void)reloadFromSettings {
    [self.tableView reloadData];
}

#pragma mark - Datos filtrados

- (void)rebuildSections {
    NSString *query = [[self.searchField.text ?: @"" stringByTrimmingCharactersInSet:
                        [NSCharacterSet whitespaceAndNewlineCharacterSet]] lowercaseString];
    NSMutableArray<NSDictionary *> *result = [NSMutableArray array];

    NSArray<OSTab *> *source = self.tabs;
    for (NSInteger t = 0; t < source.count; t++) {
        OSTab *tab = source[t];
        if (query.length > 0 && t != self.selectedTab) {
            // Con búsqueda activa se mira primero la pestaña actual y luego el resto.
            continue;
        }
        for (OSSection *section in tab.sections) {
            NSMutableArray<OSRow *> *rows = [NSMutableArray array];
            for (OSRow *row in section.rows) {
                if (query.length == 0 ||
                    [[row.title lowercaseString] containsString:query] ||
                    [[row.subtitle ?: @"" lowercaseString] containsString:query]) {
                    [rows addObject:row];
                }
            }
            if (rows.count > 0) {
                NSString *title = section.title ?: @"";
                if (query.length > 0) {
                    title = [NSString stringWithFormat:@"%@ · %@", tab.title, title];
                }
                [result addObject:@{@"title": title ?: @"", @"rows": rows}];
            }
        }

        if ([tab.key isEqualToString:@"account"] && t == self.selectedTab) {
            NSArray<OSRow *> *keychainRows = [self keychainRows];
            if (keychainRows.count > 0) {
                [result addObject:@{@"title": @"Claves del keychain", @"rows": keychainRows}];
            }
        }
        if ([tab.key isEqualToString:@"settings"] && t == self.selectedTab) {
            NSArray<OSRow *> *profileRows = [self profileRows];
            if (profileRows.count > 0) {
                [result addObject:@{@"title": @"Perfiles", @"rows": profileRows}];
            }
        }
    }

    if (query.length > 0 && result.count == 0) {
        // Segunda pasada: buscar en todas las pestañas.
        for (OSTab *tab in source) {
            for (OSSection *section in tab.sections) {
                NSMutableArray<OSRow *> *rows = [NSMutableArray array];
                for (OSRow *row in section.rows) {
                    if ([[row.title lowercaseString] containsString:query] ||
                        [[row.subtitle ?: @"" lowercaseString] containsString:query]) {
                        [rows addObject:row];
                    }
                }
                if (rows.count > 0) {
                    [result addObject:@{@"title": [NSString stringWithFormat:@"%@ · %@", tab.title, section.title ?: @""],
                                        @"rows": rows}];
                }
            }
        }
    }

    self.sections = result;
    [self.tableView reloadData];
}

- (NSArray<OSRow *> *)keychainRows {
    self.keychainSnapshot = [[OSAccount shared] keychainEntries];
    NSMutableArray<OSRow *> *rows = [NSMutableArray array];

    OSRow *refresh = [OSRow new];
    refresh.kind = OSRowKindButton;
    refresh.key = @"account.refreshKeychain";
    refresh.title = @"Actualizar lista del keychain";
    refresh.subtitle = [NSString stringWithFormat:@"%lu claves guardadas",
                        (unsigned long)self.keychainSnapshot.count];
    refresh.action = @"refreshKeychain";
    [rows addObject:refresh];

    NSInteger limit = MIN((NSInteger)self.keychainSnapshot.count, 40);
    for (NSInteger i = 0; i < limit; i++) {
        OSAccountKeychainEntry *entry = self.keychainSnapshot[i];
        OSRow *row = [OSRow new];
        row.kind = OSRowKindButton;
        row.key = [NSString stringWithFormat:@"account.keychain.%ld", (long)i];
        row.title = entry.account.length > 0 ? entry.account : @"(sin cuenta)";
        row.subtitle = entry.service.length > 0 ? entry.service : @"sin servicio";
        row.action = [NSString stringWithFormat:@"deleteKeychain:%ld", (long)i];
        [rows addObject:row];
    }
    return rows;
}

- (NSArray<OSRow *> *)profileRows {
    self.profileSnapshot = [[OSSettings shared] profileNames];
    NSMutableArray<OSRow *> *rows = [NSMutableArray array];

    OSRow *save = [OSRow new];
    save.kind = OSRowKindButton;
    save.key = @"profile.save";
    save.title = @"Guardar perfil actual…";
    save.subtitle = [NSString stringWithFormat:@"%lu perfiles guardados",
                     (unsigned long)self.profileSnapshot.count];
    save.action = @"saveProfile";
    [rows addObject:save];

    for (NSString *name in self.profileSnapshot) {
        OSRow *row = [OSRow new];
        row.kind = OSRowKindButton;
        row.key = [@"profile." stringByAppendingString:name];
        row.title = name;
        row.subtitle = @"Cargar perfil";
        row.action = [@"loadProfile:" stringByAppendingString:name];
        [rows addObject:row];
    }

    if (self.profileSnapshot.count > 0) {
        OSRow *clear = [OSRow new];
        clear.kind = OSRowKindButton;
        clear.key = @"profile.deleteAll";
        clear.title = @"Borrar todos los perfiles";
        clear.action = @"deleteProfiles";
        [rows addObject:clear];
    }
    return rows;
}

- (void)promptNumberWithTitle:(NSString *)title
                      message:(NSString *)message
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
    [alert addAction:[UIAlertAction actionWithTitle:@"Aplicar"
                                              style:UIAlertActionStyleDefault
                                            handler:^(UIAlertAction *action) {
        NSString *text = [alert.textFields.firstObject.text ?: @"" stringByTrimmingCharactersInSet:
                          [NSCharacterSet whitespaceAndNewlineCharacterSet]];
        onConfirm(text.doubleValue);
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)promptTeleportCoordinates {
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
    [alert addAction:[UIAlertAction actionWithTitle:@"Ir"
                                              style:UIAlertActionStyleDefault
                                            handler:^(UIAlertAction *action) {
        double x = [alert.textFields[0].text ?: @"0" doubleValue];
        double y = [alert.textFields[1].text ?: @"0" doubleValue];
        double z = [alert.textFields[2].text ?: @"0" doubleValue];
        BOOL ok = [[OSMods shared] teleportToX:(float)x y:(float)y z:(float)z];
        [self showToast:ok ? [NSString stringWithFormat:@"Teletransporte a %.1f, %.1f, %.1f", x, y, z]
                           : @"No se encontró el jugador local"];
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)promptSaveProfile {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Guardar perfil"
                                                                   message:@"Ponle un nombre a la configuración actual"
                                                            preferredStyle:UIAlertControllerStyleAlert];
    [alert addTextFieldWithConfigurationHandler:^(UITextField *textField) {
        textField.placeholder = @"Nombre del perfil";
        textField.autocapitalizationType = UITextAutocapitalizationTypeNone;
    }];
    __weak OSMenuViewController *weakSelf = self;
    [alert addAction:[UIAlertAction actionWithTitle:@"Cancelar" style:UIAlertActionStyleCancel handler:nil]];
    [alert addAction:[UIAlertAction actionWithTitle:@"Guardar"
                                              style:UIAlertActionStyleDefault
                                            handler:^(UIAlertAction *action) {
        NSString *name = alert.textFields.firstObject.text ?: @"";
        BOOL ok = [[OSSettings shared] saveCurrentAsProfile:name];
        [weakSelf rebuildSections];
        [weakSelf showToast:ok ? [NSString stringWithFormat:@"Perfil guardado: %@", name] : @"Nombre vacío"];
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (OSRow *)rowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section >= (NSInteger)self.sections.count) return nil;
    NSArray<OSRow *> *rows = self.sections[indexPath.section][@"rows"];
    if (indexPath.row >= (NSInteger)rows.count) return nil;
    return rows[indexPath.row];
}

#pragma mark - UITableViewDataSource

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return self.sections.count;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    NSArray *rows = self.sections[section][@"rows"];
    return rows.count;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    return self.sections[section][@"title"];
}

- (void)tableView:(UITableView *)tableView willDisplayHeaderView:(UIView *)view forSection:(NSInteger)section {
    if ([view isKindOfClass:[UITableViewHeaderFooterView class]]) {
        UITableViewHeaderFooterView *header = (UITableViewHeaderFooterView *)view;
        header.textLabel.textColor = [UIColor colorWithWhite:1 alpha:0.55];
        header.textLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
    }
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    OSRow *row = [self rowAtIndexPath:indexPath];
    OSSettings *store = [OSSettings shared];

    if (row.kind == OSRowKindToggle) {
        OSToggleCell *cell = [tableView dequeueReusableCellWithIdentifier:@"toggle" forIndexPath:indexPath];
        [cell configureWithRow:row value:[store boolForKey:row.key defaultValue:row.defaultBool]];
        __weak OSSettings *weakStore = store;
        __weak NSString *key = row.key;
        cell.onChange = ^(BOOL on) {
            [weakStore setBool:on forKey:key];
        };
        return cell;
    }
    if (row.kind == OSRowKindSlider) {
        OSSliderCell *cell = [tableView dequeueReusableCellWithIdentifier:@"slider" forIndexPath:indexPath];
        [cell configureWithRow:row value:[store doubleForKey:row.key defaultValue:row.defaultNumber]];
        __weak OSSettings *weakStore = store;
        __weak NSString *key = row.key;
        cell.onChange = ^(double value) {
            [weakStore setDouble:value forKey:key];
        };
        return cell;
    }
    if (row.kind == OSRowKindChoice) {
        OSChoiceCell *cell = [tableView dequeueReusableCellWithIdentifier:@"choice" forIndexPath:indexPath];
        [cell configureWithRow:row value:[store integerForKey:row.key defaultValue:(NSInteger)row.defaultNumber]];
        __weak OSChoiceCell *weakCell = cell;
        __weak OSSettings *weakStore = store;
        __weak NSString *key = row.key;
        cell.onChange = ^(NSInteger index) {
            [weakStore setInteger:index forKey:key];
            if ([key isEqualToString:@"menu.accent"]) {
                [weakCell setNeedsLayout];
                [[NSNotificationCenter defaultCenter] postNotificationName:OSSettingsDidChangeNotification
                                                                    object:nil
                                                                  userInfo:@{@"key": key}];
            }
        };
        return cell;
    }

    OSButtonCell *cell = [tableView dequeueReusableCellWithIdentifier:@"button" forIndexPath:indexPath];
    [cell configureWithRow:row];
    return cell;
}

#pragma mark - UITableViewDelegate

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    OSRow *row = [self rowAtIndexPath:indexPath];
    switch (row.kind) {
        case OSRowKindToggle:
            return row.subtitle.length > 0 ? 58 : 50;
        case OSRowKindSlider:
            return 74;
        case OSRowKindChoice:
            return 74;
        case OSRowKindButton:
        default:
            return row.subtitle.length > 0 ? 56 : 46;
    }
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    OSRow *row = [self rowAtIndexPath:indexPath];
    if (row.kind == OSRowKindButton) {
        [self performActionForRow:row];
    }
}

#pragma mark - Acciones de filas

- (void)performActionForRow:(OSRow *)row {
    NSString *action = row.action ?: @"";

    if ([action hasPrefix:@"spawnVehicle:"]) {
        NSString *name = [action substringFromIndex:[@"spawnVehicle:" length]];
        [[OSVehicleSpawner shared] requestSpawnWithName:name];
        [self showToast:[NSString stringWithFormat:@"Vehículo solicitado: %@", name]];
        return;
    }
    if ([action isEqualToString:@"focusCatalog"]) {
        [self scrollToSectionWithTitle:@"Catálogo de vehículos"];
        return;
    }
    if ([action isEqualToString:@"teleportMarker"]) {
        BOOL done = [[OSMods shared] teleportToMarker];
        [self showToast:done ? @"Teletransporte al marcador" : @"No se encontró el marcador"];
        return;
    }
    if ([action isEqualToString:@"clearKeychain"]) {
        [[OSAccount shared] clearKeychain];
        [self rebuildSections];
        [self showToast:@"Keychain limpiado"];
        return;
    }
    if ([action isEqualToString:@"clearDefaults"]) {
        [[OSAccount shared] clearDefaults];
        [self showToast:@"NSUserDefaults borrado"];
        return;
    }
    if ([action isEqualToString:@"clearCaches"]) {
        [[OSAccount shared] clearCachesAndCookies];
        [self showToast:@"Cachés y cookies borradas"];
        return;
    }
    if ([action isEqualToString:@"clearGroups"]) {
        [[OSAccount shared] clearGroupContainers];
        [self showToast:@"Contenedores de grupo borrados"];
        return;
    }
    if ([action isEqualToString:@"randomizeIDs"]) {
        [[OSAccount shared] randomizeIdentifiers];
        [self showToast:@"Identificadores aleatorizados"];
        return;
    }
    if ([action isEqualToString:@"saveProfile"]) {
        [self promptSaveProfile];
        return;
    }
    if ([action isEqualToString:@"teleportCoords"]) {
        [self promptTeleportCoordinates];
        return;
    }
    if ([action isEqualToString:@"setMoney"]) {
        [self promptNumberWithTitle:@"Dinero"
                             message:@"Se escribe en el jugador local; puede sincronizarse con el servidor"
                           onConfirm:^(double value) {
            BOOL ok = [[OSMods shared] setMoney:value];
            [self showToast:ok ? [NSString stringWithFormat:@"Dinero: %.0f (sincroniza con el servidor)", value]
                               : @"No se encontró el campo de dinero"];
        }];
        return;
    }
    if ([action isEqualToString:@"setLevel"]) {
        [self promptNumberWithTitle:@"Nivel"
                             message:@"Se escribe en el jugador local; puede sincronizarse con el servidor"
                           onConfirm:^(double value) {
            BOOL ok = [[OSMods shared] setLevel:value];
            [self showToast:ok ? [NSString stringWithFormat:@"Nivel: %.0f (sincroniza con el servidor)", value]
                               : @"No se encontró el campo de nivel"];
        }];
        return;
    }
    if ([action isEqualToString:@"setXP"]) {
        [self promptNumberWithTitle:@"XP"
                             message:@"Se escribe en el jugador local; puede sincronizarse con el servidor"
                           onConfirm:^(double value) {
            BOOL ok = [[OSMods shared] setXP:value];
            [self showToast:ok ? [NSString stringWithFormat:@"XP: %.0f (sincroniza con el servidor)", value]
                               : @"No se encontró el campo de XP"];
        }];
        return;
    }
    if ([action isEqualToString:@"unlockItems"]) {
        BOOL ok = [[OSMods shared] unlockAllItems];
        [self showToast:ok ? @"Objetos desbloqueados (sincroniza con el servidor)"
                           : @"No se encontró método para desbloquear"];
        return;
    }
    if ([action isEqualToString:@"jobsScan"]) {
        NSString *summary = [[OSSJobs shared] scanSummary];
        [self showToast:[NSString stringWithFormat:@"Puntos: %@", summary]];
        return;
    }
    if ([action hasPrefix:@"loadProfile:"]) {
        NSString *name = [action substringFromIndex:[@"loadProfile:" length]];
        BOOL ok = [[OSSettings shared] loadProfileNamed:name];
        [self rebuildSections];
        [self showToast:ok ? [NSString stringWithFormat:@"Perfil cargado: %@", name] : @"No se encontró el perfil"];
        return;
    }
    if ([action isEqualToString:@"deleteProfiles"]) {
        [[OSSettings shared] deleteAllProfiles];
        [self rebuildSections];
        [self showToast:@"Perfiles borrados"];
        return;
    }
    if ([action isEqualToString:@"debugReport"]) {
        NSString *path = [OSDebugReport writeReport];
        if (path.length > 0) {
            [self showToast:[NSString stringWithFormat:@"Informe guardado: %@", path.lastPathComponent]];
        } else {
            [self showToast:@"No se pudo guardar el informe"];
        }
        return;
    }
    if ([action isEqualToString:@"refreshKeychain"]) {
        [self rebuildSections];
        [self showToast:@"Lista del keychain actualizada"];
        return;
    }
    if ([action hasPrefix:@"deleteKeychain:"]) {
        NSInteger index = [[action substringFromIndex:[@"deleteKeychain:" length]] integerValue];
        if (index >= 0 && index < (NSInteger)self.keychainSnapshot.count) {
            OSAccountKeychainEntry *entry = self.keychainSnapshot[index];
            [[OSAccount shared] deleteKeychainEntry:entry];
            [self rebuildSections];
            [self showToast:[NSString stringWithFormat:@"Clave borrada: %@", entry.account]];
        }
        return;
    }
    if ([action isEqualToString:@"resetSettings"]) {
        [[OSSettings shared] resetAll];
        [self rebuildSections];
        [self showToast:@"Ajustes restablecidos"];
        return;
    }
    if ([action isEqualToString:@"about"]) {
        [self showToast:@"One State Mod Menu 1.0.0 · base"];
        return;
    }
    [self showToast:@"Se conecta en la siguiente fase"];
}

- (void)scrollToSectionWithTitle:(NSString *)title {
    for (NSInteger i = 0; i < (NSInteger)self.sections.count; i++) {
        if ([self.sections[i][@"title"] isEqualToString:title]) {
            NSIndexPath *indexPath = [NSIndexPath indexPathForRow:NSNotFound inSection:i];
            [self.tableView scrollToRowAtIndexPath:indexPath
                                  atScrollPosition:UITableViewScrollPositionTop
                                          animated:YES];
            return;
        }
    }
}

- (void)showToast:(NSString *)text {
    self.toastGeneration += 1;
    NSInteger generation = self.toastGeneration;
    self.toastLabel.text = text;
    self.toastLabel.alpha = 0.0;
    [UIView animateWithDuration:0.2 animations:^{
        self.toastLabel.alpha = 1.0;
    } completion:^(BOOL finished) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.6 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{
            if (generation != self.toastGeneration) return;
            [UIView animateWithDuration:0.3 animations:^{
                self.toastLabel.alpha = 0.0;
            }];
        });
    }];
}

@end
