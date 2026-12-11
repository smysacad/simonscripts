#!/bin/bash

# Pide una contraseña con until hasta que escriba "secreto", contando los intentos
intentos=0
pass=""

until [ "$pass" = "secreto" ]; do
    read -s -p "Introduce la contraseña: " pass
    echo ""
    intentos=$((intentos + 1))

    if [ "$pass" != "secreto" ]; then
        echo "Contraseña incorrecta. Inténtalo de nuevo."
    fi
done

echo "Acceso concedido en $intentos intento(s)."
