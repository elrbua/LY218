#import "LY218ModuleViewController.h"

@interface LY218ModuleViewController ()
@property (nonatomic, copy) NSString *moduleName;
@property (nonatomic, strong) UISwitch *darkModeSwitch;
@property (nonatomic, strong) UISegmentedControl *languageControl;
@property (nonatomic, strong) UILabel *settingsStatusLabel;
@end

@implementation LY218ModuleViewController

- (instancetype)initWithModule:(NSString *)module {
    self = [super init];
    if (self) { _moduleName = [module copy]; }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0.94 green:0.96 blue:0.98 alpha:1.0];
    [self buildHeader];
    if ([self.moduleName isEqualToString:@"settings"]) {
        [self buildSettings];
    } else {
        [self buildPlaceholder];
    }
}

- (void)buildHeader {
    UIButton *back = [UIButton buttonWithType:UIButtonTypeSystem];
    back.frame = CGRectMake(24.0, 22.0, 150.0, 46.0);
    [back setTitle:@"‹  LY218 Home" forState:UIControlStateNormal];
    back.titleLabel.font = [UIFont boldSystemFontOfSize:17.0];
    [back addTarget:self action:@selector(goBack) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:back];

    UILabel *title = [[UILabel alloc] initWithFrame:CGRectZero];
    title.text = [self displayName];
    title.font = [UIFont boldSystemFontOfSize:30.0];
    title.textColor = [UIColor colorWithRed:0.10 green:0.20 blue:0.30 alpha:1.0];
    title.tag = 200;
    [self.view addSubview:title];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    UILabel *title = (UILabel *)[self.view viewWithTag:200];
    title.frame = CGRectMake(34.0, 88.0, self.view.bounds.size.width - 68.0, 48.0);
}

- (void)buildSettings {
    CGFloat width = self.view.bounds.size.width;
    UIView *appearanceCard = [self settingsCardAtY:160.0 width:width];
    UILabel *appearanceTitle = [self settingsLabel:@"Appearance" frame:CGRectMake(22, 16, 260, 30) parent:appearanceCard];
    appearanceTitle.font = [UIFont boldSystemFontOfSize:19.0];
    UILabel *appearanceDetail = [self settingsLabel:@"Use a darker interface" frame:CGRectMake(22, 48, 300, 24) parent:appearanceCard];
    appearanceDetail.font = [UIFont systemFontOfSize:14.0];
    self.darkModeSwitch = [[UISwitch alloc] initWithFrame:CGRectMake(appearanceCard.bounds.size.width - 82.0, 28.0, 60.0, 34.0)];
    self.darkModeSwitch.on = [[NSUserDefaults standardUserDefaults] boolForKey:@"ly218.darkMode"];
    [self.darkModeSwitch addTarget:self action:@selector(darkModeChanged:) forControlEvents:UIControlEventValueChanged];
    [appearanceCard addSubview:self.darkModeSwitch];

    UIView *languageCard = [self settingsCardAtY:270.0 width:width];
    languageCard.frame = CGRectMake(34.0, 270.0, width - 68.0, 126.0);
    UILabel *languageTitle = [self settingsLabel:@"Language" frame:CGRectMake(22, 14, 260, 30) parent:languageCard];
    languageTitle.font = [UIFont boldSystemFontOfSize:19.0];
    UILabel *languageDetail = [self settingsLabel:@"Preferred interface language" frame:CGRectMake(22, 44, 300, 24) parent:languageCard];
    languageDetail.font = [UIFont systemFontOfSize:14.0];
    self.languageControl = [[UISegmentedControl alloc] initWithItems:@[@"English", @"العربية"]];
    self.languageControl.frame = CGRectMake(22.0, 76.0, MIN(340.0, width - 100.0), 34.0);
    NSString *language = [[NSUserDefaults standardUserDefaults] objectForKey:@"ly218.language"];
    self.languageControl.selectedSegmentIndex = [language isEqualToString:@"ar"] ? 1 : 0;
    [self.languageControl addTarget:self action:@selector(languageChanged:) forControlEvents:UIControlEventValueChanged];
    [languageCard addSubview:self.languageControl];

    UIView *aboutCard = [self settingsCardAtY:420.0 width:width];
    aboutCard.frame = CGRectMake(34.0, 420.0, width - 68.0, 138.0);
    UILabel *aboutTitle = [self settingsLabel:@"About LY218 OS" frame:CGRectMake(22, 14, 300, 30) parent:aboutCard];
    aboutTitle.font = [UIFont boldSystemFontOfSize:19.0];
    UILabel *aboutText = [self settingsLabel:@"Version 0.1\nDesigned for iPad 2 · iOS 9.3.5\nNOVA Design System 1.0" frame:CGRectMake(22, 48, width - 140.0, 76.0) parent:aboutCard];
    aboutText.numberOfLines = 0;
    aboutText.font = [UIFont systemFontOfSize:14.0];
    aboutText.textColor = [UIColor darkGrayColor];

    self.settingsStatusLabel = [[UILabel alloc] initWithFrame:CGRectMake(38.0, 570.0, width - 76.0, 28.0)];
    self.settingsStatusLabel.font = [UIFont systemFontOfSize:13.0];
    self.settingsStatusLabel.textColor = [UIColor colorWithRed:0.20 green:0.48 blue:0.35 alpha:1.0];
    self.settingsStatusLabel.text = @"Preferences are stored on this device.";
    [self.view addSubview:self.settingsStatusLabel];

    [self applyAppearance];
}

