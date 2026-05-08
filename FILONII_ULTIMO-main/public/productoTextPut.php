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
$mensaje = "";

try {
    $dsn = "mysql:host=$servidor;dbname=$dbname";
    $conexion = new PDO($dsn, $usuario, $contrasena);
    $conexion->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    if ($_SERVER['REQUEST_METHOD'] === 'PUT') {
        $idProducto = isset($_REQUEST['idProducto']) ? $_REQUEST['idProducto'] : null;
        $data = json_decode(file_get_contents("php://input"), true);
    
        $nuevaDescripcion = isset($data['nuevaDescripcion']) ? $data['nuevaDescripcion'] : null;
        $nuevoTitulo = isset($data['nuevoTitulo']) ? $data['nuevoTitulo'] : null;
        $nuevaCategoria = isset($data['nuevaCategoria']) ? $data['nuevaCategoria'] : null;
        $nuevoPrecio = isset($data['nuevoPrecio']) ? $data['nuevoPrecio'] : null;
        $masVendido = isset($data['masVendido']) ? $data['masVendido'] : null;
        
        // Nuevos campos agregados
        $nuevoAnio = isset($data['nuevoAnio']) ? $data['nuevoAnio'] : null;
        $nuevaTransmision = isset($data['nuevaTransmision']) ? $data['nuevaTransmision'] : null;
        $nuevoCombustible = isset($data['nuevoCombustible']) ? $data['nuevoCombustible'] : null;
        $nuevaMarca = isset($data['nuevaMarca']) ? $data['nuevaMarca'] : null;
        
        // Agregar campos del 1 al 10 como items
        $item1 = isset($data['item1']) ? $data['item1'] : null;
        $item2 = isset($data['item2']) ? $data['item2'] : null;
        $item3 = isset($data['item3']) ? $data['item3'] : null;
        $item4 = isset($data['item4']) ? $data['item4'] : null;
        $item5 = isset($data['item5']) ? $data['item5'] : null;
        $item6 = isset($data['item6']) ? $data['item6'] : null;
        $item7 = isset($data['item7']) ? $data['item7'] : null;
        $item8 = isset($data['item8']) ? $data['item8'] : null;
        $item9 = isset($data['item9']) ? $data['item9'] : null;
        $item10 = isset($data['item10']) ? $data['item10'] : null;
        $precioAnterior = isset($data['precioAnterior']) ? $data['precioAnterior'] : null;
        $stock = isset($data['stock']) ? $data['stock'] : null;

        $engine = $data['engine'] ?? null;
        $width = $data['width'] ?? null;
        $cooling = $data['cooling'] ?? null;
        $height = $data['height'] ?? null;
        $fuel = $data['fuel'] ?? null;
        $seatHeight = $data['seatHeight'] ?? null;
        $displacement = $data['displacement'] ?? null;
        $frontWheel = $data['frontWheel'] ?? null;
        $maxPower = $data['maxPower'] ?? null;
        $rearWheel = $data['rearWheel'] ?? null;

        $maxSpeed = $data['maxSpeed'] ?? null;
        $frontBrake = $data['frontBrake'] ?? null;
        $rearBrake = $data['rearBrake'] ?? null;
        $starter = $data['starter'] ?? null;
        $tank = $data['tank'] ?? null;
        $weight = $data['weight'] ?? null;
        $alarm = $data['alarm'] ?? null;
        $length = $data['length'] ?? null;
        $warranty = $data['warranty'] ?? null;
        $isMotorcycle = $data['isMotorcycle'] ?? null;


 
        if (empty($nuevaCategoria)) {
            $sqlSelect = "SELECT idCategoria FROM productos WHERE idProducto = :idProducto";
            $stmt = $conexion->prepare($sqlSelect);
            $stmt->bindParam(':idProducto', $idProducto, PDO::PARAM_INT);
            $stmt->execute();
            $row = $stmt->fetch(PDO::FETCH_ASSOC);
            $nuevaCategoria = $row['idCategoria'];
        }

        $sqlUpdate = "UPDATE productos SET 
            descripcion = :descripcion, 
            titulo = :titulo, 
            idCategoria = :idCategoria, 
            precio = :precio, 
            masVendido = :masVendido,
            anio = :anio,
            transmision = :transmision,
            combustible = :combustible,
            idMarca = :idMarca,
            item1 = :item1, 
            item2 = :item2, 
            item3 = :item3, 
            item4 = :item4, 
            item5 = :item5, 
            item6 = :item6, 
            item7 = :item7, 
            item8 = :item8, 
            item9 = :item9, 
            item10 = :item10, 
            precioAnterior = :precioAnterior, 
            stock = :stock,
            engine = :engine,
            width = :width,
            cooling = :cooling,
            height = :height,
            fuel = :fuel,
            seatHeight = :seatHeight,
            displacement = :displacement,
            frontWheel = :frontWheel,
            maxPower = :maxPower,
            rearWheel = :rearWheel,
            maxSpeed = :maxSpeed,
            frontBrake = :frontBrake,
            rearBrake = :rearBrake,
            starter = :starter,
            tank = :tank,
            weight = :weight,
            alarm = :alarm,
            length = :length,
            warranty = :warranty,
            isMotorcycle = :isMotorcycle
            WHERE idProducto = :idProducto";
            
        $sentenciaUpdate = $conexion->prepare($sqlUpdate);
        $sentenciaUpdate->bindParam(':descripcion', $nuevaDescripcion);
        $sentenciaUpdate->bindParam(':titulo', $nuevoTitulo);
        $sentenciaUpdate->bindParam(':idCategoria', $nuevaCategoria); 
        $sentenciaUpdate->bindParam(':precio', $nuevoPrecio);
        $sentenciaUpdate->bindParam(':masVendido', $masVendido);
        
        // Bind de los nuevos parámetros
        $sentenciaUpdate->bindParam(':anio', $nuevoAnio);
        $sentenciaUpdate->bindParam(':transmision', $nuevaTransmision);
        $sentenciaUpdate->bindParam(':combustible', $nuevoCombustible);
        $sentenciaUpdate->bindParam(':idMarca', $nuevaMarca);
        
        $sentenciaUpdate->bindParam(':item1', $item1); 
        $sentenciaUpdate->bindParam(':item2', $item2); 
        $sentenciaUpdate->bindParam(':item3', $item3); 
        $sentenciaUpdate->bindParam(':item4', $item4); 
        $sentenciaUpdate->bindParam(':item5', $item5); 
        $sentenciaUpdate->bindParam(':item6', $item6); 
        $sentenciaUpdate->bindParam(':item7', $item7); 
        $sentenciaUpdate->bindParam(':item8', $item8); 
        $sentenciaUpdate->bindParam(':item9', $item9); 
        $sentenciaUpdate->bindParam(':item10', $item10);  
        $sentenciaUpdate->bindParam(':precioAnterior', $precioAnterior);  
        $sentenciaUpdate->bindParam(':stock', $stock);  
        $sentenciaUpdate->bindParam(':idProducto', $idProducto, PDO::PARAM_INT);
        // new fields binding
        $sentenciaUpdate->bindParam(':engine', $engine);
        $sentenciaUpdate->bindParam(':width', $width);
        $sentenciaUpdate->bindParam(':cooling', $cooling);
        $sentenciaUpdate->bindParam(':height', $height);
        $sentenciaUpdate->bindParam(':fuel', $fuel);
        $sentenciaUpdate->bindParam(':seatHeight', $seatHeight);
        $sentenciaUpdate->bindParam(':displacement', $displacement);
        $sentenciaUpdate->bindParam(':frontWheel', $frontWheel);
        $sentenciaUpdate->bindParam(':maxPower', $maxPower);
        $sentenciaUpdate->bindParam(':rearWheel', $rearWheel);
        $sentenciaUpdate->bindParam(':maxSpeed', $maxSpeed);
        $sentenciaUpdate->bindParam(':frontBrake', $frontBrake);
        $sentenciaUpdate->bindParam(':rearBrake', $rearBrake);
        $sentenciaUpdate->bindParam(':starter', $starter);
        $sentenciaUpdate->bindParam(':tank', $tank);
        $sentenciaUpdate->bindParam(':weight', $weight);
        $sentenciaUpdate->bindParam(':alarm', $alarm);
        $sentenciaUpdate->bindParam(':length', $length);
        $sentenciaUpdate->bindParam(':warranty', $warranty);
        $sentenciaUpdate->bindParam(':isMotorcycle', $isMotorcycle, PDO::PARAM_INT);

        if ($sentenciaUpdate->execute()) {
            echo json_encode(["mensaje" => "Producto actualizado correctamente"]);
        } else {
            echo json_encode(["error" => "Error al actualizar el producto: " . implode(", ", $sentenciaUpdate->errorInfo())]);
        }
        exit;
    }
} catch (PDOException $error) {
    echo json_encode(["error" => "Error de conexión: " . $error->getMessage()]);
}
?>