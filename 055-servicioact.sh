#!/bin/bash

# Comprueba si un servicio está activo con systemctl is-active
read -p "Introduce el nombre del servicio: " servicio

estado=$(systemctl is-active "$servicio" 2>/dev/null)

case "$estado" in
    active) echo "El servicio '$servicio' está activo." ;;
    inactive) echo "El servicio '$servicio' está inactivo." ;;
    failed) echo "El servicio '$servicio' ha fallado." ;;
    *) echo "El servicio '$servicio' no existe o no está disponible." ;;
esac
