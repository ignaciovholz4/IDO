<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: DELETE, OPTIONS');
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

    if ($_SERVER['REQUEST_METHOD'] === 'DELETE') {
        $idMarca = isset($_GET['idMarca']) ? $_GET['idMarca'] : null;

        if (!$idMarca) {
            echo json_encode(["error" => "Se requiere proporcionar un ID de marca para eliminarla."]);
            exit;
        }

        // Verificar si hay productos asociados a la marca
        $sqlCheckProducts = "SELECT COUNT(*) FROM productos WHERE idMarca = :idMarca";
        $sentenciaCheckProducts = $conexion->prepare($sqlCheckProducts);
        $sentenciaCheckProducts->bindParam(':idMarca', $idMarca, PDO::PARAM_INT);
        $sentenciaCheckProducts->execute();
        $cantidadProductos = $sentenciaCheckProducts->fetchColumn();

        if ($cantidadProductos > 0) {
            echo json_encode(["error" => "No se puede eliminar la marca porque hay productos asociados a ella."]);
            exit;
        }

        // Eliminar la marca de la base de datos
        $sqlDelete = "DELETE FROM marcas WHERE idMarca = :idMarca";
        $sentenciaDelete = $conexion->prepare($sqlDelete);
        $sentenciaDelete->bindParam(':idMarca', $idMarca, PDO::PARAM_INT);

        if ($sentenciaDelete->execute()) {
            echo json_encode(["mensaje" => "Marca eliminada correctamente"]);
        } else {
            echo json_encode(["error" => "Error al eliminar la marca"]);
        }

        exit;
    }
} catch (PDOException $error) {
    echo json_encode(["error" => "Error de conexión: " . $error->getMessage()]);
}
?>
