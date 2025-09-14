// Funciones
Funcion precio <- solicitarPrecioOriginal
    Definir precioAux Como Real
    Escribir "Digite el precio original del producto:"
    Leer precioAux
    precio <- precioAux
FinFuncion

Funcion porcentaje <- solicitarPorcentajeDescuento
    Definir porcentajeAux Como Real
    Escribir "Digite el porcentaje de descuento:"
    Leer porcentajeAux
    porcentaje <- porcentajeAux
FinFuncion

Funcion descuento <- calcularValorDescuento(precioOriginal, porcentajeDescuento)
    Definir descuentoAux Como Real
    descuentoAux <- precioOriginal * (porcentajeDescuento / 100)
    descuento <- descuentoAux
FinFuncion

Funcion finalProducto <- calcularPrecioFinal(precioOriginal, valorDescuento)
    Definir finalProdAux Como Real
    finalProdAux <- precioOriginal - valorDescuento
    finalProducto <- finalProdAux
FinFuncion

SubProceso EditarDatos(precioOriginal Por Referencia, porcentajeDescuento Por Referencia)
    Definir opcionEditar Como Entero
    Escribir "====== EDITAR DATOS ======"
    Escribir "1. Editar precio original"
    Escribir "2. Editar porcentaje de descuento"
    Escribir "3. Editar ambos"
    Escribir "Seleccione una opción:"
    Leer opcionEditar
    
    Segun opcionEditar Hacer
        1:
            precioOriginal <- solicitarPrecioOriginal()
        2:
            porcentajeDescuento <- solicitarPorcentajeDescuento()
        3:
            precioOriginal <- solicitarPrecioOriginal()
            porcentajeDescuento <- solicitarPorcentajeDescuento()
        De Otro Modo:
            Escribir "Opción inválida. No se realizaron cambios."
    FinSegun
FinSubProceso

// Algoritmo principal 
Algoritmo calcular_Descuento
    Definir precioOriginal, porcentajeDescuento, valorDescuento, precioFinal Como Real
    Definir opcion_ Como Entero
    
    precioOriginal <- 0
    porcentajeDescuento <- 0
    valorDescuento <- 0
    precioFinal <- 0
    
    Repetir
        Escribir "====== MENÚ DESCUENTO ======"
        Escribir "1. Ingresar datos"
        Escribir "2. Mostrar resultados"
        Escribir "3. Editar datos"
        Escribir "4. Salir"
        Escribir "Seleccione una opción:"
        Leer opcion
        
        Segun opcion_ Hacer
            1:
                precioOriginal <- solicitarPrecioOriginal()
                porcentajeDescuento <- solicitarPorcentajeDescuento()
                valorDescuento <- calcularValorDescuento(precioOriginal, porcentajeDescuento)
                precioFinal <- calcularPrecioFinal(precioOriginal, valorDescuento)
            2:
                Escribir "Precio original: $", precioOriginal
                Escribir "Porcentaje de descuento: ", porcentajeDescuento, "%"
                Escribir "Descuento aplicado: $", valorDescuento
                Escribir "Precio final: $", precioFinal
            3:
                EditarDatos(precioOriginal, porcentajeDescuento)
                valorDescuento <- calcularValorDescuento(precioOriginal, porcentajeDescuento)
                precioFinal <- calcularPrecioFinal(precioOriginal, valorDescuento)
            4:
                Escribir "Saliendo del programa... ¡Hasta pronto!"
            De Otro Modo:
                Escribir "Opción inválida, intente nuevamente."
        FinSegun
        Escribir ""
    Hasta Que opcion_ = 4
FinAlgoritmo
