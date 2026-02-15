<!DOCTYPE html>
<html>
<head>
    <title>Hasil Konsultasi Pelajar | Sistem Pakar</title>
    <link rel="stylesheet" href="assets/styles.css">
</head>
<body>
    <div class="container">
        <a href="home.php">Beranda</a>
        <a href="konsultasi.php">Konsultasi</a>
        <a href="hasil_konsultasi.php">Lihat Hasil</a>
		<a href="lihat_pelajar.php">Lihat Konsultasi Pelajar</a>
        <a href="logout.php">Logout</a>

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

        // Kode PHP untuk mengambil data hasil konsultasi pelajar dari tabel konsultasipelajar berdasarkan ID pelajar
        if (isset($_GET['id_pelajar'])) {
            $id_pelajar = $_GET['id_pelajar'];
            $sql = "SELECT ksp.id_gayabelajar, g.gayabelajar, k.karakteristik, ksp.nilai_cf_user, ksp.id_karakteristik
                    FROM konsultasipelajar ksp
                    INNER JOIN gayabelajar g ON ksp.id_gayabelajar = g.id_gayabelajar
                    INNER JOIN karakteristik k ON ksp.id_karakteristik = k.id_karakteristik
                    WHERE ksp.id_pelajar = $id_pelajar";
            $result = mysqli_query($conn, $sql);

            if (!$result) {
                die("Error executing query: " . mysqli_error($conn));
            }

            $pelajar_info = mysqli_fetch_assoc(mysqli_query($conn, "SELECT nama FROM pelajar WHERE id_pelajar = $id_pelajar"));
            $nama_pelajar = $pelajar_info['nama'];
        } else {
            // Jika parameter ID pelajar tidak ada, arahkan kembali ke halaman lihat_pelajar.php
            header("Location: lihat_pelajar.php");
            exit();
        }
        ?>

        <h1>Hasil Konsultasi Pelajar</h1>
        <h2>Hasil Konsultasi untuk Pelajar ID: <?php echo $id_pelajar; ?> - <?php echo $nama_pelajar; ?></h2>
        <table>
            <thead>
                <tr>
                    <th>No</th>
                    <th>Gaya Belajar</th>
                    <th>Karakteristik</th>
                    <th>Nilai CF User</th>
                    <th>Nilai CF Pakar</th>
                    <th>Nilai CF</th>
                </tr>
            </thead>
            <tbody>
                <?php
                // Loop untuk menampilkan hasil konsultasi dalam baris tabel
                $count = 1;
                while ($row = mysqli_fetch_assoc($result)) {
                    $id_karakteristik = $row['id_karakteristik'];
                    $id_gayabelajar = $row['id_gayabelajar'];

                    // Mengambil nilai CF Pakar berdasarkan id_karakteristik dan id_gayabelajar
                    $sql_cf_pakar = "SELECT nilai_cf_pakar FROM aturan WHERE id_karakteristik = $id_karakteristik AND id_gayabelajar = $id_gayabelajar";
                    $result_cf_pakar = mysqli_query($conn, $sql_cf_pakar);

                    if ($result_cf_pakar) {
                        $cf_pakar = mysqli_fetch_assoc($result_cf_pakar)['nilai_cf_pakar'];

                        // Menghitung nilai CF berdasarkan CF User, CF Pakar, dan rumus gabungan
                        $cf_user = $row['nilai_cf_user'];
                        $cf_combined = $cf_user + $cf_pakar * (1 - $cf_user);

                        echo "<tr>";
                        echo "<td>{$count}</td>";
                        echo "<td>{$row['gayabelajar']}</td>";
                        echo "<td>{$row['karakteristik']}</td>";
                        echo "<td>{$cf_user}</td>";
                        echo "<td>{$cf_pakar}</td>";
                        echo "<td>{$cf_combined}</td>";
                        echo "</tr>";
                        $count++;
                    } else {
                        echo "<tr>";
                        echo "<td>{$count}</td>";
                        echo "<td>{$row['gayabelajar']}</td>";
                        echo "<td>{$row['karakteristik']}</td>";
                        echo "<td>{$row['nilai_cf_user']}</td>";
                        echo "<td>N/A</td>"; // Nilai CF Pakar tidak ditemukan
                        echo "<td>N/A</td>"; // Nilai CF Kombinasi tidak dapat dihitung
                        echo "</tr>";
                        $count++;
                    }
                }
                ?>
            </tbody>
        </table>

        <?php
        // Kode PHP untuk menampilkan kesimpulan
        $sql_gaya = "SELECT * FROM gayabelajar";
        $result_gaya = mysqli_query($conn, $sql_gaya);

        // Inisialisasi array untuk menyimpan total CF
        $total_cf_by_gaya = array();

        while ($row_gaya = mysqli_fetch_assoc($result_gaya)) {
            $id_gayabelajar = $row_gaya['id_gayabelajar'];
            $gaya_belajar = $row_gaya['gayabelajar'];

            // Hitung total CF berdasarkan gaya belajar
            $sql_total_cf = "SELECT SUM(nilai_cf_user) AS total_cf FROM konsultasipelajar 
                             WHERE id_pelajar = $id_pelajar AND id_gayabelajar = $id_gayabelajar";
            $result_total_cf = mysqli_query($conn, $sql_total_cf);
            $row_total_cf = mysqli_fetch_assoc($result_total_cf);
            $total_cf = $row_total_cf['total_cf'];
            $total_cf_by_gaya[$gaya_belajar] = $total_cf;
        }

        // Temukan gaya belajar dengan total CF tertinggi
        $gaya_tertinggi = "";
        $nilai_tertinggi = 0;
        foreach ($total_cf_by_gaya as $gaya_belajar => $total_cf) {
            if ($total_cf > $nilai_tertinggi) {
                $gaya_tertinggi = $gaya_belajar;
                $nilai_tertinggi = $total_cf;
            }
        }
        ?>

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
            echo "<p>Berdasarkan hasil konsultasi, gaya belajar yang dimilikinya adalah <strong>$selected_gaya</strong>, dengan nilai total CF sebesar <strong>" . number_format($highest_total_cf, 2) . "</strong>.</p>";
        } else {
            echo "<p>Maaf, tidak ada data yang cukup untuk memberikan kesimpulan mengenai gaya belajar Anda.</p>";
        }
        ?>

    </div>
    </div>
</body>
</html>
