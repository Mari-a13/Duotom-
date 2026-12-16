<?php
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $servername = "localhost";
    $username = "root";
    $password = "";
    $dbname = "duotomi_mari";

    $conn = new mysqli($servername, $username, $password, $dbname);
    $conn->set_charset("utf8mb4");

    if ($conn->connect_error) {
        die("Conexion fallida: " . $conn->connect_error);
    }

    $email = trim($_POST['email'] ?? '');
    $pass = trim($_POST['contrasena'] ?? '');

    $stmt = $conn->prepare("SELECT * FROM usuario WHERE email = ? AND contrasena = ?");
    $stmt->bind_param("ss", $email, $pass);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows > 0) {
       session_start();
           // ... después de validar correo y contraseña en tu base de datos ...
    $_SESSION['usuario_id'] = $usuario['id'];
    $_SESSION['email'] = $usuario['email'];
    header("Location: index.html"); // O perfil.html
    exit();
    } else {
        echo "<script>alert('Usuario no encontrado'); window.location.href='login.html';</script>";
    }

    $stmt->close();
    $conn->close();
} else {
    header("Location: login.html");
    exit();
}

?>

