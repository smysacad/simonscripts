#!/bin/bash

# Comprueba si un servicio está activo y lo reinicia si está caído (requiere root)
if [ "$EUID" -ne 0 ]; then
    echo "Este script debe ejecutarse como root."
    exit 1
fi

if [ "$#" -ne 1 ]; then
    echo "Uso: $0 <nombre_servicio>"
    exit 1
fi

servicio="$1"
log_vigilante="/var/log/vigilante.log"
fecha_hora=$(date "+%Y-%m-%d %H:%M:%S")

if systemctl is-active --quiet "$servicio"; then
    echo "[$fecha_hora] El servicio '$servicio' está activo." >> "$log_vigilante"
else
    echo "[$fecha_hora] El servicio '$servicio' está caído. Intentando reiniciar..." >> "$log_vigilante"
    systemctl restart "$servicio"

    if systemctl is-active --quiet "$servicio"; then
        echo "[$fecha_hora] El servicio '$servicio' se ha reiniciado correctamente." >> "$log_vigilante"
    else
        echo "[$fecha_hora] ERROR: No se pudo reiniciar el servicio '$servicio'." >> "$log_vigilante"
    fi
fi

echo "Registro guardado en $log_vigilante."
