#!/bin/bash
# Кейс 9: SSH-агент (на гостевой Linux-машине)
echo "=== Запуск ssh-agent как фонового процесса ==="
eval "$(ssh-agent -s)" 2>&1
echo "SSH_AUTH_SOCK=$SSH_AUTH_SOCK"
echo "SSH_AGENT_PID=$SSH_AGENT_PID"
echo "=== Генерация тестового ключа для агента ==="
rm -f ~/.ssh/test_ed25519 ~/.ssh/test_ed25519.pub
ssh-keygen -t ed25519 -f ~/.ssh/test_ed25519 -N "" -q <<< "y"
echo "Ключ создан"
echo "=== Список ключей в агенте ДО ==="
ssh-add -l 2>&1
echo "=== Добавление ключа в агент ==="
ssh-add ~/.ssh/test_ed25519 2>&1
echo "=== Список ключей в агенте ПОСЛЕ ==="
ssh-add -l 2>&1
echo "=== Проверка: подключение к localhost с использованием ключа из агента ==="
# добавляем тестовый ключ в authorized_keys локально
cat ~/.ssh/test_ed25519.pub >> ~/.ssh/authorized_keys
ssh -o StrictHostKeyChecking=no -o BatchMode=yes -p 2200 -o IdentitiesOnly=no vboxuser@127.0.0.1 "echo SSH_AGENT_PICKED_UP_KEY; whoami" 2>&1 | tail -n 2
echo "=== Удаляем тестовый ключ из authorized_keys ==="
sed -i '/test_ed25519/d' ~/.ssh/authorized_keys
echo "готово"