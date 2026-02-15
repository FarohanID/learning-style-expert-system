<?php
require_once 'config.php';

// Periksa apakah parameter id tersedia di URL
if (isset($_GET['id_pengajar'])) {
    $id_pengajar = $_GET['id_pengajar'];

    // Hapus data pengguna berdasarkan id
    $sql = "DELETE FROM pengajar WHERE id_pengajar = $id_pengajar";
    mysqli_query($conn, $sql);

    // Redirect kembali ke halaman utama setelah penghapusan data
    header("Location: pengajar.php");
    exit();
} else {
    // Jika parameter id tidak tersedia, kembali ke halaman utama
    header("Location: pengajar.php");
    exit();
}
?>
