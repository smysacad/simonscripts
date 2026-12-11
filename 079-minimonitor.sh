#!/bin/bash

# Toma 3 muestras de carga cada 5 segundos con uptime y las guarda en monitor.log
log="monitor.log"
> "$log"

for i in {1..3}; do
    hora=$(date "+%Y-%m-%d %H:%M:%S")
    carga=$(uptime)
    echo "[$hora] $carga" >> "$log"

    if [ "$i" -lt 3 ]; then
        sleep 5
    fi
done

echo "Contenido de $log:"
cat "$log"
