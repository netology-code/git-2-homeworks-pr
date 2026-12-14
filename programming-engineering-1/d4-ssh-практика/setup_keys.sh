#!/bin/bash
mkdir -p ~/.ssh
chmod 700 ~/.ssh
touch ~/.ssh/authorized_keys
chmod 600 ~/.ssh/authorized_keys
if ! grep -q "712@WIN-C4UM3B4G5HP" ~/.ssh/authorized_keys 2>/dev/null; then
  echo "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDh1V/7cuYCtHvyPM0vHxiJAdqXi9qHkMjquQ8fiIRia 712@WIN-C4UM3B4G5HP" >> ~/.ssh/authorized_keys
fi
echo "=== authorized_keys ==="
cat ~/.ssh/authorized_keys
echo "=== права ==="
ls -la ~/.ssh/