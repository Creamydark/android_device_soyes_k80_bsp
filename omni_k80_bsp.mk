# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/embedded.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_full.mk)

# Inherit from k80_bsp device
$(call inherit-product, device/soyes/k80_bsp/device.mk)

# Inherit Omni/TWRP/OrangeFox common product config
$(call inherit-product, vendor/omni/config/common.mk)

# Product identifiers
PRODUCT_DEVICE := k80_bsp
PRODUCT_NAME := omni_k80_bsp
PRODUCT_BRAND := SOYES
PRODUCT_MODEL := XS18Pro
PRODUCT_MANUFACTURER := AEK

PRODUCT_GMS_CLIENTID_BASE := android-soyes
