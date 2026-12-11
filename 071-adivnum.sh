#!/bin/bash

# Genera un número aleatorio del 1 al 100 y deja que el usuario lo adivine
objetivo=$(( (RANDOM % 100) + 1 ))
intento=0

echo "He pensado un número del 1 al 100."

while [ "$intento" -ne "$objetivo" ]; do
    read -p "Adivina el número: " intento

    if [ "$intento" -lt "$objetivo" ]; then
        echo "El número buscado es mayor."
    elif [ "$intento" -gt "$objetivo" ]; then
        echo "El número buscado es menor."
    fi
done

echo "¡Correcto! El número era $objetivo."
