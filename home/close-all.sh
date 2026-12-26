#!/bin/sh
# Закрыть все окна niri. Программы с несохранёнными данными спросят «Сохранить?»
niri msg windows | awk '/^Window ID/ {print $3}' | tr -d : | while read -r id; do
  niri msg action focus-window --id "$id"
  niri msg action close-window
done
