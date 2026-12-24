#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/motorola/avr

# Inherit from motorola sm8845-common
include device/motorola/sm8845-common/BoardConfigCommon.mk

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME := avr

# Display
TARGET_SCREEN_DENSITY := 520

# Kernel
# avr's stock touchscreen modules enable MMI force-enable gestures and follow
# swipe responsiveness with a high report rate; keep the shared kernel build on
# vantage's stock baseline unless this flag is set.
TARGET_KERNEL_BAZEL_FLAGS += --//vendor/motorola/sm8845:moto_product=avr
TARGET_KERNEL_BAZEL_FLAGS += --//vendor/motorola/sm8845:avr_touchscreen=true
# avr's stock image loads the WCN7750 wifi module (not peach_v2's PCIe one) and
# ships Goodix + JIIOV optical fingerprint modules (not vantage's ultrasonic
# qbt_handler). Both optical modules remain blocklisted in modules.vendor_blocklist
# so init.oem.fingerprint2.sh probes and insmods only the fitted sensor.
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(filter-out qca_cld3_peach_v2.ko qbt_handler.ko,$(BOARD_VENDOR_KERNEL_MODULES_LOAD)) \
    qca_cld3_wcn7750.ko \
    goodix_fod_mmi.ko \
    anc_fps_mmi.ko

# DTB / DTBO
# The canoe_perf kernel build carries the avr and vantage device trees both, so
# limit the images this device packs to avr's own: sm8845-common's *base
# wildcard would also merge alor-vantage-base.dtb into the boot image, and the
# default * dtbo wildcard would add vantage's overlays to the dtbo image.
TARGET_MERGE_DTBS_WILDCARD := *avr*base
TARGET_MERGE_DTBOS_WILDCARD := alor-avr*

# Partitions
# The boot, dtbo, init_boot, recovery and vendor_boot sizes come from
# sm8845-common and match the device's GPT. The super partition is 20 GiB on
# avr, where vantage's is 29 GiB, so override the sizes taken from vantage.
ifneq ($(WITH_GMS),true)
BOARD_PRODUCTIMAGE_PARTITION_RESERVED_SIZE := 3318226944
BOARD_SYSTEMIMAGE_PARTITION_RESERVED_SIZE := 873680896
BOARD_SYSTEM_EXTIMAGE_PARTITION_RESERVED_SIZE := 916299776
endif
BOARD_MOT_DP_GROUP_SIZE := 21470642176 # ( BOARD_SUPER_PARTITION_SIZE - 4MB )
BOARD_SUPER_PARTITION_SIZE := 21474836480

# Properties
TARGET_PRODUCT_PROP += $(DEVICE_PATH)/product.prop
TARGET_SYSTEM_EXT_PROP += $(DEVICE_PATH)/system_ext.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Recovery
# TODO(avr): provisional - inherited from vantage, unverified for avr.
TARGET_RECOVERY_UI_MARGIN_HEIGHT := 90

# SELinux
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

# Security
BOOT_SECURITY_PATCH := 2026-10-01
VENDOR_SECURITY_PATCH := $(BOOT_SECURITY_PATCH)

# Verified Boot
BOARD_AVB_ROLLBACK_INDEX := 5
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX := $(BOARD_AVB_ROLLBACK_INDEX)

# inherit from the proprietary version
include vendor/motorola/avr/BoardConfigVendor.mk
