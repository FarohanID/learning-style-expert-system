<!DOCTYPE html>
<html>
<head>
    <title>Edit Data Pengetahuan | Sistem Pakar</title>
    <link rel="stylesheet" href="assets/styles.css">
    <!-- Sertakan JavaScript SweetAlert secara internal -->
    <script src="javascript/sweetalert2.all.min.js"></script>
</head>
<body>
    <?php
    require_once 'config.php';

    // Periksa apakah parameter id tersedia di URL
    if (isset($_GET['id_karakteristik'])) {
        $id_karakteristik = $_GET['id_karakteristik'];

        // Ambil data pengguna berdasarkan id
        $sql = "SELECT * FROM aturan WHERE id_karakteristik = $id_karakteristik";
        $result = mysqli_query($conn, $sql);
        $row = mysqli_fetch_assoc($result);

    } else {
        // Jika parameter id tidak tersedia, kembali ke halaman utama
        header("Location: pengetahuan.php");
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

        <form method="POST" action="proses_edit_pengetahuan.php">
            <input type="hidden" name="id_karakteristik" value="<?php echo $row['id_karakteristik']; ?>">
            <div class="form-group">
                <label>ID Karakteristik:</label>
                <input type="text" name="id_karakteristik" value="<?php echo $row['id_karakteristik']; ?>" readonly>
            </div>
            <div class="form-group">
                <label>ID Gaya Belajar:</label>
                <input type="text" name="id_gayabelajar" value="<?php echo $row['id_gayabelajar']; ?>" readonly>
            </div>
            <div class="form-group">
                <label>CF:</label>
                <input type="number" name="nilai_cf_pakar" value="<?php echo $row['nilai_cf_pakar']; ?>" required>
            </div>
            <button type="button" onclick="confirmEdit()">Simpan</button>
        </form>
    </div>

    <script>
        // Fungsi untuk menampilkan SweetAlert konfirmasi saat mengklik "Simpan"
        function confirmEdit() {
            Swal.fire({
                title: 'Konfirmasi Simpan Data',
                text: 'Apakah Anda yakin ingin menyimpan perubahan ini?',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonText: 'Ya',
                cancelButtonText: 'Tidak',
            }).then((result) => {
                if (result.isConfirmed) {
                    // Jika pengguna mengklik "Ya", submit form untuk melakukan edit
                    document.querySelector('form').submit();
                } else {
                    // Jika pengguna mengklik "Tidak", kembali ke halaman pengetahuan.php
                    window.location.href = 'pengetahuan.php';
                }
            });
        }
    </script>
</body>
</html>
