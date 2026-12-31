# device.mk — G3559
# 内核为三星原厂 zImage (Linux 3.4.0-2432814, MSM8610)，已验证可完整解压
ifeq ($(TARGET_PREBUILT_KERNEL),)
    TARGET_PREBUILT_KERNEL := $(LOCAL_PATH)/prebuilt/kernel
endif
$(call inherit-product-if-exists, frameworks/base/data/keyboards/keyboards.mk)
