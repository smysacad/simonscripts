#!/bin/bash

# Pide una única letra y comprueba si es vocal o consonante
read -p "Introduce una única letra: " letra

if [ "${#letra}" -ne 1 ]; then
    echo "Debes introducir exactamente una única letra."
    exit 1
fi

case "$letra" in
    [aeiouAEIOUáéíóúÁÉÍÓÚüÜ]) echo "Es una vocal." ;;
    [a-zA-ZñÑáéíóúÁÉÍÓÚüÜ]) echo "Es una consonante." ;;
    *) echo "No es una letra válida." ;;
esac
