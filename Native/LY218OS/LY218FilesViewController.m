#import "LY218FilesViewController.h"

@interface LY218FilesViewController ()
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *items;
@property (nonatomic, strong) NSArray *filteredItems;
@property (nonatomic, strong) NSURL *currentDirectoryURL;
@property (nonatomic, strong) UIDocumentInteractionController *documentInteractionController;
@property (nonatomic, strong) NSURL *previewURL;
@property (nonatomic, strong) UILabel *emptyLabel;
@property (nonatomic, strong) UISearchBar *searchBar;
@property (nonatomic, strong) UIButton *manageButton;
@property (nonatomic, copy) NSString *sortMode;
@property (nonatomic, assign) BOOL sortAscending;
@end

@implementation LY218FilesViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"Files";
    self.view.backgroundColor = [UIColor colorWithRed:0.94 green:0.96 blue:0.98 alpha:1.0];
    self.sortMode = @"name";
    self.sortAscending = YES;
    self.sortMode = @"name";
    self.sortAscending = YES;
    [self prepareStorage];
    [self buildInterface];
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithTitle:@"Sort" style:UIBarButtonItemStylePlain target:self action:@selector(showSortOptions)];
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithTitle:@"Sort" style:UIBarButtonItemStylePlain target:self action:@selector(showSortOptions)];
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

    self.searchBar = [[UISearchBar alloc] initWithFrame:CGRectMake(0, 0, 320, 44)];
    self.searchBar.delegate = self;
    self.searchBar.placeholder = @"Search this folder";
    self.searchBar.autocapitalizationType = UITextAutocapitalizationTypeNone;

    self.tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.tableView.backgroundColor = [UIColor clearColor];
    self.tableView.separatorColor = [UIColor colorWithRed:0.86 green:0.89 blue:0.92 alpha:1.0];
    self.tableView.dataSource = self;
    self.tableView.delegate = self;
    self.tableView.rowHeight = 66.0;
    self.tableView.tableHeaderView = self.searchBar;
    self.tableView.allowsMultipleSelectionDuringEditing = YES;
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

    self.manageButton = [self toolbarButton:@"Manage" action:@selector(toggleEditing)];
    self.manageButton.tag = 508;
    [toolbar addSubview:self.manageButton];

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
    button.titleLabel.font = [UIFont boldSystemFontOfSize:15.0];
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
    CGFloat third = width / 3.0;
    ((UIButton *)[toolbar viewWithTag:506]).frame = CGRectMake(4, 8, third - 8, 46);
    ((UIButton *)[toolbar viewWithTag:507]).frame = CGRectMake(third, 8, third, 46);
    ((UIButton *)[toolbar viewWithTag:508]).frame = CGRectMake(third * 2.0, 8, third - 4, 46);
    self.tableView.frame = CGRectMake(0, 82.0, width, height - 144.0);
    self.emptyLabel.frame = CGRectMake(30, 130, width - 60, 120);
    self.searchBar.frame = CGRectMake(0, 0, width, 44);
}

- (BOOL)isURLInsideFilesRoot:(NSURL *)url {
    NSString *root = [self.filesRootURL.path stringByStandardizingPath];
    NSString *candidate = [url.path stringByStandardizingPath];
    return [candidate isEqualToString:root] || [candidate hasPrefix:[root stringByAppendingString:@"/"]];
}

