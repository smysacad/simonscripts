#!/bin/bash

# Comprueba con un solo ping a 8.8.8.8 si hay conexión según $?
ping -c 1 8.8.8.8 >/dev/null 2>&1

if [ $? -eq 0 ]; then
    echo "Hay conexión a internet."
else
    echo "No hay conexión a internet."
fi
