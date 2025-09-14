//  Definir Funciones
Funcion valor <- LeerEntero(mensaje)
    Definir valorAux Como Entero
    Escribir "Ingrese la ", mensaje, ":"
    Leer valorAux
    valor <- valorAux
FinFuncion

Funcion valor <- LeerReal(mensaje)
    Definir valorAux Como Real
    Escribir "Ingrese el ", mensaje, ":"
    Leer valorAux
    valor <- valorAux
FinFuncion

Funcion costo <- CalcularCosto(cant, precio)
    Definir aux Como Real
    aux <- cant * precio
    costo <- aux
FinFuncion

SubProceso MostrarCostos(cantidades Por Referencia, precios Por Referencia, nombres Por Referencia, N)
	Definir parcial Como Real
	Definir total Como Real
    total <- 0
    Escribir ""
    Escribir "----- RESUMEN DE IMPRESIONES -----"
    Para i <- 1 Hasta N Hacer
        
        parcial <- CalcularCosto(cantidades[i], precios[i])
        Escribir nombres[i], ": ", cantidades[i], " páginas x $", precios[i], " = $", parcial
        total <- total + parcial
    FinPara
    Escribir "TOTAL A PAGAR: $", total
FinSubProceso

// Algoritmo principal
Algoritmo Costo_Impresion
    Definir opcion, i, posEditar, N Como Entero
    Dimension cantidades[70] 
    Dimension precios[70] 
    Dimension nombres[70] 
    
    Escribir "¿Cuántos trabajos desea registrar? (máximo 70):"
    Leer N
    Si N < 1 O N > 70 Entonces
        Escribir "Cantidad inválida. Se ajustará a 70."
        N <- 70
    FinSi
    
    Para i <- 1 Hasta N Hacer
        nombres[i] <- "TRABAJO " + ConvertirATexto(i)
        cantidades[i] <- 0
        precios[i] <- 0
    FinPara
    
    Repetir
        Escribir ""
        Escribir "----- MENÚ -----"
        Escribir "1. Ingresar datos de los trabajos"
        Escribir "2. Editar un trabajo"
        Escribir "3. Mostrar costos"
        Escribir "4. Salir"
        Escribir "Seleccione una opción: "
        Leer opcion
        
        Segun opcion Hacer
            1:
                Para i <- 1 Hasta N Hacer
                    cantidades[i] <- LeerEntero("cantidad de páginas de " + nombres[i])
                    precios[i] <- LeerReal("precio por página de " + nombres[i])
                FinPara
            2:
                Escribir "¿Qué trabajo desea editar? (1 - ", N, "):"
                Leer posEditar
                Si posEditar >= 1 Y posEditar <= N Entonces
                    cantidades[posEditar] <- LeerEntero("nueva cantidad de páginas de " + nombres[posEditar])
                    precios[posEditar] <- LeerReal("nuevo precio por página de " + nombres[posEditar])
                SiNo
                    Escribir "Número de trabajo inválido."
                FinSi
            3:
                MostrarCostos(cantidades, precios, nombres, N)
            4:
                Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opción inválida."
        FinSegun
    Hasta Que opcion = 4
FinAlgoritmo
