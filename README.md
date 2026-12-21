# Android device tree for Xiaomi Mi 9 Lite / Mi CC 9 running mainline kernel

## Boot chain

The stock bootloader (ABL) boots the kernel straight away. The U-Boot
and GRUB steps in `device/xiaomi/mi710-mainline/README.md` do not apply.

ABL needs these from the images:

- `boot.img` and `recovery.img` with boot image header version 2 and
  the kernel DTB. The DTB carries `qcom,msm-id` and `qcom,board-id`,
  and it has a `__symbols__` node.
- `recovery.img` with a recovery DTBO from `dtbo/` and an AVB hash
  footer. Without the footer, ABL boots `boot` instead of recovery.
  Without a DTBO entry that matches the board, or with an overlay that
  has no `__fixups__` node, it stops in fastboot.
- An empty `dtbo` partition. ABL would apply a stock DTBO to the
  mainline DTB, and that fails.

## Flashing

From the bootloader:

```
fastboot erase dtbo
fastboot flash boot boot.img
fastboot flash recovery recovery.img
fastboot flash vbmeta vbmeta.img
```

Flash the other partitions from fastbootd in recovery. `fastboot
flashall` does all of it.

`super` spans `system`, `vendor` and `cust`, as on LineageOS 22.2:
without the ESP, `cust` is free. fastbootd keeps the logical
partitions only while the block devices of `super` stay the same.
Coming from a build or a ROM with another layout, `fastboot flashall`
stops with "wipe needed". Run this from the bootloader first; it keeps
userdata:

```
fastboot wipe-super super_empty.img
```

When the phone is off and USB power turns it on, ABL starts Android in
charger mode, which shows the battery level. Hold the power key for two
seconds to reboot into Android. Without the cable the phone turns off
again after ten seconds. To have USB power boot Android straight away,
run `fastboot oem off-mode-charge 0`.
