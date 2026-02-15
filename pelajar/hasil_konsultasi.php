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
$id_pelajar = $_SESSION['id_pelajar'];
$username = $_SESSION['username'];
$nama = $_SESSION['nama'];
$kelas = $_SESSION['kelas'];

// Mengambil data konsultasi individu
$sql_consultation = "SELECT g.gayabelajar, k.karakteristik, ksp.nilai_cf_user, a.nilai_cf_pakar, ksp.id_karakteristik
                    FROM konsultasipelajar ksp
                    INNER JOIN gayabelajar g ON ksp.id_gayabelajar = g.id_gayabelajar
                    INNER JOIN karakteristik k ON ksp.id_karakteristik = k.id_karakteristik
                    INNER JOIN aturan a ON ksp.id_karakteristik = a.id_karakteristik
                    WHERE ksp.id_pelajar = $id_pelajar";
$result_consultation = mysqli_query($conn, $sql_consultation);

// Menghitung CF baru dengan menggabungkan CF pengguna dan CF pakar berdasarkan id_karakteristik
$sql_combined_cf = "SELECT ksp.id_karakteristik, 
                           ksp.nilai_cf_user + a.nilai_cf_pakar * (1 - ksp.nilai_cf_user) AS combined_cf
                    FROM konsultasipelajar ksp
                    INNER JOIN aturan a ON ksp.id_karakteristik = a.id_karakteristik
                    WHERE ksp.id_pelajar = $id_pelajar";
$result_combined_cf = mysqli_query($conn, $sql_combined_cf);

// Menyimpan nilai CF yang digabungkan dalam array asosiatif untuk pengambilan yang mudah
$combined_cf_by_karakteristik = array();
while ($row_combined_cf = mysqli_fetch_assoc($result_combined_cf)) {
    $combined_cf_by_karakteristik[$row_combined_cf['id_karakteristik']] = $row_combined_cf['combined_cf'];
}

// Fungsi untuk menyimpan kesimpulan gaya belajar ke dalam tabel gayabelajarpelajar
function insertGayaBelajar($conn, $id_pelajar, $selected_gaya) {
    $insert_sql = "INSERT INTO gayabelajarpelajar (id_pelajar, gayabelajar) VALUES ($id_pelajar, '$selected_gaya')";
    if (mysqli_query($conn, $insert_sql)) {
        return true;
    } else {
        return false;
    }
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
        <a href="logout.php">Logout</a>
        <h2>Hasil Konsultasi</h2>
        <p><strong>Nama:</strong> <?php echo $nama; ?></p>
        <p><strong>Kelas:</strong> <?php echo $kelas; ?></p>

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
                         FROM konsultasipelajar ksp
                         INNER JOIN aturan a ON ksp.id_karakteristik = a.id_karakteristik
                         INNER JOIN gayabelajar g ON ksp.id_gayabelajar = g.id_gayabelajar
                         WHERE ksp.id_pelajar = $id_pelajar AND g.gayabelajar = '$gaya'";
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

if ($selected_gaya !== "") {
    // Memasukkan kesimpulan gaya belajar ke dalam tabel gayabelajarpelajar
    if (insertGayaBelajar($conn, $id_pelajar, $selected_gaya)) {
        echo "<p>Kesimpulan gaya belajar telah disimpan ke dalam database.</p>";
    } else {
        echo "<p>Terjadi kesalahan saat menyimpan kesimpulan gaya belajar.</p>";
    }
}
?>

<!-- Bagian Tabel Saran -->
<h3>Saran Berdasarkan Gaya Belajar Anda</h3>
<table>
    <tr>
        <th>Gaya Belajar</th>
        <th>Saran</th>
    </tr>
    <?php
    // Menampilkan saran berdasarkan gaya belajar visual
    $saran_visual = "1. Gunakan peta, garis waktu, dan gambar. <br/>2. Buatlah garis besar/kerangka hasil baca/belajar! Ini dapat membuat peta pikiran. <br/> 3. Buat catatan terkait hasil membaca, menonton video, dll. <br/>4. Gunakan warna-kode. Garis bawahi kata-kata kunci dengan bolpen warna. <br/>5. Buat diagram bila memungkinkan (diagram venn, diagram kalimat). <br/>6. Gunakan flashcard (kartu warna dan/atau penanda). <br/>7. Gunakan berbagai jenis bagan (pai, bar, garis).";

    echo "<tr>
              <td>Visual</td>
              <td>$saran_visual</td>
          </tr>";

    // Menampilkan saran berdasarkan gaya belajar auditori
    $saran_auditori = "1. Gunakan asosiasi kata untuk fakta/tanggal. <br/>2. Dengarkan podcast/rekaman ceramah. <br/>3. Gunakan video jika waktunya tepat. <br/>4. Bahas materi pelajaran dengan menyuarakannya. <br/>5. Dengarkan buku audio. <br/>6. Baca catatan dengan suara keras dan rekam. <br/>7. Ulangi semua materi belajar dengan menyuarakannya bila memungkinkan. <br/>8. Belajar dalam kelompok dengan cara diskusi.";
    echo "<tr>
              <td>Auditori</td>
              <td>$saran_auditori</td>
          </tr>";

    // Menampilkan saran berdasarkan gaya belajar kinestetik
    $saran_kinestetik = "1. Sering-seringlah (jeda) istirahat. <br/>2. Melakukan kegiatan yang dilakukan secara langsung, seperti experimen dan peragaan sejarah. <br/>3. Membuat model suatu topik pembelajaran. <br/>4. Mengikuti berbagai kelas, seperti menari, kickboxing, atau ragam olahraga lainnya. <br/>5. Menggunakan buku-buku petualangan/tindakan. <br/>6. Melibatkan bermain peran dan praktikkan kegiatan belajar. <br/>7. Studi dalam kelompok dengan sering istirahat. <br/>8. Menggunakan kartu flash untuk memori.";
    echo "<tr>
              <td>Kinestetik</td>
              <td>$saran_kinestetik</td>
          </tr>";
    ?>
</table>

    </div>
</body>
</html>
