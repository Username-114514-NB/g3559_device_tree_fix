# 本文件由 tools/gen_stock_boot_args.py 自动生成，请勿手改
# 来源: good_recovery.img（手机实机成功包 boot header）

BOARD_KERNEL_BASE            := 0x00000000
BOARD_KERNEL_PAGESIZE        := 2048
BOARD_KERNEL_OFFSET          := 0x00008000
BOARD_RAMDISK_OFFSET         := 0x02000000
BOARD_TAGS_OFFSET            := 0x01e00000
BOARD_KERNEL_TAGS_OFFSET     := 0x01e00000
BOARD_SECOND_OFFSET          := 0x00f00000
BOARD_KERNEL_SECOND_OFFSET   := 0x00f00000
BOARD_KERNEL_CMDLINE         := console=null androidboot.console=null androidboot.hardware=qcom user_debug=31 msm_rtb.filter=0x37

# 只追加，绝不用 := 覆盖，否则 --dt 会丢
BOARD_MKBOOTIMG_ARGS += --base $(BOARD_KERNEL_BASE)
BOARD_MKBOOTIMG_ARGS += --pagesize $(BOARD_KERNEL_PAGESIZE)
BOARD_MKBOOTIMG_ARGS += --kernel_offset $(BOARD_KERNEL_OFFSET)
BOARD_MKBOOTIMG_ARGS += --ramdisk_offset $(BOARD_RAMDISK_OFFSET)
BOARD_MKBOOTIMG_ARGS += --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)
BOARD_MKBOOTIMG_ARGS += --second_offset $(BOARD_KERNEL_SECOND_OFFSET)

