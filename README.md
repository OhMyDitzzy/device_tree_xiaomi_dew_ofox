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

## Build and installation

The build produces an OrangeFox ZIP installer and a bootstrap
`vendor_boot.img`. Run the GitHub Actions **Build OrangeFox** workflow, or
build locally:

```sh
export FOX_BUILD_DEVICE=dew
source build/envsetup.sh
lunch twrp_dew-eng
mka adbd vendorbootimage
```

Use a clean output directory when updating from the previous firmware-profile
builds so staged vendor ramdisk files are not reused.

Install the OrangeFox ZIP from a working custom recovery. The installer
replaces the RECOVERY fragment while retaining the installed ROM's PLATFORM
fragment, DTB and vendor command line. Android boot and reboot on HyperOS 4
have been confirmed working by the device tester with this installation method.

If a full recovery image has already replaced the ROM's boot components,
restore the stock `vendor_boot` from the exact installed ROM build to the
active slot, then install the OrangeFox ZIP in the same recovery session
before rebooting. The stock OrangeFox installer uses the active slot as its
base and writes the resulting image to both slots; both slots must have
compatible firmware.

The standalone `.img` still contains the original kernel 6.6.89 PLATFORM
modules. It can be used to enter recovery on compatible firmware; flashing
it directly does not preserve HyperOS 4's Android boot components. See
[prebuilt/README.md](prebuilt/README.md) for packaging details.

## Recovery checklist

Check an item only after it has been tested and confirmed working on the device.
The checklist records the existing device tests. HyperOS 4 Android boot and
reboot have also been confirmed with the ZIP installer; other checks should
be verified separately after changing firmware.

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
