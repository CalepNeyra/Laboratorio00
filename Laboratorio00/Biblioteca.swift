//
//  Biblioteca.swift
//  Laboratorio00
//
//  Created by Tecsup on 27/08/26.
//
import Foundation

print("--- SISTEMA DE BIBLIOTECA: CONTROL DE PRÉSTAMOS Y MULTAS ---")

print("Ingrese el título del libro: ")
let tituloLibro = readLine() ?? "Sin título"

print("Ingrese el nombre del usuario: ")
let nombreUsuario = readLine() ?? "Usuario Anónimo"

print("Seleccione el tipo de usuario (1: Alumno [S/ 1.50], 2: Docente [S/ 2.00], 3: Administrativo [S/ 3.00]): ")
let tipoOpcion = Int(readLine() ?? "1") ?? 1

print("Cantidad de libros prestados: ")
let cantidadLibros = Int(readLine() ?? "1") ?? 1

print("Días de atraso en la devolución: ")
let diasAtraso = Int(readLine() ?? "0") ?? 0

print("Multas anteriores acumuladas: ")
let multasPrevias = Int(readLine() ?? "0") ?? 0

// Tarifas base según tipo de usuario
var tarifaBaseDia: Double = 0.0
var tipoNombre: String = ""

switch tipoOpcion {
case 1:
    tarifaBaseDia = 1.50
    tipoNombre = "Alumno"
case 2:
    tarifaBaseDia = 2.00
    tipoNombre = "Docente"
case 3:
    tarifaBaseDia = 3.00
    tipoNombre = "Administrativo"
default:
    tarifaBaseDia = 1.50
    tipoNombre = "Alumno"
}

// Lógica de escalonamiento de multas
var costoMultaPorLibro: Double = 0.0

if diasAtraso >= 2 && diasAtraso <= 3 {
    // 2 a 3 días: tarifa normal
    costoMultaPorLibro = Double(diasAtraso) * tarifaBaseDia
} else if diasAtraso >= 4 && diasAtraso <= 6 {
    // 4 a 6 días: 50% adicional
    costoMultaPorLibro = Double(diasAtraso) * (tarifaBaseDia * 1.50)
} else if diasAtraso >= 7 {
    // 7 días a más: 100% adicional (el doble)
    costoMultaPorLibro = Double(diasAtraso) * (tarifaBaseDia * 2.00)
} else {
    costoMultaPorLibro = 0.0
}

let multaTotalActual = costoMultaPorLibro * Double(cantidadLibros)

// Mostrar en pantalla para depuración
print("\n========== RESUMEN DE LIQUIDACIÓN ==========")
print("Usuario: \(nombreUsuario) | Rol: \(tipoNombre)")
print("Libro: \(tituloLibro) | Cantidad: \(cantidadLibros)")
print("Días de retraso: \(diasAtraso)")
print("Tarifa base por día: S/ \(tarifaBaseDia)")
print("Total de multa por este préstamo: S/ \(multaTotalActual)")
print("Multas previas sin pagar: \(multasPrevias)")
print("============================================")
