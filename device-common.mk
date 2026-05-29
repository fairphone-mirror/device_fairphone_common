# SPDX-License-Identifier: Apache-2.0
# Copyright (C) 2024 FairPhone B.V.

COMMON_PATH := device/fairphone/common


# Enable virtual A/B compression
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/android_t_baseline.mk)
PRODUCT_VIRTUAL_AB_COMPRESSION_METHOD := gz

# Inherit generic AOSP content for telephony based 64-bit devices
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base_telephony.mk)

# Enable support for APEX updates
$(call inherit-product, $(SRC_TARGET_DIR)/product/updatable_apex.mk)


# API level the device was shipped
PRODUCT_SHIPPING_API_LEVEL := 30
SHIPPING_API_LEVEL := 30


PRODUCT_BRAND := Fairphone
PRODUCT_MANUFACTURER := Fairphone

TARGET_BOARD_PLATFORM := qssi


RELAX_USES_LIBRARY_CHECK := true


# Build only specific images
PRODUCT_BUILD_BOOT_IMAGE := false
PRODUCT_BUILD_ODM_IMAGE := false
PRODUCT_BUILD_PRODUCT_IMAGE := true
PRODUCT_BUILD_RAMDISK_IMAGE := true
PRODUCT_BUILD_RECOVERY_IMAGE := false
PRODUCT_BUILD_SYSTEM_EXT_IMAGE := true
PRODUCT_BUILD_SYSTEM_IMAGE := true
PRODUCT_BUILD_USERDATA_IMAGE := false
PRODUCT_BUILD_VENDOR_IMAGE := false


# VNDK support
PRODUCT_EXTRA_VNDK_VERSIONS := 30


# AB configurations
ENABLE_AB := true # Enable AB partitions by default
ENABLE_VIRTUAL_AB := true # Enable virtual AB configs by default

PRODUCT_HOST_PACKAGES += \
    brillo_update_payload


# Board platforms lists to be used for
# TARGET_BOARD_PLATFORM specific featurization
QCOM_BOARD_PLATFORMS += qssi


# Display Properties
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xxhdpi

# System prop file
TARGET_SYSTEM_PROP += $(COMMON_PATH)/system.prop


# Overlays
PRODUCT_PACKAGES += \
    CarrierConfigResCommon \
    FrameworksResCommon \
    FrameworksSettingsCommon \
    SettingsResCommon \
    SystemUIResCommon \
    TelephonyResCommon \
    WigigTetheringCommon


# Dynamic partition
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Super partition
# Disabled now since super image will be built
# after the merge is created.
PRODUCT_BUILD_SUPER_PARTITION := false

# Same for OTA, build it only from merged target files, not in split tree.
TARGET_SKIP_OTA_PACKAGE := true


# Skip VINTF checks for kernel configs since we do not have kernel source
PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := false


# APN
PRODUCT_PACKAGES += \
    apns-conf.xml


# Audio
include $(COMMON_PATH)/audio_properties.mk
include vendor/qcom/opensource/commonsys/audio/configs/qssi/audio_system_product.mk

### Debug-only packages

# tinyalsa test apps
PRODUCT_PACKAGES_DEBUG +=\
    tinyplay \
    tinycap \
    tinymix \
    tinypcminfo \
    cplay


# Automation/ATS
PRODUCT_PACKAGES += \
    automation_setup \
    automation_adb_setup


# Bluetooth Properties
# Set supported Bluetooth profiles to enabled
PRODUCT_PRODUCT_PROPERTIES += \
    bluetooth.profile.a2dp.source.enabled?=true \
    bluetooth.profile.asha.central.enabled?=true \
    bluetooth.profile.avrcp.controller.enabled?=true \
    bluetooth.profile.avrcp.target.enabled?=true \
    bluetooth.profile.bas.client.enabled?=true \
    bluetooth.profile.gatt.enabled?=true \
    bluetooth.profile.hfp.ag.enabled?=true \
    bluetooth.profile.hid.device.enabled?=true \
    bluetooth.profile.hid.host.enabled?=true \
    bluetooth.profile.map.server.enabled?=true \
    bluetooth.profile.opp.enabled?=true \
    bluetooth.profile.pan.nap.enabled?=true \
    bluetooth.profile.pan.panu.enabled?=true \
    bluetooth.profile.pbap.server.enabled?=true \
    bluetooth.profile.sap.server.enabled?=true

# Set the Bluetooth Class of Device
# Service Field: 0x5A -> 90
#    Bit 17: Networking
#    Bit 19: Capturing
#    Bit 20: Object Transfer
#    Bit 22: Telephony
# MAJOR_CLASS: 0x02 -> 2 (Phone)
# MINOR_CLASS: 0x0C -> 12 (Smart Phone)
PRODUCT_PRODUCT_PROPERTIES  += \
    bluetooth.device.class_of_device=90,2,12

# Skip boot jars check
SKIP_BOOT_JARS_CHECK := true


