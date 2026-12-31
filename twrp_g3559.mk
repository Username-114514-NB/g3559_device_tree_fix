# twrp_g3559.mk — Samsung Galaxy Core 2 (SM-G3559 / kanas3gctc, MSM8610)
# 注意：inherit 路径必须与你实际 TWRP 源码树核对。
# 常见位置（按优先级）：
#   bootable/recovery/twrp/twrp.mk       TWRP 主定义
#   vendor/twrp/config/common.mk         部分 manifest 的 common
# 若你的树里都没有，请把下面两行改成实际路径，否则编出的不是完整 TWRP。
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product-if-exists, bootable/recovery/twrp/twrp.mk)
$(call inherit-product-if-exists, vendor/twrp/config/common.mk)
$(call inherit-product-if-exists, device/samsung/g3559/device.mk)

PRODUCT_NAME := twrp_g3559
PRODUCT_DEVICE := g3559
PRODUCT_MODEL := SM-G3559
PRODUCT_BRAND := samsung
PRODUCT_MANUFACTURER := samsung

# 关键：没有这行，lunch 能过但根本不会构建 recovery 镜像
PRODUCT_PACKAGES += recovery
