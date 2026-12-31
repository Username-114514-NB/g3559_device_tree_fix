# G3559 (Galaxy Core 2, msm8610) — TWRP 产品定义
# 刻意保持最小：不 inherit 任何未实测路径（bootable/recovery/twrp/*.mk、
# vendor/twrp/config/common.mk 在 twrp-5.1/6.0 官方树中均不存在，已验证 404）
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)
$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/core_32_bit.mk)

PRODUCT_NAME := twrp_g3559
PRODUCT_DEVICE := g3559
PRODUCT_MANUFACTURER := samsung
PRODUCT_MODEL := Galaxy Core 2
PRODUCT_BRAND := samsung

# 若 lunch 通过但报 "no targets defined for recovery"，删掉下面这行即可出包
PRODUCT_PACKAGES += recovery
