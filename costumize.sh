#!/system/bin/sh
# Mikasa Governor Tweak - Customize Script
# Author: anothernop
# This script provides better compatibility across Magisk/KernelSU/APatch

# Detect platform
if [ -n "$KSU" ]; then
    PLATFORM="KernelSU"
    ui_print "- Platform: KernelSU detected"
elif [ -n "$APATCH" ]; then
    PLATFORM="APatch"
    ui_print "- Platform: APatch detected"
else
    PLATFORM="Magisk"
    ui_print "- Platform: Magisk detected"
fi

ui_print "=========================================="
ui_print " Mikasa Governor Tweak v1.0"
ui_print " Author: anothernop"
ui_print "=========================================="

# Extract files
ui_print "- Extracting module files..."
unzip -o "$ZIPFILE" -d $MODPATH >&2

# Remove unnecessary files
rm -rf $MODPATH/META-INF
rm -f $MODPATH/customize.sh
rm -f $MODPATH/install.sh 2>/dev/null

# Set permissions
ui_print "- Setting permissions..."

set_perm() {
  chown $1:$2 $4
  chmod $3 $4
  if [ -n "$5" ]; then
    chcon $5 $4 2>/dev/null
  fi
}

set_perm_recursive() {
  find $4 -type d 2>/dev/null | while read dir; do
    set_perm $1 $2 $3 $dir
  done
  find $4 -type f 2>/dev/null | while read file; do
    set_perm $1 $2 $6 $file
  done
}

# Set proper permissions
set_perm_recursive 0 0 0755 0644 $MODPATH
set_perm 0 0 0755 $MODPATH/service.sh u:object_r:system_file:s0
set_perm 0 0 0755 $MODPATH/post-fs-data.sh u:object_r:system_file:s0 2>/dev/null

# Create log directory
ui_print "- Creating log directory..."
mkdir -p /sdcard/mikasagovt 2>/dev/null
chmod 0777 /sdcard/mikasagovt 2>/dev/null

ui_print ""
ui_print "=========================================="
ui_print " Installation completed!"
ui_print " Module will start on next boot"
ui_print " Log: /sdcard/mikasagovt.log"
ui_print "=========================================="
ui_print ""
