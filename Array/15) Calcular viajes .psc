// Definir Funciones
Funcion valor <- LeerTiempo(mensaje)
    Definir valorAux Como Real
    Escribir "Ingrese el ", mensaje, " tiempo parcial (en horas):"
    Leer valorAux
    valor <- valorAux
FinFuncion

Funcion suma <- SumarTiempos(tiempos, numTiempos)
    Definir sumaAux Como Real
    Definir i Como Entero
    sumaAux <- 0
    Para i <- 1 Hasta numTiempos Hacer
        sumaAux <- sumaAux + tiempos[i]
    FinPara
    suma <- sumaAux
FinFuncion

SubProceso MostrarTotal(total, numViaje)
    Escribir "El tiempo total del viaje ", numViaje, " es: ", total, " horas"
FinSubProceso

// ALGORITMO PRINCIPAL
Algoritmo Calcular_Tiempos
    Definir N, opcion_, i, j, viajeEditar Como Entero
	
  
    Definir tiempos Como Real
    Dimension tiempos[100,3]   
    Definir total Como Real
    Dimension total[100]
    Definir tiemposViaje Como Real
    Dimension tiemposViaje[3]

    Escribir "¿Cuántos viajes desea registrar?"
    Leer N

    Para i <- 1 Hasta N Hacer
        Para j <- 1 Hasta 3 Hacer
            tiempos[i, j] <- 0
        FinPara
        total[i] <- 0
    FinPara
	
    Repetir
        Escribir "----- MENÚ -----"
        Escribir "1. Ingresar tiempos parciales de todos los viajes"
        Escribir "2. Editar un tiempo parcial de un viaje"
        Escribir "3. Calcular y mostrar tiempos totales de cada viaje"
        Escribir "4. Salir"
        Escribir "Seleccione una opción: "
        Leer opcion_
		
        Segun opcion_ Hacer
            1: 
                Para i <- 1 Hasta N Hacer
                    Escribir ">>> VIAJE ", i
                    Para j <- 1 Hasta 3 Hacer
                        tiempos[i, j] <- LeerTiempo("tiempo " + ConvertirATexto(j))
                    FinPara
                FinPara
				
            2: 
                Escribir "Ingrese el número de viaje a editar (1 - ", N, "):"
                Leer viajeEditar
                Si viajeEditar >= 1 Y viajeEditar <= N Entonces
                    Escribir "¿Qué tiempo parcial desea editar? (1, 2 o 3):"
                    Leer j
                    Si j >= 1 Y j <= 3 Entonces
                        tiempos[viajeEditar, j] <- LeerTiempo("nuevo valor para el tiempo " + ConvertirATexto(j))
                    SiNo
                        Escribir "Tiempo parcial inválido."
                    FinSi
                SiNo
                    Escribir "Número de viaje inválido."
                FinSi
				
            3:
                Para i <- 1 Hasta N Hacer
                    Para j <- 1 Hasta 3 Hacer
                        tiemposViaje[j] <- tiempos[i, j]
                    FinPara
                    total[i] <- SumarTiempos(tiemposViaje, 3)
                    MostrarTotal(total[i], i)
                FinPara
				
            4:
                Escribir "Saliendo del programa..."
				
            De Otro Modo:
                Escribir "Opción inválida, intente de nuevo."
        FinSegun
    Hasta Que opcion_ = 4
FinAlgoritmo
