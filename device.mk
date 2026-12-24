#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Boot animation
TARGET_SCREEN_HEIGHT := 3168
TARGET_SCREEN_WIDTH := 1440

# AAPT
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := 520dpi
PRODUCT_AAPT_PREBUILT_DPI := xxxhdpi xxhdpi xhdpi hdpi

BOARD_SHIPPING_API_LEVEL := 36
PRODUCT_SHIPPING_API_LEVEL := $(BOARD_SHIPPING_API_LEVEL)

# Characteristics
PRODUCT_CHARACTERISTICS := nosdcard

# Inherit from motorola sm8845-common
$(call inherit-product, device/motorola/sm8845-common/common.mk)

# Overlay
PRODUCT_PACKAGES += \
    FrameworksResDevice \
    LineageSystemUIDevice \
    ProductFrameworksResDevice \
    SettingsResDevice \
    SystemUIResDevice

# Audio
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/audio/audio_ext_spkr.conf:$(TARGET_COPY_OUT_VENDOR)/etc/audio_ext_spkr.conf

# Dex-pre-opt exclusions
$(call add-product-dex-preopt-module-config,MotoSignatureApp,disable)

# Init
PRODUCT_PACKAGES += \
    init.mmi.overlay.rc \
    init.recovery.avr.rc \
    ueventd.avr.rc

# NFC
PRODUCT_PACKAGES += \
    com.android.nfc_extras \
    Tag

# Permissions
# Stock only enables the eSE on the dne/ne SKUs, and leaves it unavailable on dn/n.
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.nfc.ese.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/sku_dne/android.hardware.nfc.ese.xml \
    frameworks/native/data/etc/android.hardware.nfc.ese.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/sku_ne/android.hardware.nfc.ese.xml \
    frameworks/native/data/etc/android.hardware.se.omapi.ese.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/sku_dne/android.hardware.se.omapi.ese.xml \
    frameworks/native/data/etc/android.hardware.se.omapi.ese.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/sku_ne/android.hardware.se.omapi.ese.xml \
    frameworks/native/data/etc/com.nxp.mifare.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/com.nxp.mifare.xml

# PowerShare
PRODUCT_PACKAGES += \
    vendor.lineage.powershare-service.default

$(call soong_config_set,lineage_powershare,powershare_path,/sys/class/power_supply/wireless/device/tx_mode)

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += $(LOCAL_PATH)

# VINTF
DEVICE_MANIFEST_FILE += \
    device/motorola/avr/vintf/manifest_fingerprint.xml \
    device/motorola/avr/vintf/manifest_nxp_nfc.xml

ODM_MANIFEST_SKUS += dn dne n ne
ODM_MANIFEST_DN_FILES := \
    $(LOCAL_PATH)/vintf/manifest_dn.xml
ODM_MANIFEST_DNE_FILES := \
    $(LOCAL_PATH)/vintf/manifest_dne.xml
ODM_MANIFEST_N_FILES := \
    $(LOCAL_PATH)/vintf/manifest_n.xml \
    device/motorola/sm8845-common/vintf/manifest_ss.xml
ODM_MANIFEST_NE_FILES := \
    device/motorola/sm8845-common/vintf/manifest_ss.xml \
    $(LOCAL_PATH)/vintf/manifest_ne.xml


# Wi-Fi
# avr's own stock ini pair, verbatim from the dump, in its stock wcn7750 dir.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/wifi/WCNSS_cfg_moto_overlay.ini:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/wcn7750/WCNSS_cfg_moto_overlay.ini \
    $(LOCAL_PATH)/configs/wifi/WCNSS_qcom_cfg.ini:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/wcn7750/WCNSS_qcom_cfg.ini

PRODUCT_PACKAGES += \
    firmware_WCNSS_cfg_moto_overlay.ini_symlink_avr \
    firmware_WCNSS_qcom_cfg.ini_symlink_avr \
    firmware_wlan_mac.bin_symlink_avr

# Inherit from vendor blobs
$(call inherit-product, vendor/motorola/avr/avr-vendor.mk)
