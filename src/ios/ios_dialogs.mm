// iOS replacements for the desktop file dialogs and message boxes.
// Dialogs are modal from Atanua's point of view: we spin the run loop until the user answers.
#import <UIKit/UIKit.h>
#include <string.h>
#include <stdio.h>

extern "C" const char *atanua_ios_documents_path(void)
{
    static char path[1024] = {0};
    if (!path[0])
    {
        NSArray *dirs = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
        NSString *d = [dirs firstObject];
        strncpy(path, [d fileSystemRepresentation], sizeof(path) - 1);
    }
    return path;
}

extern "C" const char *atanua_ios_resource_path(void)
{
    static char path[1024] = {0};
    if (!path[0])
        strncpy(path, [[[NSBundle mainBundle] resourcePath] fileSystemRepresentation], sizeof(path) - 1);
    return path;
}

static UIViewController *topViewController()
{
    UIWindow *win = nil;
    for (UIScene *sc in [UIApplication sharedApplication].connectedScenes)
    {
        if ([sc isKindOfClass:[UIWindowScene class]])
        {
            for (UIWindow *w in ((UIWindowScene *)sc).windows)
                if (w.isKeyWindow) { win = w; break; }
        }
        if (win) break;
    }
    if (!win)
    {
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wdeprecated-declarations"
        win = [[UIApplication sharedApplication].windows firstObject];
#pragma clang diagnostic pop
    }
    UIViewController *vc = win.rootViewController;
    while (vc.presentedViewController) vc = vc.presentedViewController;
    return vc;
}

static void pumpUntilDone(volatile int *done)
{
    while (!*done)
        [[NSRunLoop currentRunLoop] runMode:NSDefaultRunLoopMode
                                 beforeDate:[NSDate dateWithTimeIntervalSinceNow:0.02]];
}

extern "C" int showWarning(const char *str)
{
    __block volatile int done = 0;
    __block int result = 0;
    UIAlertController *a = [UIAlertController alertControllerWithTitle:@"Atanua"
                                                               message:[NSString stringWithUTF8String:str]
                                                        preferredStyle:UIAlertControllerStyleAlert];
    [a addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel
                                        handler:^(UIAlertAction *x) { result = 0; done = 1; }]];
    [a addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault
                                        handler:^(UIAlertAction *x) { result = 1; done = 1; }]];
    [topViewController() presentViewController:a animated:YES completion:nil];
    pumpUntilDone(&done);
    return result;
}

extern "C" int doSaveDialog(char *buf, const char *title)
{
    __block volatile int done = 0;
    __block int result = 0;
    __block NSString *name = nil;
    UIAlertController *a = [UIAlertController alertControllerWithTitle:[NSString stringWithUTF8String:title]
                                                               message:@"File name (saved in the Atanua folder in Files)"
                                                        preferredStyle:UIAlertControllerStyleAlert];
    [a addTextFieldWithConfigurationHandler:^(UITextField *tf) {
        tf.text = @"circuit";
        tf.autocorrectionType = UITextAutocorrectionTypeNo;
        tf.autocapitalizationType = UITextAutocapitalizationTypeNone;
    }];
    __weak UIAlertController *weakA = a;
    [a addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel
                                        handler:^(UIAlertAction *x) { result = 0; done = 1; }]];
    [a addAction:[UIAlertAction actionWithTitle:@"Save" style:UIAlertActionStyleDefault
                                        handler:^(UIAlertAction *x) {
        name = [weakA.textFields.firstObject.text copy];
        result = 1; done = 1;
    }]];
    [topViewController() presentViewController:a animated:YES completion:nil];
    pumpUntilDone(&done);
    if (!result) return 0;

    NSMutableString *clean = [NSMutableString string];
    for (NSUInteger i = 0; i < name.length; i++)
    {
        unichar c = [name characterAtIndex:i];
        if (c == '/' || c == '\\' || c == ':') c = '_';
        [clean appendFormat:@"%C", c];
    }
    if (clean.length == 0) [clean setString:@"circuit"];
    if (![[clean lowercaseString] hasSuffix:@".atanua"]) [clean appendString:@".atanua"];
    snprintf(buf, 1024, "%s/%s", atanua_ios_documents_path(), [clean UTF8String]);
    return 1;
}

extern "C" int doOpenDialog(char *buf, const char *title)
{
    NSString *dir = [NSString stringWithUTF8String:atanua_ios_documents_path()];
    NSArray *all = [[NSFileManager defaultManager] contentsOfDirectoryAtPath:dir error:nil];
    NSMutableArray *files = [NSMutableArray array];
    for (NSString *f in all)
        if ([[f lowercaseString] hasSuffix:@".atanua"]) [files addObject:f];

    // newest first
    [files sortUsingComparator:^NSComparisonResult(NSString *x, NSString *y) {
        NSDate *dx = [[[NSFileManager defaultManager] attributesOfItemAtPath:[dir stringByAppendingPathComponent:x] error:nil] fileModificationDate];
        NSDate *dy = [[[NSFileManager defaultManager] attributesOfItemAtPath:[dir stringByAppendingPathComponent:y] error:nil] fileModificationDate];
        return [dy compare:dx];
    }];

    if (files.count == 0)
    {
        showWarning("No saved circuits found.\nCopy .atanua files into the Atanua folder using the Files app.");
        return 0;
    }

    __block volatile int done = 0;
    __block int result = 0;
    UIViewController *vc = topViewController();
    UIAlertController *a = [UIAlertController alertControllerWithTitle:[NSString stringWithUTF8String:title]
                                                               message:nil
                                                        preferredStyle:UIAlertControllerStyleActionSheet];
    NSUInteger n = files.count < 15 ? files.count : 15;
    for (NSUInteger i = 0; i < n; i++)
    {
        NSString *f = files[i];
        [a addAction:[UIAlertAction actionWithTitle:f style:UIAlertActionStyleDefault
                                            handler:^(UIAlertAction *x) {
            snprintf(buf, 1024, "%s/%s", atanua_ios_documents_path(), [f UTF8String]);
            result = 1; done = 1;
        }]];
    }
    [a addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel
                                        handler:^(UIAlertAction *x) { result = 0; done = 1; }]];
    UIPopoverPresentationController *pop = a.popoverPresentationController;
    if (pop)
    {
        pop.sourceView = vc.view;
        pop.sourceRect = CGRectMake(vc.view.bounds.size.width / 2, vc.view.bounds.size.height / 2, 1, 1);
        pop.permittedArrowDirections = 0;
    }
    [vc presentViewController:a animated:YES completion:nil];
    pumpUntilDone(&done);
    return result;
}
