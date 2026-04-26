#!/bin/bash

# Crear una carpeta que tenga X carpetas adentro y sobre cada carpeta se deben crear Y archivos de texto. Los nombres de los archivos deben ser números aleatorios

read -p "Ingrese el numero de carpetas: " nCarpetas

mkdir -p carpeta_8b && cd carpeta_8b/
for ((i=1; i<=nCarpetas; i++)); do
    mkdir -p carpeta_8b_$i && cd carpeta_8b_$i
    read -p "Ingrese el numero de archivos: " nArchivos
    for((j=1; j<=nArchivos; j++)); do
        touch archivo_$RANDOM
    done
    cd ..
done