<?php
// ============================================================================
// CONEXIÓN DIRECTA A MYSQL (XAMPP / bdjuegos)
// ============================================================================

$host = "127.0.0.1";
$user = "root";
$password = "";      // Por defecto XAMPP no tiene contraseña
$database = "bdjuegos";

// Crear conexión MySQLi
$conn = new mysqli($host, $user, $password, $database);

// Verificar si falló la conexión
if ($conn->connect_error) {
    echo json_encode([
        'status' => 'error',
        'message' => 'Error de conexión a la Base de Datos: ' . $conn->connect_error
    ]);
    exit;
}

// Configurar codificación de caracteres
$conn->set_charset("utf8mb4");
?>