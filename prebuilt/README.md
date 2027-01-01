# Stock vendor ramdisk profiles

The PLATFORM fragment is loaded for both Android and recovery. Its modules,
dependency metadata and first-stage fstab must match the installed firmware.
The build selects the entire set through `DEW_FIRMWARE` in `firmware.mk`;
the RECOVERY fragment continues to contain the recovery resources.

| Profile | Source directory | Kernel module release |
| --- | --- | --- |
| `hyperos4` (default) | `vendor_ramdisk_hyperos4` | `6.6.118-android15-8-ge7d1ac56a679-4k` |
| `legacy` (HyperOS 2–3) | `vendor_ramdisk` | `6.6.89-android15-8-g4073b391a7ea-4k` |

## HyperOS 4 provenance

Extracted without modifying file contents from the user-supplied
`vendor_boot_os4.img`, identified by its recovery properties as
`Redmi/vnd_dew/dew:15/AP3A.240905.015.A2/OS4.0.8.0.XBNMIXM:user/release-keys`.
This identifies the supplied image; no other HyperOS 4 build has been tested.

SHA-256 digests:

- Input image: `de90956342aca4d00d194d8aa756a87210a22feaa595fdf679679b99700274b4`
- Compressed PLATFORM fragment: `b69514503c37d71897ec6724a2cdb7db2b46c4d52227f2c5062603489441a704`
- DTB: `be0f049a55a52689feac66cc84f3904fc66526a6dc067975a129c1a6eddbf4f2`

The source is a v4 vendor boot image with 4096-byte pages, an unnamed
PLATFORM fragment and a RECOVERY fragment named `recovery`. Unpack it with
AOSP `unpack_bootimg.py`, decompress `vendor_ramdisk00` with LZ4 and extract
its CPIO archive. The resulting 178 regular files (including 172 kernel
modules) are stored in `vendor_ramdisk_hyperos4`. Per-file SHA-1 digests are
recorded in `../proprietary-files.txt`.

The DTB is byte-identical to the existing `dtb.img`. The HyperOS 4 profile
preserves the complete stock vendor command line:

```text
bootopt=64S3,32N2,64N2 erofs.reserved_pages=64 android_arch_task_struct_size=1024
```

The latter parameter reserves vendor task data in the GKI kernel. The stock
modules also contain changed private symbol CRCs, so changing only the
kernel release string or only the command line is insufficient to reproduce
the stock boot environment.

The HyperOS 4 first-stage fstab omits `atgc,age_extent_cache` from `/data`.
The shared recovery fstab omits those optional F2FS aging features as well;
the legacy first-stage fstab is retained unchanged.

## Validation limits

The stock HyperOS 4 recovery fragment contains no kernel modules, so it
cannot supply replacements for the additional touch, thermal and flashlight
modules in `recovery/root`. Their available imported symbol CRCs match the
new PLATFORM modules, but this does not establish complete compatibility.
Boot, decryption, touchscreen and reboot must still be checked on a device.
Always use a separate clean build output directory when switching profiles.
