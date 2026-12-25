#import "OSMenuViewController.h"

#import <QuartzCore/QuartzCore.h>

#import "OSSettings.h"
#import "OSTheme.h"

@interface OSMenuCard : UIControl
@property (nonatomic, copy) OSTab *tab;
@property (nonatomic, strong) UIImageView *iconView;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *detailLabel;
@property (nonatomic, strong) UIView *accentBar;
- (instancetype)initWithTab:(OSTab *)tab;
@end

@implementation OSMenuCard
- (instancetype)initWithTab:(OSTab *)tab {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        _tab = tab;
        self.backgroundColor = [UIColor colorWithWhite:1 alpha:0.08];
        self.layer.cornerRadius = 18;
        self.layer.borderWidth = 1.0;
        self.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.10].CGColor;

        _accentBar = [UIView new];
        _accentBar.backgroundColor = OSAccentColor();
        _accentBar.layer.cornerRadius = 2;
        [self addSubview:_accentBar];

        _iconView = [UIImageView new];
        _iconView.image = [UIImage systemImageNamed:tab.symbol];
        _iconView.tintColor = OSAccentColor();
        _iconView.contentMode = UIViewContentModeScaleAspectFit;
        [self addSubview:_iconView];

        _titleLabel = [UILabel new];
        _titleLabel.text = tab.title;
        _titleLabel.textColor = [UIColor whiteColor];
        _titleLabel.font = [UIFont systemFontOfSize:15 weight:UIFontWeightHeavy];
        _titleLabel.adjustsFontSizeToFitWidth = YES;
        [self addSubview:_titleLabel];

        NSInteger count = 0;
        for (OSSection *section in tab.sections) count += (NSInteger)section.rows.count;
        _detailLabel = [UILabel new];
        _detailLabel.text = [NSString stringWithFormat:@"%ld controles", (long)count];
        _detailLabel.textColor = [UIColor colorWithWhite:1 alpha:0.5];
        _detailLabel.font = [UIFont systemFontOfSize:11 weight:UIFontWeightMedium];
        [self addSubview:_detailLabel];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat width = self.bounds.size.width;
    CGFloat height = self.bounds.size.height;
    self.accentBar.frame = CGRectMake(12, 14, 3, height - 28);
    self.iconView.frame = CGRectMake(24, 14, 26, 26);
    self.titleLabel.frame = CGRectMake(24, 46, width - 36, 22);
    self.detailLabel.frame = CGRectMake(24, 68, width - 36, 14);
}

- (void)applyTheme {
    self.iconView.tintColor = OSAccentColor();
    self.accentBar.backgroundColor = OSAccentColor();
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    self.alpha = 0.65;
}

- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    self.alpha = 1.0;
    [self sendActionsForControlEvents:UIControlEventTouchUpInside];
}

- (void)touchesCancelled:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    self.alpha = 1.0;
}
@end

@interface OSMenuViewController () <UITableViewDataSource, UITableViewDelegate, UITextFieldDelegate>
@property (nonatomic, strong) UIVisualEffectView *blurView;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *versionLabel;
@property (nonatomic, strong) UIButton *closeButton;
@property (nonatomic, strong) UISearchTextField *searchField;
@property (nonatomic, strong) UIScrollView *cardScroll;
@property (nonatomic, strong) NSMutableArray<OSMenuCard *> *cards;
@property (nonatomic, strong) UITableView *resultsTable;
@property (nonatomic, copy) NSArray<NSDictionary *> *results;  // @{@"row": OSRow, @"tab": OSTab}
@property (nonatomic, strong) UILabel *toastLabel;
@property (nonatomic, assign) NSInteger toastGeneration;
@end

