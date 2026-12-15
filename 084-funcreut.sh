#!/bin/bash

# Comprueba si una ruta existe y qué tipo de elemento es
comprobar_fichero() {
    local ruta="$1"

    if [ ! -e "$ruta" ]; then
        echo "$ruta -> No existe."
    elif [ -f "$ruta" ]; then
        echo "$ruta -> Existe y es un fichero regular."
    elif [ -d "$ruta" ]; then
        echo "$ruta -> Existe y es un directorio."
    else
        echo "$ruta -> Existe y es otro tipo de archivo especial."
    fi
}

comprobar_fichero "/etc/passwd"
comprobar_fichero "/tmp"
comprobar_fichero "/tmp/fichero_que_no_existe_12345.txt"