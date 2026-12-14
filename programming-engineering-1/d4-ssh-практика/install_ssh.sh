#!/bin/bash
echo "root" | sudo -S apt-get update -y > /tmp/apt_update.log 2>&1
echo "UPDATE_EXIT=$?"
echo "root" | sudo -S apt-get install -y openssh-server > /tmp/apt_install.log 2>&1
echo "INSTALL_EXIT=$?"
echo "=== tail update ==="
tail -n 3 /tmp/apt_update.log
echo "=== tail install ==="
tail -n 8 /tmp/apt_install.log