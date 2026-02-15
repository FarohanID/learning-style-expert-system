<?php
session_start();
$db_host = 'localhost';
$db_user = 'root';
$db_pass = '';
$db_name = 'sp_gayabelajar';

$conn = mysqli_connect($db_host, $db_user, $db_pass, $db_name);

if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());
}

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $username = $_POST['username'];
    $password = $_POST['password'];

    $sql = "SELECT * FROM pengajar WHERE username = '$username' AND password = '$password'";
    $result = mysqli_query($conn, $sql);

    if (mysqli_num_rows($result) == 1) {
        $row = mysqli_fetch_assoc($result);
        $_SESSION['id_pengajar'] = $row['id_pengajar']; // Simpan nilai id_pengajar dari database ke dalam session
        $_SESSION['username'] = $row['username'];
        $_SESSION['nama'] = $row['nama'];

        header("Location: home.php");
        exit();
    } else {
        $error_message = "Invalid username or password";
    }
}
?>
