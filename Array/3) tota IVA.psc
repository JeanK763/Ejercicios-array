//Definir Funciones 
SubProceso procesarProducto(numProducto, nombres Por Referencia, preciosUnitarios Por Referencia, cantidades Por Referencia, subtotales Por Referencia, ivas Por Referencia, totalesConIVA Por Referencia)
    Definir precioAux, cantidadAux, subtotalAux, ivaAux, totalAux Como Real
    Definir nombreAux Como Cadena
    
    Escribir "___Datos del Producto Nº", numProducto, " ___"
    
    Escribir "Ingrese el nombre del producto:"
    Leer nombreAux
    nombres[numProducto] <- nombreAux
    
    Escribir "Ingrese precio unitario:"
    Leer precioAux
    preciosUnitarios[numProducto] <- precioAux
    
    Escribir "Ingrese cantidad de productos:"
    Leer cantidadAux
    cantidades[numProducto] <- cantidadAux
    
    subtotalAux <- preciosUnitarios[numProducto] * cantidades[numProducto]
    subtotales[numProducto] <- subtotalAux
    
    ivaAux <- subtotales[numProducto] * 0.19
    ivas[numProducto] <- ivaAux
    
    totalAux <- subtotales[numProducto] + ivas[numProducto]
    totalesConIVA[numProducto] <- totalAux
    
    Escribir "Producto Nº", numProducto, " registrado/modificado correctamente."
FinSubProceso

SubProceso mostrarResumenProductos(numProductosActual, nombres, preciosUnitarios, cantidades, subtotales, ivas, totalesConIVA)
    Definir i Como Entero
    Si numProductosActual > 0 Entonces
        Escribir "--- Resumen de Productos ---"
        Para i <- 1 Hasta numProductosActual Hacer
            Escribir "Producto Nº", i, ":"
            Escribir "  Nombre: ", nombres[i]
            Escribir "  Precio Unitario: ", preciosUnitarios[i]
            Escribir "  Cantidad: ", cantidades[i]
            Escribir "  Subtotal: ", subtotales[i]
            Escribir "  IVA (19%): ", ivas[i]
            Escribir "  Total con IVA: ", totalesConIVA[i]
            Escribir "----------------------------"
        FinPara
    Sino
        Escribir "No hay productos ingresados para mostrar."
    FinSi
FinSubProceso

SubProceso EditarProducto(numProductosActual, nombres Por Referencia, preciosUnitarios Por Referencia, cantidades Por Referencia, subtotales Por Referencia, ivas Por Referencia, totalesConIVA Por Referencia)
    Definir productoEditar Como Entero
    Si numProductosActual > 0 Entonces
        Escribir "Ingrese el número del producto que desea editar (1 - ", numProductosActual, "):"
        Leer productoEditar
        Si productoEditar >= 1 Y productoEditar <= numProductosActual Entonces
            procesarProducto(productoEditar, nombres, preciosUnitarios, cantidades, subtotales, ivas, totalesConIVA)
        Sino
            Escribir "Número de producto inválido."
        FinSi
    Sino
        Escribir "No hay productos para editar."
    FinSi
FinSubProceso

Funcion totalGeneral <- calcularTotalGeneral(numProductosActual, totalesConIVA)
    Definir i Como Entero
    Definir sumaTotal Como Real
    sumaTotal <- 0
    Para i <- 1 Hasta numProductosActual Hacer
        sumaTotal <- sumaTotal + totalesConIVA[i]
    FinPara
    totalGeneral <- sumaTotal
FinFuncion

// Algoritmo principal
Algoritmo Total_IVA
	
    Definir MAX_PRODUCTOS Como Entero
    MAX_PRODUCTOS <- 100 
	
    Dimension nombres[MAX_PRODUCTOS]
    Dimension preciosUnitarios[MAX_PRODUCTOS] 
    Dimension cantidades[MAX_PRODUCTOS]
    Dimension subtotales[MAX_PRODUCTOS]
    Dimension ivas[MAX_PRODUCTOS] 
    Dimension totalesConIVA[MAX_PRODUCTOS]
    
    Definir numProductosActual Como Entero 
    Definir opcion_ Como Entero
    Definir total_general_compra Como Real
    
    numProductosActual <- 0 
    Repetir
        Escribir "====== MENÚ DE COMPRAS ======"
        Escribir "1. Ingresar un nuevo producto"
        Escribir "2. Mostrar resumen de todos los productos"
        Escribir "3. Calcular y mostrar total general de la compra"
        Escribir "4. Salir"
        Escribir "5. Editar un producto existente"
        Escribir "Seleccione una opción:"
        Leer opcion_
        
        Segun opcion_ Hacer
            1: 
                Si numProductosActual < MAX_PRODUCTOS Entonces
                    numProductosActual <- numProductosActual + 1
                    procesarProducto(numProductosActual, nombres, preciosUnitarios, cantidades, subtotales, ivas, totalesConIVA)
                Sino
                    Escribir "Se ha alcanzado el límite máximo de productos (", MAX_PRODUCTOS, ")."
                FinSi
            2: 
                mostrarResumenProductos(numProductosActual, nombres, preciosUnitarios, cantidades, subtotales, ivas, totalesConIVA)
            3:
                Si numProductosActual > 0 Entonces
                    total_general_compra <- calcularTotalGeneral(numProductosActual, totalesConIVA)
                    Escribir "--- TOTAL GENERAL DE LA COMPRA ---"
                    Escribir "Total de todos los productos con IVA: ", total_general_compra
                    Escribir "_____________________________________"
                Sino
                    Escribir "No hay productos ingresados para calcular el total general."
                FinSi
            4:
                Escribir "Saliendo del programa. ¡Hasta pronto!"
            5:
                EditarProducto(numProductosActual, nombres, preciosUnitarios, cantidades, subtotales, ivas, totalesConIVA)
            De Otro Modo:
                Escribir "Opción inválida. Por favor, intente de nuevo."
        FinSegun
        Escribir "" 
    Hasta Que opcion_ = 4
FinAlgoritmo
