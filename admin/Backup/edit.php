<!-- edit.php -->
<!DOCTYPE html>
<html>
<head>
    <title>Edit Data Pengguna</title>
    <link rel="stylesheet" href="assets/style.css">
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

        // Proses pembaruan data setelah mengirim form
        if (isset($_POST['update'])) {
            $id_pelajar = $_POST['id_pelajar'];
			$username = $_POST['username'];
			$password = $_POST['password'];
            $nama = $_POST['nama'];
            $kelas = $_POST['kelas'];

            $sql = "UPDATE pelajar SET username='$username', password='$password', nama='$nama', kelas='$kelas' WHERE id_pelajar=$id_pelajar";
            mysqli_query($conn, $sql);

            // Redirect kembali ke halaman utama setelah pembaruan data
            header("Location: pelajar.php");
            exit();
        }
    } else {
        // Jika parameter id tidak tersedia, kembali ke halaman utama
        header("Location: pelajar.php");
        exit();
    }
    ?>

    <div class="container">
        <h2>Edit Data Pengguna</h2>

        <form method="POST" action="">
            <input type="text" name="id_pelajar" value="<?php echo $row['id_pelajar']; ?>" required disabled>
			<input type="text" name="username" value="<?php echo $row['username']; ?>" required>
			<input type="text" name="password" value="<?php echo $row['password']; ?>" required>
            <input type="text" name="nama" value="<?php echo $row['nama']; ?>" required>
            <input type="text" name="kelas" value="<?php echo $row['kelas']; ?>" required>
            <button type="submit" name="update">Update</button>
        </form>
    </div>
</body>
</html>
