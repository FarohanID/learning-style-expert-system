<?php
require_once 'config.php';

// Periksa apakah parameter id_pengajar tersedia di POST
if (isset($_POST['id_pengajar'])) {
    $id_pengajar = $_POST['id_pengajar'];
    $username = $_POST['username'];
    $password = $_POST['password'];
    $nama = $_POST['nama'];

    // Perbarui data dengan prepared statements
    $sql_update = "UPDATE pengajar SET username=?, password=?, nama=? WHERE id_pengajar=?";
    $stmt = mysqli_prepare($conn, $sql_update);
    mysqli_stmt_bind_param($stmt, "sssi", $username, $password, $nama, $id_pengajar);
    mysqli_stmt_execute($stmt);

    // Redirect kembali ke halaman "pengajar.php" setelah pembaruan data
    header("Location: pengajar.php");
    exit();
} else {
    // Jika parameter id_pengajar tidak tersedia, kembali ke halaman utama
    header("Location: pengajar.php");
    exit();
}
?>
