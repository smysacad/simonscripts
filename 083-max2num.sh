#!/bin/bash

# Muestra el mayor de dos números
maximo() {
    local a="$1"
    local b="$2"

    if [ "$a" -ge "$b" ]; then
        echo "El mayor es: $a"
    else
        echo "El mayor es: $b"
    fi
}

# Devuelve 0 si es par y 1 si es impar mediante return
es_par() {
    local num="$1"

    if [ $((num % 2)) -eq 0 ]; then
        return 0
    else
        return 1
    fi
}

maximo 15 27

read -p "Introduce un número para comprobar si es par: " numero
es_par "$numero"
if [ $? -eq 0 ]; then
    echo "El número $numero es par."
else
    echo "El número $numero es impar."
fi