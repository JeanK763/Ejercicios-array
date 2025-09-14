// Definir Funciones 
Funcion unidadesVendidas <- solicitarUnidadesVendidas(numeroProducto)
    Definir unidadesAux Como Entero
    Escribir "Ingrese las unidades vendidas del producto ", numeroProducto, ":"
    Leer unidadesAux
    unidadesVendidas <- unidadesAux
FinFuncion

Funcion precioUnitario <- solicitarPrecioUnitario(numeroProducto)
    Definir precioAux Como Real
    Escribir "Ingrese el precio unitario del producto ", numeroProducto, ":"
    Leer precioAux
    precioUnitario <- precioAux
FinFuncion

Funcion totalUnidades <- calcularTotalUnidades(unidades Por Referencia)
    Definir suma, i Como Entero
    suma <- 0
    Para i <- 1 Hasta 3 Hacer
        suma <- suma + unidades[i]
    FinPara
    totalUnidades <- suma
FinFuncion

Funcion totalAPagar <- calcularTotalAPagar(unidades Por Referencia, precios Por Referencia)
    Definir suma, i Como Real
    suma <- 0
    Para i <- 1 Hasta 3 Hacer
        suma <- suma + (unidades[i] * precios[i])
    FinPara
    totalAPagar <- suma
FinFuncion

// Algoritmo principal
Algoritmo Ventas_3Productos
    Dimension unidades[3]
    Dimension precios[3]
    Definir opcion, i Como Entero
    Definir totalU Como Entero
    Definir totalP Como Real
    
    Para i <- 1 Hasta 3 Hacer
        unidades[i] <- 0
        precios[i] <- 0
    FinPara
    
    Repetir
        Escribir "==============================="
        Escribir "         MENÚ VENTAS"
        Escribir "1. Ingresar datos"
        Escribir "2. Mostrar datos"
        Escribir "3. Editar un producto"
        Escribir "4. Calcular totales"
        Escribir "5. Salir"
        Escribir "==============================="
        Leer opcion
        
        Segun opcion Hacer
            1:
                Para i <- 1 Hasta 3 Hacer
                    unidades[i] <- solicitarUnidadesVendidas(i)
                    precios[i] <- solicitarPrecioUnitario(i)
                FinPara
            2:
                Escribir "---- DATOS DE PRODUCTOS ----"
                Para i <- 1 Hasta 3 Hacer
                    Escribir "Producto ", i, ": ", unidades[i], " unidades x $", precios[i], " = $", (unidades[i] * precios[i])
                FinPara
            3:
                Escribir "Ingrese el número de producto a editar (1-3):"
                Leer i
                Si i >= 1 Y i <= 3 Entonces
                    unidades[i] <- solicitarUnidadesVendidas(i)
                    precios[i] <- solicitarPrecioUnitario(i)
                SiNo
                    Escribir "Número inválido."
                FinSi
            4:
                totalU <- calcularTotalUnidades(unidades)
                totalP <- calcularTotalAPagar(unidades, precios)
                Escribir "Total de unidades vendidas: ", totalU
                Escribir "Total a pagar: $", totalP
            5:
                Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opción inválida, intente nuevamente."
        FinSegun
    Hasta Que opcion = 5
FinAlgoritmo
