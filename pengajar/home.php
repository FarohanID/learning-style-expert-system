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
    <link rel="stylesheet" href="assets/styles.css">
</head>
<body>
    <div class="container">
		<a href="home.php">Beranda</a>
        <a href="konsultasi.php">Konsultasi</a>
        <a href="hasil_konsultasi.php">Lihat Hasil</a>
		<a href="lihat_pelajar.php">Lihat Konsultasi Pelajar</a>
        <a href="logout.php">Logout</a>
        
        <div class="deskripsi">
		<h3>Selamat Datang!</h3>
		Selamat datang di halaman pelajar! Silahkan pilih menu "Konsultasi" untuk memulai, pilih menu "Liihat Hasil" untuk melihat hasil konsultasi.
		</div>
        
    </div>
</body>
</html>
