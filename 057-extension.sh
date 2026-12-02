#!/bin/bash

# Indica el tipo según la extensión del fichero recibido
fichero="$1"

case "$fichero" in
    *.txt) echo "Es un fichero de texto." ;;
    *.sh) echo "Es un script." ;;
    *.jpg|*.png) echo "Es una imagen." ;;
    *) echo "Tipo desconocido." ;;
esac
