#
# Copyright (C) 2021-2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from vili device configuration
$(call inherit-product, device/xiaomi/vili/device.mk)

TARGET_BOOT_ANIMATION_RES := 1080

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_DEVICE := vili
PRODUCT_NAME := lineage_vili
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := 11T Pro
PRODUCT_MANUFACTURER := Xiaomi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi



# LineageOS's package check, plus two names qcom requests but sm8350 lacks
TARGET_DISABLE_EPPE := true
$(call enforce-product-packages-exist-internal,device/xiaomi/vili/lineage_vili.mk,product_manifest.xml rild Calendar android.hidl.memory@1.0-impl.vendor vndk_apex_snapshot_package libdisplayconfig.qti.vendor libdisplayconfig.vendor)
