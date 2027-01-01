# Vendor boot packaging

Use the ZIP installer to preserve the installed ROM's boot components.
`FOX_INSTALLER_VENDOR_BOOT_RAMDISK_INSTALL=1` is explicitly exported by
`vendorsetup.sh`: the installer replaces only the RECOVERY fragment in the
installed vendor boot image. PLATFORM modules, DTB and vendor command line
come from that installed image.

The standalone `vendor_boot.img` still requires a PLATFORM fragment. Its
modules and metadata remain in `vendor_ramdisk/lib/modules`, with release
`6.6.89-android15-8-g4073b391a7ea-4k`. This full image is intended for
bootstrapping recovery on compatible firmware. Use the ZIP over a matching
stock vendor boot image to retain Android boot compatibility on HyperOS 4.

## Recovery resources

The common first-stage fstab in `vendor_ramdisk/first_stage_ramdisk` is
copied into both build fragments. It omits the optional F2FS mount flags
`atgc,age_extent_cache`, matching the first-stage fstab from the supplied
`OS4.0.8.0.XBNMIXM` image and the RECOVERY payload in the tested ZIP. The
shared recovery fstab omits the same flags. No separate HyperOS 4 PLATFORM
module set is bundled.

KeyMint, Gatekeeper, their supporting libraries, and additional touch,
thermal and flashlight modules remain bundled under `recovery/root` in the
RECOVERY fragment. Their file digests and source notes are recorded in
`../proprietary-files.txt`.