- (void)reloadFiles {
    NSError *error = nil;
    NSArray *contents = [[NSFileManager defaultManager] contentsOfDirectoryAtURL:self.currentDirectoryURL includingPropertiesForKeys:@[NSURLIsDirectoryKey, NSURLFileSizeKey, NSURLContentModificationDateKey] options:NSDirectoryEnumerationSkipsHiddenFiles error:&error];
    self.items = [NSMutableArray array];
    if (!error) {
        for (NSURL *url in contents) {
            NSNumber *isDirectory = nil;
            [url getResourceValue:&isDirectory forKey:NSURLIsDirectoryKey error:nil];
            NSNumber *fileSize = nil;
            NSDate *modified = nil;
            [url getResourceValue:&fileSize forKey:NSURLFileSizeKey error:nil];
            [url getResourceValue:&modified forKey:NSURLContentModificationDateKey error:nil];
            [self.items addObject:@{@"url":url, @"directory":@(isDirectory.boolValue), @"size":fileSize ?: @0, @"modified":modified ?: [NSDate dateWithTimeIntervalSince1970:0]}];
        }
    } else {
        [self showMessage:@"Unable to read folder" message:error.localizedDescription];
    }
    [self sortItems];
    [self applySearchFilter];
    NSString *relative = [self.currentDirectoryURL.path stringByReplacingOccurrencesOfString:[self.filesRootURL.path stringByAppendingString:@"/"] withString:@""];
    UILabel *pathLabel = (UILabel *)[[self.view viewWithTag:501] viewWithTag:503];
    pathLabel.text = relative.length ? [NSString stringWithFormat:@"LY218 Files  ›  %@", relative] : @"On My iPad  ·  LY218 Files";
}

- (void)applySearchFilter {
    NSString *query = [self.searchBar.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (query.length == 0) self.filteredItems = [self.items copy];
    else {
        NSPredicate *predicate = [NSPredicate predicateWithBlock:^BOOL(NSDictionary *item, NSDictionary *bindings) {
            NSString *name = [[item[@"url"] lastPathComponent] lowercaseString];
            return [name rangeOfString:query.lowercaseString].location != NSNotFound;
        }];
        self.filteredItems = [self.items filteredArrayUsingPredicate:predicate];
    }
    self.emptyLabel.hidden = self.filteredItems.count > 0;
    self.tableView.hidden = self.filteredItems.count == 0;
    self.emptyLabel.text = query.length ? @"No matching files found." : @"No files yet\nImport a document or create a folder to get started.";
    [self.tableView reloadData];
}

- (void)searchBar:(UISearchBar *)searchBar textDidChange:(NSString *)searchText {
    [self applySearchFilter];
}

- (void)searchBarSearchButtonClicked:(UISearchBar *)searchBar {
    [searchBar resignFirstResponder];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.filteredItems.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"LY218FileCell" forIndexPath:indexPath];
    if (cell.detailTextLabel == nil) cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:@"LY218FileCell"];
    NSDictionary *item = self.filteredItems[indexPath.row];
    NSURL *url = item[@"url"];
    BOOL directory = [item[@"directory"] boolValue];
    cell.textLabel.text = url.lastPathComponent;
    cell.textLabel.font = [UIFont systemFontOfSize:17.0];
    cell.textLabel.textColor = [UIColor colorWithRed:0.10 green:0.20 blue:0.30 alpha:1.0];
    cell.detailTextLabel.text = [self detailTextForItem:item];
    cell.detailTextLabel.textColor = [UIColor grayColor];
    cell.detailTextLabel.font = [UIFont systemFontOfSize:12.0];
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
        [folder moveToPoint:CGPointMake(3, 10)]; [folder addLineToPoint:CGPointMake(15, 10)];
        [folder addLineToPoint:CGPointMake(19, 14)]; [folder addLineToPoint:CGPointMake(33, 14)];
        [folder addLineToPoint:CGPointMake(31, 29)]; [folder addLineToPoint:CGPointMake(4, 29)];
        [folder closePath]; [folder fill];
    } else {
        [[UIColor colorWithRed:0.34 green:0.58 blue:0.72 alpha:1.0] setFill];
        [[UIBezierPath bezierPathWithRoundedRect:CGRectMake(8, 3, 21, 30) cornerRadius:3] fill];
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

- (UITableViewCellEditingStyle)tableView:(UITableView *)tableView editingStyleForRowAtIndexPath:(NSIndexPath *)indexPath {
    return UITableViewCellEditingStyleNone;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    NSDictionary *item = self.filteredItems[indexPath.row];
    if (tableView.editing) return;
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    NSURL *url = item[@"url"];
    if ([item[@"directory"] boolValue]) {
        self.currentDirectoryURL = url;
        [self.searchBar resignFirstResponder];
        self.searchBar.text = @"";
        [self reloadFiles];
    } else {
        [self openFileAtURL:url];
    }
}

- (void)showSortOptions {
    UIAlertController *sheet = [UIAlertController alertControllerWithTitle:@"Sort Files" message:nil preferredStyle:UIAlertControllerStyleActionSheet];
    NSArray *modes = @[@"name", @"date", @"size"];
    NSArray *titles = @[@"Name", @"Date Modified", @"File Size"];
    for (NSUInteger i = 0; i < modes.count; i++) {
        NSString *mode = modes[i];
        [sheet addAction:[UIAlertAction actionWithTitle:titles[i] style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
            if ([self.sortMode isEqualToString:mode]) self.sortAscending = !self.sortAscending;
            else { self.sortMode = mode; self.sortAscending = YES; }
            [self.items sortUsingComparator:^NSComparisonResult(NSDictionary *a, NSDictionary *b) {
                BOOL ad = [a[@"directory"] boolValue], bd = [b[@"directory"] boolValue];
                if (ad != bd) return ad ? NSOrderedAscending : NSOrderedDescending;
                NSComparisonResult result;
                if ([mode isEqualToString:@"date"]) result = [a[@"modified"] compare:b[@"modified"]];
                else if ([mode isEqualToString:@"size"]) result = [a[@"size"] compare:b[@"size"]];
                else result = [[a[@"url"] lastPathComponent] localizedCaseInsensitiveCompare:[b[@"url"] lastPathComponent]];
                return self.sortAscending ? result : -result;
            }];
            [self applySearchFilter];
        }]];
    }
    [sheet addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:nil]];
    if (UI_USER_INTERFACE_IDIOM() == UIUserInterfaceIdiomPad) sheet.popoverPresentationController.barButtonItem = self.navigationItem.rightBarButtonItem;
    [self presentViewController:sheet animated:YES completion:nil];
}

