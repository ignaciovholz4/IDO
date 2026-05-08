<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: PUT, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

// Manejo de solicitudes OPTIONS
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    exit;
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

    if ($_SERVER['REQUEST_METHOD'] === 'PUT') {
        $idMarca = isset($_GET['idMarca']) ? $_GET['idMarca'] : null;
        $data = json_decode(file_get_contents("php://input"), true);
        $nuevaMarca = isset($data['marca']) ? $data['marca'] : null;

        if (!$idMarca || !$nuevaMarca) {
            echo json_encode(["error" => "Se requiere proporcionar un ID de marca y un nuevo nombre de marca para actualizarla."]);
            exit;
        }

        // Actualizar la marca en la base de datos
        $sqlUpdate = "UPDATE marcas SET nombre = :nombre WHERE idMarca = :idMarca";
        $sentenciaUpdate = $conexion->prepare($sqlUpdate);
        $sentenciaUpdate->bindParam(':nombre', $nuevaMarca);
        $sentenciaUpdate->bindParam(':idMarca', $idMarca, PDO::PARAM_INT);

        if ($sentenciaUpdate->execute()) {
            echo json_encode(["mensaje" => "Marca actualizada correctamente"]);
        } else {
            echo json_encode(["error" => "Error al actualizar la marca: " . implode(", ", $sentenciaUpdate->errorInfo())]);
        }

        exit;
    }
} catch (PDOException $error) {
    echo json_encode(["error" => "Error de conexión: " . $error->getMessage()]);
}
?>
