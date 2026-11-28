# Copyright (C) 2026 YorokobiMaster
# SPDX-License-Identifier: Apache-2.0

PRODUCT_NAME := yaap_dash
PRODUCT_DEVICE := dash
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := 2602BRT18C
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

# Framework partition identity.
PRODUCT_SYSTEM_NAME := dash

PRODUCT_RELEASE_NAME := dash
DISPLAY_BUILD_NUMBER := true
PRODUCT_ENFORCE_ARTIFACT_PATH_REQUIREMENTS :=
TARGET_BOARD_PLATFORM := mt6991

# First copy wins. Let dash's product overlays override the retained vendor and ODM overlays.
PRODUCT_COPY_FILES += \
    device/xiaomi/dash/overlay/partition_order.xml:$(TARGET_COPY_OUT_PRODUCT)/overlay/partition_order.xml

# 64-bit-only
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, device/xiaomi/dash/device.mk)
$(call inherit-product, vendor/yaap/config/common_full_phone.mk)

ifneq ($(TARGET_BUILD_GAPPS),true)
PRODUCT_PACKAGES += SettingsVanillaOverlay
endif
