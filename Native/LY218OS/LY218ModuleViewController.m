#import "LY218ModuleViewController.h"

@interface LY218ModuleViewController ()
@property (nonatomic, copy) NSString *moduleName;
@end

@implementation LY218ModuleViewController

- (instancetype)initWithModule:(NSString *)module {
    self = [super init];
    if (self) { _moduleName = [module copy]; }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0.95 green:0.97 blue:0.99 alpha:1];
    UIButton *back = [UIButton buttonWithType:UIButtonTypeSystem];
    back.frame = CGRectMake(24, 28, 130, 44);
    [back setTitle:@"‹  LY218 Home" forState:UIControlStateNormal];
    [back addTarget:self action:@selector(goBack) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:back];

    UILabel *title = [[UILabel alloc] initWithFrame:CGRectMake(34, 100, self.view.bounds.size.width - 68, 54)];
    title.text = [self displayName];
    title.font = [UIFont boldSystemFontOfSize:30];
    title.textColor = [UIColor colorWithRed:0.12 green:0.25 blue:0.38 alpha:1];
    [self.view addSubview:title];

    UILabel *status = [[UILabel alloc] initWithFrame:CGRectMake(38, 170, self.view.bounds.size.width - 76, 130)];
    status.numberOfLines = 0;
    status.font = [UIFont systemFontOfSize:19];
    status.textColor = [UIColor darkGrayColor];
    status.text = @"Native application shell is active. This module is a foundation placeholder; functionality will be added and verified separately on iOS 9.3.5.";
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