- (NSString *)detailTextForItem:(NSDictionary *)item {
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.dateStyle = NSDateFormatterShortStyle;
    formatter.timeStyle = NSDateFormatterShortStyle;
    NSString *date = [formatter stringFromDate:item[@"modified"]];
    if ([item[@"directory"] boolValue]) return [NSString stringWithFormat:@"Folder - %@", date];
    unsigned long long bytes = [item[@"size"] unsignedLongLongValue];
    NSString *size = bytes < 1024 ? [NSString stringWithFormat:@"%llu B", bytes] : [NSString stringWithFormat:@"%.1f KB", bytes / 1024.0];
    return [NSString stringWithFormat:@"%@ - %@", size, date];
}
- (void)toggleEditing {
    if (self.tableView.editing) {
        [self showSelectionActionsIfRequested:YES];
        return;
    }
    [self.searchBar resignFirstResponder];
    [self.tableView setEditing:YES animated:YES];
    [self.manageButton setTitle:@"Actions" forState:UIControlStateNormal];
}

- (NSArray *)selectedURLs {
    NSArray *paths = [self.tableView indexPathsForSelectedRows];
    NSMutableArray *urls = [NSMutableArray array];
    for (NSIndexPath *indexPath in paths) {
        if (indexPath.row < self.filteredItems.count) [urls addObject:self.filteredItems[indexPath.row][@"url"]];
    }
    return urls;
}

- (void)showSelectionActionsIfRequested:(BOOL)unused {
    if (!self.tableView.editing) return;
    NSArray *selected = [self selectedURLs];
    if (selected.count == 0) {
        [self showMessage:@"Select files" message:@"Select one or more rows, then tap Actions."];
        return;
    }
    UIAlertController *sheet = [UIAlertController alertControllerWithTitle:[NSString stringWithFormat:@"%lu selected", (unsigned long)selected.count] message:nil preferredStyle:UIAlertControllerStyleActionSheet];
    if (selected.count == 1) {
        [sheet addAction:[UIAlertAction actionWithTitle:@"Rename" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) { [self renameURL:selected.firstObject]; }]];
    }
    [sheet addAction:[UIAlertAction actionWithTitle:@"Duplicate" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) { [self duplicateURLs:selected]; }]];
    [sheet addAction:[UIAlertAction actionWithTitle:@"Move to folder…" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) { [self showDestinationFoldersForURLs:selected]; }]];
    [sheet addAction:[UIAlertAction actionWithTitle:@"Delete" style:UIAlertActionStyleDestructive handler:^(UIAlertAction *action) { [self confirmDeleteURLs:selected]; }]];
    [sheet addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:nil]];
    if (UI_USER_INTERFACE_IDIOM() == UIUserInterfaceIdiomPad) {
        sheet.popoverPresentationController.sourceView = self.manageButton;
        sheet.popoverPresentationController.sourceRect = self.manageButton.bounds;
    }
    [self presentViewController:sheet animated:YES completion:nil];
}

