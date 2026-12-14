#!/bin/bash
# Кейс 7: установка и настройка tmux
echo "=== Проверка tmux ==="
which tmux || echo "tmux не установлен"
echo "=== Установка tmux ==="
echo "root" | sudo -S apt-get install -y tmux > /tmp/tmux_install.log 2>&1
echo "EXIT=$?"
tail -n 2 /tmp/tmux_install.log
echo "=== Версия ==="
tmux -V 2>&1