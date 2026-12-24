#
# SPDX-FileCopyrightText: PixelOS
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
TARGET_SUPPORTS_OMX_SERVICE := false

include vendor/clover-priv/keys/keys.mk

# Inherit from device makefile.
$(call inherit-product, device/motorola/devonf/device.mk)

# Inherit some common LineageOS stuff.
$(call inherit-product, vendor/clover/config/common_full_phone.mk)
TARGET_BOOT_ANIMATION_RES := 1080

CLOVER_MAINTAINER := DarkDevil

PRODUCT_NAME := clover_devonf
PRODUCT_DEVICE := devonf
PRODUCT_MANUFACTURER := motorola
PRODUCT_BRAND := motorola
PRODUCT_MODEL := moto g73 5G

PRODUCT_GMS_CLIENTID_BASE := android-motorola

PRODUCT_BUILD_PROP_OVERRIDES += \
    DeviceName=devonf \
    BuildDesc="devonf_g_sys-user 14 U1TNS34.82-12-7-27 59ec44-19ca30 release-keys" \
    BuildFingerprint=motorola/devonf_g_sys/devonf:14/U1TNS34.82-12-7-27/59ec44-19ca30:user/release-keys
