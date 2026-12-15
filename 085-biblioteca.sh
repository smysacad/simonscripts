#!/bin/bash

# Funciones reutilizables de formato
linea() {
    echo "========================================"
}

cabecera() {
    local titulo="$1"
    linea
    echo "  $titulo"
    linea
}