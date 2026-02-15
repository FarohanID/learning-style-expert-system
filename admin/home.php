<?php
session_start();

if (!isset($_SESSION['username'])) {
    header("Location: login.php");
    exit();
}

$db_host = 'localhost';
$db_user = 'root';
$db_pass = '';
$db_name = 'sp_gayabelajar';

$conn = mysqli_connect($db_host, $db_user, $db_pass, $db_name);

if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());
}

// Proses pengolahan data (CRUD) akan ditempatkan di sini

?>

<!DOCTYPE html>
<html>
<head>
    <title>Home | Sistem Pakar</title>
    <style>
        body {
            font-family: Arial, sans-serif;
        }

        .container {
            width: 800px;
            margin: 0 auto;
            margin-top: 50px;
        }

        .container a {
            text-decoration: none;
            padding: 5px 10px;
            background-color: #f1f1f1;
            color: #333;
        }

        .container a:hover {
            background-color: #333;
            color: #fff;
        }
		.deskripsi {
            padding-top:50px;
			padding-left:10px;
        }
    </style>
</head>
<body>
    <div class="container">
		<a href="home.php">Beranda</a>
        <a href="pelajar.php">Pelajar</a>
		<a href="pengajar.php">Pengajar</a>
		<a href="pengetahuan.php">Pengetahuan</a>
		<a href="logout.php">Logout</a>
        
        <div class="deskripsi">
		<h3>Selamat Datang!</h3>
			Selamat datang di halaman Admin sistem pakar. Halaman ini memungkinkan Anda untuk membuat akun pelajar, pengajar, dan mengelola nilai CF dari pakar. Silahkan pilih menu "Pelajar" untuk mengelola akun pelajar, pilih menu "Pengajar" untuk mengelola akun pengajar, dan pilih menu "Pengetahuan" untuk mengelola nilai CF pakar.
		</div>
        
    </div>
</body>
</html>
