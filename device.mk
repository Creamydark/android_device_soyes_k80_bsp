LOCAL_PATH := device/soyes/k80_bsp

# Shipping API level (Android 9.0 Pie / SDK 28)
PRODUCT_SHIPPING_API_LEVEL := 28

# Recovery root files (init scripts & fstab)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery.fstab:$(TARGET_COPY_OUT_RECOVERY)/root/etc/recovery.fstab \
    $(LOCAL_PATH)/recovery/root/init.recovery.mt6580.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.mt6580.rc \
    $(LOCAL_PATH)/recovery/root/init.recovery.usb.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.usb.rc

# Prebuilt recovery DTBO (optional copy if needed by tooling)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilt/dtbo.img:$(TARGET_COPY_OUT_RECOVERY)/root/dtbo.img

# System properties
PRODUCT_PROPERTY_OVERRIDES += \
    ro.build.system_root_image=true \
    ro.treble.enabled=true \
    ro.vndk.version=28 \
    sys.usb.configfs=1 \
    sys.usb.controller=musb-hdrc \
    sys.usb.ffs.aio_compat=1

# Ensure minimal extra bloat
PRODUCT_ENFORCE_RRO_TARGETS :=
