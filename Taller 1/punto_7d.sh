#!bin/bash

# Ordenar un arreglo ya sea de forma descendente o ascendente

arreglo=(3 6 4 2 6 8 4 2)

ordenado=($(printf "%s\n" "${arreglo[@]}" | sort -n))

for i in "${ordenado[@]}"; do
    echo $i
done
