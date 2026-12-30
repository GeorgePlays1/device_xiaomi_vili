# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Inherit from vili device
$(call inherit-product, device/xiaomi/vili/device.mk)

PRODUCT_NAME := lineage_vili
PRODUCT_DEVICE := vili
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := 2107113SG

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="vili_global-user 14 UKQ1.240624.001 V816.0.22.0.UKDMIXM release-keys"

BUILD_FINGERPRINT := Xiaomi/vili_global/vili:14/UKQ1.240624.001/V816.0.22.0.UKDMIXM:user/release-keys