# ANT
PRODUCT_PACKAGES += \
    com.dsi.ant@1.0


# Blur on app launch
PRODUCT_SYSTEM_PROPERTIES += ro.launcher.blur.appLaunch=0


# Dex props
PRODUCT_SYSTEM_PROPERTIES += \
    dalvik.vm.restore-dex2oat-threads=2 \
    dalvik.vm.restore-dex2oat-cpu-set=0,1 \
    dalvik.vm.background-dex2oat-threads=2 \
    dalvik.vm.background-dex2oat-cpu-set=0,1 \
    dalvik.vm.dex2oat-threads=2 \
    dalvik.vm.dex2oat-cpu-set=0,1

# Fairphone Charger
PRODUCT_PACKAGES += \
    fairphone_charger_animation


# Chromium
PRODUCT_PACKAGES += \
    libwebviewchromium_loader \
    libwebviewchromium_plat_support


# Credential storage
# b/344511668
PRODUCT_PACKAGES += \
    android.software.credentials.prebuilt.xml


# Curl
PRODUCT_PACKAGES += \
    curl \
    libcurl


# DebugFS
PRODUCT_SET_DEBUGFS_RESTRICTIONS := true


# e2fsck
PRODUCT_PACKAGES += \
    e2fsck


# Enable vndk-sp Libraries
PRODUCT_COMPATIBLE_PROPERTY_OVERRIDE := true


# f2fs utilities
PRODUCT_PACKAGES += \
    check_f2fs \
    f2fs_io \
    sg_write_buffer


# framework detect libs
PRODUCT_PACKAGES += \
    libqti_vndfwk_detect \
    libvndfwk_detect_jni.qti


# fs Config
PRODUCT_PACKAGES += fs_config_files


# HIDL
PRODUCT_PACKAGES += \
    android.hidl.base@1.0 \
    libhidltransport \
    libhwbinder


# IMS
PRODUCT_PACKAGES += \
    ims-ext-common \
    ims_ext_common.xml


# IORAP
PRODUCT_SYSTEM_PROPERTIES += \
    persist.device_config.runtime_native_boot.iorap_perfetto_enable=true


# Iproute
PRODUCT_PACKAGES += \
    libiprouteutil


# IPTables
PRODUCT_PACKAGES += \
    libext \
    iptables


# Libion
PRODUCT_PACKAGES += \
    libion


# Liblz4
PRODUCT_PACKAGES += \
    liblz4


# Libpsi
PRODUCT_PACKAGES += \
    libpsi


# Libxml2
PRODUCT_PACKAGES += \
    libxml2


# Logwrapper
PRODUCT_PACKAGES += \
    liblogwrap


# Media
PRODUCT_PACKAGES += \
    libavservices_minijail


# MKE2FS
TARGET_USES_MKE2FS := true


# Native libraries
# copy system_ext specific whitelisted libraries to system_ext/etc
PRODUCT_PACKAGES += \
    public.libraries-qti.txt


# Set support one-handed mode
PRODUCT_PRODUCT_PROPERTIES += \
    ro.support_one_handed_mode=true


# ST NFC
$(call inherit-product, vendor/st/nfc/st21nfc/NfcDeviceConfig.mk)

# NFC config files
PRODUCT_PACKAGES += \
    libnfc-nci.conf


# Opensource components
PRODUCT_PACKAGES += \
    FAIRPHONE.html.gz \
    FAIRPHONE.png


# AOSP Packages
PRODUCT_PACKAGES += \
    DeskClock \
    Calendar \
    CalendarProvider \
    Camera2 \
    CertInstaller \
    Gallery2 \
    LatinIME \
    Launcher3 \
    LiveWallpapersPicker \
    Music \
    netutils-wrapper-1.0 \
    Provision \
    QuickAccessWallet \
    QuickSearchBox \
    Settings \
    Stk \
    SystemUI


# Perf
PRODUCT_PACKAGES += \
    libtextclassifier


# Preopt SystemUI.
PRODUCT_DEXPREOPT_SPEED_APPS += SystemUI  # For AOSP


# Priv-app permissions
PRODUCT_PACKAGES += \
    privapp-permissions-qti.xml \
    privapp-permissions-qti-system-ext.xml


# Protobuf
PRODUCT_PACKAGES += \
    libprotobuf-cpp-full


# QSSI Whitelist
$(call inherit-product, $(COMMON_PATH)/qssi_allowlist.mk)
PRODUCT_ARTIFACT_PATH_REQUIREMENT_IGNORE_PATHS := /system/system_ext/
PRODUCT_ENFORCE_ARTIFACT_PATH_REQUIREMENTS := true

PRODUCT_PACKAGES += \
    qti_allowlist.xml \
    qti_allowlist_system_ext.xml


# include additional build utilities
-include vendor/qcom/opensource/core-utils/build/utils.mk


# Secure element
PRODUCT_PACKAGES += \
    android.hardware.secure_element@1.2


# Sound Recorder
PRODUCT_PACKAGES += \
    QtiSoundRecorder


