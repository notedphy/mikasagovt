# Mikasa Governor Tweak

![Version](https://img.shields.io/badge/version-1.0-blue.svg)
![Magisk](https://img.shields.io/badge/Magisk-20.4%2B-00B39B.svg)

## 📖 Description

**Mikasa Governor Tweak** is a Magisk module that optimizes all CPU governors on Android for better performance and battery efficiency. This module automatically detects the governors in use and applies appropriate tweaks.

## ✨ Features

- ✅ Auto-detect all CPU cores
- ✅ Support multiple governors:
  - Interactive
  - OnDemand
  - Conservative
  - Schedutil
  - Performance
  - Powersave
  - Userspace
- ✅ Automatic optimization per governor
- ✅ Comprehensive logging for debugging
- ✅ No manual configuration required

## 🎯 Governor Tweaks

### Interactive Governor
- Timer rate: 20ms
- IO is busy: Enabled
- Min sample time: 80ms
- Go hispeed load: 90%
- Target loads: 99%

### OnDemand Governor
- Sampling rate: 50ms
- Up threshold: 90%
- IO is busy: Enabled
- Sampling down factor: 2

### Conservative Governor
- Sampling rate: 50ms
- Up threshold: 80%
- Down threshold: 20%
- Freq step: 5%

### Schedutil Governor
- Rate limit: 10ms
- IOWait boost: Enabled

## 📋 Requirements

- Rooted device with Magisk 20.4+
- Android 8.0+
- Kernel with cpufreq support

## 📦 Installation

1. Download **mikasagovt.zip** file
2. Open Magisk Manager / KernelSU / APatch
3. Select **Modules** → **Install from storage**
4. Select **mikasagovt.zip** file
5. Reboot device

## 📁 Module Structure

```
mikasagovt.zip
├── module.prop
├── customize.sh         (main installer - recommended)
├── service.sh           (boot script)
├── post-fs-data.sh      (early boot script)
└── README.md
```

**Note:** The module is compatible with:
- ✅ Magisk 20.4+
- ✅ KernelSU
- ✅ APatch

## 📊 Logging

The module will create a log file at:
```
/sdcard/mikasagovt.log
```

Log contains information about:
- Detected CPU cores
- Governor used by each core
- Applied tweaks
- Errors (if any)

## 🗑️ Uninstall

1. Open Magisk Manager
2. Select **Modules**
3. Remove **Mikasa Governor Tweak** module
4. Reboot device

## 🔧 Troubleshooting

**Module not working:**
- Make sure device is rooted
- Check log file at `/sdcard/mikasagovt.log`
- Ensure kernel supports cpufreq governor

**Governor not changing:**
- Some kernels lock the governor
- Check if there are other conflicting modules
- Try disabling other CPU tweak modules

## ⚠️ Disclaimer

- Use this module at your own risk
- Backup important data before installation
- Author is not responsible for any device damage

## 👤 Author

**anothernop**

## 📄 License

MIT License - Free to use and modify

## 🙏 Credits

- Topjohnwu for Magisk
- Android Developer Community
- Kernel developers

## 📝 Changelog

### Version 1.0 (2025-11-07)
- Initial release
- Support 7 different governors
- Auto CPU core detection
- Comprehensive logging

---

**Made with ❤️ by anothernop**
