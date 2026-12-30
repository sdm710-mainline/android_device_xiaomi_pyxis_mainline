#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/xiaomi/pyxis_mainline

# Inherit from mi710-mainline
$(call inherit-product, device/xiaomi/mi710-mainline/device.mk)

# AAPT
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xxhdpi

# Boot animation
TARGET_SCREEN_WIDTH := 1080
TARGET_SCREEN_HEIGHT := 2340

# DSP
# hexagonrpcd serves the socinfo values that the stock sensor configs
# match on (hw_platform, soc_id) as the downstream kernel did
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,$(DEVICE_PATH)/socinfo/,$(TARGET_COPY_OUT_VENDOR)/etc/hexagonrpcd-root/socinfo/)

# No CDSP firmware is linked
PRODUCT_VENDOR_PROPERTIES += \
    vendor.remoteproc.cdsp.ignore=1

# Firmware
PRODUCT_PACKAGES += \
    all_symlink_firmware_pyxis \
    firmware_pyxis_ipa_fws.mbn

# Init
PRODUCT_PACKAGES += \
    init.pyxis.rc \
    ueventd.pyxis.rc

# SoC
TARGET_QCOM_SOC := sdm710

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(DEVICE_PATH)

# Inherit from the proprietary version
$(call inherit-product, vendor/xiaomi/pyxis_mainline/pyxis_mainline-vendor.mk)
