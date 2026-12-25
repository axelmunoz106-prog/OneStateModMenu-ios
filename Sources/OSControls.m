#import "OSControls.h"

#import <math.h>

#import "OSSettings.h"
#import "OSTheme.h"

static NSString *OSFormatValue(OSRow *row, double value) {
    NSString *unit = row.unit ?: @"";
    if (row.precision <= 0) {
        return [NSString stringWithFormat:@"%.0f%@", value, unit];
    }
    return [NSString stringWithFormat:@"%.*f%@", (int)row.precision, value, unit];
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
        self.backgroundColor = OSCardColor();
        self.contentView.backgroundColor = [UIColor clearColor];
        _titleLabel = [UILabel new];
        _titleLabel.textColor = [UIColor whiteColor];
        _titleLabel.font = [UIFont systemFontOfSize:14 weight:UIFontWeightSemibold];
        _subtitleLabel = [UILabel new];
        _subtitleLabel.textColor = [UIColor colorWithWhite:1 alpha:0.5];
        _subtitleLabel.font = [UIFont systemFontOfSize:11 weight:UIFontWeightRegular];
        _toggle = [UISwitch new];
        _toggle.transform = CGAffineTransformMakeScale(0.85, 0.85);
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
    self.toggle.frame = CGRectMake(width - switchSize.width - 14, (height - switchSize.height) / 2.0,
                                   switchSize.width, switchSize.height);
    CGFloat textWidth = width - switchSize.width - 42;
    if (self.subtitleLabel.text.length == 0) {
        self.titleLabel.frame = CGRectMake(14, (height - 20) / 2.0, textWidth, 20);
        self.subtitleLabel.frame = CGRectZero;
    } else {
        self.titleLabel.frame = CGRectMake(14, 8, textWidth, 20);
        self.subtitleLabel.frame = CGRectMake(14, 28, textWidth, 15);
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
        self.backgroundColor = OSCardColor();
        self.contentView.backgroundColor = [UIColor clearColor];
        _titleLabel = [UILabel new];
        _titleLabel.textColor = [UIColor whiteColor];
        _titleLabel.font = [UIFont systemFontOfSize:14 weight:UIFontWeightSemibold];
        _valueLabel = [UILabel new];
        _valueLabel.textColor = [UIColor colorWithWhite:1 alpha:0.65];
        _valueLabel.font = [UIFont monospacedDigitSystemFontOfSize:12 weight:UIFontWeightMedium];
        _valueLabel.textAlignment = NSTextAlignmentRight;
        _slider = [UISlider new];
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
    self.titleLabel.frame = CGRectMake(14, 8, width - 100, 20);
    self.valueLabel.frame = CGRectMake(width - 98, 8, 84, 20);
    self.slider.frame = CGRectMake(10, 34, width - 20, 28);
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
        self.backgroundColor = OSCardColor();
        self.contentView.backgroundColor = [UIColor clearColor];
        _titleLabel = [UILabel new];
        _titleLabel.textColor = [UIColor whiteColor];
        _titleLabel.font = [UIFont systemFontOfSize:14 weight:UIFontWeightSemibold];
        _segmented = [[UISegmentedControl alloc] initWithItems:@[]];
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
    self.titleLabel.frame = CGRectMake(14, 8, width - 28, 20);
    self.segmented.frame = CGRectMake(10, 32, width - 20, 30);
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
        self.backgroundColor = OSCardColor();
        self.contentView.backgroundColor = [UIColor clearColor];
        UIView *selected = [UIView new];
        selected.backgroundColor = [UIColor colorWithWhite:1 alpha:0.14];
        self.selectedBackgroundView = selected;
        _titleLabel = [UILabel new];
        _titleLabel.textColor = [UIColor whiteColor];
        _titleLabel.font = [UIFont systemFontOfSize:14 weight:UIFontWeightMedium];
        _subtitleLabel = [UILabel new];
        _subtitleLabel.textColor = [UIColor colorWithWhite:1 alpha:0.5];
        _subtitleLabel.font = [UIFont systemFontOfSize:11 weight:UIFontWeightRegular];
        _trailingLabel = [UILabel new];
        _trailingLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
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
    CGFloat trailingWidth = 72;
    CGFloat textWidth = width - 28 - trailingWidth;
    if (self.subtitleLabel.text.length == 0) {
        self.titleLabel.frame = CGRectMake(14, (height - 20) / 2.0, textWidth, 20);
        self.subtitleLabel.frame = CGRectZero;
    } else {
        self.titleLabel.frame = CGRectMake(14, 8, textWidth, 20);
        self.subtitleLabel.frame = CGRectMake(14, 27, textWidth, 15);
    }
    self.trailingLabel.frame = CGRectMake(width - trailingWidth - 14, (height - 18) / 2.0, trailingWidth, 18);
}
@end

#pragma mark - Ventana de categoría

@interface OSControlListView () <UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, strong) UIView *headerView;
@property (nonatomic, strong) UIImageView *iconView;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UIButton *closeButton;
@property (nonatomic, strong) UIView *accentLine;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, copy) OSTab *tab;
@property (nonatomic, copy) NSArray<OSSection *> *sections;
@property (nonatomic, assign) CGPoint dragStart;
@end

