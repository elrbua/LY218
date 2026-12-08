#import "LY218FilesService.h"

@implementation LY218FilesService

- (NSURL *)rootURL {
    NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
    NSString *documents = [paths firstObject];
    return [[NSURL fileURLWithPath:documents isDirectory:YES] URLByAppendingPathComponent:@"LY218 Files" isDirectory:YES];
}

- (BOOL)prepareRoot:(NSError **)error {
    return [[NSFileManager defaultManager] createDirectoryAtURL:[self rootURL] withIntermediateDirectories:YES attributes:nil error:error] || [[NSFileManager defaultManager] fileExistsAtPath:[self rootURL].path];
}

- (BOOL)isValidName:(NSString *)name {
    if (![name isKindOfClass:[NSString class]]) return NO;
    NSString *trimmed = [name stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (trimmed.length == 0 || [trimmed isEqualToString:@"."] || [trimmed isEqualToString:@".."]) return NO;
    return [trimmed rangeOfCharacterFromSet:[NSCharacterSet characterSetWithCharactersInString:@"/\\:"]].location == NSNotFound;
}

- (NSURL *)URLForRelativePath:(NSString *)relativePath allowRoot:(BOOL)allowRoot error:(NSError **)error {
    if (![relativePath isKindOfClass:[NSString class]] || relativePath.length > 1024) {
        if (error) *error = [NSError errorWithDomain:@"LY218Files" code:1 userInfo:@{NSLocalizedDescriptionKey:@"Invalid path"}];
        return nil;
    }
    NSString *normalized = [relativePath stringByTrimmingCharactersInSet:[NSCharacterSet characterSetWithCharactersInString:@"/"]];
    if (normalized.length == 0) return allowRoot ? [self rootURL] : nil;
    NSArray *parts = [normalized componentsSeparatedByString:@"/"];
    for (NSString *part in parts) {
        if (![self isValidName:part]) {
            if (error) *error = [NSError errorWithDomain:@"LY218Files" code:2 userInfo:@{NSLocalizedDescriptionKey:@"Path contains an invalid component"}];
            return nil;
        }
    }
    NSURL *url = [self rootURL];
    for (NSString *part in parts) url = [url URLByAppendingPathComponent:part];
    NSString *root = [[self rootURL].path stringByStandardizingPath];
    NSString *candidate = [url.path stringByStandardizingPath];
    if (![candidate hasPrefix:[root stringByAppendingString:@"/"]]) {
        if (error) *error = [NSError errorWithDomain:@"LY218Files" code:3 userInfo:@{NSLocalizedDescriptionKey:@"Path is outside LY218 storage"}];
        return nil;
    }
    return url;
}

- (NSDictionary *)failure:(NSError *)error {
    return @{@"ok":@NO, @"error":error.localizedDescription ?: @"File operation failed"};
}

- (NSDictionary *)listDirectory:(NSString *)relativePath {
    NSError *error = nil;
    if (![self prepareRoot:&error]) return [self failure:error];
    NSURL *directory = [self URLForRelativePath:relativePath ?: @"" allowRoot:YES error:&error];
    BOOL isDirectory = NO;
    if (!directory || ![[NSFileManager defaultManager] fileExistsAtPath:directory.path isDirectory:&isDirectory] || !isDirectory) {
        return [self failure:error ?: [NSError errorWithDomain:@"LY218Files" code:4 userInfo:@{NSLocalizedDescriptionKey:@"Folder not found"}]];
    }
    NSArray *urls = [[NSFileManager defaultManager] contentsOfDirectoryAtURL:directory includingPropertiesForKeys:@[NSURLIsDirectoryKey, NSURLFileSizeKey, NSURLContentModificationDateKey] options:NSDirectoryEnumerationSkipsHiddenFiles error:&error];
    if (!urls) return [self failure:error];
    NSMutableArray *items = [NSMutableArray array];
    for (NSURL *url in urls) {
        NSNumber *directoryValue = @NO, *size = @0;
        NSDate *modified = [NSDate dateWithTimeIntervalSince1970:0];
        [url getResourceValue:&directoryValue forKey:NSURLIsDirectoryKey error:nil];
        [url getResourceValue:&size forKey:NSURLFileSizeKey error:nil];
        [url getResourceValue:&modified forKey:NSURLContentModificationDateKey error:nil];
        [items addObject:@{@"name":url.lastPathComponent, @"directory":directoryValue ?: @NO, @"size":size ?: @0, @"modified":@([modified timeIntervalSince1970])}];
    }
    [items sortUsingComparator:^NSComparisonResult(NSDictionary *a, NSDictionary *b) {
        BOOL ad=[a[@"directory"] boolValue], bd=[b[@"directory"] boolValue];
        if (ad != bd) return ad ? NSOrderedAscending : NSOrderedDescending;
        return [a[@"name"] localizedCaseInsensitiveCompare:b[@"name"]];
    }];
    return @{@"ok":@YES, @"data":@{@"path":relativePath ?: @"", @"items":items}};
}

- (NSDictionary *)createFolder:(NSString *)name inDirectory:(NSString *)relativePath {
    if (![self isValidName:name]) return [self failure:[NSError errorWithDomain:@"LY218Files" code:5 userInfo:@{NSLocalizedDescriptionKey:@"Invalid folder name"}]];
    NSError *error=nil;
    NSURL *parent=[self URLForRelativePath:relativePath ?: @"" allowRoot:YES error:&error];
    if (!parent) return [self failure:error];
    NSURL *target=[parent URLByAppendingPathComponent:[name stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]] isDirectory:YES];
    if ([[NSFileManager defaultManager] fileExistsAtPath:target.path]) return [self failure:[NSError errorWithDomain:@"LY218Files" code:6 userInfo:@{NSLocalizedDescriptionKey:@"An item with this name already exists"}]];
    if (![[NSFileManager defaultManager] createDirectoryAtURL:target withIntermediateDirectories:NO attributes:nil error:&error]) return [self failure:error];
    return @{@"ok":@YES};
}

