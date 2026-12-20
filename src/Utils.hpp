#pragma once
#include <iostream>
#include <os/log.h>

#define LOG(fmt, ...) os_log(OS_LOG_DEFAULT, "[FF-AC-Test] " fmt, ##__VA_ARGS__)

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
}
