#import "LY218FilesViewController.h"

@interface LY218FilesViewController ()
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *items;
@property (nonatomic, strong) NSURL *currentDirectoryURL;
@property (nonatomic, strong) UIDocumentInteractionController *documentInteractionController;
@property (nonatomic, strong) NSURL *previewURL;
@property (nonatomic, strong) UILabel *emptyLabel;
@end

@implementation LY218FilesViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"Files";
    self.view.backgroundColor = [UIColor colorWithRed:0.94 green:0.96 blue:0.98 alpha:1.0];
    [self prepareStorage];
    [self buildInterface];
    [self reloadFiles];
}

- (NSURL *)filesRootURL {
    NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
    NSString *documents = [paths firstObject];
    return [[NSURL fileURLWithPath:documents isDirectory:YES] URLByAppendingPathComponent:@"LY218 Files" isDirectory:YES];
}

- (void)prepareStorage {
    self.currentDirectoryURL = [self filesRootURL];
    NSFileManager *manager = [NSFileManager defaultManager];
    if (![manager fileExistsAtPath:self.currentDirectoryURL.path]) {
        NSError *error = nil;
        [manager createDirectoryAtURL:self.currentDirectoryURL withIntermediateDirectories:YES attributes:nil error:&error];
        if (error) NSLog(@"LY218 Files storage error: %@", error);
    }
}

