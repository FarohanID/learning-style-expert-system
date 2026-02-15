<!DOCTYPE html>
<html>
<head>
    <title>Pengetahuan | Sistem Pakar</title>
    <link rel="stylesheet" href="assets/styles.css">
</head>
<body>
    <div class="container">
	<a href="home.php">Beranda</a>
    <a href="pelajar.php">Pelajar</a>
	<a href="pengajar.php">Pengajar</a>
	<a href="pengetahuan.php">Pengetahuan</a>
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
					<th>No</th>
                    <th>Gaya Belajar</th>
					<th>Karakteristik</th>
					<th>CF</th>
                    <th>Aksi</th>
                </tr>
            </thead>
            <tbody>
                <?php
                // Fungsi untuk menampilkan data dari database
                $sql = "SELECT gayabelajar.gayabelajar, karakteristik.karakteristik, aturan.nilai_cf_pakar, aturan.id_karakteristik, aturan.id_gayabelajar FROM aturan INNER JOIN gayabelajar ON aturan.id_gayabelajar = gayabelajar.id_gayabelajar INNER JOIN karakteristik ON aturan.id_karakteristik = karakteristik.id_karakteristik";
                $result = mysqli_query($conn, $sql);
				
				$count = 1; // Inisialisasi variabel hitung

                while ($row = mysqli_fetch_assoc($result)) {
                    echo "<tr>";
					echo "<td>{$count}</td>";
                    echo "<td>{$row['gayabelajar']}</td>";
                    echo "<td>{$row['karakteristik']}</td>";
                    echo "<td>{$row['nilai_cf_pakar']}</td>";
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
