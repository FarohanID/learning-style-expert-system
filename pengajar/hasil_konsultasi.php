<?php
// Memulai sesi
session_start();

// Informasi koneksi database
$db_host = 'localhost';
$db_user = 'root';
$db_pass = '';
$db_name = 'sp_gayabelajar';

// Membuat koneksi ke database
$conn = mysqli_connect($db_host, $db_user, $db_pass, $db_name);

if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());
}

// Mendapatkan informasi pengguna dari variabel $_SESSION
$id_pengajar = $_SESSION['id_pengajar'];
$username = $_SESSION['username'];
$nama = $_SESSION['nama'];

// Mengambil data konsultasi individu
$sql_consultation = "SELECT g.gayabelajar, k.karakteristik, ksp.nilai_cf_user, a.nilai_cf_pakar, ksp.id_karakteristik
                    FROM konsultasipengajar ksp
                    INNER JOIN gayabelajar g ON ksp.id_gayabelajar = g.id_gayabelajar
                    INNER JOIN karakteristik k ON ksp.id_karakteristik = k.id_karakteristik
                    INNER JOIN aturan a ON ksp.id_karakteristik = a.id_karakteristik
                    WHERE ksp.id_pengajar = $id_pengajar";
$result_consultation = mysqli_query($conn, $sql_consultation);

// Menghitung CF baru dengan menggabungkan CF pengguna dan CF pakar berdasarkan id_karakteristik
$sql_combined_cf = "SELECT ksp.id_karakteristik, 
                           ksp.nilai_cf_user + a.nilai_cf_pakar * (1 - ksp.nilai_cf_user) AS combined_cf
                    FROM konsultasipengajar ksp
                    INNER JOIN aturan a ON ksp.id_karakteristik = a.id_karakteristik
                    WHERE ksp.id_pengajar = $id_pengajar";
$result_combined_cf = mysqli_query($conn, $sql_combined_cf);

// Menyimpan nilai CF yang digabungkan dalam array asosiatif untuk pengambilan yang mudah
$combined_cf_by_karakteristik = array();
while ($row_combined_cf = mysqli_fetch_assoc($result_combined_cf)) {
    $combined_cf_by_karakteristik[$row_combined_cf['id_karakteristik']] = $row_combined_cf['combined_cf'];
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Hasil Konsultasi | Sistem Pakar</title>
    <link rel="stylesheet" href="assets/styles.css">
</head>
<body>
    <div class="container">
        <a href="home.php">Beranda</a>
        <a href="konsultasi.php">Konsultasi</a>
        <a href="hasil_konsultasi.php">Lihat Hasil</a>
		<a href="lihat_pelajar.php">Lihat Konsultasi Pelajar</a>
        <a href="logout.php">Logout</a>
        <h2>Hasil Konsultasi</h2>
        <p><strong>Nama:</strong> <?php echo $nama; ?></p>

        <h3>Data Konsultasi</h3>
        <table>
            <tr>
                <th>No</th>
                <th>Gaya Belajar</th>
                <th>Karakteristik</th>
                <th>CF User</th>
                <th>CF Pakar</th>
                <th>CF</th>
            </tr>
            <?php
            $no = 1;
            while ($row_consultation = mysqli_fetch_assoc($result_consultation)) {
                $id_karakteristik = $row_consultation['id_karakteristik'];
                $nilai_cf_user = $row_consultation['nilai_cf_user'];
                $nilai_cf_pakar = $row_consultation['nilai_cf_pakar'];
                $nilai_cf_total = $combined_cf_by_karakteristik[$id_karakteristik];

                // Menampilkan baris data konsultasi dalam tabel
                echo "<tr>
                          <td>$no</td>
                          <td>{$row_consultation['gayabelajar']}</td>
                          <td>{$row_consultation['karakteristik']}</td>
                          <td>" . number_format($nilai_cf_user, 1) . "</td>
                          <td>" . number_format($nilai_cf_pakar, 1) . "</td>
                          <td>" . number_format($nilai_cf_total, 2) . "</td>
                      </tr>";
                $no++;
            }
            ?>
        </table>

        <!-- Bagian Tabel Kesimpulan -->
        <h3>Kesimpulan</h3>
        <table>
            <tr>
                <th>Gaya Belajar</th>
                <th>Nilai Total CF (User + Pakar)</th>
            </tr>
            <?php
            $gaya_belajar = array("Visual", "Auditori", "Kinestetik");
            $highest_total_cf = 0; // Inisialisasi nilai total CF tertinggi
            $selected_gaya = ""; // Gaya belajar dengan total CF tertinggi
            
            foreach ($gaya_belajar as $gaya) {
                $sql_total_cf = "SELECT SUM(ksp.nilai_cf_user + a.nilai_cf_pakar * (1 - ksp.nilai_cf_user)) AS total_cf
                                 FROM konsultasipengajar ksp
                                 INNER JOIN aturan a ON ksp.id_karakteristik = a.id_karakteristik
                                 INNER JOIN gayabelajar g ON ksp.id_gayabelajar = g.id_gayabelajar
                                 WHERE ksp.id_pengajar = $id_pengajar AND g.gayabelajar = '$gaya'";
                $result_total_cf = mysqli_query($conn, $sql_total_cf);
                
                if ($result_total_cf) {
                    $row_total_cf = mysqli_fetch_assoc($result_total_cf);
                    $total_cf = $row_total_cf['total_cf'];
                    
                    // Menampilkan kesimpulan dalam tabel
                    echo "<tr>
                              <td>$gaya</td>
                              <td>" . number_format($total_cf, 2) . "</td>
                          </tr>";
                    
                    // Mencari gaya belajar dengan total CF tertinggi
                    if ($total_cf > $highest_total_cf) {
                        $highest_total_cf = $total_cf;
                        $selected_gaya = $gaya;
                    }
                } else {
                    echo "<tr><td colspan='2'>Tidak ada data konsultasi untuk gaya belajar $gaya.</td></tr>";
                }
            }
            ?>
        </table>

        <!-- Narasi Kesimpulan -->
        <?php
        if ($selected_gaya !== "") {
            echo "<p>Berdasarkan hasil konsultasi, gaya belajar yang Anda miliki adalah <strong>$selected_gaya</strong>, dengan nilai total CF sebesar <strong>" . number_format($highest_total_cf, 2) . "</strong>.</p>";
        } else {
            echo "<p>Maaf, tidak ada data yang cukup untuk memberikan kesimpulan mengenai gaya belajar Anda.</p>";
        }
        ?>

    </div>
</body>
</html>