- (void)buildInterface {
    UIView *header = [[UIView alloc] initWithFrame:CGRectZero];
    header.backgroundColor = [UIColor colorWithRed:0.10 green:0.20 blue:0.30 alpha:1.0];
    header.tag = 501;
    [self.view addSubview:header];

    UILabel *heading = [[UILabel alloc] initWithFrame:CGRectZero];
    heading.text = @"MY FILES";
    heading.font = [UIFont boldSystemFontOfSize:13.0];
    heading.textColor = [UIColor colorWithWhite:0.82 alpha:1.0];
    heading.tag = 502;
    [header addSubview:heading];

    UILabel *pathLabel = [[UILabel alloc] initWithFrame:CGRectZero];
    pathLabel.text = @"On My iPad  ·  LY218 Files";
    pathLabel.font = [UIFont systemFontOfSize:12.0];
    pathLabel.textColor = [UIColor whiteColor];
    pathLabel.tag = 503;
    [header addSubview:pathLabel];

    UIButton *back = [UIButton buttonWithType:UIButtonTypeSystem];
    [back setTitle:@"‹  Back" forState:UIControlStateNormal];
    back.titleLabel.font = [UIFont boldSystemFontOfSize:15.0];
    [back setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [back addTarget:self action:@selector(goBackFolder) forControlEvents:UIControlEventTouchUpInside];
    back.tag = 504;
    [header addSubview:back];

    self.tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.tableView.backgroundColor = [UIColor clearColor];
    self.tableView.separatorColor = [UIColor colorWithRed:0.86 green:0.89 blue:0.92 alpha:1.0];
    self.tableView.dataSource = self;
    self.tableView.delegate = self;
    self.tableView.rowHeight = 66.0;
    [self.tableView registerClass:[UITableViewCell class] forCellReuseIdentifier:@"LY218FileCell"];
    [self.view addSubview:self.tableView];

    UIView *toolbar = [[UIView alloc] initWithFrame:CGRectZero];
    toolbar.backgroundColor = [UIColor whiteColor];
    toolbar.tag = 505;
    [self.view addSubview:toolbar];

    UIButton *folderButton = [self toolbarButton:@"＋ Folder" action:@selector(createFolder)];
    folderButton.tag = 506;
    [toolbar addSubview:folderButton];

    UIButton *importButton = [self toolbarButton:@"⇧ Import" action:@selector(importFile)];
    importButton.tag = 507;
    [toolbar addSubview:importButton];

    self.emptyLabel = [[UILabel alloc] initWithFrame:CGRectZero];
    self.emptyLabel.text = @"No files yet\nImport a document or create a folder to get started.";
    self.emptyLabel.numberOfLines = 0;
    self.emptyLabel.textAlignment = NSTextAlignmentCenter;
    self.emptyLabel.font = [UIFont systemFontOfSize:16.0];
    self.emptyLabel.textColor = [UIColor grayColor];
    [self.view addSubview:self.emptyLabel];
}

- (UIButton *)toolbarButton:(NSString *)title action:(SEL)action {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
    [button setTitle:title forState:UIControlStateNormal];
    button.titleLabel.font = [UIFont boldSystemFontOfSize:16.0];
    [button setTitleColor:[UIColor colorWithRed:0.16 green:0.43 blue:0.62 alpha:1.0] forState:UIControlStateNormal];
    [button addTarget:self action:action forControlEvents:UIControlEventTouchUpInside];
    return button;
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGFloat width = self.view.bounds.size.width;
    CGFloat height = self.view.bounds.size.height;
    UIView *header = [self.view viewWithTag:501];
    UIView *toolbar = [self.view viewWithTag:505];
    header.frame = CGRectMake(0, 0, width, 82.0);
    ((UILabel *)[header viewWithTag:502]).frame = CGRectMake(28, 12, width - 56, 22);
    ((UILabel *)[header viewWithTag:503]).frame = CGRectMake(28, 38, width - 180, 24);
    ((UIButton *)[header viewWithTag:504]).frame = CGRectMake(width - 112, 31, 96, 34);
    toolbar.frame = CGRectMake(0, height - 62.0, width, 62.0);
    ((UIButton *)[toolbar viewWithTag:506]).frame = CGRectMake(18, 8, width * 0.46, 46);
    ((UIButton *)[toolbar viewWithTag:507]).frame = CGRectMake(width * 0.52, 8, width * 0.44, 46);
    self.tableView.frame = CGRectMake(0, 82.0, width, height - 144.0);
    self.emptyLabel.frame = CGRectMake(30, 130, width - 60, 120);
}

- (void)reloadFiles {
    NSError *error = nil;
    NSArray *contents = [[NSFileManager defaultManager] contentsOfDirectoryAtURL:self.currentDirectoryURL includingPropertiesForKeys:@[NSURLIsDirectoryKey, NSURLLocalizedNameKey, NSURLFileSizeKey] options:NSDirectoryEnumerationSkipsHiddenFiles error:&error];
    self.items = [NSMutableArray array];
    for (NSURL *url in contents) {
        NSNumber *isDirectory = nil;
        [url getResourceValue:&isDirectory forKey:NSURLIsDirectoryKey error:nil];
        NSDictionary *item = @{@"url":url, @"directory":@(isDirectory.boolValue)};
        [self.items addObject:item];
    }
    [self.items sortUsingComparator:^NSComparisonResult(NSDictionary *a, NSDictionary *b) {
        BOOL ad = [a[@"directory"] boolValue], bd = [b[@"directory"] boolValue];
        if (ad != bd) return ad ? NSOrderedAscending : NSOrderedDescending;
        NSString *aName = [a[@"url"] lastPathComponent];
        NSString *bName = [b[@"url"] lastPathComponent];
        return [aName localizedCaseInsensitiveCompare:bName];
    }];
    self.emptyLabel.hidden = self.items.count > 0;
    self.tableView.hidden = self.items.count == 0;
    [self.tableView reloadData];
    NSString *relative = [self.currentDirectoryURL.path stringByReplacingOccurrencesOfString:[self.filesRootURL.path stringByAppendingString:@"/"] withString:@""];
    UILabel *pathLabel = (UILabel *)[[self.view viewWithTag:501] viewWithTag:503];
    pathLabel.text = relative.length ? [NSString stringWithFormat:@"LY218 Files  ›  %@", relative] : @"On My iPad  ·  LY218 Files";
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.items.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"LY218FileCell" forIndexPath:indexPath];
    NSDictionary *item = self.items[indexPath.row];
    NSURL *url = item[@"url"];
    BOOL directory = [item[@"directory"] boolValue];
    cell.textLabel.text = url.lastPathComponent;
    cell.textLabel.font = [UIFont systemFontOfSize:17.0];
    cell.textLabel.textColor = [UIColor colorWithRed:0.10 green:0.20 blue:0.30 alpha:1.0];
    cell.detailTextLabel.text = nil;
    cell.imageView.image = nil;
    cell.accessoryType = directory ? UITableViewCellAccessoryDisclosureIndicator : UITableViewCellAccessoryNone;
    cell.selectionStyle = UITableViewCellSelectionStyleDefault;
    cell.imageView.image = [self iconForDirectory:directory];
    return cell;
}

