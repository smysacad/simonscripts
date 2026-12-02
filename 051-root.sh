#!/bin/bash

# Comprueba si el script se está ejecutando como root
if [ "$EUID" -ne 0 ]; then
    echo "Hacen falta privilegios de root para ejecutar este script."
    exit 1
fi

echo "Ejecutando como root."
