#!/usr/bin/env bash
#
# OrangeFox build variables for SOYES XS18 Pro (k80_bsp / MT6580)
# Sourced by vendorsetup.sh and GitHub Actions workflow.
# IMPORTANT: FOX_* variables MUST be exported here, NOT placed in BoardConfig.mk.
#

export TARGET_ARCH="arm"
export OF_AB_DEVICE=0
export OF_USE_TWRP_SAR_DETECT=1
export OF_DEFAULT_KEYMASTER_VERSION=3.0

# Non-Xiaomi / MTK device — skip MIUI-specific patches & bloat
export FOX_VANILLA_BUILD=1
export OF_NO_SAMSUNG_SPECIAL=1
export OF_NO_MIUI_PATCH_WARNING=1
export OF_DISABLE_EXTRA_ABOUT_PAGE=1

# Display geometry: 360x640 physical LCD centered inside 480x640 framebuffer (60px crop each side)
# TW_X_OFFSET=60 + TW_W_OFFSET=-120 in BoardConfig.mk maps the UI cleanly to 360x640 (16:9).
# OF_* values are in 1080p theme coordinates (1920 for 16:9), NOT raw 640px!
export OF_SCREEN_H=1920
export OF_STATUS_H=72
export OF_STATUS_INDENT_LEFT=48
export OF_STATUS_INDENT_RIGHT=48
export OF_CLOCK_POS=1
export OF_HIDE_NOTCH=1

# Partition & recovery sizing (CRITICAL: 16 MB hard limit with ~6.78 MB kernel!)
export FOX_RECOVERY_INSTALL_PARTITION="/dev/block/platform/bootdevice/by-name/recovery"
export FOX_RECOVERY_BOOT_PARTITION="/dev/block/platform/bootdevice/by-name/boot"
export FOX_RECOVERY_SYSTEM_PARTITION="/dev/block/platform/bootdevice/by-name/system"
export FOX_RECOVERY_VENDOR_PARTITION="/dev/block/platform/bootdevice/by-name/vendor"

# Aggressive size trimming to stay under 16,777,216 bytes (GZIP-only kernel)
export FOX_DELETE_AROMAFM=1
export FOX_DELETE_INITD_ADDON=1
export FOX_DELETE_MAGISK_ADDON=1
export FOX_REMOVE_AAPT=1
export FOX_REMOVE_BASH=1
export FOX_REMOVE_ZIP_BINARY=1
export FOX_USE_BASH_SHELL=0
export FOX_ASH_IS_BASH=0
export FOX_USE_NANO_EDITOR=0
export FOX_EXCLUDE_NANO_EDITOR=1
export FOX_USE_TAR_BINARY=0
export FOX_USE_SED_BINARY=0
export FOX_USE_XZ_UTILS=0
export FOX_ENABLE_APP_MANAGER=0
export FOX_DISABLE_APP_MANAGER=1
export OF_DONT_KEEP_LOG_HISTORY=1
export OF_DISABLE_MIUI_OTA_BY_DEFAULT=1
export OF_DONT_PATCH_ON_FRESH_INSTALLATION=1
export FOX_NO_SAMSUNG_SPECIAL=1
export OF_SKIP_FBE_DECRYPT=1
export OF_SKIP_DECRYPTED_ADOPTED_STORAGE=1
export OF_QUICK_BACKUP_LIST="/boot;/recovery;/data;/system_root;/vendor;"
export OF_FLASHLIGHT_ENABLE=0
export OF_USE_MAGISKBOOT=0
export OF_USE_MAGISKBOOT_FOR_ALL_PATCHES=0

# Maintain build metadata
export FOX_MAINTAINER="SOYES-k80_bsp"
export FOX_BUILD_TYPE="Unofficial"
export OF_MAINTAINER="SOYES-k80_bsp"

# Optional LZMA compression (set ENABLE_LZMA_RAMDISK=1 before sourcing if kernel supports LZMA)
if [ "${ENABLE_LZMA_RAMDISK:-0}" = "1" ]; then
    export FOX_USE_LZMA_COMPRESSION=1
fi
