#!/usr/bin/env python3
# 从原厂 boot.img 读取真实头参数，生成 prebuilt/stock_boot_args.mk
# 用法: python3 tools/gen_stock_boot_args.py prebuilt/Boot.img.bin prebuilt/stock_boot_args.mk
import struct, sys

src = sys.argv[1] if len(sys.argv) > 1 else 'prebuilt/Boot.img.bin'
out = sys.argv[2] if len(sys.argv) > 2 else 'prebuilt/stock_boot_args.mk'

with open(src, 'rb') as f:
    d = f.read()

if len(d) < 4096:
    sys.exit('文件太小(%d)，不是完整 boot 镜像' % len(d))
if d[:8] != b'ANDROID!':
    sys.exit('magic 不对: %r，文件损坏或不是 boot.img' % d[:8])

ks, kaddr, rs, raddr, ss, saddr, tags, page = struct.unpack('<8I', d[8:40])
cmd = d[64:576].split(b'\0')[0].decode('utf-8', 'replace')
esc = cmd.replace('$', '$$').replace('#', r'\#')

lines = [
    '# 本文件由 tools/gen_stock_boot_args.py 自动生成，请勿手改',
    '# 来源: %s' % src.split('/')[-1],
    '',
    'BOARD_KERNEL_BASE            := 0x00000000',
    'BOARD_KERNEL_PAGESIZE        := %d' % page,
    'BOARD_KERNEL_OFFSET          := 0x%08x' % kaddr,
    'BOARD_RAMDISK_OFFSET         := 0x%08x' % raddr,
    'BOARD_TAGS_OFFSET            := 0x%08x' % tags,
    'BOARD_KERNEL_TAGS_OFFSET     := 0x%08x' % tags,
    'BOARD_SECOND_OFFSET          := 0x%08x' % saddr,
    'BOARD_KERNEL_SECOND_OFFSET   := 0x%08x' % saddr,
    'BOARD_KERNEL_CMDLINE         := %s' % esc,
    '',
    '# 只追加，绝不用 := 覆盖，否则 --dt 会丢',
    'BOARD_MKBOOTIMG_ARGS += --base $(BOARD_KERNEL_BASE)',
    'BOARD_MKBOOTIMG_ARGS += --pagesize $(BOARD_KERNEL_PAGESIZE)',
    'BOARD_MKBOOTIMG_ARGS += --kernel_offset $(BOARD_KERNEL_OFFSET)',
    'BOARD_MKBOOTIMG_ARGS += --ramdisk_offset $(BOARD_RAMDISK_OFFSET)',
    'BOARD_MKBOOTIMG_ARGS += --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)',
    'BOARD_MKBOOTIMG_ARGS += --second_offset $(BOARD_KERNEL_SECOND_OFFSET)',
    '',
    '# 若原厂带 486K dt.img，只加这一次，避免重复 --dt',
    'ifneq ($(wildcard $(DEVICE_PATH)/prebuilt/dt.img),)',
    'BOARD_MKBOOTIMG_ARGS += --dt $(DEVICE_PATH)/prebuilt/dt.img',
    'endif',
]

with open(out, 'w', encoding='utf-8') as f:
    f.write('\n'.join(lines) + '\n')

print('=== 原厂 boot header 实测值 ===')
print('page_size    =', page)
print('kernel_addr  = 0x%08x' % kaddr)
print('ramdisk_addr = 0x%08x' % raddr)
print('second_addr  = 0x%08x' % saddr)
print('tags_addr    = 0x%08x' % tags)
print('kernel_size  =', ks, ' ramdisk_size =', rs, ' second_size =', ss)
print('cmdline      =', cmd)
print('已写入:', out)
