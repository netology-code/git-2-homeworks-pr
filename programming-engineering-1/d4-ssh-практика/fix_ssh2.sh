#!/bin/bash
# Восстановление рабочего входа + корректная смена порта с socket-активацией
echo "=== Отключаем ssh.socket (чтобы sshd слушал сам на 2200) ==="
echo "root" | sudo -S systemctl stop ssh.socket 2>&1
echo "root" | sudo -S systemctl disable ssh.socket 2>&1 | tail -n1
echo "=== Убедимся Port=2200 в конфиге ==="
grep -E "^Port" /etc/ssh/sshd_config
echo "=== Мягкое ограничение: только вход по ключу, без привязки к конкретному IP ==="
echo "root" | sudo -S sed -i '/^AllowUsers/d' /etc/ssh/sshd_config
echo "root" | sudo -S bash -c 'echo "PasswordAuthentication no" >> /etc/ssh/sshd_config'
grep -E "^PasswordAuthentication|^AllowUsers" /etc/ssh/sshd_config
echo "=== Перезапуск ssh ==="
echo "root" | sudo -S systemctl restart ssh 2>&1
sleep 3
echo "=== Проверка портов ==="
echo "root" | sudo -S ss -tlnp 2>&1 | grep -E ":2200|:22 "
echo "=== Статус ==="
echo "root" | sudo -S systemctl status ssh --no-pager 2>&1 | grep -E "Active|Listen"