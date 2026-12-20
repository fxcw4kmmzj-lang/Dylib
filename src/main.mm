#import <Foundation/Foundation.h>
#import "Hooks.hpp"
#import "Menu.hpp"

__attribute__((constructor))
static void initialize() {
    NSLog(@"[FF-AC-Test] Dylib loaded, initializing...");
    [ACTestMenu sharedInstance];
    Hooks::Initialize();
}
