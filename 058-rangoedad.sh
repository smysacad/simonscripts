#!/bin/bash

# Comprueba si la edad está entre 16 y 67 incluidos
read -p "Introduce tu edad: " edad

if [ "$edad" -ge 16 ] && [ "$edad" -le 67 ]; then
    echo "Estás en edad laboral."
else
    echo "No estás en edad laboral."
fi
