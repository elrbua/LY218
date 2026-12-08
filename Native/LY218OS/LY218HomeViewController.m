#import "LY218HomeViewController.h"
#import "LY218ModuleViewController.h"
#import "LY218FilesViewController.h"

@interface LY218HomeViewController ()
@property (nonatomic, strong) UILabel *clockLabel;
@property (nonatomic, strong) UILabel *dateLabel;
@property (nonatomic, strong) UILabel *greetingLabel;
@property (nonatomic, strong) UIView *heroPanel;
@property (nonatomic, strong) NSArray *moduleButtons;
@property (nonatomic, strong) NSTimer *clockTimer;
@end

@implementation LY218HomeViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0.925 green:0.949 blue:0.969 alpha:1.0];
    self.navigationController.navigationBarHidden = YES;
    [self buildHome];
    [self updateClock];
    self.clockTimer = [NSTimer scheduledTimerWithTimeInterval:30.0 target:self selector:@selector(updateClock) userInfo:nil repeats:YES];
}

- (void)dealloc {
    [self.clockTimer invalidate];
}

- (UIColor *)navyColor {
    return [UIColor colorWithRed:0.10 green:0.20 blue:0.30 alpha:1.0];
}

- (void)buildHome {
    self.heroPanel = [[UIView alloc] initWithFrame:CGRectZero];
    self.heroPanel.backgroundColor = [self navyColor];
    self.heroPanel.layer.cornerRadius = 18.0;
    [self.view addSubview:self.heroPanel];

    UILabel *brand = [[UILabel alloc] initWithFrame:CGRectZero];
    brand.text = @"LY218";
    brand.font = [UIFont boldSystemFontOfSize:30.0];
    brand.textColor = [UIColor whiteColor];
    [self.heroPanel addSubview:brand];

    UILabel *edition = [[UILabel alloc] initWithFrame:CGRectZero];
    edition.text = @"OS  ·  NOVA DESIGN SYSTEM";
    edition.font = [UIFont boldSystemFontOfSize:11.0];
    edition.textColor = [UIColor colorWithWhite:0.78 alpha:1.0];
    [self.heroPanel addSubview:edition];

    self.clockLabel = [[UILabel alloc] initWithFrame:CGRectZero];
    self.clockLabel.font = [UIFont systemFontOfSize:48.0];
    self.clockLabel.textColor = [UIColor whiteColor];
    self.clockLabel.textAlignment = NSTextAlignmentRight;
    [self.heroPanel addSubview:self.clockLabel];

    self.dateLabel = [[UILabel alloc] initWithFrame:CGRectZero];
    self.dateLabel.font = [UIFont systemFontOfSize:13.0];
    self.dateLabel.textColor = [UIColor colorWithWhite:0.82 alpha:1.0];
    self.dateLabel.textAlignment = NSTextAlignmentRight;
    [self.heroPanel addSubview:self.dateLabel];

    self.greetingLabel = [[UILabel alloc] initWithFrame:CGRectZero];
    self.greetingLabel.text = @"Your space. Your essentials.";
    self.greetingLabel.font = [UIFont systemFontOfSize:18.0];
    self.greetingLabel.textColor = [self navyColor];
    [self.view addSubview:self.greetingLabel];

    NSArray *titles = @[@"Browser", @"PDF Reader", @"Files", @"Media", @"LY218 Cloud", @"Settings"];
    NSArray *subtitles = @[@"Explore the web", @"Read documents", @"Manage your files", @"Audio and video", @"Cloud workspace", @"Device preferences"];
    NSArray *symbols = @[@"◎", @"▤", @"▣", @"♫", @"☁", @"⚙"];
    NSArray *keys = @[@"browser", @"pdf", @"files", @"media", @"cloud", @"settings"];
    NSMutableArray *buttons = [NSMutableArray array];

    for (NSInteger i = 0; i < [titles count]; i++) {
        UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
        button.backgroundColor = [UIColor whiteColor];
        button.layer.cornerRadius = 14.0;
        button.layer.borderWidth = 1.0;
        button.layer.borderColor = [UIColor colorWithRed:0.84 green:0.88 blue:0.92 alpha:1.0].CGColor;
        button.tag = i;
        button.accessibilityLabel = titles[i];
        [button addTarget:self action:@selector(openModule:) forControlEvents:UIControlEventTouchUpInside];

        UILabel *symbol = [[UILabel alloc] initWithFrame:CGRectZero];
        symbol.text = symbols[i];
        symbol.font = [UIFont systemFontOfSize:27.0];
        symbol.textColor = [UIColor colorWithRed:0.25 green:0.52 blue:0.70 alpha:1.0];
        symbol.textAlignment = NSTextAlignmentCenter;
        symbol.tag = 101;
        [button addSubview:symbol];

        UILabel *title = [[UILabel alloc] initWithFrame:CGRectZero];
        title.text = titles[i];
        title.font = [UIFont boldSystemFontOfSize:17.0];
        title.textColor = [self navyColor];
        title.textAlignment = NSTextAlignmentCenter;
        title.tag = 102;
        [button addSubview:title];

        UILabel *subtitle = [[UILabel alloc] initWithFrame:CGRectZero];
        subtitle.text = subtitles[i];
        subtitle.font = [UIFont systemFontOfSize:11.0];
        subtitle.textColor = [UIColor grayColor];
        subtitle.textAlignment = NSTextAlignmentCenter;
        subtitle.tag = 103;
        [button addSubview:subtitle];

        [self.view addSubview:button];
        [buttons addObject:button];
    }
    self.moduleButtons = buttons;
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];

    CGFloat width = self.view.bounds.size.width;
    CGFloat height = self.view.bounds.size.height;
    CGFloat margin = (width > 900.0) ? 34.0 : 22.0;
    CGFloat heroHeight = (height < 600.0) ? 128.0 : 150.0;

    self.heroPanel.frame = CGRectMake(margin, 22.0, width - margin * 2.0, heroHeight);
    UILabel *brand = self.heroPanel.subviews[0];
    UILabel *edition = self.heroPanel.subviews[1];
    brand.frame = CGRectMake(24.0, 22.0, 220.0, 42.0);
    edition.frame = CGRectMake(26.0, 68.0, 250.0, 22.0);
    self.clockLabel.frame = CGRectMake(self.heroPanel.bounds.size.width - 250.0, 22.0, 220.0, 62.0);
    self.dateLabel.frame = CGRectMake(self.heroPanel.bounds.size.width - 270.0, 86.0, 240.0, 24.0);

    CGFloat sectionY = CGRectGetMaxY(self.heroPanel.frame) + 22.0;
    self.greetingLabel.frame = CGRectMake(margin + 4.0, sectionY, width - margin * 2.0 - 8.0, 28.0);

    BOOL landscape = width > height;
    NSInteger columns = landscape ? 3 : 2;
    CGFloat gap = 14.0;
    CGFloat gridTop = sectionY + 42.0;
    CGFloat availableWidth = width - margin * 2.0;
    CGFloat tileWidth = (availableWidth - gap * (columns - 1)) / columns;
    CGFloat remainingHeight = MAX(190.0, height - gridTop - 24.0);
    CGFloat tileHeight = MIN(116.0, (remainingHeight - gap * 2.0) / 2.0);
    if (!landscape) tileHeight = MIN(112.0, (remainingHeight - gap * 2.0) / 3.0);

    for (NSInteger i = 0; i < [self.moduleButtons count]; i++) {
        NSInteger row = i / columns;
        NSInteger column = i % columns;
        UIButton *button = self.moduleButtons[i];
        CGFloat x = margin + column * (tileWidth + gap);
        CGFloat y = gridTop + row * (tileHeight + gap);
        button.frame = CGRectMake(x, y, tileWidth, tileHeight);

        UILabel *symbol = (UILabel *)[button viewWithTag:101];
        UILabel *title = (UILabel *)[button viewWithTag:102];
        UILabel *subtitle = (UILabel *)[button viewWithTag:103];
        symbol.frame = CGRectMake(10.0, 8.0, tileWidth - 20.0, 34.0);
        title.frame = CGRectMake(8.0, 43.0, tileWidth - 16.0, 25.0);
        subtitle.frame = CGRectMake(8.0, 70.0, tileWidth - 16.0, 22.0);
    }
}

