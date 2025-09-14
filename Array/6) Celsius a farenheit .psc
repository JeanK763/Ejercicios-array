// Definir funciones 
Funcion temperaturaCelsius <- obtenerTemperaturaCelsius
    Definir tempCelsiusIngresada Como Real
    Escribir "Digite la temperatura en grados Celsius:"
    Leer tempCelsiusIngresada
    temperaturaCelsius <- tempCelsiusIngresada
FinFuncion

Funcion temperaturaFahrenheit <- convertirACelsiusAFahrenheit(temperaturaCelsius)
    Definir tempFahrenheitCalculada Como Real
    tempFahrenheitCalculada <- (temperaturaCelsius * 9 / 5) + 32
    temperaturaFahrenheit <- tempFahrenheitCalculada
FinFuncion

// Algoritmo principal
Algoritmo Celsius_A_Fahrenheit_Menu
    Definir temperaturaCelsius, temperaturaFahrenheit Como Real
    Definir opcion_ Como Entero
    
    temperaturaCelsius <- 0
    temperaturaFahrenheit <- 0
    
    Repetir
        Escribir ""
        Escribir "--- Conversor Celsius a Fahrenheit ---"
        Escribir "1. Ingresar/Editar temperatura en Celsius"
        Escribir "2. Convertir a Fahrenheit"
        Escribir "3. Mostrar temperaturas actuales"
        Escribir "4. Salir"
        Escribir "Seleccione una opción:"
        Leer opcion_
        
        Segun opcion_ Hacer
            1:
                temperaturaCelsius <- obtenerTemperaturaCelsius()
            2:
                Si temperaturaCelsius = 0 Entonces
                    Escribir "Primero debe ingresar una temperatura en Celsius."
                SiNo
                    temperaturaFahrenheit <- convertirACelsiusAFahrenheit(temperaturaCelsius)
                    Escribir "Conversión realizada correctamente."
                FinSi
            3:
                Escribir "Temperatura en Celsius: ", temperaturaCelsius, " °C"
                Escribir "Temperatura en Fahrenheit: ", temperaturaFahrenheit, " °F"
            4:
                Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opción inválida. Intente de nuevo."
        FinSegun
    Hasta Que opcion_ = 4
FinAlgoritmo
