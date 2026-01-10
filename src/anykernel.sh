#!/system/bin/sh
# AnyKernel3 Ramdisk Mod Script
# osm0sis @ xda-developers

## AnyKernel setup
properties() { '
kernel.string=LumiKernel for ${device_name}
do.devicecheck=1
do.modules=0
do.systemless=1
do.cleanup=1
do.cleanuponabort=0
device.name1=${device_name}
device.name2=${codename}
device.name3=
device.name4=
device.name5=
supported.versions=
supported.patchlevels=
'; }

# shell variables
block=/dev/block/bootdevice/by-name/boot;
is_slot_device=0;
ramdisk_compression=auto;
patch_vbmeta_flag=auto;

. tools/ak3-core.sh;

## AnyKernel file attributes
# set permissions/ownership for included ramdisk files
set_perm_recursive 0 0 755 644 $ramdisk/*;
set_perm_recursive 0 0 750 750 $ramdisk/init* $ramdisk/sbin;

dump_boot;

insert_line init.rc "start vendor.lge.hardware.display.tkcore@1.0" after "start surfaceflinger" "	start vendor.lge.hardware.display.tkcore@1.0"
insert_line init.rc "start pplus" after "start surfaceflinger" "	start pplus"

write_boot;