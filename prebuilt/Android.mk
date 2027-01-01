# Copyright (C) 2026 Ditzzy
# SPDX-License-Identifier: Apache-2.0

LOCAL_PATH := $(call my-dir)

# The PLATFORM fragment is loaded for both normal and recovery boots. Keep
# stock modules here once to leave room for init_boot before the DTB address.
define dew-stock-ramdisk-file
include $$(CLEAR_VARS)
LOCAL_MODULE := dew_vendor_ramdisk_$(notdir $(1))
LOCAL_MODULE_CLASS := ETC
LOCAL_MULTILIB := first
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_STEM := $(notdir $(1))
LOCAL_SRC_FILES := vendor_ramdisk/lib/modules/$(notdir $(1))
LOCAL_MODULE_PATH := $$(TARGET_VENDOR_RAMDISK_OUT)/lib/modules
include $$(BUILD_PREBUILT)
endef

dew_stock_module_files := $(sort $(wildcard $(LOCAL_PATH)/vendor_ramdisk/lib/modules/*))

$(foreach file,$(dew_stock_module_files), \
    $(eval $(call dew-stock-ramdisk-file,$(file))))

include $(CLEAR_VARS)
LOCAL_MODULE := dew_stock_vendor_ramdisk_modules
LOCAL_REQUIRED_MODULES := $(addprefix dew_vendor_ramdisk_,$(notdir $(dew_stock_module_files)))
include $(BUILD_PHONY_PACKAGE)
