// SICMO AI – ejercicio PSeInt
Algoritmo Condicional_02_ValidarSalida
    Definir stock, salida Como Real
    Escribir "Stock disponible:"; Leer stock
    Escribir "Cantidad solicitada:"; Leer salida
    Si salida > 0 Y salida <= stock Entonces
        Escribir "Salida autorizable"
    SiNo
        Escribir "Error: cantidad inválida o stock insuficiente"
    FinSi
FinAlgoritmo
