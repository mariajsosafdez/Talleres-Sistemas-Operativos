#!bin/bash

#Encontrar un elemento particular en un arreglo

arreglo=(5 "hola" 18 "chao" "lalala")
buscar="lalala"
i=0

while [ "$i" -lt "${#arreglo[@]}" ] && [ "$buscar" != "${arreglo[$i]}" ]; do
    ((i+=1))
done

if [ $i -ne ${#arreglo[@]} ]; then
    echo "Encontrado en la posición $i"
fi