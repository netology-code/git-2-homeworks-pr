#!/bin/bash
echo "=== Запуск sshd ==="
echo "root" | sudo -S systemctl enable ssh 2>&1 | tail -n 2
echo "root" | sudo -S systemctl start ssh 2>&1 | tail -n 2
echo "root" | sudo -S systemctl start ssh.socket 2>&1 | tail -n 2
sleep 2
echo "=== Статус ssh.service ==="
echo "root" | sudo -S systemctl status ssh --no-pager 2>&1 | head -n 6
echo "=== Статус ssh.socket ==="
echo "root" | sudo -S systemctl status ssh.socket --no-pager 2>&1 | head -n 8
echo "=== Слушает ли sshd порт 22 ==="
echo "root" | sudo -S ss -tlnp 2>&1 | grep -E ":22|sshd" || echo "нет на 22"
echo "=== pgrep sshd ==="
pgrep -a sshd || echo "нет sshd процесса"