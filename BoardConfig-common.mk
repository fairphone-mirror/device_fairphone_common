# SPDX-License-Identifier: Apache-2.0
# Copyright (C) 2024 FairPhone B.V.

# config.mk
#
# Product-specific compile-time definitions.
#

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a-branchprot
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv8-2a
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := cortex-a9


# A/B partition configs
AB_OTA_UPDATER := true

AB_OTA_PARTITIONS += \
    product \
    system \
    system_ext \
    vbmeta \
    vbmeta_system


# Enable AVB 2.0
BOARD_AVB_ENABLE := true


# Audio
AUDIO_FEATURE_QSSI_COMPLIANCE := true


# Board
BOARD_EXT4_SHARE_DUP_BLOCKS := true
TARGET_NO_BOOTLOADER := true


# Chain partition for system
BOARD_AVB_VBMETA_SYSTEM := system system_ext product
BOARD_AVB_VBMETA_SYSTEM_KEY_PATH := external/avb/test/data/testkey_rsa4096.pem
BOARD_AVB_VBMETA_SYSTEM_ALGORITHM := SHA256_RSA4096
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX := $(PLATFORM_SECURITY_PATCH_TIMESTAMP)
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX_LOCATION := 2


# Use sha256 for dm-verity partitions
BOARD_AVB_SYSTEM_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
BOARD_AVB_SYSTEM_EXT_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
BOARD_AVB_PRODUCT_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256


# Graphics
TARGET_USES_QCOM_DISPLAY_BSP := true


# HIDL
DEVICE_FRAMEWORK_MANIFEST_FILE := $(COMMON_PATH)/framework_manifest.xml
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE := vendor/qcom/opensource/core-utils/vendor_framework_compatibility_matrix.xml


# Kernel
TARGET_NO_KERNEL := true


# Metadata partition
# Define BOARD_USES_METADATA_PARTITION to create metadata mount point in system image
BOARD_USES_METADATA_PARTITION := true


# Others
BOARD_USES_GENERIC_AUDIO := true


# Product partition
BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_USES_PRODUCTIMAGE := true
TARGET_COPY_OUT_PRODUCT := product


# Seccomp
BOARD_SECCOMP_POLICY := $(FP_PATH)/seccomp


# RPC
TARGET_NO_RPC := true


# SEPolicy

# Ensure clearing out policy dirs upon BoardConfig setup. This is a workaround for QCOM build system
# pulling in BoardConfig.mk twice. These lines are no-op on open source builds.
SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS :=
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS :=
PRODUCT_PUBLIC_SEPOLICY_DIRS :=
PRODUCT_PRIVATE_SEPOLICY_DIRS :=

include device/qcom/sepolicy/SEPolicy.mk

# SEPolicy: optionally amend public/private policies per partition
SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += $(COMMON_PATH)/sepolicy/system_ext/public
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += \
    $(COMMON_PATH)/sepolicy/system_ext/private \
    $(COMMON_PATH)/sepolicy/automation_setup \
    $(COMMON_PATH)/sepolicy/tuxera/private
PRODUCT_PUBLIC_SEPOLICY_DIRS += $(COMMON_PATH)/sepolicy/product/public
PRODUCT_PRIVATE_SEPOLICY_DIRS += $(COMMON_PATH)/sepolicy/product/private


# System partition
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4


# System_ext partition
BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_COPY_OUT_SYSTEM_EXT := system_ext


# Super partition
BOARD_QTI_DYNAMIC_PARTITIONS_SIZE := 6438256640
BOARD_SUPER_PARTITION_GROUPS := qti_dynamic_partitions
BOARD_SUPER_PARTITION_SIZE := 6442450944

BOARD_QTI_DYNAMIC_PARTITIONS_PARTITION_LIST := \
    product \
    system \
    system_ext


# Treble
PRODUCT_FULL_TREBLE_OVERRIDE := true


# Enable split vendor image
# Required even though vendor image is not built.
BOARD_PROPERTY_OVERRIDES_SPLIT_ENABLED := true
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
ENABLE_VENDOR_IMAGE := true
TARGET_COPY_OUT_VENDOR := vendor


#################################################################################
# This is the End of BoardConfig.mk file.
# Now, Pickup other split Board.mk files:
#################################################################################
-include vendor/qcom/defs/board-defs/system/*.mk
#################################################################################

# Vendor-specific definitions
-include vendor/fairphone/common/BoardConfigVendor.mk
