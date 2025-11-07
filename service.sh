#!/system/bin/sh
# Mikasa Governor Tweak Module
# Author: anothernop
# Version: 1.0

# ============================================
# MODULE INFO
# ============================================
# Module ID: mikasagovt
# Module Name: Mikasa Governor Tweak
# Description: Optimize CPU governor for better performance and battery life
# ============================================

MODDIR=${0%/*}
LOGFILE=/sdcard/mikasagovt.log

log_print() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> $LOGFILE
}

# Fungsi untuk mendapatkan jumlah CPU cores
get_cpu_cores() {
    cat /sys/devices/system/cpu/present | awk -F'-' '{print $2+1}'
}

# Fungsi untuk tweak Interactive Governor
tweak_interactive() {
    local cpu_path=$1
    log_print "Tweaking Interactive governor on $cpu_path"
    
    echo "20000" > $cpu_path/cpufreq/interactive/timer_rate 2>/dev/null
    echo "1" > $cpu_path/cpufreq/interactive/io_is_busy 2>/dev/null
    echo "80000" > $cpu_path/cpufreq/interactive/min_sample_time 2>/dev/null
    echo "50000" > $cpu_path/cpufreq/interactive/sampling_down_factor 2>/dev/null
    echo "90" > $cpu_path/cpufreq/interactive/go_hispeed_load 2>/dev/null
    echo "30000" > $cpu_path/cpufreq/interactive/above_hispeed_delay 2>/dev/null
    echo "99" > $cpu_path/cpufreq/interactive/target_loads 2>/dev/null
}

# Fungsi untuk tweak OnDemand Governor
tweak_ondemand() {
    local cpu_path=$1
    log_print "Tweaking OnDemand governor on $cpu_path"
    
    echo "50000" > $cpu_path/cpufreq/ondemand/sampling_rate 2>/dev/null
    echo "90" > $cpu_path/cpufreq/ondemand/up_threshold 2>/dev/null
    echo "1" > $cpu_path/cpufreq/ondemand/io_is_busy 2>/dev/null
    echo "2" > $cpu_path/cpufreq/ondemand/sampling_down_factor 2>/dev/null
    echo "0" > $cpu_path/cpufreq/ondemand/powersave_bias 2>/dev/null
}

# Fungsi untuk tweak Conservative Governor
tweak_conservative() {
    local cpu_path=$1
    log_print "Tweaking Conservative governor on $cpu_path"
    
    echo "50000" > $cpu_path/cpufreq/conservative/sampling_rate 2>/dev/null
    echo "80" > $cpu_path/cpufreq/conservative/up_threshold 2>/dev/null
    echo "20" > $cpu_path/cpufreq/conservative/down_threshold 2>/dev/null
    echo "5" > $cpu_path/cpufreq/conservative/freq_step 2>/dev/null
}

# Fungsi untuk tweak Schedutil Governor
tweak_schedutil() {
    local cpu_path=$1
    log_print "Tweaking Schedutil governor on $cpu_path"
    
    echo "10000" > $cpu_path/cpufreq/schedutil/rate_limit_us 2>/dev/null
    echo "1" > $cpu_path/cpufreq/schedutil/iowait_boost_enable 2>/dev/null
}

# Fungsi untuk tweak Performance Governor
tweak_performance() {
    local cpu_path=$1
    log_print "Performance governor detected on $cpu_path (no tweaks needed)"
}

# Fungsi untuk tweak Powersave Governor
tweak_powersave() {
    local cpu_path=$1
    log_print "Powersave governor detected on $cpu_path (no tweaks needed)"
}

# Fungsi untuk tweak Userspace Governor
tweak_userspace() {
    local cpu_path=$1
    log_print "Userspace governor detected on $cpu_path (no tweaks needed)"
}

# Main function
main() {
    log_print "=========================================="
    log_print "Mikasa Governor Tweak Started"
    log_print "Author: anothernop"
    log_print "=========================================="
    
    # Wait for system to boot
    sleep 30
    
    # Get number of CPU cores
    NUM_CORES=$(get_cpu_cores)
    log_print "Detected $NUM_CORES CPU cores"
    
    # Loop through all CPU cores
    for i in $(seq 0 $((NUM_CORES-1))); do
        CPU_PATH="/sys/devices/system/cpu/cpu$i"
        
        if [ ! -d "$CPU_PATH" ]; then
            log_print "CPU$i not found, skipping..."
            continue
        fi
        
        # Check if CPU is online
        if [ -f "$CPU_PATH/online" ]; then
            ONLINE=$(cat $CPU_PATH/online)
            if [ "$ONLINE" == "0" ]; then
                log_print "CPU$i is offline, skipping..."
                continue
            fi
        fi
        
        # Get current governor
        if [ -f "$CPU_PATH/cpufreq/scaling_governor" ]; then
            GOVERNOR=$(cat $CPU_PATH/cpufreq/scaling_governor)
            log_print "CPU$i using $GOVERNOR governor"
            
            # Apply tweaks based on governor
            case "$GOVERNOR" in
                interactive)
                    tweak_interactive "$CPU_PATH"
                    ;;
                ondemand)
                    tweak_ondemand "$CPU_PATH"
                    ;;
                conservative)
                    tweak_conservative "$CPU_PATH"
                    ;;
                schedutil)
                    tweak_schedutil "$CPU_PATH"
                    ;;
                performance)
                    tweak_performance "$CPU_PATH"
                    ;;
                powersave)
                    tweak_powersave "$CPU_PATH"
                    ;;
                userspace)
                    tweak_userspace "$CPU_PATH"
                    ;;
                *)
                    log_print "Unknown governor: $GOVERNOR on CPU$i"
                    ;;
            esac
        else
            log_print "CPU$i does not have cpufreq interface"
        fi
    done
    
    log_print "Mikasa Governor Tweak Completed"
    log_print "=========================================="
}

# Execute main function
main &

exit 0
