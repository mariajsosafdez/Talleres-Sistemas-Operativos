#!/bin/bash

# Saber cuáles archivos en una carpeta superan un peso en particular

#Usamos el mísmo código de 9a para mostrar todos y después aplicar el filtro y que se vea mejor
source punto_9a.sh

peso=2k
archivo=$(find . -type f -size +$peso)

echo -e "Los archivos: \n$archivo \nsobrepasan los $peso"