@implementation OSMenuViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.cards = [NSMutableArray array];

    self.view.backgroundColor = [UIColor clearColor];
    self.view.layer.cornerRadius = 26;
    self.view.layer.masksToBounds = YES;
    self.view.layer.borderWidth = 1.0;
    self.view.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.14].CGColor;

    self.blurView = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemChromeMaterialDark]];
    self.blurView.userInteractionEnabled = NO;
    [self.view addSubview:self.blurView];

    self.titleLabel = [UILabel new];
    self.titleLabel.text = @"ONE STATE";
    self.titleLabel.textColor = [UIColor whiteColor];
    self.titleLabel.font = [UIFont systemFontOfSize:20 weight:UIFontWeightHeavy];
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
    self.closeButton.layer.cornerRadius = 18;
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
    [self.searchField addTarget:self action:@selector(searchChanged) forControlEvents:UIControlEventEditingChanged];
    [self.view addSubview:self.searchField];

    self.cardScroll = [UIScrollView new];
    self.cardScroll.showsVerticalScrollIndicator = NO;
    [self.view addSubview:self.cardScroll];

    for (OSTab *tab in [OSSchema tabs]) {
        OSMenuCard *card = [[OSMenuCard alloc] initWithTab:tab];
        [card addTarget:self action:@selector(cardTapped:) forControlEvents:UIControlEventTouchUpInside];
        [self.cardScroll addSubview:card];
        [self.cards addObject:card];
    }

    self.resultsTable = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.resultsTable.backgroundColor = [UIColor clearColor];
    self.resultsTable.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.resultsTable.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;
    self.resultsTable.dataSource = self;
    self.resultsTable.delegate = self;
    self.resultsTable.hidden = YES;
    self.resultsTable.keyboardDismissMode = UIScrollViewKeyboardDismissModeOnDrag;
    [self.view addSubview:self.resultsTable];

    self.toastLabel = [UILabel new];
    self.toastLabel.textColor = [UIColor whiteColor];
    self.toastLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
    self.toastLabel.textAlignment = NSTextAlignmentCenter;
    self.toastLabel.numberOfLines = 2;
    self.toastLabel.backgroundColor = [UIColor colorWithWhite:0 alpha:0.78];
    self.toastLabel.layer.cornerRadius = 12;
    self.toastLabel.layer.masksToBounds = YES;
    self.toastLabel.alpha = 0.0;
    [self.view addSubview:self.toastLabel];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGFloat width = self.view.bounds.size.width;
    CGFloat height = self.view.bounds.size.height;
    const CGFloat pad = 16;

    self.blurView.frame = self.view.bounds;
    self.titleLabel.frame = CGRectMake(pad + 4, 16, width - 110, 26);
    self.versionLabel.frame = CGRectMake(pad + 4, 42, width - 110, 14);
    self.closeButton.frame = CGRectMake(width - 50, 16, 36, 36);
    self.searchField.frame = CGRectMake(pad, 62, width - pad * 2, 36);

    CGFloat contentY = 106;
    self.cardScroll.frame = CGRectMake(0, contentY, width, height - contentY);
    self.resultsTable.frame = self.cardScroll.frame;

    CGFloat cardWidth = (width - pad * 3) / 2.0;
    CGFloat cardHeight = 94;
    for (NSUInteger i = 0; i < self.cards.count; i++) {
        NSUInteger column = i % 2;
        NSUInteger rowIndex = i / 2;
        self.cards[i].frame = CGRectMake(pad + column * (cardWidth + pad), rowIndex * (cardHeight + 12), cardWidth, cardHeight);
    }
    NSInteger rows = (NSInteger)((self.cards.count + 1) / 2);
    self.cardScroll.contentSize = CGSizeMake(width, rows * (cardHeight + 12) + 8);

    CGSize toastSize = [self.toastLabel sizeThatFits:CGSizeMake(width - 64, 60)];
    CGFloat toastWidth = MIN(width - 64, toastSize.width + 32);
    self.toastLabel.frame = CGRectMake((width - toastWidth) / 2.0, height - 52, toastWidth, 32);
}

#pragma mark - Acciones

- (void)closeTapped {
    if (self.onClose) self.onClose();
}

- (void)cardTapped:(OSMenuCard *)sender {
    if (self.onOpenTab) self.onOpenTab(sender.tab);
}

- (void)searchChanged {
    NSString *query = [[self.searchField.text ?: @"" stringByTrimmingCharactersInSet:
                        [NSCharacterSet whitespaceAndNewlineCharacterSet]] lowercaseString];
    if (query.length == 0) {
        self.results = @[];
        self.resultsTable.hidden = YES;
        self.cardScroll.hidden = NO;
        [self.resultsTable reloadData];
        return;
    }

    NSMutableArray<NSDictionary *> *matches = [NSMutableArray array];
    for (OSTab *tab in [OSSchema tabs]) {
        for (OSSection *section in tab.sections) {
            for (OSRow *row in section.rows) {
                if ([[row.title lowercaseString] containsString:query] ||
                    [[row.subtitle ?: @"" lowercaseString] containsString:query]) {
                    [matches addObject:@{@"row": row, @"tab": tab}];
                    if (matches.count >= 80) break;
                }
            }
        }
    }
    self.results = matches;
    self.cardScroll.hidden = YES;
    self.resultsTable.hidden = NO;
    [self.resultsTable reloadData];
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    [textField resignFirstResponder];
    return YES;
}

- (void)reloadFromSettings {
    for (OSMenuCard *card in self.cards) [card applyTheme];
    self.searchField.tintColor = OSAccentColor();
    [self searchChanged];
}

#pragma mark - Tabla de resultados

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return (NSInteger)self.results.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *identifier = @"result";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:identifier];
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:identifier];
        cell.backgroundColor = [UIColor colorWithWhite:1 alpha:0.07];
        cell.textLabel.textColor = [UIColor whiteColor];
        cell.textLabel.font = [UIFont systemFontOfSize:14 weight:UIFontWeightSemibold];
        cell.detailTextLabel.textColor = [UIColor colorWithWhite:1 alpha:0.5];
        cell.detailTextLabel.font = [UIFont systemFontOfSize:11 weight:UIFontWeightMedium];
        cell.selectionStyle = UITableViewCellSelectionStyleDefault;
    }
    NSDictionary *entry = self.results[indexPath.row];
    OSRow *row = entry[@"row"];
    OSTab *tab = entry[@"tab"];
    cell.textLabel.text = row.title;
    cell.detailTextLabel.text = [NSString stringWithFormat:@"%@%@%@", tab.title,
                                  row.subtitle.length > 0 ? @" · " : @"",
                                  row.subtitle ?: @""];
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 52;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    NSDictionary *entry = self.results[indexPath.row];
    OSTab *tab = entry[@"tab"];
    if (self.onOpenTab && tab) self.onOpenTab(tab);
}

#pragma mark - Aviso

- (void)showToast:(NSString *)text {
    self.toastGeneration += 1;
    NSInteger generation = self.toastGeneration;
    self.toastLabel.text = text;
    self.toastLabel.alpha = 0.0;
    [UIView animateWithDuration:0.2 animations:^{
        self.toastLabel.alpha = 1.0;
    } completion:^(BOOL finished) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.8 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{
            if (generation != self.toastGeneration) return;
            [UIView animateWithDuration:0.3 animations:^{
                self.toastLabel.alpha = 0.0;
            }];
        });
    }];
}

@end
