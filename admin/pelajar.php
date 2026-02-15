<!DOCTYPE html>
<html>
<head>
    <title>Pelajar | Sistem Pakar</title>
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

        // Fungsi untuk menambahkan data ke database
        if (isset($_POST['add'])) {
			$id_pelajar = $_POST['id_pelajar'];
			$username = $_POST['username'];
			$password = $_POST['password'];
            $nama = $_POST['nama'];
            $kelas = $_POST['kelas'];

            //$sql = "INSERT INTO pelajar (id_pelajar, username, password, nama, kelas) VALUES ('$id_pelajar', '$username', '$password', '$nama', '$kelas')";
            //mysqli_query($conn, $sql);
			
		// Periksa apakah ID pelajar sudah ada dalam database atau belum
        $check_query = "SELECT id_pelajar FROM pelajar WHERE id_pelajar = '$id_pelajar' LIMIT 1";
        $check_result = mysqli_query($conn, $check_query);
		if (mysqli_num_rows($check_result) > 0) {
            echo '<div class="error"><br/>ID pelajar sudah tersedia. Silahkan coba lagi!</div>';
        } else {
            $sql = "INSERT INTO pelajar (id_pelajar, username, password, nama, kelas) VALUES ('$id_pelajar', '$username', '$password', '$nama', '$kelas')";
            echo '<div class="submit"><br/>Data Berhasil Disimpan</div>';
			mysqli_query($conn, $sql);
        }

        }
        ?>

        <h3>Buat Akun Pelajar</h3>
        <form method="POST" action="">
			<div class="form-group">
            <input type="text" name="id_pelajar" placeholder="ID Pelajar" required>
			</div>
			<div class="form-group">
            <input type="text" name="username" placeholder="Username" required>
			</div>
			<div class="form-group">
            <input type="text" name="password" placeholder="Password" required>
			</div>
			<div class="form-group">
			<input type="text" name="nama" placeholder="Nama" required>
			</div>
			<div class="form-group">
			<input type="text" name="kelas" placeholder="Kelas" required>
			</div>
			<div class="form-group">
            <button type="submit" name="add">Tambah</button>
			</div>
        </form>

        <h3>Daftar Akun Pelajar</h3>
        <table>
            <thead>
                <tr>
					<th>No</th>
                    <th>ID</th>
					<th>Username</th>
					<th>Password</th>
                    <th>Nama</th>
                    <th>Kelas</th>
                    <th>Aksi</th>
                </tr>
            </thead>
            <tbody>
                <?php
                // Fungsi untuk menampilkan data dari database
                $sql = "SELECT * FROM pelajar";
                $result = mysqli_query($conn, $sql);
				
				$count = 1; // Inisialisasi variabel hitung

                while ($row = mysqli_fetch_assoc($result)) {
                    echo "<tr>";
					echo "<td>{$count}</td>";
                    echo "<td>{$row['id_pelajar']}</td>";
                    echo "<td>{$row['username']}</td>";
                    echo "<td>{$row['password']}</td>";
					echo "<td>{$row['nama']}</td>";
                    echo "<td>{$row['kelas']}</td>";
                    echo "<td><a href='edit.php?id_pelajar={$row['id_pelajar']}'>Edit</a> | <a href='javascript:void(0);' onclick='deleteConfirmation({$row['id_pelajar']});'>Hapus</a></td>";
                    echo "</tr>";
					$count++; // Tambahkan hitung setelah setiap baris
                }
                ?>
            </tbody>
        </table>
    </div>

<script src="javascript/sweetalert2.all.min.js"></script>
    <script>
        // Fungsi untuk menampilkan SweetAlert konfirmasi saat mengklik "Hapus"
        function deleteConfirmation(id_pelajar) {
            Swal.fire({
                title: 'Konfirmasi Hapus Data',
                text: 'Apakah Anda yakin ingin menghapus data pelajar ini?',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonText: 'Ya, hapus',
                cancelButtonText: 'Tidak, batalkan',
            }).then((result) => {
                if (result.isConfirmed) {
                    // Jika pengguna mengklik "Ya, hapus", arahkan ke halaman delete.php
                    window.location.href = `delete.php?id_pelajar=${id_pelajar}`;
                }
            });
        }
    </script>

</body>
</html>
