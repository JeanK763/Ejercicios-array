// Definir Funciones
Funcion monto_ <- LeerServicio(nombreServicio)
    Definir montoAux Como Real
    Escribir "Ingrese el monto a pagar por el servicio de ", nombreServicio, ":"
    Leer montoAux
    monto_ <- montoAux
FinFuncion

Funcion suma_ <- CalcularTotal(servicios Por Referencia)
    Definir sumaAux Como Real
    sumaAux <- 0
    Para i <- 1 Hasta 3 Hacer
        sumaAux <- sumaAux + servicios[i]
    FinPara
    suma_ <- sumaAux
FinFuncion

SubProceso MostrarTotal(servicios Por Referencia, nombres Por Referencia)
    Definir total Como Real
    total <- CalcularTotal(servicios)
    Escribir ""
    Escribir "----- RESUMEN DE SERVICIOS -----"
    Para i <- 1 Hasta 3 Hacer
        Escribir nombres[i], ": $", servicios[i]
    FinPara
    Escribir "TOTAL A PAGAR: $", total
FinSubProceso

// Algoritmo Principal
Algoritmo totalServicios
    Definir opcion_, i, posEditar Como Entero
    dimension servicios[3] 
    dimension nombres[3] 
    
    nombres[1] <- "LUZ"
    nombres[2] <- "AGUA"
    nombres[3] <- "INTERNET"
    
    Para i <- 1 Hasta 3 Hacer
        servicios[i] <- 0
    FinPara
    
    Repetir
        Escribir ""
        Escribir "----- MENÚ -----"
        Escribir "1. Ingresar montos de los servicios"
        Escribir "2. Editar un servicio"
        Escribir "3. Mostrar totales"
        Escribir "4. Salir"
        Escribir "Seleccione una opción: "
        Leer opcion_
        
        Segun opcion_ Hacer
            1:
                Para i <- 1 Hasta 3 Hacer
                    servicios[i] <- LeerServicio(nombres[i])
                FinPara
            2:
                Escribir "¿Qué servicio desea editar? (1. LUZ, 2. AGUA, 3. INTERNET):"
                Leer posEditar
                Si posEditar >= 1 Y posEditar <= 3 Entonces
                    servicios[posEditar] <- LeerServicio(nombres[posEditar])
                SiNo
                    Escribir "Número de servicio inválido."
                FinSi
            3:
                MostrarTotal(servicios, nombres)
            4:
                Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opción inválida."
        FinSegun
    Hasta Que opcion_ = 4
FinAlgoritmo
