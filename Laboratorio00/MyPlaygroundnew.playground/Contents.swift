import Foundation

// 1. INGRESO DE DATOS POR CONSOLA
print("--- SISTEMA DE PRÉSTAMO Y MULTAS ---")

print("Ingrese el título del libro:")
let tituloLibro = readLine() ?? "Libro General"

print("Ingrese el nombre del usuario:")
let nombreUsuario = readLine() ?? "Usuario"

print("Seleccione el tipo de usuario (1: Alumno, 2: Docente, 3: Administrativo):")
let tipoUsuarioOpcion = Int(readLine() ?? "1") ?? 1

print("Ingrese la cantidad de libros solicitados:")
let cantidadLibros = Int(readLine() ?? "1") ?? 1

print("Ingrese los días de retraso:")
let diasRetraso = Int(readLine() ?? "0") ?? 0

print("Ingrese la cantidad de multas anteriores acumuladas:")
let multasAcumuladas = Int(readLine() ?? "0") ?? 0


// 2. CONFIGURACIÓN DE TARIFA BASE SEGÚN TIPO DE USUARIO
var tarifaBaseDia: Double = 0.0
var tipoUsuarioTexto: String = ""

switch tipoUsuarioOpcion {
case 1:
    tarifaBaseDia = 1.50
    tipoUsuarioTexto = "Alumno"
case 2:
    tarifaBaseDia = 2.00
    tipoUsuarioTexto = "Docente"
case 3:
    tarifaBaseDia = 3.00
    tipoUsuarioTexto = "Administrativo"
default:
    tarifaBaseDia = 1.50
    tipoUsuarioTexto = "Alumno (Por defecto)"
}


// 3. CÁLCULO DE MULTA ESCALONADA POR DÍAS
var multaCalculadaPorLibro: Double = 0.0

if diasRetraso >= 2 && diasRetraso <= 3 {
    // Del 2do al 3er día: Tarifa normal por defecto
    multaCalculadaPorLibro = Double(diasRetraso) * tarifaBaseDia
} else if diasRetraso >= 4 && diasRetraso <= 6 {
    // Del 4to al 6to día: 50% adicional (1.5x)
    multaCalculadaPorLibro = Double(diasRetraso) * (tarifaBaseDia * 1.50)
} else if diasRetraso >= 7 {
    // Del 7mo día a más: 100% adicional (2.0x / el doble)
    multaCalculadaPorLibro = Double(diasRetraso) * (tarifaBaseDia * 2.00)
} else {
    // 0 o 1 día (sin mora o no aplica recargo escalonado)
    multaCalculadaPorLibro = 0.0
}

// Multa total considerando cantidad de libros
let multaTotalActual = multaCalculadaPorLibro * Double(cantidadLibros)
