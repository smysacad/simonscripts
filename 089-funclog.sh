#!/bin/bash

# Registra mensajes con fecha y hora en actividad.log
LOG_FILE="actividad.log"

log_msg() {
    local mensaje="$1"
    local fecha_hora
    fecha_hora=$(date "+%Y-%m-%d %H:%M:%S")
    echo "[$fecha_hora] $mensaje" >> "$LOG_FILE"
}

log_msg "Inicio del script de ejemplo."
echo "Procesando datos..."
log_msg "Procesamiento de datos completado."
log_msg "Fin del script de ejemplo."

echo "Contenido de $LOG_FILE:"
cat "$LOG_FILE"
