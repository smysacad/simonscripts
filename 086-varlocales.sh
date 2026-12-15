#!/bin/bash

# Demuestra la diferencia entre variable global y local
valor="GLOBAL"

probar_ambito() {
    local valor="LOCAL"
    echo "Dentro de la función -> valor = $valor"
}

echo "Antes de la llamada -> valor = $valor"
probar_ambito
echo "Después de la llamada -> valor = $valor"
