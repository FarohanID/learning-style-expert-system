<!DOCTYPE html>
<html>
<head>
    <title>Pengajar | Sistem Pakar</title>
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
			$id_pengajar = $_POST['id_pengajar'];
			$username = $_POST['username'];
			$password = $_POST['password'];
            $nama = $_POST['nama'];
			
			// Periksa apakah ID pengajar sudah ada dalam database atau belum
			$check_query = "SELECT id_pengajar FROM pengajar WHERE id_pengajar = '$id_pengajar' LIMIT 1";
			$check_result = mysqli_query($conn, $check_query);

			if (mysqli_num_rows($check_result) > 0) {
				echo '<div class="error"><br/>ID pengajar sudah tersedia. Silahkan coba lagi!</div>';
			} else {
				$sql = "INSERT INTO pengajar (id_pengajar, username, password, nama) VALUES ('$id_pengajar', '$username', '$password', '$nama')";
				echo '<div class="submit"><br/>Data Berhasil Disimpan</div>';
				mysqli_query($conn, $sql);
			}
        }
        ?>

        <h3>Buat Akun Pengajar</h3>
        <form method="POST" action="">
			<div class="form-group">
				<input type="text" name="id_pengajar" placeholder="ID Pengajar" required>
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
				<button type="submit" name="add">Tambah</button>
			</div>
        </form>

        <h3>Daftar Akun Pengajar</h3>
        <table>
            <thead>
                <tr>
					<th>No</th>
                    <th>ID</th>
					<th>Username</th>
					<th>Password</th>
                    <th>Nama</th>
                    <th>Aksi</th>
                </tr>
            </thead>
            <tbody>
                <?php
                // Fungsi untuk menampilkan data dari database
                $sql = "SELECT * FROM pengajar";
                $result = mysqli_query($conn, $sql);
				
				$count = 1; // Inisialisasi variabel hitung

                while ($row = mysqli_fetch_assoc($result)) {
                    echo "<tr>";
					echo "<td>{$count}</td>";
                    echo "<td>{$row['id_pengajar']}</td>";
                    echo "<td>{$row['username']}</td>";
                    echo "<td>{$row['password']}</td>";
					echo "<td>{$row['nama']}</td>";
                    echo "<td><a href='edit_pengajar.php?id_pengajar={$row['id_pengajar']}'>Edit</a> | <a href='javascript:void(0);' onclick='deleteConfirmation({$row['id_pengajar']});'>Hapus</a></td>";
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
        function deleteConfirmation(id_pengajar) {
            Swal.fire({
                title: 'Konfirmasi Hapus Data',
                text: 'Apakah Anda yakin ingin menghapus data pengajar ini?',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonText: 'Ya, hapus',
                cancelButtonText: 'Tidak, batalkan',
            }).then((result) => {
                if (result.isConfirmed) {
                    // Jika pengguna mengklik "Ya, hapus", arahkan ke halaman deletepengajar.php
                    window.location.href = `deletepengajar.php?id_pengajar=${id_pengajar}`;
                }
            });
        }
    </script>
</body>
</html>
