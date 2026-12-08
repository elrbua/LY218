#import "LY218HomeViewController.h"
#import "LY218ModuleViewController.h"
#import <objc/runtime.h>

@interface LY218HomeViewController ()
@property (nonatomic, strong) UILabel *clockLabel;
@property (nonatomic, strong) NSTimer *clockTimer;
@end

@implementation LY218HomeViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0.93 green:0.96 blue:0.99 alpha:1.0];
    [self buildHome];
    [self updateClock];
    self.clockTimer = [NSTimer scheduledTimerWithTimeInterval:30.0 target:self selector:@selector(updateClock) userInfo:nil repeats:YES];
}

- (void)dealloc {
    [self.clockTimer invalidate];
}

- (void)buildHome {
    CGFloat width = self.view.bounds.size.width;
    UILabel *brand = [[UILabel alloc] initWithFrame:CGRectMake(34, 28, width - 68, 54)];
    brand.text = @"LY218 OS";
    brand.font = [UIFont boldSystemFontOfSize:32];
    brand.textColor = [UIColor colorWithRed:0.12 green:0.25 blue:0.38 alpha:1];
    [self.view addSubview:brand];

    self.clockLabel = [[UILabel alloc] initWithFrame:CGRectMake(34, 105, width - 68, 90)];
    self.clockLabel.font = [UIFont systemFontOfSize:54 weight:UIFontWeightLight];
    self.clockLabel.textColor = [UIColor colorWithRed:0.20 green:0.43 blue:0.62 alpha:1];
    [self.view addSubview:self.clockLabel];

    UILabel *caption = [[UILabel alloc] initWithFrame:CGRectMake(38, 190, width - 76, 30)];
    caption.text = @"NOVA Design System 1.0  ·  Native iOS foundation";
    caption.font = [UIFont systemFontOfSize:15];
    caption.textColor = [UIColor grayColor];
    [self.view addSubview:caption];

    NSArray *titles = @[@"Browser", @"PDF Reader", @"Files", @"Media", @"LY218 Cloud", @"Settings"];
    NSArray *keys = @[@"browser", @"pdf", @"files", @"media", @"cloud", @"settings"];
    CGFloat gap = 18.0, tileWidth = (width - 68.0 - gap * 2.0) / 3.0;
    CGFloat tileHeight = 112.0, startY = 260.0;
    for (NSInteger i = 0; i < [titles count]; i++) {
        NSInteger row = i / 3, col = i % 3;
        CGRect frame = CGRectMake(34 + col * (tileWidth + gap), startY + row * (tileHeight + gap), tileWidth, tileHeight);
        UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
        button.frame = frame;
        button.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.92];
        button.layer.cornerRadius = 16.0;
        button.layer.borderColor = [UIColor colorWithRed:0.82 green:0.88 blue:0.93 alpha:1].CGColor;
        button.layer.borderWidth = 1.0;
        button.tag = i;
        [button setTitle:titles[i] forState:UIControlStateNormal];
        [button setTitleColor:[UIColor colorWithRed:0.16 green:0.31 blue:0.44 alpha:1] forState:UIControlStateNormal];
        button.titleLabel.font = [UIFont boldSystemFontOfSize:20];
        [button addTarget:self action:@selector(openModule:) forControlEvents:UIControlEventTouchUpInside];
        [self.view addSubview:button];
        objc_setAssociatedObject(button, "ly218.module", keys[i], OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
}

- (void)updateClock {
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.locale = [NSLocale currentLocale];
    formatter.dateFormat = @"HH:mm";
    self.clockLabel.text = [formatter stringFromDate:[NSDate date]];
}

- (void)openModule:(UIButton *)sender {
    NSString *key = objc_getAssociatedObject(sender, "ly218.module");
    if ([key isEqualToString:@"browser"]) {
        NSURL *url = [NSURL URLWithString:@"https://www.wikipedia.org/"];
        if ([[UIApplication sharedApplication] canOpenURL:url]) {
            [[UIApplication sharedApplication] openURL:url];
        }
        return;
    }
    LY218ModuleViewController *module = [[LY218ModuleViewController alloc] initWithModule:key];
    [self.navigationController pushViewController:module animated:YES];
}

@end
