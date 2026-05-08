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
$rutaweb = $_ENV['RUTA_WEB'];
$mensaje = "";


try {
    $dsn = "mysql:host=$servidor;dbname=$dbname";
    $conexion = new PDO($dsn, $usuario, $contrasena);
    $conexion->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        $descripcion = $_POST['descripcion'];
        $titulo = $_POST['titulo'];
        $precio = $_POST['precio'];
        $idCategoria = $_POST['idCategoria'];
        $masVendido = $_POST['masVendido'];
        $kilometros = $_POST['kilometros'];
        $anio = $_POST['anio'];
        $transmision = $_POST['transmision'];
        $combustible = $_POST['combustible'];
        $idMarca = $_POST['idMarca'];
        $item1 = $_POST['item1'];
        $item2 = $_POST['item2'];
        $item3 = $_POST['item3'];
        $item4 = $_POST['item4'];
        $item5 = $_POST['item5'];
        $item6 = $_POST['item6'];
        $item7 = $_POST['item7'];
        $item8 = $_POST['item8'];
        $item9 = $_POST['item9'];
        $item10 = $_POST['item10'];
        $precioAnterior = $_POST['precioAnterior'];
        $stock = $_POST['stock'];

        $engine = $_POST['engine'];
        $width = $_POST['width'];
        $cooling = $_POST['cooling'];
        $height = $_POST['height'];
        $fuel = $_POST['fuel'];
        $seatHeight = $_POST['seatHeight'];
        $displacement = $_POST['displacement'];
        $frontWheel = $_POST['frontWheel'];
        $maxPower = $_POST['maxPower'];
        $rearWheel = $_POST['rearWheel'];

        $maxSpeed = $_POST['maxSpeed'];
        $frontBrake = $_POST['frontBrake'];
        $rearBrake = $_POST['rearBrake'];
        $starter = $_POST['starter'];
        $tank = $_POST['tank'];
        $weight = $_POST['weight'];
        $alarm = $_POST['alarm'];
        $length = $_POST['length'];
        $warranty = $_POST['warranty'];
        $isMotorcycle = $_POST['isMotorcycle'];

        if (!empty($titulo) && !empty($precio) &&  !empty($idCategoria) &&  !empty($masVendido) &&  !empty($stock) ) {

            // Verificar si se enviaron imágenes
            $imagenesPresentes = isset($_FILES['imagen1']) || isset($_FILES['imagen2']) || isset($_FILES['imagen3']) || isset($_FILES['imagen4']) || isset($_FILES['imagen5']);

            if ($imagenesPresentes) {

                // Crear carpeta para imágenes si no existe
                $carpetaImagenes = './imagenes_productos';
                if (!file_exists($carpetaImagenes)) {
                    mkdir($carpetaImagenes, 0777, true);
                }

                // Inicializar rutas de imágenes
                $rutaImagenCompleta = '';
                $rutaImagen2Completa = '';
                $rutaImagen3Completa = '';
                $rutaImagen4Completa = '';
                $rutaImagen5Completa = '';

                // Subir imágenes si están presentes
                if (isset($_FILES['imagen1']) && $_FILES['imagen1']['error'] === UPLOAD_ERR_OK) {
                    $nombreImagen = $_FILES['imagen1']['name'];
                    $rutaImagen = $carpetaImagenes . '/' . $nombreImagen;
                    move_uploaded_file($_FILES['imagen1']['tmp_name'], $rutaImagen);
                    $rutaImagenCompleta = $rutaweb . $rutaImagen;
                }

                if (isset($_FILES['imagen2']) && $_FILES['imagen2']['error'] === UPLOAD_ERR_OK) {
                    $nombreImagen2 = $_FILES['imagen2']['name'];
                    $rutaImagen2 = $carpetaImagenes . '/' . $nombreImagen2;
                    move_uploaded_file($_FILES['imagen2']['tmp_name'], $rutaImagen2);
                    $rutaImagen2Completa = $rutaweb . $rutaImagen2;
                }

                if (isset($_FILES['imagen3']) && $_FILES['imagen3']['error'] === UPLOAD_ERR_OK) {
                    $nombreImagen3 = $_FILES['imagen3']['name'];
                    $rutaImagen3 = $carpetaImagenes . '/' . $nombreImagen3;
                    move_uploaded_file($_FILES['imagen3']['tmp_name'], $rutaImagen3);
                    $rutaImagen3Completa = $rutaweb . $rutaImagen3;
                }

                if (isset($_FILES['imagen4']) && $_FILES['imagen4']['error'] === UPLOAD_ERR_OK) {
                    $nombreImagen4 = $_FILES['imagen4']['name'];
                    $rutaImagen4 = $carpetaImagenes . '/' . $nombreImagen4;
                    move_uploaded_file($_FILES['imagen4']['tmp_name'], $rutaImagen4);
                    $rutaImagen4Completa = $rutaweb . $rutaImagen4;
                }

                if (isset($_FILES['imagen5']) && $_FILES['imagen5']['error'] === UPLOAD_ERR_OK) {
                    $nombreImagen5 = $_FILES['imagen5']['name'];
                    $rutaImagen5 = $carpetaImagenes . '/' . $nombreImagen5;
                    move_uploaded_file($_FILES['imagen5']['tmp_name'], $rutaImagen5);
                    $rutaImagen5Completa = $rutaweb . $rutaImagen5;
                }

                // Verificar que al menos una imagen esté presente
                if ($rutaImagenCompleta === '' && $rutaImagen2Completa === '' && $rutaImagen3Completa === '' && $rutaImagen4Completa === '' && $rutaImagen5Completa === '') {
                    echo json_encode(["error" => "Debe seleccionar al menos una imagen"]);
                    exit;
                }

                // Almacenar enlaces completos en la base de datos
                $sqlInsert = "INSERT INTO `productos` (descripcion, titulo, precio, idCategoria, masVendido, imagen1, imagen2 , imagen3, imagen4, imagen5,
                 item1, item2, item3, item4, item5, item6, item7, item8, item9, item10,precioAnterior,stock,kilometros,anio,transmision,combustible,idMarca, engine, 
                 width, cooling, height, seatHeight, displacement, frontWheel, maxPower, rearWheel, maxSpeed, frontBrake, rearBrake, starter, tank, weight, alarm, length, warranty, fuel, isMotorcycle) 
                 VALUES (:descripcion, :titulo, :precio, :idCategoria, :masVendido, :imagen1, :imagen2, :imagen3 , :imagen4, :imagen5,
                 :item1, :item2, :item3, :item4, :item5, :item6, :item7, :item8, :item9, :item10, :precioAnterior, :stock, :kilometros, :anio, :transmision, :combustible, :idMarca, :engine, 
                 :width, :cooling, :height, :seatHeight, :displacement, :frontWheel, :maxPower, :rearWheel, :maxSpeed, :frontBrake, :rearBrake, :starter, :tank, :weight, :alarm, :length, :warranty, :fuel, :isMotorcycle
                )";

                $stmt = $conexion->prepare($sqlInsert);
                $stmt->bindParam(':descripcion', $descripcion);
                $stmt->bindParam(':titulo', $titulo);
                $stmt->bindParam(':precio', $precio);
                $stmt->bindParam(':idCategoria', $idCategoria);
                $stmt->bindParam(':masVendido', $masVendido);
                $stmt->bindParam(':imagen1', $rutaImagenCompleta);
                $stmt->bindParam(':imagen2', $rutaImagen2Completa);
                $stmt->bindParam(':imagen3', $rutaImagen3Completa);
                $stmt->bindParam(':imagen4', $rutaImagen4Completa);
                $stmt->bindParam(':imagen5', $rutaImagen5Completa);
                $stmt->bindParam(':item1', $item1);
                $stmt->bindParam(':item2', $item2);
                $stmt->bindParam(':item3', $item3);
                $stmt->bindParam(':item4', $item4);
                $stmt->bindParam(':item5', $item5);
                $stmt->bindParam(':item6', $item6);
                $stmt->bindParam(':item7', $item7);
                $stmt->bindParam(':item8', $item8);
                $stmt->bindParam(':item9', $item9);
                $stmt->bindParam(':item10', $item10);
                $stmt->bindParam(':precioAnterior', $precioAnterior);
                $stmt->bindParam(':stock', $stock);
                $stmt->bindParam(':kilometros', $kilometros);
                $stmt->bindParam(':anio', $anio);
                $stmt->bindParam(':transmision', $transmision);
                $stmt->bindParam(':combustible', $combustible);
                $stmt->bindParam(':idMarca', $idMarca);
                $stmt->bindParam(':engine', $engine);
                $stmt->bindParam(':width', $width);
                $stmt->bindParam(':cooling', $cooling);
                $stmt->bindParam(':height', $height);
                $stmt->bindParam(':seatHeight', $seatHeight);
                $stmt->bindParam(':displacement', $displacement);
                $stmt->bindParam(':frontWheel', $frontWheel);
                $stmt->bindParam(':maxPower', $maxPower);
                $stmt->bindParam(':rearWheel', $rearWheel);
                $stmt->bindParam(':maxSpeed', $maxSpeed);
                $stmt->bindParam(':frontBrake', $frontBrake);
                $stmt->bindParam(':rearBrake', $rearBrake);
                $stmt->bindParam(':starter', $starter);
                $stmt->bindParam(':tank', $tank);
                $stmt->bindParam(':weight', $weight);
                $stmt->bindParam(':alarm', $alarm);
                $stmt->bindParam(':length', $length);
                $stmt->bindParam(':warranty', $warranty);
                $stmt->bindParam(':fuel', $fuel);
                $stmt->bindParam(':isMotorcycle', $isMotorcycle);
                $stmt->execute();

                // Obtener el ID de la última inserción
                $lastId = $conexion->lastInsertId();

                // Obtener la fecha de creación actualizada
                $sqlSelect = "SELECT createdAt FROM `productos` WHERE idProducto = :lastId";
                $stmtSelect = $conexion->prepare($sqlSelect);
                $stmtSelect->bindParam(':lastId', $lastId);
                $stmtSelect->execute();
                $createdAt = $stmtSelect->fetchColumn();

                // Respuesta JSON con enlaces de las imágenes y fecha de creación
                echo json_encode([
                    "mensaje" => "producto creado exitosamente",
                    "imagen1" => $rutaImagenCompleta,
                    "imagen2" => $rutaImagen2Completa,
                    "imagen3" => $rutaImagen3Completa,
                    "imagen4" => $rutaImagen4Completa,
                    "imagen5" => $rutaImagen5Completa,
                    "createdAt" => $createdAt
                ]);
            } else {
                echo json_encode(["error" => "Debe seleccionar al menos una imagen"]);
            }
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
