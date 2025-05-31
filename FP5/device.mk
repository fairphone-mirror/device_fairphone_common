# SPDX-License-Identifier: Apache-2.0
# Copyright (C) 2024 FairPhone B.V.

# Include the common makefile setup
$(call inherit-product, device/fairphone/common/device-common.mk)


# Device Dimensions
TARGET_SCREEN_HEIGHT := 2700
TARGET_SCREEN_WIDTH := 1224


# System prop file
TARGET_SYSTEM_PROP += $(COMMON_PATH)/FP5/system.prop


# Overlays
PRODUCT_PACKAGES += \
    FrameworksResFP5 \
    WifiOverlayFP5


# Boot animation
PRODUCT_SOONG_NAMESPACES += \
    vendor/fairphone/media/bootanimation/FP5

PRODUCT_PACKAGES += \
    fp5-bootanimation
