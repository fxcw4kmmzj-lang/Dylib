#import "Menu.hpp"
#import "Utils.hpp"
#import "Hooks.hpp"

@interface ACTestMenu ()
@property (nonatomic, strong) UIButton *floatingButton;
@property (nonatomic, strong) UIView *panel;
@property (nonatomic, assign) BOOL isPanelOpen;
@end

@implementation ACTestMenu

+ (instancetype)sharedInstance {
    static ACTestMenu *shared = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        shared = [[ACTestMenu alloc] initWithFrame:CGRectZero];
    });
    return shared;
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setupFloatingButton];
        [self setupPanel];
    }
    return self;
}

- (void)setupFloatingButton {
    self.floatingButton = [UIButton buttonWithType:UIButtonTypeCustom];
    self.floatingButton.frame = CGRectMake(20, 100, 50, 50);
    self.floatingButton.backgroundColor = [UIColor colorWithRed:0.2 green:0.2 blue:0.8 alpha:0.8];
    self.floatingButton.layer.cornerRadius = 25;
    [self.floatingButton setTitle:@"AC" forState:UIControlStateNormal];
    [self.floatingButton addTarget:self action:@selector(togglePanel) forControlEvents:UIControlEventTouchUpInside];
    
    UIWindow *window = [[[UIApplication sharedApplication] delegate] window];
    if (window) {
        [window addSubview:self.floatingButton];
    }
}

- (void)setupPanel {
    self.panel = [[UIView alloc] initWithFrame:CGRectMake(20, 160, 250, 300)];
    self.panel.backgroundColor = [UIColor colorWithRed:0.1 green:0.1 blue:0.1 alpha:0.9];
    self.panel.layer.cornerRadius = 10;
    self.panel.hidden = YES;
    
    UIWindow *window = [[[UIApplication sharedApplication] delegate] window];
    if (window) {
        [window addSubview:self.panel];
    }
    
    UIButton *closeBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    closeBtn.frame = CGRectMake(220, 5, 25, 25);
    [closeBtn setTitle:@"X" forState:UIControlStateNormal];
    [closeBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [closeBtn addTarget:self action:@selector(togglePanel) forControlEvents:UIControlEventTouchUpInside];
    [self.panel addSubview:closeBtn];
}

- (void)togglePanel {
    self.isPanelOpen = !self.isPanelOpen;
    self.panel.hidden = !self.isPanelOpen;
}

- (void)showFloatingButton {
    self.floatingButton.hidden = NO;
}

@end
