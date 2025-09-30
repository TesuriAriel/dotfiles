#!/bin/bash
# Script para mostrar Cava en Waybar como barritas ▂▄▆█

# Asegurar que el FIFO exista
[ -p /tmp/cava.fifo ] || mkfifo /tmp/cava.fifo

# Lanzar cava en segundo plano si no está corriendo
pgrep -x cava >/dev/null || cava -p ~/.config/cava/config &

# Leer los datos y convertirlos a barritas
cat /tmp/cava.fifo | while read -r line; do
    bars=$(echo "$line" | sed 's/[0-9]\+/▂/g')
    echo "$bars"
done
