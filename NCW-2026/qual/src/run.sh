#!/bin/sh

set -e

cd /app

# python3 pow.py ask 0
python3 pow.py ask 31337
if [ $? -ne 0 ]; then
  exit 1
fi

qemu-system-x86_64 \
	-m 128M \
	-cpu qemu64,+smep,+smap,+rdtscp \
	-kernel ./bzImage \
	-drive file=./rootfs.ext4,format=raw,if=none,id=rootdisk \
	-append "console=ttyS0 root=/dev/vda rw init=/init quiet pti=on kaslr oops=panic panic=-1" \
	-device virtio-blk-pci,drive=rootdisk \
	-netdev user,id=net0 \
	-device virtio-net-pci,netdev=net0 \
	-snapshot \
	-nographic \
	-no-reboot \
	-monitor none