@implementation OSControlListView

static NSArray<OSSection *> *(^gExtraSectionsProvider)(NSString *tabKey) = nil;

+ (void)setExtraSectionsProvider:(NSArray<OSSection *> *(^)(NSString *))extraSectionsProvider {
    gExtraSectionsProvider = [extraSectionsProvider copy];
}

+ (NSArray<OSSection *> *(^)(NSString *))extraSectionsProvider {
    return gExtraSectionsProvider;
}

- (void)rebuildSections {
    NSMutableArray<OSSection *> *all = [NSMutableArray arrayWithArray:self.tab.sections ?: @[]];
    if (gExtraSectionsProvider) {
        NSArray<OSSection *> *extra = gExtraSectionsProvider(self.tabKey);
        if (extra.count > 0) [all addObjectsFromArray:extra];
    }
    self.sections = all;
    [self updatePreferredSizeInBounds:CGRectZero];
    [self.tableView reloadData];
}

- (instancetype)initWithTab:(OSTab *)tab {
    self = [super initWithFrame:CGRectMake(0, 0, 330, 320)];
    if (self) {
        _tab = tab;
        _tabKey = [tab.key copy];

        self.backgroundColor = [UIColor colorWithWhite:0.07 alpha:0.94];
        self.layer.cornerRadius = 22;
        self.layer.masksToBounds = YES;
        self.layer.borderWidth = 1.0;
        self.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.14].CGColor;

        _headerView = [UIView new];
        _headerView.backgroundColor = [UIColor clearColor];
        [self addSubview:_headerView];

        _iconView = [UIImageView new];
        _iconView.image = [UIImage systemImageNamed:tab.symbol];
        _iconView.tintColor = OSAccentColor();
        _iconView.contentMode = UIViewContentModeScaleAspectFit;
        [_headerView addSubview:_iconView];

        _titleLabel = [UILabel new];
        _titleLabel.text = tab.title;
        _titleLabel.textColor = [UIColor whiteColor];
        _titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightHeavy];
        [_headerView addSubview:_titleLabel];

        _closeButton = [UIButton buttonWithType:UIButtonTypeSystem];
        [_closeButton setImage:[UIImage systemImageNamed:@"xmark"] forState:UIControlStateNormal];
        _closeButton.tintColor = [UIColor colorWithWhite:1 alpha:0.75];
        _closeButton.backgroundColor = [UIColor colorWithWhite:1 alpha:0.08];
        _closeButton.layer.cornerRadius = 14;
        [_closeButton addTarget:self action:@selector(closeTapped) forControlEvents:UIControlEventTouchUpInside];
        [_headerView addSubview:_closeButton];

        _accentLine = [UIView new];
        _accentLine.backgroundColor = OSAccentColor();
        _accentLine.alpha = 0.85;
        [self addSubview:_accentLine];

        _tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleInsetGrouped];
        _tableView.backgroundColor = [UIColor clearColor];
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;
        _tableView.dataSource = self;
        _tableView.delegate = self;
        _tableView.indicatorStyle = UIScrollViewIndicatorStyleWhite;
        _tableView.contentInset = UIEdgeInsetsMake(0, 0, 10, 0);
        [_tableView registerClass:[OSToggleCell class] forCellReuseIdentifier:@"toggle"];
        [_tableView registerClass:[OSSliderCell class] forCellReuseIdentifier:@"slider"];
        [_tableView registerClass:[OSChoiceCell class] forCellReuseIdentifier:@"choice"];
        [_tableView registerClass:[OSButtonCell class] forCellReuseIdentifier:@"button"];
        [self addSubview:_tableView];

        UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(headerPanned:)];
        [_headerView addGestureRecognizer:pan];

        self.layer.shadowColor = [UIColor blackColor].CGColor;
        self.layer.shadowOpacity = 0.35;
        self.layer.shadowRadius = 12;
        self.layer.shadowOffset = CGSizeMake(0, 6);
        self.layer.masksToBounds = NO;

        [self updatePreferredSizeInBounds:CGRectZero];
        [self rebuildSections];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat width = self.bounds.size.width;
    self.headerView.frame = CGRectMake(0, 0, width, 52);
    self.iconView.frame = CGRectMake(14, 15, 22, 22);
    self.titleLabel.frame = CGRectMake(44, 14, width - 44 - 52, 24);
    self.closeButton.frame = CGRectMake(width - 42, 12, 28, 28);
    self.accentLine.frame = CGRectMake(0, 51, width, 2);
    self.tableView.frame = CGRectMake(0, 52, width, self.bounds.size.height - 52);
}

