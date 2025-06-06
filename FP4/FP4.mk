# SPDX-License-Identifier: Apache-2.0
# Copyright (C) 2024 FairPhone B.V.

allowed_list += com.android.art product_manifest.xml Browser2

ifeq ($(QCPATH),)
$(call enforce-product-packages-exist,$(allowed_list))
endif


# Set device details
PRODUCT_DEVICE := FP4
PRODUCT_MODEL := FP4
PRODUCT_NAME := FP4


# Include the device specific makefile
$(call inherit-product, device/fairphone/common/FP4/device.mk)
