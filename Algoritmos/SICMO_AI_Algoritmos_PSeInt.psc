// SICMO AI - Banco de algoritmos para el Capítulo II
// Son algoritmos de práctica en PSeInt; no son el software productivo ni se conectan a SQL.

Algoritmo Secuencial_01_RegistrarIngreso
    Definir material Como Caracter
    Definir cantidad, costo, total Como Real
    Escribir "Nombre del material:"; Leer material
    Escribir "Cantidad recibida:"; Leer cantidad
    Escribir "Costo unitario:"; Leer costo
    total <- cantidad * costo
    Escribir "Ingreso registrado para: ", material
    Escribir "Valor total: S/ ", total
FinAlgoritmo

Algoritmo Secuencial_02_CalcularValorStock
    Definir stock, costo, valor Como Real
    Escribir "Stock actual:"; Leer stock
    Escribir "Costo unitario:"; Leer costo
    valor <- stock * costo
    Escribir "Valor del stock: S/ ", valor
FinAlgoritmo

Algoritmo Secuencial_03_DiferenciaInventario
    Definir fisico, sistema, diferencia Como Real
    Escribir "Cantidad física:"; Leer fisico
    Escribir "Cantidad en sistema:"; Leer sistema
    diferencia <- fisico - sistema
    Escribir "Diferencia de inventario: ", diferencia
FinAlgoritmo

Algoritmo Condicional_01_AlertaStockMinimo
    Definir stock, minimo Como Real
    Escribir "Stock actual:"; Leer stock
    Escribir "Stock mínimo:"; Leer minimo
    Si stock <= minimo Entonces
        Escribir "ALERTA: reabastecer material"
    SiNo
        Escribir "Stock dentro del nivel esperado"
    FinSi
FinAlgoritmo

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

Algoritmo Condicional_03_ClasificarDiferencia
    Definir fisico, sistema, diferencia Como Real
    Escribir "Cantidad física:"; Leer fisico
    Escribir "Cantidad del sistema:"; Leer sistema
    diferencia <- fisico - sistema
    Si diferencia = 0 Entonces
        Escribir "Inventario conforme"
    SiNo
        Si diferencia > 0 Entonces
            Escribir "Sobrante de ", diferencia
        SiNo
            Escribir "Faltante de ", Abs(diferencia)
        FinSi
    FinSi
FinAlgoritmo

Algoritmo Repetitivo_01_RegistrarVariosMateriales
    Definir i, n Como Entero
    Definir nombre Como Caracter
    Definir cantidad Como Real
    Escribir "¿Cuántos materiales registrará?"; Leer n
    Para i <- 1 Hasta n Hacer
        Escribir "Material ", i, ":"; Leer nombre
        Escribir "Cantidad:"; Leer cantidad
        Escribir "Registrado: ", nombre, " - ", cantidad
    FinPara
FinAlgoritmo

Algoritmo Repetitivo_02_ConsultarStockHastaSalir
    Definir opcion Como Caracter
    Definir stock Como Real
    opcion <- "S"
    Mientras opcion = "S" O opcion = "s" Hacer
        Escribir "Stock actual:"; Leer stock
        Escribir "Stock consultado: ", stock
        Escribir "¿Desea otra consulta? (S/N):"; Leer opcion
    FinMientras
FinAlgoritmo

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
