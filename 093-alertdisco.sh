#!/bin/bash

# Revisa el uso de particiones y registra alertas si superan el umbral (por defecto 80%)
umbral="${1:-80}"
log_alerta="alerta_disco.log"

df -P | tail -n +2 | while read -r _ _ _ _ uso punto_montaje; do
    porcentaje="${uso%\%}"

    if [[ "$porcentaje" =~ ^[0-9]+$ ]] && [ "$porcentaje" -gt "$umbral" ]; then
        fecha_hora=$(date "+%Y-%m-%d %H:%M:%S")
        mensaje="[$fecha_hora] ALERTA: La partición '$punto_montaje' está al ${porcentaje}% (umbral: ${umbral}%)."
        echo "$mensaje"
        echo "$mensaje" >> "$log_alerta"
    fi
done
