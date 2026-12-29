# Copyright (C) 2026 Ditzzy
# SPDX-License-Identifier: Apache-2.0

LOCAL_PATH := $(call my-dir)

# ETC prebuilts copy the stock kernel modules and metadata without stripping
# or regenerating them. Keep the same files in both vendor_boot fragments.
define dew-stock-ramdisk-file
include $$(CLEAR_VARS)
LOCAL_MODULE := dew_$(1)_$(notdir $(2))
LOCAL_MODULE_CLASS := ETC
LOCAL_MULTILIB := first
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_STEM := $(notdir $(2))
LOCAL_SRC_FILES := vendor_ramdisk/lib/modules/$(notdir $(2))
LOCAL_MODULE_PATH := $(3)/lib/modules
include $$(BUILD_PREBUILT)
endef

dew_stock_module_files := $(sort $(wildcard $(LOCAL_PATH)/vendor_ramdisk/lib/modules/*))

$(foreach file,$(dew_stock_module_files), \
    $(eval $(call dew-stock-ramdisk-file,vendor_ramdisk,$(file),$(TARGET_VENDOR_RAMDISK_OUT))) \
    $(eval $(call dew-stock-ramdisk-file,recovery,$(file),$(TARGET_RECOVERY_ROOT_OUT))))

include $(CLEAR_VARS)
LOCAL_MODULE := dew_stock_vendor_ramdisk_modules
LOCAL_REQUIRED_MODULES := $(addprefix dew_vendor_ramdisk_,$(notdir $(dew_stock_module_files)))
include $(BUILD_PHONY_PACKAGE)

include $(CLEAR_VARS)
LOCAL_MODULE := dew_stock_recovery_modules
LOCAL_REQUIRED_MODULES := $(addprefix dew_recovery_,$(notdir $(dew_stock_module_files)))
include $(BUILD_PHONY_PACKAGE)
