#!/bin/bash

# Pide una altura N y dibuja una pirámide de asteriscos de N filas con bucles anidados
read -p "Introduce la altura de la pirámide: " n

for (( fila=1; fila<=n; fila++ )); do
    for (( espacio=fila; espacio<n; espacio++ )); do
        printf " "
    done

    for (( asterisco=1; asterisco<=(2*fila - 1); asterisco++ )); do
        printf "*"
    done

    echo ""
done
