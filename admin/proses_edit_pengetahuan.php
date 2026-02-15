<?php
require_once 'config.php';

// Periksa apakah parameter id_karakteristik tersedia di POST
if (isset($_POST['id_karakteristik'])) {
    $id_gayabelajar = $_POST['id_gayabelajar'];
    $id_karakteristik = $_POST['id_karakteristik'];
    $nilai_cf_pakar = $_POST['nilai_cf_pakar'];

    // Perbarui data dengan prepared statements
    $sql_update = "UPDATE aturan SET id_gayabelajar=?, nilai_cf_pakar=? WHERE id_karakteristik=?";
    $stmt = mysqli_prepare($conn, $sql_update);
    mysqli_stmt_bind_param($stmt, "isd", $id_gayabelajar, $nilai_cf_pakar, $id_karakteristik);
    mysqli_stmt_execute($stmt);

    // Redirect kembali ke halaman "pengetahuan.php" setelah pembaruan data
    header("Location: pengetahuan.php");
    exit();
} else {
    // Jika parameter id_karakteristik tidak tersedia, kembali ke halaman utama
    header("Location: pengetahuan.php");
    exit();
}
?>
