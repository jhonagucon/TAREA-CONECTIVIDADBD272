<?php
header('Content-Type: application/json; charset=utf-8');

// Conexión centralizada a MySQL vía conexionj.php
require_once 'conexionj.php';

$anio = isset($_GET['anio']) ? $_GET['anio'] : 'ALL';

$sql = "SELECT j.id_juego, j.titulo, j.anio, j.genero, j.desarrollador, j.puntuacion_metacritic, j.clasificacion_esrb, j.precio_lanzamiento, IFNULL(fn_estado_goty_juego(j.id_juego), 'Registrado') AS estado_goty 
        FROM juegos j WHERE 1=1";

if ($anio !== 'ALL' && is_numeric($anio)) {
    $sql .= " AND j.anio = " . intval($anio);
}

$sql .= " ORDER BY j.puntuacion_metacritic DESC LIMIT 50;";

$result = $conn->query($sql);
$juegos = [];

if ($result) {
    while ($row = $result->fetch_assoc()) {
        $juegos[] = $row;
    }
    echo json_encode(['status' => 'success', 'data' => $juegos]);
} else {
    echo json_encode(['status' => 'error', 'message' => $conn->error]);
}

$conn->close();
?>