- (UIView *)settingsCardAtY:(CGFloat)y width:(CGFloat)width {
    UIView *card = [[UIView alloc] initWithFrame:CGRectMake(34.0, y, width - 68.0, 94.0)];
    card.backgroundColor = [UIColor whiteColor];
    card.layer.cornerRadius = 13.0;
    card.layer.borderWidth = 1.0;
    card.layer.borderColor = [UIColor colorWithRed:0.84 green:0.88 blue:0.92 alpha:1.0].CGColor;
    [self.view addSubview:card];
    return card;
}

- (UILabel *)settingsLabel:(NSString *)text frame:(CGRect)frame parent:(UIView *)parent {
    UILabel *label = [[UILabel alloc] initWithFrame:frame];
    label.text = text;
    label.textColor = [UIColor colorWithRed:0.10 green:0.20 blue:0.30 alpha:1.0];
    [parent addSubview:label];
    return label;
}

- (void)darkModeChanged:(UISwitch *)sender {
    [[NSUserDefaults standardUserDefaults] setBool:sender.on forKey:@"ly218.darkMode"];
    [[NSUserDefaults standardUserDefaults] synchronize];
    [self applyAppearance];
    self.settingsStatusLabel.text = @"Appearance preference saved.";
}

- (void)languageChanged:(UISegmentedControl *)sender {
    NSString *language = sender.selectedSegmentIndex == 1 ? @"ar" : @"en";
    [[NSUserDefaults standardUserDefaults] setObject:language forKey:@"ly218.language"];
    [[NSUserDefaults standardUserDefaults] synchronize];
    self.settingsStatusLabel.text = @"Language preference saved. Full localization is coming later.";
}

- (void)applyAppearance {
    BOOL dark = [[NSUserDefaults standardUserDefaults] boolForKey:@"ly218.darkMode"];
    self.view.backgroundColor = dark ? [UIColor colorWithRed:0.10 green:0.14 blue:0.19 alpha:1.0] : [UIColor colorWithRed:0.94 green:0.96 blue:0.98 alpha:1.0];
    for (UIView *view in self.view.subviews) {
        if ([view isKindOfClass:[UIView class]] && view != self.darkModeSwitch && view != self.languageControl) {
            if (view.layer.cornerRadius > 0.0) view.backgroundColor = dark ? [UIColor colorWithRed:0.16 green:0.21 blue:0.27 alpha:1.0] : [UIColor whiteColor];
        }
    }
}

- (void)buildPlaceholder {
    UILabel *status = [[UILabel alloc] initWithFrame:CGRectMake(38.0, 160.0, self.view.bounds.size.width - 76.0, 150.0)];
    status.numberOfLines = 0;
    status.font = [UIFont systemFontOfSize:19.0];
    status.textColor = [UIColor darkGrayColor];
    status.text = @"This module is planned but not implemented yet. Its controls will be enabled after the feature is built and verified on iOS 9.3.5.";
    [self.view addSubview:status];
}

- (NSString *)displayName {
    NSDictionary *names = @{@"pdf":@"PDF Reader", @"files":@"Files", @"media":@"Media", @"cloud":@"LY218 Cloud", @"settings":@"Settings"};
    return names[self.moduleName] ?: @"LY218 Module";
}

- (void)goBack {
    [self.navigationController popViewControllerAnimated:YES];
}

@end
