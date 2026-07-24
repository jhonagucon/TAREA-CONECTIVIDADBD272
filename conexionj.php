<?php
// ============================================================================
// CONEXIÓN DIRECTA A MYSQL (XAMPP / bddeportes - Tienda Deportiva)
// Estudiante: Jonathan Gerson Gutierrez Condori | RU: 1794689
// ============================================================================

$host = "127.0.0.1";
$user = "root";
$password = "";      // Por defecto XAMPP no tiene contraseña
$database = "bddeportes";

// Crear conexión MySQLi
$conn = new mysqli($host, $user, $password, $database);

// Verificar si falló la conexión
if ($conn->connect_error) {
    echo json_encode([
        'status' => 'error',
        'message' => 'Error de conexión a la BD bddeportes: ' . $conn->connect_error
    ]);
    exit;
}

// Configurar codificación de caracteres
$conn->set_charset("utf8mb4");
?>