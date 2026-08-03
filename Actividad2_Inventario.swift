var productos: [String: Int] = [:]
var continuar = true

while continuar {

    print("""
    ==========================
       INVENTARIO TIENDA
    ==========================
    1. Registrar un artículo
    2. Ver la lista de artículos
    3. Consultar artículos en existencia
    4. Salir
    """)

    print("Seleccione una opción:", terminator: " ")

    let opcion = readLine() ?? ""

    switch opcion {

    case "1":
        print("Ingrese el nombre del producto:", terminator: " ")
        let nombre = readLine() ?? ""

        print("Ingrese la cantidad:", terminator: " ")
        let cantidad = Int(readLine() ?? "") ?? 0

        productos[nombre] = cantidad

        print("Artículo registrado correctamente.\n")

    case "2":
        if productos.isEmpty {
            print("No hay artículos registrados.\n")
        } else {
            print("\nLista de artículos:")
            for (nombre, cantidad) in productos {
                print("Producto: \(nombre) - Cantidad: \(cantidad)")
            }
            print("")
        }

    case "3":
        if productos.isEmpty {
            print("No hay artículos registrados.\n")
        } else {
            print("\nArtículos en existencia:")
            var hayExistencia = false

            for (nombre, cantidad) in productos {
                if cantidad > 0 {
                    print("Producto: \(nombre) - Cantidad: \(cantidad)")
                    hayExistencia = true
                }
            }

            if !hayExistencia {
                print("No hay artículos en existencia.")
            }

            print("")
        }

    case "4":
        print("Gracias por utilizar el inventario.")
        continuar = false

    default:
        print("Opción no válida.\n")
    }
}