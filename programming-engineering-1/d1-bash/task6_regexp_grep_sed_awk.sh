#!/bin/bash
# ДЗ 1. Модуль: Regexp, grep, sed, awk
# Создаём тестовый файл
cat > data.txt <<'EOF'
Ivan Petrov, 2000-01-15, Moscow
Anna Sidorova, 1995-03-22, Saint Petersburg
Petr Ivanov, 1988-07-08, Kazan
Olga Smirnova, 1992-12-01, Novosibirsk
EOF

echo "=== Регулярные выражения (grep) ==="
echo "Строки с годом 2000:"
grep -E "2000" data.txt

echo "Строки, где фамилия начинается с 'P' или имени содержат 'a':"
grep -E "Petr|Anna" data.txt

echo "=== sed: замена ==="
echo "Замена Ivan на Ivanov:"
sed 's/Ivan/Ivanov/g' data.txt

echo "=== awk: печать полей ==="
echo "Только имена и города:"
awk -F', ' '{print $1, "->", $3}' data.txt