- (UIImage *)iconForDirectory:(BOOL)directory {
    UIGraphicsBeginImageContextWithOptions(CGSizeMake(36, 36), NO, 0.0);
    if (directory) {
        [[UIColor colorWithRed:0.93 green:0.69 blue:0.28 alpha:1.0] setFill];
        UIBezierPath *folder = [UIBezierPath bezierPath];
        [folder moveToPoint:CGPointMake(3, 10)];
        [folder addLineToPoint:CGPointMake(15, 10)];
        [folder addLineToPoint:CGPointMake(19, 14)];
        [folder addLineToPoint:CGPointMake(33, 14)];
        [folder addLineToPoint:CGPointMake(31, 29)];
        [folder addLineToPoint:CGPointMake(4, 29)];
        [folder closePath];
        [folder fill];
    } else {
        [[UIColor colorWithRed:0.34 green:0.58 blue:0.72 alpha:1.0] setFill];
        UIBezierPath *page = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(8, 3, 21, 30) cornerRadius:3];
        [page fill];
        [[UIColor whiteColor] setStroke];
        UIBezierPath *lines = [UIBezierPath bezierPath];
        [lines moveToPoint:CGPointMake(12, 13)]; [lines addLineToPoint:CGPointMake(25, 13)];
        [lines moveToPoint:CGPointMake(12, 18)]; [lines addLineToPoint:CGPointMake(25, 18)];
        [lines moveToPoint:CGPointMake(12, 23)]; [lines addLineToPoint:CGPointMake(22, 23)];
        [lines stroke];
    }
    UIImage *image = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return image;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    NSDictionary *item = self.items[indexPath.row];
    NSURL *url = item[@"url"];
    if ([item[@"directory"] boolValue]) {
        self.currentDirectoryURL = url;
        [self reloadFiles];
    } else {
        [self openFileAtURL:url];
    }
}

