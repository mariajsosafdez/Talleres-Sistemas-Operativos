#!bin/bash

# Contar la cantidad de veces que se encuentra almacenado un elemento

arreglo=(1 3 5 2 6 2 4 5 2)
buscar=2
contar=0

for i in "${arreglo[@]}"; do
    if [ $i -eq $buscar ]; then
        ((contar++))
    fi
done

echo "El elemento $buscar estaba $contar veces en el arreglo"