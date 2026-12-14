#!/bin/bash
# Кейс 8: Безопасность SSH
# 1. Изменяем порт по умолчанию (22 -> 2200)
# 2. Запрет входа по паролю (только ключи)
# 3. Ограничение доступа по IP
echo "=== Бэкап конфига ==="
echo "root" | sudo -S cp /etc/ssh/sshd_config /etc/ssh/sshd_config.bak 2>&1
echo "BACKUP_EXIT=$?"
echo "=== 1. Смена порта на 2200 ==="
echo "root" | sudo -S sed -i 's/^#\?Port .*/Port 2200/' /etc/ssh/sshd_config
grep -E "^Port" /etc/ssh/sshd_config
echo "root" | sudo -S sed -i 's/^#\?PasswordAuthentication .*/PasswordAuthentication no/' /etc/ssh/sshd_config
grep -E "^PasswordAuthentication" /etc/ssh/sshd_config
echo "=== 2. Запрет парольного входа ==="
echo "root" | sudo -S sed -i 's/^#\?PubkeyAuthentication .*/PubkeyAuthentication yes/' /etc/ssh/sshd_config
grep -E "^PubkeyAuthentication" /etc/ssh/sshd_config
echo "=== 3. Ограничение по IP (разрешить только localhost для примера) ==="
echo "root" | sudo -S grep -q "^AllowUsers" /etc/ssh/sshd_config || echo "AllowUsers vboxuser@127.0.0.1" | sudo -S tee -a /etc/ssh/sshd_config > /dev/null
echo "root" | sudo -S tail -n 2 /etc/ssh/sshd_config
echo "=== Проверка синтаксиса ==="
echo "root" | sudo -S sshd -t 2>&1
echo "CONFIG_TEST_EXIT=$?"
echo "=== Перезапуск sshd ==="
echo "root" | sudo -S systemctl restart ssh 2>&1
sleep 2
echo "s" | sudo -S systemctl status ssh --no-pager 2>&1 | head -n 3