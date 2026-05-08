<?php
header("Content-Type: application/json");
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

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
        // Recuperar datos del pedido
        $estado = $_POST['estado'];
        $productos = json_decode($_POST['productos'], true);
        $total = $_POST['total'];
        $nombre = $_POST['nombre'];
        $email = $_POST['email'];
        $telefono = $_POST['telefono'];
        $entrega = $_POST['entrega']; // Nuevo campo para dirección
        $nota = $_POST['nota'];
        $codigo = $_POST['codigo'];
        $pago = $_POST['pago'];
        
        // Validar que los campos no estén vacíos
        if (!empty($estado) && !empty($productos) && !empty($total) && !empty($nombre) && !empty($email) && !empty($telefono) && !empty($entrega)) {
            // Insertar el pedido en la base de datos
            $sqlInsertPedido = "INSERT INTO `pedidos` (estado, productos, total, nombre, email, telefono, entrega, nota, codigo,pago) 
                                VALUES (:estado, :productos, :total, :nombre, :email, :telefono, :entrega, :nota, :codigo,:pago)";
            $stmtPedido = $conexion->prepare($sqlInsertPedido);
            $stmtPedido->bindParam(':estado', $estado);
            $stmtPedido->bindParam(':productos', $_POST['productos']);
            $stmtPedido->bindParam(':total', $total);
            $stmtPedido->bindParam(':nombre', $nombre);
            $stmtPedido->bindParam(':email', $email);
            $stmtPedido->bindParam(':telefono', $telefono);
            $stmtPedido->bindParam(':entrega', $entrega); 
            $stmtPedido->bindParam(':nota', $nota);
            $stmtPedido->bindParam(':codigo', $codigo);
            $stmtPedido->bindParam(':pago', $pago);
            $stmtPedido->execute();

            // Obtener el ID del último pedido insertado
            $lastPedidoId = $conexion->lastInsertId();

            // Respuesta JSON con el mensaje y el ID del nuevo pedido
            echo json_encode([
                "mensaje" => "$nombre tu pedido es el N°$lastPedidoId",
                "idPedido" => $lastPedidoId
            ]);
        } else {
            echo json_encode(["error" => "Por favor, complete todos los campos correctamente"]);
        }
    } else {
        echo json_encode(["error" => "Método no permitido"]);
    }
} catch (PDOException $error) {
    echo json_encode(["error" => "Error de conexión: " . $error->getMessage()]);
}
?>
