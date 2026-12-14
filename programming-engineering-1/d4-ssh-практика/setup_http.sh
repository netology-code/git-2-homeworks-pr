#!/bin/bash
# Устанавливаем простой тестовый файл для HTTP и запускаем http.server на порту 80
mkdir -p /home/vboxuser/www
echo "<h1>Port Forwarding OK - this is served from guest</h1>" > /home/vboxuser/www/index.html
pkill -f "http.server 80" 2>/dev/null
sleep 1
echo "root" | sudo -S sh -c 'cd /home/vboxuser/www && nohup /usr/bin/python3 -m http.server 80 > /tmp/http.log 2>&1 &'
sleep 2
echo "=== Проверка что 80 слушает ==="
echo "root" | sudo -S ss -tlnp 2>&1 | grep ":80 " || echo "80 не слушает"
echo "=== тест локально на госте ==="
curl -s http://127.0.0.1/ 2>&1 | head -n 3