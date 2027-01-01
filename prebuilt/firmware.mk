# Copyright (C) 2027 Ditzzy
# SPDX-License-Identifier: Apache-2.0

# vendor_boot also supplies Android's first-stage modules and mount table.
# Select these together with the stock kernel's vendor command line.
DEW_FIRMWARE ?= hyperos4

ifeq ($(DEW_FIRMWARE),hyperos4)
DEW_VENDOR_RAMDISK_PATH := $(DEVICE_PATH)/prebuilt/vendor_ramdisk_hyperos4
DEW_VENDOR_CMDLINE := bootopt=64S3,32N2,64N2 erofs.reserved_pages=64 android_arch_task_struct_size=1024
else ifeq ($(DEW_FIRMWARE),legacy)
DEW_VENDOR_RAMDISK_PATH := $(DEVICE_PATH)/prebuilt/vendor_ramdisk
DEW_VENDOR_CMDLINE := bootopt=64S3,32N2,64N2
else
$(error Unsupported DEW_FIRMWARE "$(DEW_FIRMWARE)"; choose hyperos4 or legacy)
endif
