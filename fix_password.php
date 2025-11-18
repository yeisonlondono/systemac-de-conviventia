<?php
// Script para reparar contraseña de DARWIN
require_once('conexion/conexion.php');

// Generar hash correcto para "1234"
$password = '1234';
$hash = password_hash($password, PASSWORD_DEFAULT);

// Actualizar usando prepared statement
$sql = "UPDATE usuario SET contraseña = ? WHERE usuario = 'DARWIN'";
$stmt = $conexion->prepare($sql);
$stmt->bind_param("s", $hash);

if ($stmt->execute()) {
    echo "<h2>✅ CONTRASEÑA ACTUALIZADA CORRECTAMENTE</h2>";
    echo "<p>Ahora puedes iniciar sesión con:</p>";
    echo "<ul>";
    echo "<li><strong>Usuario:</strong> DARWIN</li>";
    echo "<li><strong>Contraseña:</strong> 1234</li>";
    echo "</ul>";
    echo "<p><a href='index.php'>← Ir al login</a></p>";
} else {
    echo "<h2>❌ ERROR</h2>";
    echo "<p>" . $conexion->error . "</p>";
}

$stmt->close();
$conexion->close();
?>