- (void)updateClock {
    NSDate *now = [NSDate date];
    NSDateFormatter *timeFormatter = [[NSDateFormatter alloc] init];
    timeFormatter.locale = [NSLocale currentLocale];
    timeFormatter.dateFormat = @"HH:mm";
    self.clockLabel.text = [timeFormatter stringFromDate:now];

    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    dateFormatter.locale = [NSLocale currentLocale];
    dateFormatter.dateStyle = NSDateFormatterFullStyle;
    dateFormatter.timeStyle = NSDateFormatterNoStyle;
    self.dateLabel.text = [dateFormatter stringFromDate:now];
}

- (void)openModule:(UIButton *)sender {
    NSArray *keys = @[@"browser", @"pdf", @"files", @"media", @"cloud", @"settings"];
    NSString *key = keys[sender.tag];
    if ([key isEqualToString:@"browser"]) {
        [self showBrowserPrompt];
        return;
    }
    if ([key isEqualToString:@"files"]) {
        LY218FilesViewController *files = [[LY218FilesViewController alloc] init];
        [self.navigationController pushViewController:files animated:YES];
        return;
    }
    LY218ModuleViewController *module = [[LY218ModuleViewController alloc] initWithModule:key];
    [self.navigationController pushViewController:module animated:YES];
}

- (void)showBrowserPrompt {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Open website" message:@"Enter a website address. It will open in Safari." preferredStyle:UIAlertControllerStyleAlert];
    [alert addTextFieldWithConfigurationHandler:^(UITextField *field) {
        field.placeholder = @"https://example.com";
        field.keyboardType = UIKeyboardTypeURL;
        field.autocapitalizationType = UITextAutocapitalizationTypeNone;
        field.autocorrectionType = UITextAutocorrectionTypeNo;
    }];
    [alert addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:nil]];
    [alert addAction:[UIAlertAction actionWithTitle:@"Open" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        NSString *value = [[alert.textFields.firstObject.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]] copy];
        if (value.length == 0) return;
        NSString *address = value;
        if ([address rangeOfString:@"://"].location == NSNotFound) address = [@"https://" stringByAppendingString:address];
        NSURL *url = [NSURL URLWithString:address];
        if (url && url.scheme.length > 0 && url.host.length > 0) {
            [[UIApplication sharedApplication] openURL:url];
        } else {
            UIAlertView *error = [[UIAlertView alloc] initWithTitle:@"Invalid address" message:@"Please enter a valid website address." delegate:nil cancelButtonTitle:@"OK" otherButtonTitles:nil];
            [error show];
        }
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

@end
