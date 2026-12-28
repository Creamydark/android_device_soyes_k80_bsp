LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),k80_bsp)
include $(call all-subdir-makefiles,$(LOCAL_PATH))
endif
