#!/bin/sh
# Copyright (C) 2026 Ditzzy
# SPDX-License-Identifier: Apache-2.0

# Select dew before sourcing envsetup.sh: export FOX_BUILD_DEVICE=dew
if [ "${1:-}" = "dew" ] || [ "${FOX_BUILD_DEVICE:-}" = "dew" ]; then
    export FOX_BUILD_DEVICE="dew"
    export OF_MAINTAINER="Ditzzy"

    # 720 x 1600 (20:9), scaled to OrangeFox's 1080-wide canvas.
    export OF_SCREEN_H="2400"
fi
