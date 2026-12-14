#!/bin/bash
# ДЗ 1. Модуль: Коды возврата, условный оператор if
SUCCESS=0
file="task1_create_run.sh"

if [ -f "$file" ]; then
    echo "Файл $file существует."
else
    echo "Файл $file не найден."
    exit 1
fi

# Проверяем коды возврата
ls -la > /dev/null 2>&1
echo "ls -la вернул код: $?"

# if / elif / else
score=75
if [ "$score" -ge 90 ]; then
    echo "Оценка: отлично"
elif [ "$score" -ge 70 ]; then
    echo "Оценка: хорошо"
else
    echo "Оценка: удовлетворительно"
fi

exit $SUCCESS