- (void)updatePreferredSizeInBounds:(CGRect)bounds {
    NSInteger rows = 0;
    for (OSSection *section in self.sections) rows += (NSInteger)section.rows.count;
    CGFloat height = 52 + rows * 54 + self.sections.count * 26 + 16;
    if (height > 560) height = 560;
    if (height < 180) height = 180;
    CGFloat width = 330;
    if (bounds.size.width > 0 && width > bounds.size.width - 24) width = bounds.size.width - 24;
    CGRect frame = self.frame;
    frame.size = CGSizeMake(width, height);
    self.frame = frame;
    [self setNeedsLayout];
}

- (void)reloadValues {
    self.iconView.tintColor = OSAccentColor();
    self.accentLine.backgroundColor = OSAccentColor();
    [self rebuildSections];
}

- (void)restorePositionInBounds:(CGRect)bounds {
    [self updatePreferredSizeInBounds:bounds];
    NSUserDefaults *defaults = [[NSUserDefaults alloc] initWithSuiteName:@"com.onestate.osmenu"];
    NSString *xKey = [NSString stringWithFormat:@"win.%@.x", self.tabKey];
    NSString *yKey = [NSString stringWithFormat:@"win.%@.y", self.tabKey];
    CGFloat x = [defaults objectForKey:xKey] ? [defaults doubleForKey:xKey] : (bounds.size.width - self.bounds.size.width - 16);
    CGFloat y = [defaults objectForKey:yKey] ? [defaults doubleForKey:yKey] : 90;
    x = MIN(MAX(x, 8), MAX(8, bounds.size.width - self.bounds.size.width - 8));
    y = MIN(MAX(y, 54), MAX(54, bounds.size.height - self.bounds.size.height - 16));
    CGRect frame = self.frame;
    frame.origin = CGPointMake(x, y);
    self.frame = frame;
}

- (void)closeTapped {
    if (self.onClose) self.onClose();
}

