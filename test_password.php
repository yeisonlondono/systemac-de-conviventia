<?php
// Script temporal para verificar/regenerar contraseñas

require_once('conexion/conexion.php');

// Obtener el hash actual de DARWIN
$sql = "SELECT usuario, contraseña, contrasena_original FROM usuario WHERE usuario = 'DARWIN'";
$result = $conexion->query($sql);

if ($result && $row = $result->fetch_assoc()) {
    echo "Usuario: " . $row['usuario'] . "<br>";
    echo "Contraseña original: " . $row['contrasena_original'] . "<br>";
    echo "Hash actual: " . $row['contraseña'] . "<br><br>";

    // Verificar si el hash actual funciona con "1234"
    if (password_verify('1234', $row['contraseña'])) {
        echo "✅ El hash actual es válido para '1234'<br>";
    } else {
        echo "❌ El hash actual NO funciona con '1234'<br>";
        echo "Generando nuevo hash...<br>";

        // Generar nuevo hash
        $nuevo_hash = password_hash('1234', PASSWORD_DEFAULT);
        echo "Nuevo hash: " . $nuevo_hash . "<br><br>";

        // Actualizar en la base de datos
        $update_sql = "UPDATE usuario SET contraseña = ? WHERE usuario = 'DARWIN'";
        $stmt = $conexion->prepare($update_sql);
        $stmt->bind_param("s", $nuevo_hash);

        if ($stmt->execute()) {
            echo "✅ Contraseña actualizada correctamente<br>";
            echo "Ahora puedes iniciar sesión con:<br>";
            echo "Usuario: DARWIN<br>";
            echo "Contraseña: 1234<br>";
        } else {
            echo "❌ Error al actualizar: " . $conexion->error;
        }
        $stmt->close();
    }
} else {
    echo "❌ No se encontró el usuario DARWIN";
}

$conexion->close();
?>
