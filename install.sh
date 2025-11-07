#!/system/bin/sh
# Mikasa Governor Tweak - Installation Script
# Author: anothernop

SKIPUNZIP=1

ui_print "=========================================="
ui_print " Mikasa Governor Tweak"
ui_print " Author: anothernop"
ui_print " Version: 1.0"
ui_print "=========================================="

# Extract module files
ui_print "- Extracting module files"
unzip -o "$ZIPFILE" 'system/*' -d $MODPATH >&2
unzip -o "$ZIPFILE" 'service.sh' -d $MODPATH >&2

# Set permissions
ui_print "- Setting permissions"
set_perm_recursive $MODPATH 0 0 0755 0644
set_perm $MODPATH/service.sh 0 0 0755 0755

# Create log directory
ui_print "- Creating log directory"
mkdir -p /sdcard/mikasagovt 2>/dev/null

ui_print "=========================================="
ui_print " Installation completed!"
ui_print " Module will start on next boot"
ui_print " Check /sdcard/mikasagovt.log for details"
ui_print "=========================================="
