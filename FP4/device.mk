# SPDX-License-Identifier: Apache-2.0
# Copyright (C) 2024 FairPhone B.V.

# Include the common makefile setup
$(call inherit-product, device/fairphone/common/device-common.mk)

# System partition product properties can be initialized separately, no need for custom override.
PRODUCT_SYSTEM_MODEL := FP4     # ro.product.system.model
PRODUCT_SYSTEM_NAME := FP4eea   # ro.product.system.name


# Fairphone Camera
PRODUCT_PACKAGES += \
    FP4Camera
