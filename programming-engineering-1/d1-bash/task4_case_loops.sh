#!/bin/bash
# ДЗ 1. Модуль: Условный оператор case, циклы while и for
fruit=apple
case "$fruit" in
    apple)  echo "Это яблоко" ;;
    banana) echo "Это банан" ;;
    *)      echo "Неизвестный фрукт" ;;
esac

# Цикл while
echo "=== Цикл while ==="
i=1
while [ "$i" -le 5 ]; do
    echo "Итерация $i"
    i=$((i + 1))
done

# Цикл for
echo "=== Цикл for ==="
for f in file1 file2 file3; do
    echo "Файл: $f"
done