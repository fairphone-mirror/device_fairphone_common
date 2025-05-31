# SPDX-License-Identifier: Apache-2.0
# Copyright (C) 2024 FairPhone B.V.

# Include the common makefile setup
$(call inherit-product, device/fairphone/common/device-common.mk)

# Introduce override for product name in fingerprint
TARGET_PRODUCT_OVERRIDE := FP4eea

# System partition product properties can be initialized separately, no need for custom override.
PRODUCT_SYSTEM_MODEL := FP4     # ro.product.system.model
PRODUCT_SYSTEM_NAME := FP4eea   # ro.product.system.name


# Device Dimensions
TARGET_SCREEN_HEIGHT := 2340
TARGET_SCREEN_WIDTH := 1080


# System prop file
TARGET_SYSTEM_PROP += $(COMMON_PATH)/FP4/system.prop


# Overlays
PRODUCT_PACKAGES += \
    FrameworksResFP4 \
    WifiOverlayFP4


# Boot animation
PRODUCT_SOONG_NAMESPACES += \
    vendor/fairphone/media/bootanimation/FP4

PRODUCT_PACKAGES += \
    fp4-bootanimation
