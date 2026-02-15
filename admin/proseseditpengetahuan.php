<?php
require_once 'config.php';

// Periksa apakah parameter id_gayabelajar tersedia di POST
if (isset($_POST['id_gayabelajar'])) {
    $id_gayabelajar = $_POST['id_gayabelajar'];
    $username = $_POST['username'];
    $password = $_POST['password'];
    $nama = $_POST['nama'];
    $kelas = $_POST['kelas'];

    // Perbarui data dengan prepared statements
    $sql_update = "UPDATE pengetahuan SET username=?, password=?, nama=?, kelas=? WHERE id_gayabelajar=?";
    $stmt = mysqli_prepare($conn, $sql_update);
    mysqli_stmt_bind_param($stmt, "ssssi", $username, $password, $nama, $kelas, $id_gayabelajar);
    mysqli_stmt_execute($stmt);

    // Redirect kembali ke halaman "pelajar.php" setelah pembaruan data
    header("Location: pengetahuan.php");
    exit();
} else {
    // Jika parameter id_gayabelajar tidak tersedia, kembali ke halaman utama
    header("Location: pengetahuan.php");
    exit();
}