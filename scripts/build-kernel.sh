#!/bin/bash
set -e

echo "Fetching Debian kernel source..."
apt source linux

echo "Applying Arex OS packaging..."
cp -r debian linux-*/debian

cd linux-*/

echo "Building kernel..."
dpkg-buildpackage -us -uc -j$(nproc)

echo "Kernel build complete."
