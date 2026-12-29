#
# BoardConfig.mk for SOYES XS18 Pro (k80_bsp / MediaTek MT6580)
# OrangeFox / TWRP 9.0 (32-bit ARM, A-only SAR, 16 MB recovery partition)
#

DEVICE_PATH := device/soyes/k80_bsp

# Minimal build hacks
ALLOW_MISSING_DEPENDENCIES := true
BUILD_BROKEN_DUP_RULES := true

# Architecture (32-bit ARM Cortex-A7, MT6580 — NOT arm64/a64)
TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv7-a-neon
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_VARIANT := cortex-a7
TARGET_CPU_VARIANT_RUNTIME := cortex-a7
TARGET_CPU_SMP := true
ENABLE_CPUSETS := true
ENABLE_SCHEDBOOST := true

# Platform
TARGET_BOARD_PLATFORM := mt6580
TARGET_BOOTLOADER_BOARD_NAME := k80_bsp
TARGET_NO_BOOTLOADER := true
BOARD_VNDK_VERSION := current

# Boot / Recovery image header v1 (exact values from stock recovery.bin)
BOARD_BOOTIMG_HEADER_VERSION := 1
BOARD_KERNEL_BASE            := 0x80000000
BOARD_KERNEL_PAGESIZE        := 2048
BOARD_KERNEL_OFFSET          := 0x00008000
BOARD_RAMDISK_OFFSET         := 0x04000000
BOARD_SECOND_OFFSET          := 0x00f00000
BOARD_TAGS_OFFSET            := 0x0e000000
BOARD_KERNEL_CMDLINE         := bootopt=64S3,32S1,32S1 buildvariant=user

BOARD_MKBOOTIMG_ARGS         += --header_version $(BOARD_BOOTIMG_HEADER_VERSION)
BOARD_MKBOOTIMG_ARGS         += --kernel_offset $(BOARD_KERNEL_OFFSET)
BOARD_MKBOOTIMG_ARGS         += --ramdisk_offset $(BOARD_RAMDISK_OFFSET)
BOARD_MKBOOTIMG_ARGS         += --second_offset $(BOARD_SECOND_OFFSET)
BOARD_MKBOOTIMG_ARGS         += --tags_offset $(BOARD_TAGS_OFFSET)
BOARD_MKBOOTIMG_ARGS         += --os_version 9.0.0
BOARD_MKBOOTIMG_ARGS         += --os_patch_level 2020-04

# Prebuilt kernel & embedded recovery DTBO
TARGET_PREBUILT_KERNEL       := $(DEVICE_PATH)/prebuilt/zImage-dtb
BOARD_INCLUDE_RECOVERY_DTBO  := true
BOARD_PREBUILT_DTBOIMAGE     := $(DEVICE_PATH)/prebuilt/dtbo.img

# Partitions (exact sizes from stock backup)
BOARD_FLASH_BLOCK_SIZE           := 131072
BOARD_BOOTIMAGE_PARTITION_SIZE   := 16777216
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 16777216
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 1719664640
BOARD_VENDORIMAGE_PARTITION_SIZE := 1073741824

BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_COPY_OUT_VENDOR := vendor

# A-only System-as-Root
BOARD_BUILD_SYSTEM_ROOT_IMAGE := true
BOARD_SUPPRESS_SECURE_ERASE := true

# AVB (vbmeta_disabled.img with flags=3 must be flashed separately)
BOARD_AVB_ENABLE := false

# Filesystems & Encryption
TARGET_USES_MKE2FS := true
TARGET_USES_64_BIT_BINDER := true
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab
RECOVERY_SDCARD_ON_DATA := true

# Adiantum FBE metadata/crypto support (stock /data uses fileencryption=adiantum:adiantum)
# Note: keep disabled if image size exceeds 16 MB; format /data instead if needed.
PLATFORM_SECURITY_PATCH := 2020-04-05
VENDOR_SECURITY_PATCH := 2020-04-05
PLATFORM_VERSION := 9.0.0
# Disabled by default to fit the 16 MB recovery partition (kernel is ~6.78 MB, GZIP-only).
# Format /data if encrypted with Adiantum FBE.
TW_INCLUDE_CRYPTO := false
TW_INCLUDE_CRYPTO_FBE := false

# Display quirk: 360x640 physical LCD centered in 480x640 framebuffer (60px cropped each side)
TARGET_RECOVERY_PIXEL_FORMAT := BGRA_8888
DEVICE_RESOLUTION := 480x640
TW_THEME := portrait_hdpi
TW_X_OFFSET := 60
TW_W_OFFSET := -120
TW_Y_OFFSET := 0
TW_BRIGHTNESS_PATH := "/sys/class/leds/lcd-backlight/brightness"
TW_MAX_BRIGHTNESS := 255
TW_DEFAULT_BRIGHTNESS := 180
TW_SCREEN_BLANK_ON_BOOT := true
TW_NO_SCREEN_BLANK := true

# USB ConfigFS (custom init.recovery.usb.rc handles musb-hdrc + 3 mandatory sysfs writes)
TW_HAS_MTP := true
TW_EXCLUDE_DEFAULT_USB_INIT := true
TARGET_USE_CUSTOM_LUN_FILE_PATH := /config/usb_gadget/g1/functions/mass_storage.0/lun.%d/file

# Size reduction for 16 MB recovery partition (kernel alone is ~6.78 MB, GZIP-only!)
TW_EXCLUDE_TWRPAPP := true
TW_EXTRA_LANGUAGES := false
TW_INCLUDE_F2FS := true
TW_EXCLUDE_SUPERSU := true
TW_EXCLUDE_REPACKTOOLS := true
TW_EXCLUDE_LPDUMP := true
TW_EXCLUDE_LPTOOLS := true
TW_EXCLUDE_NANO := true
TW_EXCLUDE_PYTHON := true
TW_EXCLUDE_ENCRYPTED_BACKUPS := true
TW_INCLUDE_NTFS_3G := false
TW_NO_EXFAT := true
TW_NO_EXFAT_FUSE := true
TW_DEFAULT_LANGUAGE := en
TW_INPUT_BLACKLIST := "hbtp_vm"
TW_USE_TOOLBOX := true

# Optional LZMA ramdisk compression (only enable if kernel supports LZMA!)
ifeq ($(ENABLE_LZMA_RAMDISK),1)
    BOARD_RAMDISK_USE_LZMA := true
endif
