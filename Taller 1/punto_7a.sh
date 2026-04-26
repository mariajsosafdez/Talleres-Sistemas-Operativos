#!bin/bash

#Determinar el número máximo/mínimo de un arreglo.

arreglo=(15 50 34 7 3 18 42)
numeromayor=${arreglo[0]}
numeromenor=${arreglo[0]}

for i in "${arreglo[@]:1}"; do
    if [ $i -gt $numeromayor ]; then
        numeromayor=$i
    fi
    if [ $i -lt $numeromenor ]; then
        numeromenor=$i
    fi
done 

echo "Numero mayor: $numeromayor"
echo "Numero menor: $numeromenor"