LOCAL_PATH := $(call my-dir)
ifeq ($(TARGET_DEVICE),g3559)
  include $(call all-makefiles-under,$(LOCAL_PATH))
endif
