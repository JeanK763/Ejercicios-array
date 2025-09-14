// Definir Funciones
Funcion horasTrabajadas <- solicitarHorasTrabajadas(numeroRegistro)
    Definir horasIngresadas Como Real
    Escribir "Digite la cantidad de horas trabajadas para el registro ", numeroRegistro, ":"
    Leer horasIngresadas
    horasTrabajadas <- horasIngresadas
FinFuncion

Funcion tarifaHora <- solicitarTarifaPorHora(numeroRegistro)
    Definir tarifaIngresada Como Real
    Escribir "Digite la tarifa por hora para el registro ", numeroRegistro, ":"
    Leer tarifaIngresada
    tarifaHora <- tarifaIngresada
FinFuncion

Funcion costoTotal <- calcularCostoTotal(horasTrabajadas, tarifaPorHora)
    Definir costoCalculado Como Real
    costoCalculado <- horasTrabajadas * tarifaPorHora
    costoTotal <- costoCalculado
FinFuncion

// Algoritmo principal
Algoritmo Costo_X_Tiempo
	Dimension horas[10]
	dimension tarifas[10]
	dimension costos[10]
    Definir opcion_, n, i Como Entero

    Para i <- 1 Hasta 10 Hacer
        horas[i] <- 0
        tarifas[i] <- 0
        costos[i] <- 0
    FinPara
    n <- 0
    
    Repetir
        Escribir "==============================="
        Escribir "        MENÚ PRINCIPAL"
        Escribir "1. Ingresar registros"
        Escribir "2. Mostrar registros"
        Escribir "3. Editar un registro"
        Escribir "4. Salir"
        Escribir "==============================="
        Escribir "Seleccione una opción:"
        Leer opcion_
        
        Segun opcion_ Hacer
            1:
                Escribir "¿Cuántos registros desea ingresar? (máx. 10):"
                Leer n
                Si n > 10 Entonces
                    n <- 10
                FinSi
                Para i <- 1 Hasta n Hacer
                    horas[i] <- solicitarHorasTrabajadas(i)
                    tarifas[i] <- solicitarTarifaPorHora(i)
                    costos[i] <- calcularCostoTotal(horas[i], tarifas[i])
                FinPara  
            2:
                Si n = 0 Entonces
                    Escribir "No hay registros para mostrar."
                SiNo
                    Escribir "---- LISTA DE REGISTROS ----"
                    Para i <- 1 Hasta n Hacer
                        Escribir "Registro ", i, ": ", horas[i], " horas x $", tarifas[i], " = $", costos[i]
                    FinPara
                FinSi
            3: 
                Si n = 0 Entonces
                    Escribir "No hay registros para editar."
                SiNo
                    Escribir "Ingrese el número de registro a editar (1-", n, "):"
                    Leer i
                    Si i >= 1 Y i <= n Entonces
                        horas[i] <- solicitarHorasTrabajadas(i)
                        tarifas[i] <- solicitarTarifaPorHora(i)
                        costos[i] <- calcularCostoTotal(horas[i], tarifas[i])
                        Escribir "Registro ", i, " actualizado correctamente."
                    SiNo
                        Escribir "Número de registro inválido."
                    FinSi
                FinSi
            4: 
                Escribir "Saliendo del programa..."
                
            De Otro Modo:
                Escribir "Opción inválida, intente nuevamente."
        FinSegun
    Hasta Que opcion_ = 4
FinAlgoritmo