# System helper
PRODUCT_PACKAGES += \
    vendor.qti.hardware.systemhelper@1.0


# SDCard
# default is nosdcard, S/W button enabled in resource
PRODUCT_CHARACTERISTICS := nosdcard


# tcmiface for tcm support
PRODUCT_PACKAGES += \
    tcmiface

PRODUCT_BOOT_JARS += \
    tcmiface


# Telephony wrappers
PRODUCT_PACKAGES += \
    extphonelib \
    extphonelib-product \
    extphonelib.xml \
    extphonelib_product.xml \
    qti-telephony-hidl-wrapper \
    qti-telephony-utils \
    qti-telephony-utils-prd \
    qti-telephony-hidl-wrapper-prd \
    qti_telephony_hidl_wrapper.xml \
    qti_telephony_hidl_wrapper_prd.xml \
    qti_telephony_utils.xml \
    qti_telephony_utils_prd.xml \
    telephony-ext

PRODUCT_BOOT_JARS += \
    telephony-ext

# Turn off mobile data roaming by default, unless enabled per network in CarrierConfig
PRODUCT_PRODUCT_PROPERTIES += \
    ro.com.android.dataroaming=false

PRODUCT_SYSTEM_EXT_PROPERTIES += \
    persist.vendor.dpm.feature=11 \
    ro.telephony.sim_slots.count=2


PRODUCT_SYSTEM_EXT_PROPERTIES += \
    telephony.active_modems.max_count=2


# Allow users to retain eSIM profiles after factory reset of user data
PRODUCT_PRODUCT_PROPERTIES += \
    masterclear.allow_retain_esim_profiles_after_fdr=true


# tflite
PRODUCT_PACKAGES += \
    libtflite


# Treble
TARGET_MOUNT_POINTS_SYMLINKS := false


# Updater/OTA engine, client, verifier
PRODUCT_PACKAGES += \
    update_engine \
    update_engine_client \
    update_engine_sideload \
    update_verifier


# WFD
PRODUCT_PACKAGES += \
    libnl \
    android.media.audio.common.types-V1-cpp \
    libqdMetaData.system \
    libgralloc.system.qti \
    vendor.display.config@2.0 \
    libdisplayconfig.system.qti


# AOSP vs QVA
SOONG_CONFIG_NAMESPACES += aosp_vs_qva
SOONG_CONFIG_aosp_vs_qva += aosp_or_qva
ifeq ($(TARGET_FWK_SUPPORTS_FULL_VALUEADDS),true)
SOONG_CONFIG_aosp_vs_qva_aosp_or_qva := qva
else
SOONG_CONFIG_aosp_vs_qva_aosp_or_qva := aosp
endif

#soong namespace for qssi vs vendor differentiation
SOONG_CONFIG_NAMESPACES += qssi_vs_vendor
SOONG_CONFIG_qssi_vs_vendor += qssi_or_vendor
SOONG_CONFIG_qssi_vs_vendor_qssi_or_vendor := qssi

# BT Audio
SOONG_CONFIG_NAMESPACES += bredr_vs_btadva
SOONG_CONFIG_bredr_vs_btadva += bredr_or_btadva
SOONG_CONFIG_bredr_vs_btadva_bredr_or_btadva := bredr

# display
SOONG_CONFIG_NAMESPACES += qtidisplaycommonsys
# Soong Keys
SOONG_CONFIG_qtidisplaycommonsys := displayextension composer3ext
# Soong Values
SOONG_CONFIG_qtidisplaycommonsys_displayextension := true
SOONG_CONFIG_qtidisplaycommonsys_composer3ext := true


# Call the vendor setup
$(call inherit-product, vendor/fairphone/common/device-vendor.mk)


# Inherit the proprietary setup
# Call this in the end so that flags if required can be utilized.
ifeq ($(FPx_PROPRIETARY_PATH),)
FPx_PROPRIETARY_PATH := device/fairphone/fp-proprietary
endif

EXPECTED_BLOBS_VERSION := 15.19.0

GET_BLOBS_CMD = vendor/fairphone/tools/bin/get_blobs.py --device FP --build-id $(EXPECTED_BLOBS_VERSION) --blobs-dir $(FPx_PROPRIETARY_PATH)

# Check the presence of proprietary blobs
ifeq ("$(wildcard $(FPx_PROPRIETARY_PATH)/device-vendor.mk)","")
define BLOBS_INSTRUCTION
Cannot find FP binary blobs.
Please run
  $(GET_BLOBS_CMD)
and accept the terms of agreement.
endef
$(error $(BLOBS_INSTRUCTION))
endif

# Call this in the end so that flags if required can be utilized.
$(call inherit-product, $(FPx_PROPRIETARY_PATH)/device-vendor.mk)


###################################################################################
# Now, Pickup other split product.mk files:
###################################################################################
$(call inherit-product-if-exists, vendor/qcom/defs/product-defs/system/*.mk)
###################################################################################