- (void)createFolder {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"New Folder" message:@"Enter a folder name." preferredStyle:UIAlertControllerStyleAlert];
    [alert addTextFieldWithConfigurationHandler:^(UITextField *field) {
        field.placeholder = @"Folder name";
        field.autocapitalizationType = UITextAutocapitalizationTypeWords;
    }];
    [alert addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:nil]];
    [alert addAction:[UIAlertAction actionWithTitle:@"Create" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        NSString *name = [alert.textFields.firstObject.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
        if (name.length == 0 || [name containsString:@"/"] || [name isEqualToString:@"."] || [name isEqualToString:@".."]) {
            [self showMessage:@"Invalid folder name" message:@"Choose a non-empty name without slash characters."];
            return;
        }
        NSURL *folderURL = [self.currentDirectoryURL URLByAppendingPathComponent:name isDirectory:YES];
        NSError *error = nil;
        if (![[NSFileManager defaultManager] createDirectoryAtURL:folderURL withIntermediateDirectories:NO attributes:nil error:&error]) {
            [self showMessage:@"Could not create folder" message:error.localizedDescription ?: @"A folder with that name may already exist."];
        }
        [self reloadFiles];
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)importFile {
    UIDocumentPickerViewController *picker = [[UIDocumentPickerViewController alloc] initWithDocumentTypes:@[@"public.data"] inMode:UIDocumentPickerModeImport];
    picker.delegate = self;
    [self presentViewController:picker animated:YES completion:nil];
}

- (void)documentPicker:(UIDocumentPickerViewController *)controller didPickDocumentAtURL:(NSURL *)url {
    NSString *name = url.lastPathComponent ?: @"Imported File";
    NSURL *destination = [self.currentDirectoryURL URLByAppendingPathComponent:name];
    NSFileManager *manager = [NSFileManager defaultManager];
    if ([manager fileExistsAtPath:destination.path]) {
        NSString *base = [name stringByDeletingPathExtension];
        NSString *extension = name.pathExtension;
        NSString *candidate = nil;
        NSInteger suffix = 2;
        do {
            NSString *newName = extension.length ? [NSString stringWithFormat:@"%@ (%ld).%@", base, (long)suffix, extension] : [NSString stringWithFormat:@"%@ (%ld)", base, (long)suffix];
            candidate = newName;
            destination = [self.currentDirectoryURL URLByAppendingPathComponent:candidate];
            suffix++;
        } while ([manager fileExistsAtPath:destination.path]);
    }
    NSError *error = nil;
    if (![manager copyItemAtURL:url toURL:destination error:&error]) {
        [self showMessage:@"Import failed" message:error.localizedDescription ?: @"The selected file could not be copied."];
    }
    [self reloadFiles];
}

- (void)documentPickerWasCancelled:(UIDocumentPickerViewController *)controller {
    // The user cancelled the import; no state changes are needed.
}

- (void)openFileAtURL:(NSURL *)url {
    self.previewURL = url;
    NSString *extension = url.pathExtension.lowercaseString;
    NSArray *quickLookTypes = @[@"pdf", @"jpg", @"jpeg", @"png", @"txt", @"rtf", @"doc", @"docx", @"xls", @"xlsx", @"ppt", @"pptx"];
    if ([quickLookTypes containsObject:extension]) {
        QLPreviewController *preview = [[QLPreviewController alloc] init];
        preview.dataSource = self;
        preview.delegate = self;
        [self presentViewController:preview animated:YES completion:nil];
    } else {
        self.documentInteractionController = [UIDocumentInteractionController interactionControllerWithURL:url];
        self.documentInteractionController.delegate = self;
        if (![self.documentInteractionController presentPreviewAnimated:YES]) {
            [self.documentInteractionController presentOptionsMenuFromRect:CGRectMake(self.view.bounds.size.width / 2.0 - 2, self.view.bounds.size.height / 2.0 - 2, 4, 4) inView:self.view animated:YES];
        }
    }
}

- (NSInteger)numberOfPreviewItemsInPreviewController:(QLPreviewController *)controller {
    return self.previewURL ? 1 : 0;
}

- (id<QLPreviewItem>)previewController:(QLPreviewController *)controller previewItemAtIndex:(NSInteger)index {
    return self.previewURL;
}

- (UIViewController *)documentInteractionControllerViewControllerForPreview:(UIDocumentInteractionController *)controller {
    return self;
}

- (void)goBackFolder {
    if ([self.currentDirectoryURL.path isEqualToString:self.filesRootURL.path]) {
        [self.navigationController popViewControllerAnimated:YES];
        return;
    }
    NSURL *parent = [self.currentDirectoryURL URLByDeletingLastPathComponent];
    if ([parent.path hasPrefix:self.filesRootURL.path]) self.currentDirectoryURL = parent;
    [self reloadFiles];
}

- (void)showMessage:(NSString *)title message:(NSString *)message {
    UIAlertView *alert = [[UIAlertView alloc] initWithTitle:title message:message delegate:nil cancelButtonTitle:@"OK" otherButtonTitles:nil];
    [alert show];
}

@end
