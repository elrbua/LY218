#import <UIKit/UIKit.h>
#import <QuickLook/QuickLook.h>
#import <UIDocumentInteractionController.h>

@interface LY218FilesViewController : UIViewController <UITableViewDataSource, UITableViewDelegate, UIDocumentPickerDelegate, UIDocumentInteractionControllerDelegate, QLPreviewControllerDataSource, QLPreviewControllerDelegate>
@end
