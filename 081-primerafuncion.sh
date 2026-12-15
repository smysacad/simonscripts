#!/bin/bash

# Define la función saludar y la llama tres veces con distintos nombres
saludar() {
    local nombre="$1"
    echo "¡Hola, $nombre! Bienvenido."
}

saludar "Ana"
saludar "Carlos"
saludar "Lucía"