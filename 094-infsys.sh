#!/bin/bash

# Genera un informe del sistema en informe_HOSTNAME_FECHA.txt
hostname_actual=$(hostname)
fecha_actual=$(date "+%Y-%m-%d")
informe="informe_${hostname_actual}_${fecha_actual}.txt"

{
    echo "=== INFORME DEL SISTEMA ==="
    echo "Fecha: $(date)"
    echo "Hostname: $hostname_actual"
    echo ""
    echo "--- Sistema Operativo ---"
    cat /etc/os-release 2>/dev/null | grep "PRETTY_NAME" || uname -o
    echo ""
    echo "--- Kernel ---"
    uname -r
    echo ""
    echo "--- Dirección IP ---"
    hostname -I 2>/dev/null || ip a | grep "inet "
    echo ""
    echo "--- Uptime ---"
    uptime -p 2>/dev/null || uptime
    echo ""
    echo "--- Disco ---"
    df -h
    echo ""
    echo "--- Memoria ---"
    free -h
    echo ""
    echo "--- Top 5 procesos por CPU ---"
    ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
} > "$informe"

echo "Informe generado correctamente en: $informe"
