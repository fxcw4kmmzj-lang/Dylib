#pragma once
#import <UIKit/UIKit.h>

@interface ACTestMenu : UIView
+ (instancetype)sharedInstance;
- (void)showFloatingButton;
- (void)togglePanel;
@end
