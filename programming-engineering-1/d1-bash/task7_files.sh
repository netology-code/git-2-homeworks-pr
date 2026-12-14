#!/bin/bash
# ДЗ 1. Модуль: Просмотр, сортировка, разбивка и поиск файлов
# Файл с числами
printf 'banana\napple\ncherry\nbanana\napple\n' > fruits.txt

echo "=== Просмотр файла (cat) ==="
cat fruits.txt

echo "=== Сортировка (sort) ==="
sort fruits.txt

echo "=== Сортировка с подсчётом уникальных (uniq -c после sort) ==="
sort fruits.txt | uniq -c

echo "=== Разбивка файла (split) ==="
split -l 2 fruits.txt chunk_
ls chunk_*.txt 2>/dev/null || echo "(split создан chunk_ с суффиксами без расширения)"
for c in chunk_*; do [ -e "$c" ] && echo "  содержит: $(tr '\n' ' ' < "$c")"; done

echo "=== Поиск файлов (find) ==="
find . -name "*.sh" -type f

# Очистка временных файлов разбивки
rm -f chunk_*.txt