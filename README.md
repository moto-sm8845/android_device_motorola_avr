Device tree for the Motorola edge 70 max (avr)

Information about the device, build and install instructions can be found [here](http://wiki.lineageos.org/devices/avr/)

## Provisional values

The following are inherited from the vantage tree and have not been confirmed
against avr hardware or a matching stock package:

- `BOARD_SUPER_PARTITION_SIZE`, `BOARD_MOT_DP_GROUP_SIZE` and the per-image
  reserved sizes - the avr dump carries no super image or GPT to read them from.
- `TARGET_RECOVERY_UI_MARGIN_HEIGHT`.
- `ro.vendor.hw.nfc` - stock keeps it in per-SKU prop files that the dump does
  not ship, so the eSE variant is assumed.
- No `hardware.sku.*.prop` files are installed, because the dump contains none;
  the SKU import in `product.prop` therefore currently resolves to nothing.

Values read out of the stock dump - screen density, physical camera count, the
speaker protection profile, the NXP NFC stack, the AVB rollback index, and the
panel/thermal/sensor blob sets - are not provisional.

## Firmware images

Firmware partition images are not extracted or shipped for avr or vantage.
The bootloader and radio images stay on their own partitions and are not part
of the build. Do not flash images taken from an older stock dump: anti-rollback
protection can reject them and leave the phone unable to boot.