- (void)renameURL:(NSURL *)url {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Rename" message:@"Enter a new name." preferredStyle:UIAlertControllerStyleAlert];
    [alert addTextFieldWithConfigurationHandler:^(UITextField *field) { field.text = url.lastPathComponent; }];
    [alert addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:nil]];
    [alert addAction:[UIAlertAction actionWithTitle:@"Save" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        NSString *name = [alert.textFields.firstObject.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
        if (![self isValidName:name]) { [self showMessage:@"Invalid name" message:@"Enter a valid file or folder name."]; return; }
        NSURL *destination = [self.currentDirectoryURL URLByAppendingPathComponent:name];
        NSError *error = nil;
        if ([[NSFileManager defaultManager] fileExistsAtPath:destination.path] || ![[NSFileManager defaultManager] moveItemAtURL:url toURL:destination error:&error]) {
            [self showMessage:@"Rename failed" message:error.localizedDescription ?: @"An item with that name already exists."];
        }
        [self finishManaging];
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (BOOL)isValidName:(NSString *)name {
    return name.length > 0 && [name rangeOfCharacterFromSet:[NSCharacterSet characterSetWithCharactersInString:@"/:"]].location == NSNotFound && ![name isEqualToString:@"."] && ![name isEqualToString:@".."];
}

- (void)duplicateURLs:(NSArray *)urls {
    NSFileManager *manager = [NSFileManager defaultManager];
    for (NSURL *url in urls) {
        NSString *name = url.lastPathComponent;
        NSString *base = [name stringByDeletingPathExtension];
        NSString *ext = name.pathExtension;
        NSInteger number = 2;
        NSURL *destination = nil;
        do {
            NSString *copyName = ext.length ? [NSString stringWithFormat:@"%@ copy %ld.%@", base, (long)number, ext] : [NSString stringWithFormat:@"%@ copy %ld", name, (long)number];
            destination = [self.currentDirectoryURL URLByAppendingPathComponent:copyName];
            number++;
        } while ([manager fileExistsAtPath:destination.path]);
        NSError *error = nil;
        if (![manager copyItemAtURL:url toURL:destination error:&error]) [self showMessage:@"Duplicate failed" message:error.localizedDescription];
    }
    [self finishManaging];
}

- (void)moveURLsToParent:(NSArray *)urls {
    NSURL *parent = [self.currentDirectoryURL URLByDeletingLastPathComponent];
    if (![self isURLInsideFilesRoot:parent] || [parent.path isEqualToString:self.currentDirectoryURL.path]) {
        [self showMessage:@"Cannot move" message:@"These items are already in the root folder."];
        return;
    }
    NSFileManager *manager = [NSFileManager defaultManager];
    for (NSURL *url in urls) {
        NSURL *destination = [parent URLByAppendingPathComponent:url.lastPathComponent];
        NSError *error = nil;
        if ([manager fileExistsAtPath:destination.path] || ![manager moveItemAtURL:url toURL:destination error:&error]) {
            [self showMessage:@"Move failed" message:error.localizedDescription ?: @"An item with the same name exists in the parent folder."];
        }
    }
    [self finishManaging];
}

- (void)confirmDeleteURLs:(NSArray *)urls {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Delete selected items?" message:@"This permanently removes the selected items from LY218 Files." preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:nil]];
    [alert addAction:[UIAlertAction actionWithTitle:@"Delete" style:UIAlertActionStyleDestructive handler:^(UIAlertAction *action) {
        NSFileManager *manager = [NSFileManager defaultManager];
        for (NSURL *url in urls) {
            if (![self isURLInsideFilesRoot:url]) continue;
            NSError *error = nil;
            if (![manager removeItemAtURL:url error:&error]) [self showMessage:@"Delete failed" message:error.localizedDescription];
        }
        [self finishManaging];
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)finishManaging {
    [self.tableView setEditing:NO animated:YES];
    [self.manageButton setTitle:@"Manage" forState:UIControlStateNormal];
    [self reloadFiles];
}

- (void)createFolder {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"New Folder" message:@"Enter a folder name." preferredStyle:UIAlertControllerStyleAlert];
    [alert addTextFieldWithConfigurationHandler:^(UITextField *field) { field.placeholder = @"Folder name"; field.autocapitalizationType = UITextAutocapitalizationTypeWords; }];
    [alert addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:nil]];
    [alert addAction:[UIAlertAction actionWithTitle:@"Create" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        NSString *name = [alert.textFields.firstObject.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
        if (![self isValidName:name]) { [self showMessage:@"Invalid folder name" message:@"Choose a valid folder name."]; return; }
        NSURL *folderURL = [self.currentDirectoryURL URLByAppendingPathComponent:name isDirectory:YES];
        NSError *error = nil;
        if (![[NSFileManager defaultManager] createDirectoryAtURL:folderURL withIntermediateDirectories:NO attributes:nil error:&error]) [self showMessage:@"Could not create folder" message:error.localizedDescription ?: @"A folder with that name may already exist."];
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
    BOOL scoped = [url respondsToSelector:@selector(startAccessingSecurityScopedResource)] ? [url startAccessingSecurityScopedResource] : NO;
    NSString *name = url.lastPathComponent ?: @"Imported File";
    NSURL *destination = [self.currentDirectoryURL URLByAppendingPathComponent:name];
    NSFileManager *manager = [NSFileManager defaultManager];
    if ([manager fileExistsAtPath:destination.path]) {
        NSString *base = [name stringByDeletingPathExtension], *extension = name.pathExtension;
        NSInteger suffix = 2;
        do {
            NSString *newName = extension.length ? [NSString stringWithFormat:@"%@ (%ld).%@", base, (long)suffix, extension] : [NSString stringWithFormat:@"%@ (%ld)", base, (long)suffix];
            destination = [self.currentDirectoryURL URLByAppendingPathComponent:newName];
            suffix++;
        } while ([manager fileExistsAtPath:destination.path]);
    }
    NSError *error = nil;
    if (![manager copyItemAtURL:url toURL:destination error:&error]) [self showMessage:@"Import failed" message:error.localizedDescription ?: @"The selected file could not be copied."];
    if (scoped) [url stopAccessingSecurityScopedResource];
    [self reloadFiles];
}

- (void)documentPickerWasCancelled:(UIDocumentPickerViewController *)controller {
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
        if (![self.documentInteractionController presentPreviewAnimated:YES]) [self.documentInteractionController presentOptionsMenuFromRect:CGRectMake(self.view.bounds.size.width / 2.0 - 2, self.view.bounds.size.height / 2.0 - 2, 4, 4) inView:self.view animated:YES];
    }
}

- (NSInteger)numberOfPreviewItemsInPreviewController:(QLPreviewController *)controller { return self.previewURL ? 1 : 0; }
- (id<QLPreviewItem>)previewController:(QLPreviewController *)controller previewItemAtIndex:(NSInteger)index { return self.previewURL; }
- (UIViewController *)documentInteractionControllerViewControllerForPreview:(UIDocumentInteractionController *)controller { return self; }

- (void)goBackFolder {
    if ([self.currentDirectoryURL.path isEqualToString:self.filesRootURL.path]) { [self.navigationController popViewControllerAnimated:YES]; return; }
    NSURL *parent = [self.currentDirectoryURL URLByDeletingLastPathComponent];
    if ([self isURLInsideFilesRoot:parent]) self.currentDirectoryURL = parent;
    self.searchBar.text = @"";
    [self reloadFiles];
}

- (void)showMessage:(NSString *)title message:(NSString *)message {
    UIAlertView *alert = [[UIAlertView alloc] initWithTitle:title message:message delegate:nil cancelButtonTitle:@"OK" otherButtonTitles:nil];
    [alert show];
}

@end
