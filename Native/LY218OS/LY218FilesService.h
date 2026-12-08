#import <Foundation/Foundation.h>

@interface LY218FilesService : NSObject
- (NSDictionary *)listDirectory:(NSString *)relativePath;
- (NSDictionary *)createFolder:(NSString *)name inDirectory:(NSString *)relativePath;
- (NSDictionary *)renameItem:(NSString *)relativePath toName:(NSString *)name;
- (NSDictionary *)duplicateItem:(NSString *)relativePath;
- (NSDictionary *)deleteItem:(NSString *)relativePath;
@end
