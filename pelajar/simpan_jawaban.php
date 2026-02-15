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
    $cf_user = $_POST['cf_user']; // Get the entire CF User array

    // Get user information from the $_SESSION variable
    $id_pelajar = $_SESSION['id_pelajar'];
    $username = $_SESSION['username'];
    $nama = $_SESSION['nama'];
    $kelas = $_SESSION['kelas'];

    // Loop through the submitted data and insert it into the database
    foreach ($cf_user as $id_gayabelajar => $cf_gaya) {
        foreach ($cf_gaya as $id_karakteristik => $nilai_cf_user) {
            // Prepare the data for insertion
            $id_gayabelajar = mysqli_real_escape_string($conn, $id_gayabelajar);
            $id_karakteristik = mysqli_real_escape_string($conn, $id_karakteristik);
            $nilai_cf_user = (float) $nilai_cf_user; // Convert to float

            // Insert data into the database
            $sql = "INSERT INTO konsultasipelajar (id_pelajar, username, nama, kelas, id_gayabelajar, id_karakteristik, nilai_cf_user, nilai_cf_total) VALUES ($id_pelajar, '$username', '$nama', '$kelas', $id_gayabelajar, $id_karakteristik, $nilai_cf_user, 0)";
            mysqli_query($conn, $sql);
        }
    }

    header("Location: hasil_konsultasi.php");
    exit();
}
?>
