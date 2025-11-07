#!/system/bin/sh
# Mikasa Governor Tweak - Installation Script
# Author: anothernop

# Detect platform (Magisk, KernelSU, or APatch)
if [ -n "$KSU" ]; then
    PLATFORM="KernelSU"
elif [ -n "$APATCH" ]; then
    PLATFORM="APatch"
else
    PLATFORM="Magisk"
fi

SKIPUNZIP=1

ui_print "=========================================="
ui_print " Mikasa Governor Tweak"
ui_print " Author: anothernop"
ui_print " Version: 1.0"
ui_print " Platform: $PLATFORM"
ui_print "=========================================="

# Extract module files
ui_print "- Extracting module files"
unzip -o "$ZIPFILE" 'service.sh' -d $MODPATH >&2

# Set permissions for service.sh
ui_print "- Setting permissions"
chmod 0755 $MODPATH/service.sh
chown 0:0 $MODPATH/service.sh 2>/dev/null

# Set SELinux context if available
if [ -f /system/bin/chcon ]; then
    chcon u:object_r:system_file:s0 $MODPATH/service.sh 2>/dev/null
fi

# Create log directory
ui_print "- Creating log directory"
mkdir -p /sdcard/mikasagovt 2>/dev/null
chmod 0777 /sdcard/mikasagovt 2>/dev/null

ui_print "=========================================="
ui_print " Installation completed!"
ui_print " Module will start on next boot"
ui_print " Check /sdcard/mikasagovt.log for details"
ui_print "=========================================="
