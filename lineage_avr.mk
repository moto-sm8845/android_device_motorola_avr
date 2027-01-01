#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from avr device
$(call inherit-product, device/motorola/avr/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME := lineage_avr
PRODUCT_DEVICE := avr
PRODUCT_MANUFACTURER := motorola
PRODUCT_BRAND := motorola
PRODUCT_MODEL := motorola edge 70 max

PRODUCT_BRAND_FOR_ATTESTATION := motorola
PRODUCT_MODEL_FOR_ATTESTATION := avr
PRODUCT_NAME_FOR_ATTESTATION := avr_g

PRODUCT_GMS_CLIENTID_BASE := android-motorola

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="avr_g-user 17 A171WWH.15-55 dfb96b-83fbb release-keys" \
    BuildFingerprint=motorola/avr_g/avr:17/A171WWH.15-55/dfb96b-83fbb:user/release-keys \
    DeviceProduct=avr_g
