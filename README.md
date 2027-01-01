# OrangeFox Recovery for Redmi 15C 4G / POCO C85 4G

Device tree for Redmi 15C 4G / POCO C85 4G (`dew`).

## Device specifications

| Component | Specification |
| --- | --- |
| SoC | MediaTek Helio G81-Ultra |
| CPU | Octa-core Cortex-A75 + Cortex-A55, up to 2.0 GHz |
| GPU | Mali-G52 MC2 |
| RAM | LPDDR4X; Redmi 15C: 4 / 6 / 8 GB; POCO C85: 6 / 8 GB |
| Storage | 128 / 256 GB, eMMC 5.1 |
| Expansion | microSD, up to 1 TB |
| Display | 6.9-inch, 1600 × 720, up to 120 Hz |
| Rear camera | 50 MP (f/1.8) + auxiliary lens |
| Front camera | 8 MP (f/2.0) |
| Battery | 6000 mAh (typical) |
| Charging | 33 W, USB Type-C |
| Connectivity | Dual SIM, 4G LTE, Wi-Fi 2.4 / 5 GHz, Bluetooth 5.4 |
| Shipped OS | Xiaomi HyperOS 2 |

RAM and storage configurations vary by region.

Sources: [Redmi 15C](https://www.mi.com/global/product/redmi-15c/specs/) · [POCO C85](https://www.po.co/global/product/poco-c85/specs/).

## Firmware profiles

The default build targets HyperOS 4. Select the installed firmware in the
GitHub Actions **Build OrangeFox** workflow, or export the profile before
sourcing the build environment:

```sh
export FOX_BUILD_DEVICE=dew
export DEW_FIRMWARE=hyperos4  # HyperOS 4; use legacy for HyperOS 2–3
export OUT_DIR=out-$DEW_FIRMWARE
source build/envsetup.sh
lunch twrp_dew-eng
mka adbd vendorbootimage
```

Use a separate, clean output directory for each profile. Reusing staged
vendor ramdisk files can mix modules from different firmware versions.
These images use the installed boot kernel, so choose the matching profile;
one image does not automatically adapt to both kernel module sets.

HyperOS 4 uses the first-stage modules, load lists, fstab and vendor command
line from the supplied stock `OS4.0.8.0.XBNMIXM` image. The previous tree
always bundled the older PLATFORM ramdisk, which Android also loads during
normal boot. See [prebuilt/README.md](prebuilt/README.md) for provenance and
validation limits.

## Recovery checklist

Check an item only after it has been tested and confirmed working on the device.
The existing checks describe the legacy firmware. HyperOS 4 boot and reboot
behavior still needs device testing with the new profile.

- [x] Recovery boots
- [x] Display and touchscreen
- [x] Brightness control
- [x] ADB connection and sideload
- [x] MTP file transfer
- [x] Internal storage access
- [x] `/data` decryption
- [x] Wipe and format data
- [x] Backup and restore
- [x] ZIP installation
- [x] Image flashing
- [x] microSD card access
- [x] USB OTG storage
- [x] Battery status and charging
- [x] Screenshot
- [x] Flashlight
- [x] Reboot to system, recovery, and bootloader
