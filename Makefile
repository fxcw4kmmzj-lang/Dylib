TARGET := iphoneos
ARCH := arm64
SDK := $(shell xcrun --sdk $(TARGET) --show-sdk-path 2>/dev/null || echo "/Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk")
CC := xcrun --sdk $(TARGET) clang++

CFLAGS := -arch $(ARCH) -isysroot $(SDK) -fPIC -fobjc-arc -O2 -Wall
LDFLAGS := -arch $(ARCH) -isysroot $(SDK) -dynamiclib -framework UIKit -framework Foundation -framework CoreGraphics

SRC_DIR := src
BUILD_DIR := build

SRCS := $(wildcard $(SRC_DIR)/*.mm)
OBJS := $(SRCS:$(SRC_DIR)/%.mm=$(BUILD_DIR)/%.o)

TARGET_DYLIB := $(BUILD_DIR)/libFFACTest.dylib

all: $(TARGET_DYLIB)

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.mm
	@mkdir -p $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(TARGET_DYLIB): $(OBJS)
	@mkdir -p $(BUILD_DIR)
	$(CC) $(LDFLAGS) $(OBJS) -o $@

clean:
	rm -rf $(BUILD_DIR)
