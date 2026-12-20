#pragma once
#import <Foundation/Foundation.h>
#include <os/log.h>

namespace Utils {
    template <typename T>
    inline bool IsValidPointer(T* ptr) {
        return ptr != nullptr;
    }

    inline void DispatchToMainThread(void (^block)(void)) {
        if ([NSThread isMainThread]) {
            block();
        } else {
            dispatch_async(dispatch_get_main_queue(), block);
        }
    }
    
    inline void Log(const char* msg) {
        os_log(OS_LOG_DEFAULT, "[FF-AC-Test] %s", msg);
    }
    
    inline void LogNS(NSString* msg) {
        NSLog(@"[FF-AC-Test] %@", msg);
    }
}