- (void)headerPanned:(UIPanGestureRecognizer *)gesture {
    UIView *parent = self.superview;
    if (!parent) return;
    if (gesture.state == UIGestureRecognizerStateBegan) {
        self.dragStart = self.frame.origin;
    }
    CGPoint translation = [gesture translationInView:parent];
    CGRect frame = self.frame;
    frame.origin.x = MIN(MAX(self.dragStart.x + translation.x, 8), MAX(8, parent.bounds.size.width - frame.size.width - 8));
    frame.origin.y = MIN(MAX(self.dragStart.y + translation.y, 54), MAX(54, parent.bounds.size.height - frame.size.height - 16));
    self.frame = frame;

    if (gesture.state == UIGestureRecognizerStateEnded || gesture.state == UIGestureRecognizerStateCancelled) {
        NSUserDefaults *defaults = [[NSUserDefaults alloc] initWithSuiteName:@"com.onestate.osmenu"];
        [defaults setDouble:frame.origin.x forKey:[NSString stringWithFormat:@"win.%@.x", self.tabKey]];
        [defaults setDouble:frame.origin.y forKey:[NSString stringWithFormat:@"win.%@.y", self.tabKey]];
        [defaults synchronize];
    }
}

#pragma mark - Tabla

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return self.sections.count;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.sections[section].rows.count;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    return self.sections[section].title;
}

- (void)tableView:(UITableView *)tableView willDisplayHeaderView:(UIView *)view forSection:(NSInteger)section {
    if ([view isKindOfClass:[UITableViewHeaderFooterView class]]) {
        UITableViewHeaderFooterView *header = (UITableViewHeaderFooterView *)view;
        header.textLabel.textColor = [UIColor colorWithWhite:1 alpha:0.55];
        header.textLabel.font = [UIFont systemFontOfSize:11 weight:UIFontWeightSemibold];
    }
}

- (OSRow *)rowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section >= (NSInteger)self.sections.count) return nil;
    NSArray<OSRow *> *rows = self.sections[indexPath.section].rows;
    if (indexPath.row >= (NSInteger)rows.count) return nil;
    return rows[indexPath.row];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    OSRow *row = [self rowAtIndexPath:indexPath];
    OSSettings *store = [OSSettings shared];

    if (row.kind == OSRowKindToggle) {
        OSToggleCell *cell = [tableView dequeueReusableCellWithIdentifier:@"toggle" forIndexPath:indexPath];
        [cell configureWithRow:row value:[store boolForKey:row.key defaultValue:row.defaultBool]];
        __weak OSSettings *weakStore = store;
        NSString *key = row.key;
        cell.onChange = ^(BOOL on) {
            [weakStore setBool:on forKey:key];
        };
        return cell;
    }
    if (row.kind == OSRowKindSlider) {
        OSSliderCell *cell = [tableView dequeueReusableCellWithIdentifier:@"slider" forIndexPath:indexPath];
        [cell configureWithRow:row value:[store doubleForKey:row.key defaultValue:row.defaultNumber]];
        __weak OSSettings *weakStore = store;
        NSString *key = row.key;
        cell.onChange = ^(double value) {
            [weakStore setDouble:value forKey:key];
        };
        return cell;
    }
    if (row.kind == OSRowKindChoice) {
        OSChoiceCell *cell = [tableView dequeueReusableCellWithIdentifier:@"choice" forIndexPath:indexPath];
        [cell configureWithRow:row value:[store integerForKey:row.key defaultValue:(NSInteger)row.defaultNumber]];
        __weak OSSettings *weakStore = store;
        NSString *key = row.key;
        cell.onChange = ^(NSInteger index) {
            [weakStore setInteger:index forKey:key];
        };
        return cell;
    }

    OSButtonCell *cell = [tableView dequeueReusableCellWithIdentifier:@"button" forIndexPath:indexPath];
    [cell configureWithRow:row];
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    OSRow *row = [self rowAtIndexPath:indexPath];
    switch (row.kind) {
        case OSRowKindToggle:
            return row.subtitle.length > 0 ? 54 : 46;
        case OSRowKindSlider:
            return 70;
        case OSRowKindChoice:
            return 70;
        case OSRowKindButton:
        default:
            return row.subtitle.length > 0 ? 52 : 44;
    }
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    OSRow *row = [self rowAtIndexPath:indexPath];
    if (row.kind == OSRowKindButton && self.onAction) {
        self.onAction(row);
    }
}

@end
