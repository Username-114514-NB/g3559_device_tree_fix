# G3559 (Galaxy Core 2, msm8610) — TWRP 产品定义
# 刻意保持最小：不 inherit bootable/recovery/twrp/*.mk、vendor/twrp/config/common.mk
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)
$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/core_32_bit.mk)

PRODUCT_NAME := twrp_g3559
PRODUCT_DEVICE := g3559
PRODUCT_MANUFACTURER := samsung
PRODUCT_MODEL := Galaxy Core 2
PRODUCT_BRAND := samsung
