#import "LY218HomeViewController.h"
#import "LY218FilesService.h"

@interface LY218HomeViewController ()
@property (nonatomic, strong) WKWebView *webView;
@property (nonatomic, strong) UIActivityIndicatorView *loadingView;
@property (nonatomic, strong) LY218FilesService *filesService;
@end

@implementation LY218HomeViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0.93 green:0.95 blue:0.97 alpha:1.0];
    self.filesService = [[LY218FilesService alloc] init];
    WKWebViewConfiguration *configuration = [[WKWebViewConfiguration alloc] init];
    WKUserContentController *contentController = [[WKUserContentController alloc] init];
    [contentController addScriptMessageHandler:self name:@"ly218"];
    configuration.userContentController = contentController;

    self.webView = [[WKWebView alloc] initWithFrame:self.view.bounds configuration:configuration];
    self.webView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    self.webView.navigationDelegate = self;
    self.webView.opaque = NO;
    self.webView.backgroundColor = self.view.backgroundColor;
    self.webView.scrollView.backgroundColor = self.view.backgroundColor;
    self.webView.scrollView.bounces = NO;
    [self.view addSubview:self.webView];

    self.loadingView = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleGray];
    self.loadingView.center = self.view.center;
    self.loadingView.autoresizingMask = UIViewAutoresizingFlexibleTopMargin | UIViewAutoresizingFlexibleBottomMargin | UIViewAutoresizingFlexibleLeftMargin | UIViewAutoresizingFlexibleRightMargin;
    [self.view addSubview:self.loadingView];
    [self.loadingView startAnimating];

    NSURL *entry = [[NSBundle mainBundle] URLForResource:@"index" withExtension:@"html" subdirectory:@"Web"];
    NSURL *webFolder = [[NSBundle mainBundle] URLForResource:@"Web" withExtension:nil];
    if (entry && webFolder) {
        [self.webView loadFileURL:entry allowingReadAccessToURL:webFolder];
    } else {
        [self showLoadError];
    }
}

- (void)dealloc {
    [self.webView.configuration.userContentController removeScriptMessageHandlerForName:@"ly218"];
}

- (void)showLoadError {
    UILabel *label = [[UILabel alloc] initWithFrame:CGRectInset(self.view.bounds, 28.0, 28.0)];
    label.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    label.numberOfLines = 0;
    label.textAlignment = NSTextAlignmentCenter;
    label.textColor = [UIColor darkGrayColor];
    label.text = @"LY218 interface resources are missing. Add the Web folder to the app bundle.";
    [self.view addSubview:label];
}

- (void)webView:(WKWebView *)webView didFinishNavigation:(WKNavigation *)navigation {
    [self.loadingView stopAnimating];
    self.loadingView.hidden = YES;
}

- (void)webView:(WKWebView *)webView didFailNavigation:(WKNavigation *)navigation withError:(NSError *)error {
    [self.loadingView stopAnimating];
    self.loadingView.hidden = YES;
    NSLog(@"LY218 WebView navigation error: %@", error);
}

- (void)userContentController:(WKUserContentController *)userContentController didReceiveScriptMessage:(WKScriptMessage *)message {
    if (![message.name isEqualToString:@"ly218"] || ![message.body isKindOfClass:[NSDictionary class]]) return;
    NSDictionary *payload = (NSDictionary *)message.body;
    NSString *action = [payload[@"action"] isKindOfClass:[NSString class]] ? payload[@"action"] : @"";
    NSString *requestID = [payload[@"requestId"] isKindOfClass:[NSString class]] ? payload[@"requestId"] : @"";
    NSDictionary *data = [payload[@"data"] isKindOfClass:[NSDictionary class]] ? payload[@"data"] : @{};
    NSDictionary *result = @{ @"ok": @NO, @"error": @"unsupported_action" };

    if ([action isEqualToString:@"ping"]) {
        result = @{ @"ok": @YES, @"data": @{ @"app": @"LY218 OS", @"bridge": @"1" } };
    } else if ([action isEqualToString:@"files.list"]) {
        result = [self.filesService listDirectory:[data[@"path"] isKindOfClass:[NSString class]] ? data[@"path"] : @""];
    } else if ([action isEqualToString:@"files.createFolder"]) {
        if ([data[@"name"] isKindOfClass:[NSString class]]) result = [self.filesService createFolder:data[@"name"] inDirectory:[data[@"path"] isKindOfClass:[NSString class]] ? data[@"path"] : @""];
        else result = @{ @"ok": @NO, @"error": @"invalid_name" };
    } else if ([action isEqualToString:@"files.rename"]) {
        if ([data[@"path"] isKindOfClass:[NSString class]] && [data[@"name"] isKindOfClass:[NSString class]]) result = [self.filesService renameItem:data[@"path"] toName:data[@"name"]];
        else result = @{ @"ok": @NO, @"error": @"invalid_arguments" };
    } else if ([action isEqualToString:@"files.duplicate"]) {
        if ([data[@"path"] isKindOfClass:[NSString class]]) result = [self.filesService duplicateItem:data[@"path"]];
        else result = @{ @"ok": @NO, @"error": @"invalid_path" };
    } else if ([action isEqualToString:@"files.delete"]) {
        if ([data[@"path"] isKindOfClass:[NSString class]]) result = [self.filesService deleteItem:data[@"path"]];
        else result = @{ @"ok": @NO, @"error": @"invalid_path" };
    }

    NSMutableDictionary *response = [result mutableCopy];
    response[@"requestId"] = requestID;
    NSData *jsonData = [NSJSONSerialization dataWithJSONObject:response options:0 error:nil];
    if (!jsonData) return;
    NSString *json = [[NSString alloc] initWithData:jsonData encoding:NSUTF8StringEncoding];
    [self.webView evaluateJavaScript:[NSString stringWithFormat:@"window.LY218Native && window.LY218Native._receive(%@);", json] completionHandler:nil];
}

@end
