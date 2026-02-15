<!DOCTYPE html>
<html>
<head>
    <title>Edit Data Pelajar | Sistem Pakar</title>
    <link rel="stylesheet" href="assets/styles.css">
    <!-- Sertakan JavaScript SweetAlert secara internal -->
    <script src="javascript/sweetalert2.all.min.js"></script>
</head>
<body>
    <?php
    require_once 'config.php';

    // Periksa apakah parameter id tersedia di URL
    if (isset($_GET['id_pelajar'])) {
        $id_pelajar = $_GET['id_pelajar'];

        // Ambil data pengguna berdasarkan id
        $sql = "SELECT * FROM pelajar WHERE id_pelajar = $id_pelajar";
        $result = mysqli_query($conn, $sql);
        $row = mysqli_fetch_assoc($result);

    } else {
        // Jika parameter id tidak tersedia, kembali ke halaman utama
        header("Location: pelajar.php");
        exit();
    }
    ?>

    <div class="container">
	<a href="home.php">Beranda</a>
    <a href="pelajar.php">Pelajar</a>
	<a href="pengajar.php">Pengajar</a>
	<a href="pengetahuan.php">Pengetahuan</a>
	<a href="logout.php">Logout</a>
        <h2>Edit Data Pengguna</h2>

        <form method="POST" action="proses_edit.php">
            <input type="hidden" name="id_pelajar" value="<?php echo $row['id_pelajar']; ?>">
            <div class="form-group">
                <label>Username:</label>
                <input type="text" name="username" value="<?php echo $row['username']; ?>" required>
            </div>
            <div class="form-group">
                <label>Password:</label>
                <input type="text" name="password" value="<?php echo $row['password']; ?>" required>
            </div>
            <div class="form-group">
                <label>Nama:</label>
                <input type="text" name="nama" value="<?php echo $row['nama']; ?>" required>
            </div>
            <div class="form-group">
                <label>Kelas:</label>
                <input type="text" name="kelas" value="<?php echo $row['kelas']; ?>" required>
            </div>
            <button type="button" onclick="confirmEdit()">Simpan</button>
        </form>
    </div>

    <script>
        // Fungsi untuk menampilkan SweetAlert konfirmasi saat mengklik "Simpan"
        function confirmEdit() {
            Swal.fire({
                title: 'Konfirmasi Simpan Data',
                text: 'Apakah Anda yakin ingin menyimpan perubahan data pelajar ini?',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonText: 'Ya',
                cancelButtonText: 'Tidak',
            }).then((result) => {
                if (result.isConfirmed) {
                    // Jika pengguna mengklik "Ya", submit form untuk melakukan edit
                    document.querySelector('form').submit();
                } else {
                    // Jika pengguna mengklik "Tidak", kembali ke halaman edit.php
                    // window.location.href = 'edit.php?id_pelajar=<?php echo $row["id_pelajar"]; ?>';
					window.location.href = 'pelajar.php';
                }
            });
        }
    </script>
</body>
</html>
