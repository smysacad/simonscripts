#!/bin/bash

# Busca *.tmp y *~, muestra cantidad y tamaño, y borra solo si se confirma con 's'
if [ "$#" -ne 1 ]; then
    echo "Uso: $0 <ruta>"
    exit 1
fi

ruta="$1"

if [ ! -d "$ruta" ]; then
    echo "Error: la ruta '$ruta' no existe."
    exit 1
fi

cantidad=$(find "$ruta" -type f \( -name "*.tmp" -o -name "*~" \) | wc -l)

if [ "$cantidad" -eq 0 ]; then
    echo "No se encontraron ficheros temporales (*.tmp o *~) en '$ruta'."
    exit 0
fi

tamano=$(find "$ruta" -type f \( -name "*.tmp" -o -name "*~" \) -exec du -ch {} + 2>/dev/null | tail -n 1 | cut -f1)

echo "Se han encontrado $cantidad ficheros temporales."
echo "Espacio ocupado: $tamano"

read -p "¿Deseas borrarlos? (s/N): " respuesta

if [ "$respuesta" = "s" ]; then
    find "$ruta" -type f \( -name "*.tmp" -o -name "*~" \) -delete
    echo "Ficheros temporales eliminados."
else
    echo "Operación cancelada. No se ha borrado nada."
fi