- (NSDictionary *)renameItem:(NSString *)relativePath toName:(NSString *)name {
    if (![self isValidName:name]) return [self failure:[NSError errorWithDomain:@"LY218Files" code:5 userInfo:@{NSLocalizedDescriptionKey:@"Invalid item name"}]];
    NSError *error=nil;
    NSURL *source=[self URLForRelativePath:relativePath allowRoot:NO error:&error];
    if (!source) return [self failure:error];
    NSURL *target=[[source URLByDeletingLastPathComponent] URLByAppendingPathComponent:[name stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]]];
    if ([[NSFileManager defaultManager] fileExistsAtPath:target.path]) return [self failure:[NSError errorWithDomain:@"LY218Files" code:6 userInfo:@{NSLocalizedDescriptionKey:@"An item with this name already exists"}]];
    if (![[NSFileManager defaultManager] moveItemAtURL:source toURL:target error:&error]) return [self failure:error];
    return @{@"ok":@YES};
}

- (NSDictionary *)duplicateItem:(NSString *)relativePath {
    NSError *error=nil;
    NSURL *source=[self URLForRelativePath:relativePath allowRoot:NO error:&error];
    if (!source) return [self failure:error];
    NSFileManager *manager=[NSFileManager defaultManager];
    NSString *base=source.lastPathComponent.stringByDeletingPathExtension;
    NSString *extension=source.pathExtension;
    NSString *name=[NSString stringWithFormat:@"%@ copy%@",base,extension.length?[NSString stringWithFormat:@".%@",extension]:@""];
    NSURL *target=[[source URLByDeletingLastPathComponent] URLByAppendingPathComponent:name];
    NSUInteger index=2;
    while ([manager fileExistsAtPath:target.path]) {
        name=[NSString stringWithFormat:@"%@ copy %lu%@",base,(unsigned long)index,extension.length?[NSString stringWithFormat:@".%@",extension]:@""];
        target=[[source URLByDeletingLastPathComponent] URLByAppendingPathComponent:name];
        index++;
    }
    if (![manager copyItemAtURL:source toURL:target error:&error]) return [self failure:error];
    return @{@"ok":@YES, @"data":@{@"name":name}};
}

- (NSDictionary *)deleteItem:(NSString *)relativePath {
    NSError *error=nil;
    NSURL *target=[self URLForRelativePath:relativePath allowRoot:NO error:&error];
    if (!target) return [self failure:error];
    if (![[NSFileManager defaultManager] removeItemAtURL:target error:&error]) return [self failure:error];
    return @{@"ok":@YES};
}

@end
