<?php
require_once 'config.php';

// Periksa apakah parameter id tersedia di URL
if (isset($_GET['id_pelajar'])) {
    $id_pelajar = $_GET['id_pelajar'];

    // Hapus data pengguna berdasarkan id
    $sql = "DELETE FROM pelajar WHERE id_pelajar = $id_pelajar";
    mysqli_query($conn, $sql);

    // Redirect kembali ke halaman utama setelah penghapusan data
    header("Location: pelajar.php");
    exit();
} else {
    // Jika parameter id tidak tersedia, kembali ke halaman utama
    header("Location: pelajar.php");
    exit();
}
?>
