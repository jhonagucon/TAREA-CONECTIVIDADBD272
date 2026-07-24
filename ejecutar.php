<?php
// Desactivar salida de errores de PHP en pantalla para no corromper el JSON
error_reporting(0);
ini_set('display_errors', 0);
mysqli_report(MYSQLI_REPORT_OFF);

ob_start(); // Iniciar buffer de salida
header('Content-Type: application/json; charset=utf-8');

require_once 'conexionj.php';

$sql = isset($_POST['sql_query']) ? trim($_POST['sql_query']) : '';
$limit = isset($_POST['limit']) ? intval($_POST['limit']) : 50;

if (empty($sql)) {
    ob_end_clean();
    echo json_encode(['status' => 'error', 'message' => 'No se ingresó ninguna consulta SQL.']);
    exit;
}

// LIMPIEZA DE DELIMITADORES: MySQLi en PHP no soporta el comando CLI "DELIMITER"
// Reemplazamos los "DELIMITER //" y los "//" finales para que MySQL no lance error de sintaxis.
$sql_clean = preg_replace('/DELIMITER\s+[^\s]+/i', '', $sql);
$sql_clean = str_replace(['//', '$$'], ';', $sql_clean);

if ($conn->multi_query($sql_clean)) {
    $columns = [];
    $rows = [];
    $affected_rows = 0;
    $is_select = false;

    do {
        if ($result = $conn->store_result()) {
            $is_select = true;
            $columns = [];
            
            // CORRECCIÓN CLAVE: $field->name (flecha para objetos) en lugar del punto
            while ($field = $result->fetch_field()) {
                $columns[] = $field->name;
            }
            
            $count = 0;
            while ($row = $result->fetch_assoc()) {
                $rows[] = $row;
                $count++;
                if ($count >= $limit) break;
            }
            $result->free();
        } else {
            if ($conn->errno) {
                $err = $conn->error;
                ob_end_clean();
                echo json_encode(['status' => 'error', 'message' => 'Error SQL: ' . $err]);
                $conn->close();
                exit;
            }
            $affected_rows += $conn->affected_rows;
        }
    } while ($conn->more_results() && $conn->next_result());

    ob_end_clean(); // Limpiar el buffer para asegurar un JSON puro
    
    if ($is_select) {
        echo json_encode(['status' => 'success_select', 'columns' => $columns, 'rows' => $rows]);
    } else {
        echo json_encode(['status' => 'success_dml', 'affected_rows' => $affected_rows]);
    }
} else {
    $err = $conn->error;
    ob_end_clean();
    echo json_encode(['status' => 'error', 'message' => 'Error SQL: ' . $err]);
}

$conn->close();
?>