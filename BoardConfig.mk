# G3559 (SM-G3559 / kanas3gctc, msm8610) — TWRP 5.1 BoardConfig
TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv7-a-neon
TARGET_CPU_VARIANT := cortex-a7
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_SMP := true
ARCH_ARM_HAVE_TLS_REGISTER := true

TARGET_NO_BOOTLOADER := true
TARGET_NO_RADIOIMAGE := true
TARGET_BOARD_PLATFORM := msm8610
TARGET_BOOTLOADER_BOARD_NAME := kanas3gctc

# 内核（prebuilt Linux 3.4.0）
DEVICE_PATH := device/samsung/g3559
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/kernel
BOARD_KERNEL_IMAGE_NAME := zImage
BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_PAGESIZE := 2048
BOARD_KERNEL_OFFSET := 0x00008000
BOARD_RAMDISK_OFFSET := 0x02000000
BOARD_TAGS_OFFSET := 0x01e00000
BOARD_SECOND_OFFSET := 0x00f00000
BOARD_KERNEL_CMDLINE := console=null androidboot.console=null androidboot.hardware=qcom user_debug=31 msm_rtb.filter=0x37
BOARD_FLASH_BLOCK_SIZE := 131072

# 原厂 boot 带 486K dt.img，recovery 必须同样带 DTB 才能起
ifneq ($(wildcard $(DEVICE_PATH)/prebuilt/dt.img),)
BOARD_MKBOOTIMG_ARGS += --dt $(DEVICE_PATH)/prebuilt/dt.img
endif

# 原厂头参数自动覆盖（只追加 offset，不碰 --dt），必须放最后
-include $(DEVICE_PATH)/prebuilt/stock_boot_args.mk

# Recovery（12MB 分区上限，裁剪以控体积）
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 12582912
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab
TARGET_RECOVERY_PIXEL_FORMAT := "BGRA_8888"
BOARD_HAS_NO_SELECT_BUTTON := true
BOARD_USES_MMCUTILS := true
BOARD_SUPPRESS_SECURE_ERASE := true
TW_NO_EXFAT := true
TW_NO_EXFAT_FUSE := true
TW_EXCLUDE_MTP := true
TW_EXCLUDE_NTFS := true
TW_EXCLUDE_ENCRYPTED_BACKUPS := true
TW_INCLUDE_CRYPTO := false

# 屏幕 480x800
TARGET_SCREEN_WIDTH := 480
TARGET_SCREEN_HEIGHT := 800
TARGET_SCREEN_DENSITY := 207

# 外置卡
RECOVERY_SDCARD_ON_DATA := true

# 中文单独放 recovery/root/twres/languages/zh_CN.xml，自动进 ramdisk
# 不开 TW_EXTRA_LANGUAGES，避免整套亚洲语言撑爆 12MB recovery 分区
TW_EXTRA_LANGUAGES := false
TW_DEFAULT_LANGUAGE := en
