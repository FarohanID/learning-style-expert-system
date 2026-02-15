<!DOCTYPE html>
<html>
<head>
    <title>Konsultasi | Sistem Pakar</title>
    <link rel="stylesheet" href="assets/styles.css">
</head>
<body>
    <div class="container">
		<a href="home.php">Beranda</a>
        <a href="konsultasi.php">Konsultasi</a>
        <a href="hasil_konsultasi.php">Lihat Hasil</a>
		<a href="lihat_pelajar.php">Lihat Konsultasi Pelajar</a>
        <a href="logout.php">Logout</a>
        
        <h2>Konsultasi</h2>
		<h3>Silahkan masukkan nilai pada setiap karakteristik, beri angka 0 untuk "tidak setuju" dan range 0.1 sampai 1 untuk "Setuju".</h3>
        <form action="simpan_jawaban.php" method="POST">
            <table>
                <tr>
                    <th>Karakteristik</th>
                    <th>Nilai CF User</th>
                </tr>
                <?php
                    session_start();
                    $db_host = 'localhost';
                    $db_user = 'root';
                    $db_pass = '';
                    $db_name = 'sp_gayabelajar';

                    $conn = mysqli_connect($db_host, $db_user, $db_pass, $db_name);

                    if (!$conn) {
                        die("Connection failed: " . mysqli_connect_error());
                    }

                    $sql_gaya = "SELECT * FROM gayabelajar";
                    $result_gaya = mysqli_query($conn, $sql_gaya);

                    while ($row_gaya = mysqli_fetch_assoc($result_gaya)) {
                        $id_gayabelajar = $row_gaya['id_gayabelajar'];

                        $sql_karakteristik = "SELECT COUNT(*) AS count_karakteristik FROM aturan WHERE id_gayabelajar = $id_gayabelajar";
                        $result_karakteristik = mysqli_query($conn, $sql_karakteristik);
                        $row_karakteristik = mysqli_fetch_assoc($result_karakteristik);
                        $count_karakteristik = $row_karakteristik['count_karakteristik'];
                        
                        $sql_karakteristik = "SELECT aturan.*, karakteristik.karakteristik FROM aturan INNER JOIN karakteristik ON aturan.id_karakteristik = karakteristik.id_karakteristik WHERE aturan.id_gayabelajar = $id_gayabelajar";
                        $result_karakteristik = mysqli_query($conn, $sql_karakteristik);

                        while ($row_karakteristik = mysqli_fetch_assoc($result_karakteristik)) {
                            $id_karakteristik = $row_karakteristik['id_karakteristik'];
                            $karakteristik = $row_karakteristik['karakteristik'];
                            echo "<tr>";
                            echo "<td>$karakteristik</td>";
                            echo "<td>";
                            echo "<select name='cf_user[$id_gayabelajar][$id_karakteristik]' required>";
                            echo "<option value=''>Silahkan pilih jawaban</option>"; // Tambahkan opsi ini
                            for ($i = 0; $i <= 1; $i += 0.1) {
                                echo "<option value='$i'>$i</option>";
                            }
                            echo "</select>";
                            echo "</td>";
                            echo "</tr>";
                        }
                    }
                ?>
            </table>
            <div class="form-group">
                <button type="submit">Simpan</button>
            </div>
        </form>
    </div>
</body>
</html>
