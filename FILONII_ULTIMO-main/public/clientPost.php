<?php
header("Content-Type: application/json");
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

// Manejar solicitudes OPTIONS (preflight)
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

// Cargar variables de entorno desde el archivo .env
require __DIR__.'/vendor/autoload.php';
use Dotenv\Dotenv;

$dotenv = Dotenv::createImmutable(__DIR__);
$dotenv->load();

// Obtener los valores de las variables de entorno
$servidor = $_ENV['DB_HOST'] . ':' . $_ENV['DB_PORT'];
$usuario = $_ENV['DB_USER'];
$contrasena = $_ENV['DB_PASS'];
$dbname = $_ENV['DB_NAME'];

try {
    $dsn = "mysql:host=$servidor;dbname=$dbname";
    $conexion = new PDO($dsn, $usuario, $contrasena);
    $conexion->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        // Obtener los datos del formulario
        $nombre = isset($_POST['nombre']) ? trim($_POST['nombre']) : '';
        $apellido = isset($_POST['apellido']) ? trim($_POST['apellido']) : '';
        $email = isset($_POST['email']) ? trim($_POST['email']) : '';
        $telefono = isset($_POST['telefono']) ? trim($_POST['telefono']) : '';
        $mensaje = isset($_POST['mensaje']) ? trim($_POST['mensaje']) : '';

        // Validar que los campos requeridos no estén vacíos
        if (empty($nombre) || empty($apellido) || empty($email) || empty($telefono) || empty($mensaje)) {
            http_response_code(400);
            echo json_encode(["error" => "Los campos nombre, apellido, telefono, email y mensaje son obligatorios"]);
            exit();
        }

        // Validar formato de email
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            http_response_code(400);
            echo json_encode(["error" => "El formato del email no es válido"]);
            exit();
        }

        // Insertar en la base de datos
        $sqlInsert = "INSERT INTO clients (nombre, apellido, email, telefono, mensaje) 
                      VALUES (:nombre, :apellido, :email, :telefono, :mensaje)";
        
        $stmt = $conexion->prepare($sqlInsert);
        $stmt->bindParam(':nombre', $nombre);
        $stmt->bindParam(':apellido', $apellido);
        $stmt->bindParam(':email', $email);
        $stmt->bindParam(':telefono', $telefono);
        $stmt->bindParam(':mensaje', $mensaje);

        if ($stmt->execute()) {
            $lastId = $conexion->lastInsertId();
            
            // Respuesta exitosa
            http_response_code(200);
            echo json_encode([
                "mensaje" => "Mensaje enviado exitosamente",
                "idContacto" => $lastId
            ]);
        } else {
            http_response_code(500);
            echo json_encode(["error" => "Error al guardar el mensaje"]);
        }

    } else {
        http_response_code(405);
        echo json_encode(["error" => "Método no permitido. Use POST"]);
    }

} catch (PDOException $error) {
    http_response_code(500);
    echo json_encode(["error" => "Error de base de datos: " . $error->getMessage()]);
} catch (Exception $error) {
    http_response_code(500);
    echo json_encode(["error" => "Error interno del servidor: " . $error->getMessage()]);
}
?>