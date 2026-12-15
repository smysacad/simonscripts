#!/bin/bash

# Suma dos números devolviendo el resultado con echo y capturándolo con $( )
suma() {
    local a="$1"
    local b="$2"
    echo $((a + b))
}

resultado=$(suma 12 8)
echo "La suma es: $resultado"