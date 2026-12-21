#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Boot straight from ABL; set before the mi710-mainline BoardConfig reads it
TARGET_MI710_USES_ESP := false

# Inherit from mi710-mainline
include device/xiaomi/mi710-mainline/BoardConfig.mk

# Boot parameters
BOARD_KERNEL_CMDLINE += \
    androidboot.hardware=pyxis \
    regulator_ignore_unused

# Bootloader
BOARD_CUSTOM_DTBOIMG_MK := $(DEVICE_PATH)/dtbo/dtbo.mk
BOARD_INCLUDE_RECOVERY_DTBO := true
TARGET_NEEDS_DTBOIMAGE := true

# Display
TARGET_SCREEN_DENSITY := 440

# Fastboot
TARGET_BOARD_FASTBOOT_INFO_FILE := $(DEVICE_PATH)/misc/fastboot-info.txt

# Kernel
BOARD_KERNEL_IMAGE_NAME := Image.gz
TARGET_DTB_LIST_WILDCARD := \
    qcom/sdm710-xiaomi-pyxis \
    qcom/sdm710-xiaomi-vela

# OTA
TARGET_OTA_ASSERT_DEVICE := pyxis_mainline,pyxis,vela

# Partitions
BOARD_BOOTIMAGE_PARTITION_SIZE := 134217728
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 67108864

# Verified Boot
BOARD_AVB_ENABLE := true
BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS += --flags 3
BOARD_AVB_RECOVERY_ALGORITHM := SHA256_RSA4096
BOARD_AVB_RECOVERY_KEY_PATH := external/avb/test/data/testkey_rsa4096.pem
BOARD_AVB_RECOVERY_ROLLBACK_INDEX := 1
BOARD_AVB_RECOVERY_ROLLBACK_INDEX_LOCATION := 1

# Inherit from the proprietary version
include vendor/xiaomi/pyxis_mainline/BoardConfigVendor.mk
