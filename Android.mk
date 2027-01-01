# 仅声明设备树内的文件，避免与 bootable/recovery 的 recovery 模块冲突
LOCAL_PATH := $(call my-dir)
include $(call all-subdir-makefiles)
