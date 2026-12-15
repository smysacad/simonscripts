#!/bin/bash

# Menú repetitivo con funciones para información del sistema
mostrar_fecha() {
    echo "Fecha y hora actual: $(date)"
}

mostrar_disco() {
    echo "Espacio en disco:"
    df -h
}

mostrar_usuarios() {
    echo "Usuarios conectados:"
    who
}

while true; do
    echo ""
    echo "=== MENÚ DEL SISTEMA ==="
    echo "1) Ver fecha"
    echo "2) Ver espacio en disco"
    echo "3) Ver usuarios conectados"
    echo "0) Salir"
    read -p "Elige una opción: " opcion

    case "$opcion" in
        1)
            mostrar_fecha
            ;;
        2)
            mostrar_disco
            ;;
        3)
            mostrar_usuarios
            ;;
        0)
            echo "Saliendo del programa..."
            break
            ;;
        *)
            echo "Opción no válida."
            ;;
    esac
done
