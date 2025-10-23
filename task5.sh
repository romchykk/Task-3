#!/bin/bash

N=${1:-5}
FILENAME="top_output.txt"

echo "Виконую 'top' і зберігаю результат у файл '$FILENAME'..."
top -b -n 1 > "$FILENAME"

echo "Обрізаю файл, залишаючи перші $N рядків..."
head -n "$N" "$FILENAME" > "${FILENAME}.tmp"
mv "${FILENAME}.tmp" "$FILENAME"

echo "Готово. Вміст файлу '$FILENAME' (перші $N рядків):"
cat "$FILENAME"