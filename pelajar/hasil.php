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
        ?>

        <h3>Daftar Pengetahuan Pakar</h3>
        <table>
            <thead>
                <tr>
					<th>Gaya Belajar</th>
                    <th>Nilai CF</th>
                </tr>
            </thead>
            <tbody>
                <?php
                // Fungsi untuk menampilkan data dari database
                $sql = "SELECT konsultasipelajar.nilai_cf_total, konsultasipelajar.id_pelajar, konsultasi.username, gayabelajar.gayabelajar FROM aturan INNER JOIN gayabelajar ON aturan.id_gayabelajar = gayabelajar.id_gayabelajar INNER JOIN karakteristik ON aturan.id_karakteristik = karakteristik.id_karakteristik";
                $result = mysqli_query($conn, $sql);
				
				$count = 1; // Inisialisasi variabel hitung

                while ($row = mysqli_fetch_assoc($result)) {
                    echo "<tr>";
					echo "<td>{$count}</td>";
					echo "<td>{$row['gayabelajar']}</td>";
					echo "<td>{$row['nilai_cf_total']}</td>";
                    echo "<td><a href='editpengetahuan.php?id_karakteristik={$row['id_karakteristik']}'>Edit</a></td>";
                    echo "</tr>";
					$count++; // Tambahkan hitung setelah setiap baris
                }
                ?>
            </tbody>
        </table>
    </div>
</body>
</html>
