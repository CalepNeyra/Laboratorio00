import UIKit

import Foundation

struct Prestamo {
    var tituloLibro: String
    var nombreUsuario: String
    var fechaPrestamo: String    // o tipo Date
    var fechaDevolucion: String  // o tipo Date
    var estado: String = "Prestado"
}

// Datos de ejemplo para el primer commit
let prestamo1 = Prestamo(
    tituloLibro: "Cien años de soledad",
    nombreUsuario: "Juan Pérez",
    fechaPrestamo: "27/08/2026",
    fechaDevolucion: "03/09/2026"
)

print("--- Registro de Préstamo ---")
print("Libro: \(prestamo1.tituloLibro)")
print("Usuario: \(prestamo1.nombreUsuario)")
print("Fecha de préstamo: \(prestamo1.fechaPrestamo)")
print("Fecha de devolución: \(prestamo1.fechaDevolucion)")
