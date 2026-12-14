#!/bin/bash
# ДЗ 1. Модули: Работа с архивами, генератор паролей, обработка процессов
echo "=== Работа с архивами ==="
echo "Содержимое файла для архива" > archive_sample.txt
tar -czf sample_archive.tar.gz archive_sample.txt
echo "Создан архив:"; ls -la sample_archive.tar.gz
echo "Содержимое архива:"
tar -tzf sample_archive.tar.gz
# Извлечение
tar -xzf sample_archive.tar.gz -C .
echo "После извлечения: $(cat archive_sample.txt)"

echo ""
echo "=== Генератор паролей ==="
echo "Пароль 1: $(head /dev/urandom | tr -dc 'A-Za-z0-9' | head -c 12)"
echo "Пароль 2: $(cat /dev/urandom | tr -dc 'A-Za-z0-9!@#$%' | head -c 16)"

echo ""
echo "=== Работа с процессами / xargs ==="
echo "Файлы с расширением .txt (вывод через xargs):"
echo "archive_sample.txt" | xargs ls -la

# Очистка
rm -f archive_sample.txt sample_archive.tar.gz