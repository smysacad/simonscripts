#!/bin/bash

# Resuelve las opciones -f, -u, -d y -h como primer parámetro con case
case "$1" in
    -f) date ;;
    -u) whoami ;;
    -d) pwd ;;
    -h) echo "Uso: $0 [-f | -u | -d | -h]" ;;
    *) echo "Opción no válida. Usa -h para ver la ayuda." ;;
esac
