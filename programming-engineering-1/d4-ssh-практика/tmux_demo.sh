#!/bin/bash
# Кейс 7: Управление сеансами SSH с помощью tmux
pkill -f "long_running" 2>/dev/null
tmux kill-session -t work 2>/dev/null
echo "=== Создание tmux-сеанса 'work' с длительной задачей ==="
tmux new-session -d -s work 'for i in $(seq 1 60); do echo "task step $i $(date)"; sleep 1; done' 2>&1
echo "Создан сеанс work. EXIT=$?"
echo "=== Список сеансов ==="
tmux ls 2>&1
echo "=== Наблюдаем прогресс задачи (вывод окна) ==="
sleep 3
tmux capture-pane -t work -p 2>&1 | tail -n 5
echo "=== Отсоединение (detach) ==="
echo "(сеанс остаётся в фоне после отключения клиента)"
echo "=== Переподключение (attach) ==="
tmux attach -t work 2>&1 | head -n 3 || echo "(attach требует терминал; сеанс работает в фоне)"
echo "=== Итог: сеанс после повторного подключения ==="
tmux ls 2>&1