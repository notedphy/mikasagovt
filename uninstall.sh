#!/system/bin/sh
# Mikasa Governor Tweak - Uninstallation Script
# Author: anothernop

ui_print "=========================================="
ui_print " Uninstalling Mikasa Governor Tweak"
ui_print "=========================================="

# Remove log file
if [ -f /sdcard/mikasagovt.log ]; then
    ui_print "- Removing log file"
    rm -f /sdcard/mikasagovt.log
fi

ui_print "- Module uninstalled successfully"
ui_print "- Please reboot your device"
ui_print "=========================================="
