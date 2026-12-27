// SICMO AI – ejercicio PSeInt
Algoritmo Repetitivo_03_ConsolidarSalidas
    Definir n, i Como Entero
    Definir cantidad, total Como Real
    total <- 0
    Escribir "Número de salidas:"; Leer n
    Para i <- 1 Hasta n Hacer
        Escribir "Cantidad de la salida ", i, ":"; Leer cantidad
        total <- total + cantidad
    FinPara
    Escribir "Total de materiales entregados: ", total
FinAlgoritmo
