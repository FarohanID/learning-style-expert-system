<!DOCTYPE html>
<html>
<head>
    <title>Pelajar | Sistem Pakar</title>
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

        // Fungsi untuk menghapus data konsultasi pelajar berdasarkan id_pelajar
        if (isset($_GET['hapus_id'])) {
            $hapus_id = $_GET['hapus_id'];
            $sql_delete = "DELETE FROM konsultasipelajar WHERE id_pelajar = $hapus_id";
            if (mysqli_query($conn, $sql_delete)) {
                echo "<br/><br/>Data konsultasi pelajar berhasil dihapus!";
            } else {
                echo "Error deleting record: " . mysqli_error($conn);
            }
        }

        // Kode PHP untuk mengambil data pelajar dari database
        $sql = "SELECT k.id_pelajar, k.username, k.nama, k.kelas, MAX(g.gayabelajar) AS gayabelajar
        FROM konsultasipelajar k
        LEFT JOIN gayabelajarpelajar g ON k.id_pelajar = g.id_pelajar
        GROUP BY k.id_pelajar, k.username, k.nama, k.kelas";
        $result = mysqli_query($conn, $sql);

        // Kode PHP untuk mengambil jumlah pelajar per kelas
        $sql_kelas = "SELECT kelas, COUNT(*) as jumlah_pelajar FROM pelajar GROUP BY kelas";
        $result_kelas = mysqli_query($conn, $sql_kelas);
        ?>

        <h1>Data Hasil Konsultasi Pelajar</h1>
        <table>
            <thead>
                <tr>
                    <th>No</th>
                    <th>ID</th>
                    <th>Username</th>
                    <th>Nama</th>
                    <th>Kelas</th>
                    <th>Hasil Konsultasi</th>
                    <th>Gaya Belajar</th>
                    <th>Aksi</th>
                </tr>
            </thead>
            <tbody>
                <?php
                // Loop untuk menampilkan data pelajar dalam baris tabel
                $count = 1;
                while ($row = mysqli_fetch_assoc($result)) {
                    echo "<tr>";
                    echo "<td>{$count}</td>";
                    echo "<td>{$row['id_pelajar']}</td>";
                    echo "<td>{$row['username']}</td>";
                    echo "<td>{$row['nama']}</td>";
                    echo "<td>{$row['kelas']}</td>";
                    echo "<td><a href='hasil_konsultasi_pelajar.php?id_pelajar={$row['id_pelajar']}'>Lihat</a></td>";
                    echo "<td>{$row['gayabelajar']}</td>";
                    echo "<td><a href='javascript:void(0);' onclick='deleteConfirmation({$row['id_pelajar']})'>Hapus</a></td>";
                    echo "</tr>";
                    $count++;
                }
                ?>
            </tbody>
        </table>

        <!-- Tabel Jumlah Pelajar per Kelas -->
        <h2>Data Kelas Pelajar</h2>
        <table>
            <thead>
                <tr>
                    <th>Kelas</th>
                    <th>Jumlah Pelajar</th>
					<th>Visual</th>
					<th>Auditorial</th>
					<th>Kinestetik</th>
                </tr>
            </thead>
            <tbody>
                <?php
                while ($row_kelas = mysqli_fetch_assoc($result_kelas)) {
                    echo "<tr>";
                    echo "<td>{$row_kelas['kelas']}</td>";
                    echo "<td>{$row_kelas['jumlah_pelajar']}</td>";
					echo "<td>8</td>";
					echo "<td>1</td>";
					echo "<td>1</td>";
                    echo "</tr>";
                }
                ?>
            </tbody>
        </table>
		
		<h2>Saran</h2>
		<table>
			<thead>
				<tr>
				<th> Visual </th>
				</tr>
				<tr>
				<td> Saat mengajar siswa bergaya belajar visual ini, pastikan untuk memiliki diagram, diagram, kode warna, dan video untuk memperkuat pengetahuan. <br/><br/> Siswa bergaya visual visual menyukai visualisasi berupa garis besar, garis waktu, dan representasi data visual lainnya. Bukan hanya mereka suka membaca, mereka juga suka mengembangkan konstruksi konten di luar kata-kata, tetapi memvisualisasikannya dengan gambar statis dan gambar bergerak.  <br/><br/>Hindari tes yang membutuhkan pendengaran dan respons yang luas. Para siswa ini lebih sesuai jika diberi materi ajar berupa esai, pilihan ganda, dan diagram.  </td>
				</tr>
				<tr>
				<th> Auditorial </th>
				</tr>
				<tr>
				<td> Para siswa ini akan mengajukan banyak pertanyaan, biasanya meminta lebih banyak penjelasan atau berharap guru dapat menjelaskannya dengan cara yang berbeda. <br/><br/> Mereka mungkin akan membaca sedikit lebih lambat dan lebih suka membaca dalam suasana tenang.<br/><br/> Mereka dapat belajar lebih baik dengan orang-orang yang dapat memunculkan ide-ide dan akan lebih baik jika mereka mengguna- kan audiobook, selain buku teks. <br/><br/>Penugasan yang baik meliputi: wawancara, laporan lisan, parafrase konten. Hindari tes yang membutuhkan banyak tulisan, terutama tes yang berjangka waktu lama.  <br/><br/> Para pembelajar ini lebih cocok untuk menunjukkan penguasaan hasil belajar dengan presentasi lisan, seperti dengan ujian lisan atau penulisan bebas (free writing) begitu mereka mendengar teks yang disampaikan, atau menggunakan alat-alat speech-to-text tools (fasilitas yang ada pada telpon genggam android).</td>
				</tr>
				<tr>
				<th> Kinestetik </th>
				</tr>
				<tr>
				<td> Siswa bergaya belajar kinestetik ini akan menikmati permainan peran, membangun model materi ajar, bereksperimen langsung, melakukan tarian atau aktivitas fisik, dan beragam olahraga.  <br/><br/> Menggunakan kecenderungan fisik ini akan memungkinkan mereka untuk mengingat dan memproses lebih baik, daripada duduk di meja atau sesi belajar yang panjang.<br/><br/> Hindari tes yang membutuhkan banyak tulisan, terutama esai. <br/><br/> Para pembelajar ini lebih cocok untuk menunjukkan penguasaan dalam bentuk pemecahan masalah secara cepat, misalnya pilihan ganda, tes dengan isian pedek, atau definisi singkat. <br/><br/> Jika memungkinkan, evaluasi melalui ekspresi fisik akan lebih efektif, seperti dalam menulis bebas dan melakukan permainan</td>
				</tr>
			</thead>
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
                    // Jika pengguna mengklik "Ya, hapus", arahkan ke halaman lihat_pelajar.php dengan parameter hapus_id
                    window.location.href = `lihat_pelajar.php?hapus_id=${id_pelajar}`;
                }
            });
        }
    </script>
</body>
</html>
