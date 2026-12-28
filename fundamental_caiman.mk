#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-FileCopyrightText: The Calyx Institute
# SPDX-License-Identifier: Apache-2.0
#

# Inherit some common stuff
# FundamentalOS: ship Google Camera (GCam) instead of Aperture on this device
FUNDAMENTAL_SHIPS_GCAM := true

# FundamentalOS: drop AudioFX -- generic AOSP software effects only (no offload/DSP
# proxy on this Tensor audio config, so it is bypassed on compressed-offload playback),
# and it is a persistent privileged process. Gated by common_mobile_full.mk.
TARGET_EXCLUDES_AUDIOFX := true
# Chrome, Photos and YouTube Music come from GApps; leave the AOSP stand-ins out.
TARGET_EXCLUDES_AOSP_MEDIA_APPS := true

$(call inherit-product, vendor/fundamental/common/config/common_full_phone.mk)

# Inherit device configuration
DEVICE_CODENAME := caiman
DEVICE_PATH := device/google/caimito
VENDOR_PATH := vendor/google/caiman
$(call inherit-product, $(DEVICE_PATH)/aosp_$(DEVICE_CODENAME).mk)

# Device identifier. This must come after all inclusions
PRODUCT_BRAND := google
PRODUCT_MODEL := Pixel 9 Pro
PRODUCT_NAME := fundamental_$(DEVICE_CODENAME)

# Boot animation
TARGET_SCREEN_HEIGHT := 2856
TARGET_SCREEN_WIDTH := 1280

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="caiman-user 17 CP4A.261205.008.B2 16937301 release-keys" \
    BuildSystemDesc="generic_system_google-user 17 CP4A.261205.008.B2 16937301 release-keys" \
    BuildFingerprint=google/caiman/caiman:17/CP4A.261205.008.B2/16937301:user/release-keys \
    BuildSystemFingerprint=google/generic_system_google/generic:17/CP4A.261205.008.B2/16937301:user/release-keys \
    DeviceProduct=$(DEVICE_CODENAME)

$(call inherit-product, $(VENDOR_PATH)/$(DEVICE_CODENAME)-vendor.mk)

# Pixel app stubs upgraded by the Play Store (Pixel Screenshots for the screenshot shelf, Now Playing)
PRODUCT_PACKAGES += \
    PixelAIPrebuilt
