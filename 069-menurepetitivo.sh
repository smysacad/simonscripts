#!/bin/bash

# Menú con while + case que se repite hasta pulsar 0
opcion=""

while [ "$opcion" != "0" ]; do
    echo ""
    echo "1) Fecha"
    echo "2) Usuarios conectados"
    echo "3) Directorio actual"
    echo "0) Salir"
    read -p "Elige una opción: " opcion

    case "$opcion" in
        1) date ;;
        2) who ;;
        3) pwd ;;
        0) echo "Saliendo..." ;;
        *) echo "Opción no válida." ;;
    esac
done
