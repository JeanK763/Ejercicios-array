// Definir funciones
Funcion distanciaCarro <- solicitarDistanciaCarro(numeroCarro)
    Definir distanciaAux Como Real
    Escribir "Ingrese la distancia recorrida por el carro ", numeroCarro, " (km):"
    Leer distanciaAux
    distanciaCarro <- distanciaAux
FinFuncion

Funcion tiempoCarro <- solicitarTiempoCarro(numeroCarro)
    Definir tiempoAux Como Real
    Escribir "Ingrese el tiempo que tomó el carro ", numeroCarro, " (horas):"
    Leer tiempoAux
    tiempoCarro <- tiempoAux
FinFuncion

Funcion velocidad <- calcularVelocidad(distancia, tiempo)
    Definir velocidadAux Como Real
    velocidadAux <- distancia / tiempo
    velocidad <- velocidadAux
FinFuncion

// Algoritmo principal 
Algoritmo Velocidad_2Carros
    Dimension distancias[2]
    Dimension tiempos[2]
    Dimension velocidades[2]
    Definir opcion_, i Como Entero
    Definir velPromedio Como Real

    Para i <- 1 Hasta 2 Hacer
        distancias[i] <- 0
        tiempos[i] <- 0
        velocidades[i] <- 0
    FinPara
	
    Repetir
        Escribir "============================"
        Escribir "       MENÚ PRINCIPAL"
        Escribir "1. Ingresar datos de carros"
        Escribir "2. Mostrar resultados"
        Escribir "3. Editar datos de un carro"
        Escribir "4. Calcular promedio de velocidades"
        Escribir "5. Salir"
        Escribir "============================"
        Escribir "Seleccione una opción:"
        Leer opcion_
		
        Segun opcion_ Hacer
            1:
                Para i <- 1 Hasta 2 Hacer
                    distancias[i] <- solicitarDistanciaCarro(i)
                    tiempos[i] <- solicitarTiempoCarro(i)
                    velocidades[i] <- calcularVelocidad(distancias[i], tiempos[i])
                FinPara
				
            2:
                Escribir "---- LISTA DE CARROS ----"
                Para i <- 1 Hasta 2 Hacer
                    Escribir "Carro ", i, ": ", distancias[i], " km en ", tiempos[i], " h = ", velocidades[i], " km/h"
                FinPara
				
            3:
                Escribir "Ingrese el número de carro a editar (1-2):"
                Leer i
                Si i >= 1 Y i <= 2 Entonces
                    distancias[i] <- solicitarDistanciaCarro(i)
                    tiempos[i] <- solicitarTiempoCarro(i)
                    velocidades[i] <- calcularVelocidad(distancias[i], tiempos[i])
                    Escribir "Carro ", i, " actualizado correctamente."
                SiNo
                    Escribir "Número de carro inválido."
                FinSi
				
            4:
                velPromedio <- (velocidades[1] + velocidades[2]) / 2
                Escribir "El promedio de velocidades es: ", velPromedio, " km/h"
				
            5:
                Escribir "Saliendo del programa..."
				
            De Otro Modo:
                Escribir "Opción inválida, intente de nuevo."
        FinSegun
    Hasta Que opcion_ = 5
FinAlgoritmo
