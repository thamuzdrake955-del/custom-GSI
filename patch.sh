#!/bin/bash
echo "Mulai Patch Hot 30"
mkdir -p system_mount
sudo mount -o loop out/system.img system_mount
echo "ro.product.model=Infinix Hot 30 Custom by Cong" | sudo tee -a system_mount/system/build.prop
echo "ro.vendor.display.default_refresh_rate=90" | sudo tee -a system_mount/system/build.prop
sudo rm -rf system_mount/system/app/PalmStore
sudo rm -rf system_mount/system/app/AhaGames
sudo umount system_mount
echo "Patch Selesai"
