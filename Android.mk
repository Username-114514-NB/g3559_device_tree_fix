# 兜底：若 bootable/recovery 已定义 recovery 模块，本文件不产生冲突
# （LOCAL_MODULE 重复时以先加载者为准）
LOCAL_PATH := $(call my-dir)
ifneq ($(TWRP_RECOVERY_MODULE_DEFINED),)
include $(CLEAR_VARS)
LOCAL_MODULE := recovery
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_CLASS := ETC
LOCAL_MODULE_PATH := $(TARGET_OUT_ETC)
LOCAL_SRC_FILES := prebuilt/kernel
include $(BUILD_PREBUILT)
endif
