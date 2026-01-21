#!/bin/bash

saludarData() {
    USUARI=$(whoami)
    HORA=$(date +%H)
    echo "Abans del if"
    if [ "$HORA" -lt 12 ]; then
        SALUTACIO="Bon dia"
    elif [ "$HORA" -lt 20 ]; then 
        SALUTACIO="Bona tarda"
        echo "dins del if"
    else
        SALUTACIO="Bona nit"
    fi

    echo "$SALUTACIO $USUARI"
    zenity --info --text="$SALUTACIO, $USUARI"
}

while true; do
    OPCIO=$(zenity --list \
    --title="Menú" \
    --width=520 --height=320 \
    --column="Opció" --column="Descripció" \
    "1" "Saluda" \
    "2" "Mostrar la data i hora" \
    "3" "Info del sistema (CPU/RAM/DISC)" \
    "4" "Comprovar si existeix un fitxer" \
    "5" "Crearà una carpeta (1r comprovar que no existeix)" \
    "6" "Calculadora simple (+-/*)" \
    "0" "Sortir")

    if [ -z "$OPCIO" ]; then 
        exit 0
    fi



    case "$OPCION" in 
        1) saludarData ;;
    esac
done