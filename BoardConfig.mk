# BoardConfig.mk — Samsung Galaxy Core 2 (SM-G3559 / kanas3gctc)
# 平台：Qualcomm MSM8610 (Snapdragon 200)  —— 已由真机 by-name(msm_sdcc.1) + AIDA64 双重确认
# 本版：清理去重 + fstab 路径修正 + offset 补齐 + cmdline 留空 + 三星保命标志
# 注意：prebuilt/kernel 若为从 recovery.img 剥出的裸 zImage，必须换成原厂 boot.img 的内核！

# ===== 架构 =====
TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv7-a-neon
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_VARIANT := cortex-a7
TARGET_BOARD_PLATFORM := msm8610
BOARD_SOCNAME := msm8610
TARGET_BOOTLOADER_BOARD_NAME := MSM8610

# ===== 内核 / 启动参数（核心，勿随意改）=====
BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_OFFSET := 0x00008000
BOARD_KERNEL_TAGS_OFFSET := 0x00000100
BOARD_RAMDISK_OFFSET := 0x01000000
BOARD_KERNEL_PAGESIZE := 2048
BOARD_FLASH_BLOCK_SIZE := 131072
# cmdline 留空：交给 bootloader 传原厂值（原抄来的通用高通 cmdline 与本机分区表不符，会导致找不到 root）
BOARD_KERNEL_CMDLINE :=

# ===== 分区 =====
# fstab：指向仓库根目录的 recovery.fstab（原来误指向不存在的 device/samsung/g3559/）
TARGET_RECOVERY_FSTAB := recovery.fstab
# recovery 分区 = mmcblk0p15；12MB 为推算值，务必用 cat /proc/partitions 里 p15 块数×1024 核实
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 12582912
BOARD_CACHEIMAGE_PARTITION_SIZE := 293601280
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 1073741824

# ===== 显示 =====
TARGET_USERIMAGES_USE_EXT4 := true
# BOARD_EGL_CFG 已删除：仓库无此文件，TWRP 用软件渲染不需要
TARGET_RECOVERY_PIXEL_FORMAT := BGRA_8888
RECOVERY_GRAPHICS_USE_LINELENGTH := true
TARGET_SCREEN_WIDTH := 480
TARGET_SCREEN_HEIGHT := 800

# ===== TWRP 功能 =====
TW_THEME := portrait_hdpi
RECOVERY_SDCARD_ON_DATA := true
TW_USE_TOOLBOX := true
TW_EXCLUDE_SUPERSU := true
TW_INCLUDE_CRYPTO := false
TW_EXTRA_LANGUAGES := false
TW_DEFAULT_LANGUAGE := en

# ===== 三星老机保命标志 =====
BOARD_SUPPRESS_SECURE_ERASE := true
TW_FORCE_CPUINFO_FOR_DEVICE_ID := true
TW_NO_SCREEN_TIMEOUT := true
TW_NO_REBOOT_BOOTLOADER := false
TW_OEM_BUILD := true

# ===== 其它 =====
BOARD_HAS_NO_SELECT_BUTTON := true
TW_BRIGHTNESS_PATH := /sys/class/leds/lcd-backlight/brightness
TW_SECONDARY_BRIGHTNESS_PATH := /sys/class/leds/lcd-backlight/brightness
TW_BRIGHTNESS_PATH_SECONDARY := /sys/class/backlight/lcd-brightness/brightness
