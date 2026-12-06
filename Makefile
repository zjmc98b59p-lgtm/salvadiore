ARCHS = arm64
TARGET := iphone:clang:latest:12.0

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = LockClock16
LockClock16_FILES = Tweak.x
LockClock16_CFLAGS = -fobjc-arc
LockClock16_FRAMEWORKS = UIKit Foundation

include $(THEOS_MAKE_PATH)/tweak.mk
