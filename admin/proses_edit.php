<?php
require_once 'config.php';

// Periksa apakah parameter id_pelajar tersedia di POST
if (isset($_POST['id_pelajar'])) {
    $id_pelajar = $_POST['id_pelajar'];
    $username = $_POST['username'];
    $password = $_POST['password'];
    $nama = $_POST['nama'];
    $kelas = $_POST['kelas'];

    // Perbarui data dengan prepared statements
    $sql_update = "UPDATE pelajar SET username=?, password=?, nama=?, kelas=? WHERE id_pelajar=?";
    $stmt = mysqli_prepare($conn, $sql_update);
    mysqli_stmt_bind_param($stmt, "ssssi", $username, $password, $nama, $kelas, $id_pelajar);
    mysqli_stmt_execute($stmt);

    // Redirect kembali ke halaman "pelajar.php" setelah pembaruan data
    header("Location: pelajar.php");
    exit();
} else {
    // Jika parameter id_pelajar tidak tersedia, kembali ke halaman utama
    header("Location: pelajar.php");
    exit();
}