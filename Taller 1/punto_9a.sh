#!/bin/bash

# Mostrar el tamaño de cada archivo adentro de una carpeta en particular 

read -p "Ingrese la carpeta: " carpeta

cd $carpeta

for archivo in *; do
    ls -lh "$archivo"
done