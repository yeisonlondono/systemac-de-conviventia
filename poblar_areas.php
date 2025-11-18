<?php
require_once('conexion/conexion.php');

// Obtener áreas únicas desde la tabla bienes
$query = "SELECT DISTINCT ubicacion FROM bienes WHERE ubicacion IS NOT NULL AND ubicacion != '' ORDER BY ubicacion ASC";
$resultado = $conexion->query($query);

echo "<h2>Poblando tabla de áreas...</h2>";

$areas_insertadas = 0;
$areas_duplicadas = 0;

if ($resultado && $resultado->num_rows > 0) {
    while ($row = $resultado->fetch_assoc()) {
        $area = $row['ubicacion'];

        // Insertar área en la tabla areas
        $insert = "INSERT IGNORE INTO areas (nombre_area, estado) VALUES (?, 'ACTIVO')";
        $stmt = $conexion->prepare($insert);
        $stmt->bind_param("s", $area);

        if ($stmt->execute()) {
            if ($stmt->affected_rows > 0) {
                echo "✅ Área insertada: " . htmlspecialchars($area) . "<br>";
                $areas_insertadas++;
            } else {
                $areas_duplicadas++;
            }
        }
        $stmt->close();
    }
}

echo "<hr>";
echo "<h3>Resumen:</h3>";
echo "<ul>";
echo "<li><strong>Áreas insertadas:</strong> $areas_insertadas</li>";
echo "<li><strong>Áreas duplicadas (ignoradas):</strong> $areas_duplicadas</li>";
echo "</ul>";

// Mostrar áreas finales
$query_final = "SELECT nombre_area FROM areas WHERE estado = 'ACTIVO' ORDER BY nombre_area ASC";
$resultado_final = $conexion->query($query_final);

echo "<h3>Áreas disponibles ahora:</h3>";
echo "<ol>";
if ($resultado_final && $resultado_final->num_rows > 0) {
    while ($row = $resultado_final->fetch_assoc()) {
        echo "<li>" . htmlspecialchars($row['nombre_area']) . "</li>";
    }
} else {
    echo "<li>No hay áreas disponibles</li>";
}
echo "</ol>";

echo "<hr>";
echo "<p><a href='formularios/nuevo_registro.php'>→ Ir a Nuevo Registro</a></p>";

$conexion->close();
?>
