#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-FileCopyrightText: The Calyx Institute
# SPDX-License-Identifier: Apache-2.0
#

# Inherit some common stuff
# Chrome, Photos and YouTube Music come from GApps; leave the AOSP stand-ins out.
TARGET_EXCLUDES_AOSP_MEDIA_APPS := true

$(call inherit-product, vendor/fundamental/common/config/common_full_phone.mk)

# Inherit device configuration
DEVICE_CODENAME := komodo
DEVICE_PATH := device/google/caimito
VENDOR_PATH := vendor/google/komodo
$(call inherit-product, $(DEVICE_PATH)/aosp_$(DEVICE_CODENAME).mk)

# Device identifier. This must come after all inclusions
PRODUCT_BRAND := google
PRODUCT_MODEL := Pixel 9 Pro XL
PRODUCT_NAME := fundamental_$(DEVICE_CODENAME)

# Boot animation
TARGET_SCREEN_HEIGHT := 2992
TARGET_SCREEN_WIDTH := 1344

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="komodo-user 17 CP4A.261205.008.B2 16937301 release-keys" \
    BuildSystemDesc="generic_system_google-user 17 CP4A.261205.008.B2 16937301 release-keys" \
    BuildFingerprint=google/komodo/komodo:17/CP4A.261205.008.B2/16937301:user/release-keys \
    BuildSystemFingerprint=google/generic_system_google/generic:17/CP4A.261205.008.B2/16937301:user/release-keys \
    DeviceProduct=$(DEVICE_CODENAME)

$(call inherit-product, $(VENDOR_PATH)/$(DEVICE_CODENAME)-vendor.mk)

# Pixel app stubs upgraded by the Play Store (Pixel Screenshots for the screenshot shelf, Now Playing)
PRODUCT_PACKAGES += \
    PixelAIPrebuilt
