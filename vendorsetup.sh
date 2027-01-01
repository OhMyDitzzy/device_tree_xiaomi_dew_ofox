#!/bin/sh
# Copyright (C) 2026 Ditzzy
# SPDX-License-Identifier: Apache-2.0

# Select dew before sourcing envsetup.sh: export FOX_BUILD_DEVICE=dew
if [ "${1:-}" = "dew" ] || [ "${FOX_BUILD_DEVICE:-}" = "dew" ]; then
    export FOX_BUILD_DEVICE="dew"
    export FOX_VIRTUAL_AB_DEVICE="1"
    export FOX_VENDOR_BOOT_RECOVERY="1"
    # Preserve the installed ROM's PLATFORM fragment and vendor boot header.
    export FOX_INSTALLER_VENDOR_BOOT_RAMDISK_INSTALL="1"
fi
