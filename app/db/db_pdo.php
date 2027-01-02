<?php
// Cargamos los datos de conexión desde el archivo de configuración local
$config = require __DIR__ . '/../config/config.php';

$host     = $config['db_host'];   // Dirección del servidor
$nombreBD = $config['db_name'];   // Nombre de la BD
$usuario  = $config['db_user'];   // Usuario con acceso a la BD
$password = $config['db_pass'];   // Contraseña del usuario

$dsn = "mysql:host=$host;dbname=$nombreBD;charset=utf8mb4";
$opciones = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION, // Errores como excepciones
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,       // fetch() devuelve arrays asociativos
    PDO::ATTR_EMULATE_PREPARES   => false,                  // Consultas preparadas reales
];

try {
    // Crear conexión
    $conn = new PDO($dsn, $usuario, $password, $opciones);
} catch (PDOException $e) {
    // La conexión falló
    throw new PDOException($e->getMessage(), (int)$e->getCode());
}