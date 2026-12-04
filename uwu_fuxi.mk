#
# Copyright (C) 2024 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit common AOSP configurations
$(call inherit-product, build/make/target/product/core_64_bit_only.mk)
$(call inherit-product, build/make/target/product/full_base_telephony.mk)

# Inherit device-specific configurations
$(call inherit-product, device/xiaomi/fuxi/device.mk)

# Inherit LineageOS configurations
UWU_DEVICE_TYPE := phone
UWU_SUPPORTS_TELEPHONY := true
UWU_MAINTAINER := Mairen
UWU_BUILDTYPE := RELEASE
#PRODUCT_SOONG_ONLY := true
$(call inherit-product, vendor/uwu/config/common.mk)

# Camera
$(call inherit-product-if-exists, vendor/xiaomi/camera/miuicamera.mk)

# Keys
# $(call inherit-product-if-exists, vendor/lineage-priv/keys/keys.mk)

# Remove unwanted packages
PRODUCT_PACKAGES += \
    RemovePackages

PRODUCT_DEVICE := fuxi
PRODUCT_NAME := fuxi
PRODUCT_BUILD_PROP_OVERRIDES += DeviceProduct=$(PRODUCT_NAME)
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := 2211133C
PRODUCT_MANUFACTURER := Xiaomi

BUILD_FINGERPRINT := Xiaomi/fuxi/fuxi:16/BP2A.250605.031.A3/OS3.0.307.0.WMCCNXM:user/release-keys