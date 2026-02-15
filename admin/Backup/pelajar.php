<!-- index.php -->
<!DOCTYPE html>
<html>
<head>
    <title>Aplikasi CRUD dengan PHP</title>
    <link rel="stylesheet" href="assets/style.css">
</head>
<body>
    <div class="container">

        <?php
        require_once 'config.php';

        // Fungsi untuk menambahkan data ke database
        if (isset($_POST['add'])) {
			$id_pelajar = $_POST['id_pelajar'];
			$username = $_POST['username'];
			$password = $_POST['password'];
            $nama = $_POST['nama'];
            $kelas = $_POST['kelas'];

            $sql = "INSERT INTO pelajar (id_pelajar, username, password, nama, kelas) VALUES ('$id_pelajar', '$username', '$password', '$nama', '$kelas')";
            mysqli_query($conn, $sql);
        }
        ?>

        <h3>Buat Akun Pelajar</h3>
        <form method="POST" action="">
            <input type="text" name="id_pelajar" placeholder="ID Pelajar" required>
            <input type="text" name="username" placeholder="Username" required>
            <input type="text" name="password" placeholder="Password" required>
			<input type="text" name="nama" placeholder="Nama" required>
			<input type="text" name="kelas" placeholder="Kelas" required>
            <button type="submit" name="add">Tambah</button>
        </form>

        <h3>Daftar Akun Pelajar</h3>
        <table>
            <thead>
                <tr>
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

                while ($row = mysqli_fetch_assoc($result)) {
                    echo "<tr>";
                    echo "<td>{$row['id_pelajar']}</td>";
                    echo "<td>{$row['username']}</td>";
                    echo "<td>{$row['password']}</td>";
					echo "<td>{$row['nama']}</td>";
                    echo "<td>{$row['kelas']}</td>";
                    echo "<td><a href='edit.php?id_pelajar={$row['id_pelajar']}'>Edit</a> | <a href='delete.php?id_pelajar={$row['id_pelajar']}'>Hapus</a></td>";
                    echo "</tr>";
                }
                ?>
            </tbody>
        </table>
    </div>
</body>
</html>
