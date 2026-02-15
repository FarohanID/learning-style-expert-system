-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 08 Sep 2023 pada 02.38
-- Versi server: 10.4.27-MariaDB
-- Versi PHP: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sp_gayabelajar`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`) VALUES
(1234, 'farhan', 'farhan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `aturan`
--

CREATE TABLE `aturan` (
  `id_gayabelajar` int(11) NOT NULL,
  `id_karakteristik` int(11) NOT NULL,
  `nilai_cf_pakar` float NOT NULL,
  `nilai_cf_user` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `aturan`
--

INSERT INTO `aturan` (`id_gayabelajar`, `id_karakteristik`, `nilai_cf_pakar`, `nilai_cf_user`) VALUES
(101, 201, 0.9, 0),
(101, 202, 0.3, 0),
(101, 203, 0.8, 0),
(101, 204, 0.9, 0),
(101, 205, 0.7, 0),
(101, 206, 1, 0),
(101, 207, 0.9, 0),
(101, 208, 0.8, 0),
(101, 209, 0.6, 0),
(101, 210, 0.4, 0),
(101, 211, 0.7, 0),
(101, 212, 0.9, 0),
(101, 213, 0.8, 0),
(101, 214, 0.3, 0),
(101, 215, 0.4, 0),
(101, 216, 0.5, 0),
(101, 217, 0.8, 0),
(101, 218, 0.7, 0),
(101, 219, 0.6, 0),
(101, 220, 0.7, 0),
(102, 221, 0.8, 0),
(102, 222, 0.5, 0),
(102, 223, 0.6, 0),
(102, 224, 0.9, 0),
(102, 225, 1, 0),
(102, 226, 0.8, 0),
(102, 227, 0.9, 0),
(102, 228, 1, 0),
(102, 229, 0.8, 0),
(102, 230, 0.9, 0),
(102, 231, 0.9, 0),
(102, 232, 0.6, 0),
(102, 233, 0.7, 0),
(102, 234, 0.8, 0),
(103, 235, 0.7, 0),
(103, 236, 0.9, 0),
(103, 237, 0.7, 0),
(103, 238, 0.6, 0),
(103, 239, 1, 0),
(103, 240, 0, 0),
(103, 241, 0.9, 0),
(103, 242, 0.8, 0),
(103, 243, 0.7, 0),
(103, 244, 0.8, 0),
(103, 245, 0.9, 0),
(103, 246, 0.7, 0),
(103, 247, 0.9, 0),
(103, 248, 0.8, 0),
(103, 249, 0.6, 0),
(103, 250, 0.9, 0),
(103, 251, 0.9, 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `gayabelajar`
--

CREATE TABLE `gayabelajar` (
  `id_gayabelajar` int(11) NOT NULL,
  `gayabelajar` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `gayabelajar`
--

INSERT INTO `gayabelajar` (`id_gayabelajar`, `gayabelajar`) VALUES
(101, 'Visual'),
(102, 'Auditori'),
(103, 'Kinestetik');

-- --------------------------------------------------------

--
-- Struktur dari tabel `gayabelajarpelajar`
--

CREATE TABLE `gayabelajarpelajar` (
  `id_pelajar` int(11) NOT NULL,
  `gayabelajar` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `gayabelajarpelajar`
--

INSERT INTO `gayabelajarpelajar` (`id_pelajar`, `gayabelajar`) VALUES
(18111069, 'Visual'),
(18111067, 'Kinestetik'),
(18111068, 'Visual'),
(18111031, 'Visual'),
(18111052, 'Visual'),
(18111043, 'Visual'),
(18111045, 'Visual'),
(18111048, 'Visual'),
(18111050, 'Visual'),
(18111069, 'Visual'),
(18111069, 'Visual'),
(18111069, 'Visual'),
(18111069, 'Visual'),
(18111069, 'Visual'),
(18111069, 'Visual'),
(18111069, 'Visual'),
(18111069, 'Visual'),
(18111055, 'Auditori');

-- --------------------------------------------------------

--
-- Struktur dari tabel `karakteristik`
--

CREATE TABLE `karakteristik` (
  `id_karakteristik` int(11) NOT NULL,
  `karakteristik` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `karakteristik`
--

INSERT INTO `karakteristik` (`id_karakteristik`, `karakteristik`) VALUES
(201, 'Rapi dan teratur'),
(202, 'Berbicara dengan cepat'),
(203, 'Perencana dan pengatur jangka panjang yang baik'),
(204, 'Teliti terhadap detail'),
(205, 'Mementingkan penampilan, baik dalam pakaian maupun presentasi'),
(206, 'Pengeja yang baik dan dapat meilihat kata-kata yang sebenarnya dalam pikiran mereka'),
(207, 'Mengingat apa yang dilihat daripada yang didengar'),
(208, 'Mengingat dengan asosiasi visual'),
(209, 'Biasanya tidak terganggu oleh keributan'),
(210, 'Mempunyai masalah untuk mengingat instruksi verbal kecuali jika ditulis dan sering kali meminta bantuan orang untuk mengulangnya'),
(211, 'Pembaca yang cepat dan tekun'),
(212, 'Lebih suka membaca daripada dibacakan'),
(213, 'Membutuhkan pandangan dan tujuan yang menyeluruh dan sikap waspada sebelum secara mental merasa pasti tentang masalah atau proyek'),
(214, 'Mencoret-coret tanpa arti selama berbicara di telepon dan dalam rapat'),
(215, 'Lupa menyampaikan pesan secara verbal kepada orang lain'),
(216, 'Sering menjawab pertanyaan dengan jawaban singkat Ya atau Tidak'),
(217, 'Lebih suka melakukan demonstrasi daripada berpidato'),
(218, 'Lebih suka seni daripada musik'),
(219, 'Sering kali mengetahui apa yang harus dikatakan tetapi tidak pandai memilih kata-kata'),
(220, 'Kadang-kadang kehilangan konsentrasi ketika mereka ingin memperhatikan'),
(221, 'Berbicara kepada diri sendiri saat bekarja'),
(222, 'Mudah terganggu oleh keributan'),
(223, 'Menggerakan bibir mereka dan mengucapkan tulisan di buku ketika membaca'),
(224, 'Senang membaca dengan keras dan mendengarkan'),
(225, 'Dapat mengulangi kembali dan menirukan nada, birama, dan warna suara'),
(226, 'Merasa kesulitan untuk menulis tetapi hebat dalam bercerita'),
(227, 'Berbicara dalam irama yang terpola'),
(228, 'Biasanya pembicara yang fasih'),
(229, 'Lebih suka musik daripada seni'),
(230, 'Belajar dengan mendengarkan dan mengingat apa yang didiskusikan daripada yang dilihat'),
(231, 'Suka berbicara, berdiskusi, dan menjelaskan sesuatu panjang lebar'),
(232, 'Mempunyai masalah dengan pekerjaan-pekerjaan yang melibatkan visualisasi seperti memotong bagian-bagian hingga sesuai satu sama lain'),
(233, 'Lebih pandai mengeja dengan kertas daripada menuliskannya'),
(234, 'Lebih suka gurauan lisan daripada membaca komik'),
(235, 'Berbicara dengan perlahan'),
(236, 'Menanggapi perhatian fisik'),
(237, 'Menyentuh orang untuk mendapatkan perhatian mereka'),
(238, 'Berdiri dekat ketika berbicara dengan orang'),
(239, 'Selalu berorientasi pada fisik dan banyak bergerak'),
(240, 'Mempunyai perkembangan awal otot-otot yang besar'),
(241, 'Belajar melalui manipulasi dan praktik'),
(242, 'Menghafal dengan cara berjalan dan melihat'),
(243, 'Menggunakan jari sebagai penunjuk ketika membaca'),
(244, 'Banyak menggunakan isyarat tubuh'),
(245, 'Tidak dapat duduk diam untuk waktu lama'),
(246, 'Tidak dapat mengingat geografi kecuali jika mereka memang telah pernah berada di temapt itu'),
(247, 'Menggunakan kata-kata yang mengandung aksi'),
(248, 'Menyukai buku-buku yang berorientasi pada plot mereka mencerminkan aksi dengan gerakan tubuh saat membaca'),
(249, 'Kemungkinan tulisannya jelek'),
(250, 'Ingin melakukan segala sesuatu'),
(251, 'Menyukai permainan yang menyibukkan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `konsultasipelajar`
--

CREATE TABLE `konsultasipelajar` (
  `id_pelajar` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `kelas` varchar(255) NOT NULL,
  `id_gayabelajar` int(11) NOT NULL,
  `id_karakteristik` int(11) NOT NULL,
  `nilai_cf_user` float NOT NULL,
  `nilai_cf_total` float NOT NULL,
  `gayabelajar` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `konsultasipelajar`
--

INSERT INTO `konsultasipelajar` (`id_pelajar`, `username`, `nama`, `kelas`, `id_gayabelajar`, `id_karakteristik`, `nilai_cf_user`, `nilai_cf_total`, `gayabelajar`) VALUES
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 101, 201, 0.7, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 101, 202, 1, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 101, 203, 0.8, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 101, 204, 0.6, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 101, 205, 0.7, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 101, 206, 1, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 101, 207, 1, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 101, 208, 1, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 101, 209, 0.7, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 101, 210, 0.6, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 101, 211, 0.7, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 101, 212, 0.7, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 101, 213, 0.5, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 101, 214, 0.5, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 101, 215, 0.6, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 101, 216, 0.7, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 101, 217, 0.7, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 101, 218, 0.5, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 101, 219, 0.8, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 101, 220, 0.8, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 102, 221, 0.4, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 102, 222, 0.3, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 102, 223, 0.4, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 102, 224, 0.5, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 102, 225, 0.4, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 102, 226, 0.4, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 102, 227, 0.5, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 102, 228, 0.4, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 102, 229, 0.7, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 102, 230, 0.2, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 102, 231, 0.5, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 102, 232, 0.1, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 102, 233, 0.5, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 102, 234, 0.1, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 103, 235, 0.3, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 103, 236, 0.3, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 103, 237, 0.2, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 103, 238, 0.6, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 103, 239, 0.7, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 103, 240, 0.5, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 103, 241, 0.7, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 103, 242, 0.7, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 103, 243, 0.4, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 103, 244, 0.8, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 103, 245, 0.9, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 103, 246, 0.7, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 103, 247, 0.5, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 103, 248, 0.3, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 103, 249, 0.6, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 103, 250, 0.8, 0, ''),
(18111069, 'farhan', 'Ahmad Farhan', 'IF8B', 103, 251, 0.7, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 101, 201, 0.6, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 101, 202, 0.5, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 101, 203, 0.4, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 101, 204, 0.3, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 101, 205, 0.4, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 101, 206, 0.3, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 101, 207, 0.5, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 101, 208, 0.3, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 101, 209, 0.7, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 101, 210, 0.4, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 101, 211, 0.4, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 101, 212, 0.5, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 101, 213, 0.4, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 101, 214, 0.4, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 101, 215, 0.3, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 101, 216, 0.4, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 101, 217, 0.2, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 101, 218, 0.9, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 101, 219, 0.5, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 101, 220, 0.7, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 102, 221, 0.1, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 102, 222, 0.9, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 102, 223, 0.4, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 102, 224, 0.3, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 102, 225, 0.4, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 102, 226, 0.5, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 102, 227, 0.1, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 102, 228, 0.2, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 102, 229, 1, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 102, 230, 0.5, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 102, 231, 0.6, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 102, 232, 0.1, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 102, 233, 0.5, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 102, 234, 0.7, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 103, 235, 0.8, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 103, 236, 0.3, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 103, 237, 0.3, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 103, 238, 0.8, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 103, 239, 0.4, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 103, 240, 0, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 103, 241, 0.3, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 103, 242, 0.2, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 103, 243, 0.7, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 103, 244, 0.5, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 103, 245, 0.9, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 103, 246, 0.4, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 103, 247, 0.5, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 103, 248, 0.6, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 103, 249, 0.2, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 103, 250, 1, 0, ''),
(18111031, 'erika', 'Erika Nindi Hartono', 'IF8B', 103, 251, 0.7, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 101, 201, 1, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 101, 202, 0.5, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 101, 203, 1, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 101, 204, 1, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 101, 205, 1, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 101, 206, 1, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 101, 207, 1, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 101, 208, 1, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 101, 209, 0.2, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 101, 210, 0.5, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 101, 211, 0.3, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 101, 212, 0.2, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 101, 213, 0.5, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 101, 214, 0.1, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 101, 215, 0.6, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 101, 216, 0.1, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 101, 217, 0.1, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 101, 218, 0.4, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 101, 219, 0.1, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 101, 220, 0.2, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 102, 221, 0.1, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 102, 222, 0.1, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 102, 223, 0.5, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 102, 224, 0.1, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 102, 225, 0.2, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 102, 226, 0.6, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 102, 227, 0.3, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 102, 228, 0.2, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 102, 229, 0.4, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 102, 230, 0.7, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 102, 231, 0.8, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 102, 232, 0.4, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 102, 233, 0.8, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 102, 234, 0.8, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 103, 235, 0.5, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 103, 236, 0.1, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 103, 237, 0.2, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 103, 238, 0.7, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 103, 239, 0.8, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 103, 240, 0.2, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 103, 241, 0.1, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 103, 242, 0.8, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 103, 243, 0.8, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 103, 244, 0.6, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 103, 245, 0.8, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 103, 246, 0.2, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 103, 247, 0.8, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 103, 248, 0.6, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 103, 249, 0.8, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 103, 250, 0.5, 0, ''),
(18111068, 'harits', 'Muhammad Haris Fauzan', 'IF8B', 103, 251, 0.7, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 101, 201, 0.7, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 101, 202, 0.1, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 101, 203, 0.3, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 101, 204, 0.5, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 101, 205, 0.3, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 101, 206, 0.4, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 101, 207, 0.5, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 101, 208, 0.4, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 101, 209, 0.1, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 101, 210, 0.3, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 101, 211, 0.1, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 101, 212, 0.6, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 101, 213, 0.5, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 101, 214, 0.4, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 101, 215, 0.4, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 101, 216, 0.3, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 101, 217, 0.7, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 101, 218, 0.1, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 101, 219, 0.2, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 101, 220, 0.1, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 102, 221, 0.5, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 102, 222, 0.8, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 102, 223, 0.5, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 102, 224, 0.6, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 102, 225, 0.3, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 102, 226, 0.2, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 102, 227, 0.7, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 102, 228, 0.6, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 102, 229, 0.9, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 102, 230, 0.8, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 102, 231, 0.7, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 102, 232, 0.3, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 102, 233, 0.4, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 102, 234, 0.3, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 103, 235, 0.9, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 103, 236, 0.5, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 103, 237, 0.7, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 103, 238, 0.8, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 103, 239, 0.7, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 103, 240, 0.3, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 103, 241, 0.9, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 103, 242, 0.7, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 103, 243, 0.9, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 103, 244, 0.7, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 103, 245, 0.5, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 103, 246, 1, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 103, 247, 0.7, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 103, 248, 0.4, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 103, 249, 0.8, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 103, 250, 0.7, 0, ''),
(18111067, 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B', 103, 251, 1, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 101, 201, 0.4, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 101, 202, 0.7, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 101, 203, 0.9, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 101, 204, 0.8, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 101, 205, 0.3, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 101, 206, 0.3, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 101, 207, 0.4, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 101, 208, 0.6, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 101, 209, 0.7, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 101, 210, 0.2, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 101, 211, 0.6, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 101, 212, 0.5, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 101, 213, 0.2, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 101, 214, 0.1, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 101, 215, 0.1, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 101, 216, 0.2, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 101, 217, 0.8, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 101, 218, 0, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 101, 219, 0.3, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 101, 220, 0.1, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 102, 221, 0.8, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 102, 222, 0.9, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 102, 223, 0.9, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 102, 224, 0.7, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 102, 225, 1, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 102, 226, 0.9, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 102, 227, 0.8, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 102, 228, 0.7, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 102, 229, 1, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 102, 230, 0.9, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 102, 231, 1, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 102, 232, 0.3, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 102, 233, 0.8, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 102, 234, 0.7, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 103, 235, 0.3, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 103, 236, 0.4, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 103, 237, 0.7, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 103, 238, 0.7, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 103, 239, 0.6, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 103, 240, 0.3, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 103, 241, 0.8, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 103, 242, 0.7, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 103, 243, 0.8, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 103, 244, 0.6, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 103, 245, 0.8, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 103, 246, 0.7, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 103, 247, 0.6, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 103, 248, 0.2, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 103, 249, 0.7, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 103, 250, 0.7, 0, ''),
(18111052, 'handika', 'Handika M.P Gumilar', 'IF8B', 103, 251, 1, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 101, 201, 0.7, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 101, 202, 0.5, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 101, 203, 0.4, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 101, 204, 0.5, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 101, 205, 0.8, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 101, 206, 0.3, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 101, 207, 0.7, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 101, 208, 0.6, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 101, 209, 0.7, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 101, 210, 0.3, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 101, 211, 0.5, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 101, 212, 0.7, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 101, 213, 0.3, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 101, 214, 0.8, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 101, 215, 0.3, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 101, 216, 0.7, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 101, 217, 0.7, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 101, 218, 0.3, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 101, 219, 0.2, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 101, 220, 0.3, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 102, 221, 1, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 102, 222, 0.9, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 102, 223, 1, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 102, 224, 0.8, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 102, 225, 0.8, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 102, 226, 0.9, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 102, 227, 1, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 102, 228, 0.9, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 102, 229, 1, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 102, 230, 0.9, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 102, 231, 1, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 102, 232, 0.8, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 102, 233, 1, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 102, 234, 0.9, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 103, 235, 1, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 103, 236, 0.6, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 103, 237, 0.6, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 103, 238, 0.5, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 103, 239, 0.6, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 103, 240, 0.3, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 103, 241, 0.7, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 103, 242, 0.6, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 103, 243, 0.7, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 103, 244, 0.8, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 103, 245, 0.3, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 103, 246, 0.7, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 103, 247, 0.4, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 103, 248, 0.5, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 103, 249, 0.8, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 103, 250, 0.8, 0, ''),
(18111043, 'gagah', 'Gagah Adi Nugraha', 'IF8B', 103, 251, 0.7, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 101, 201, 0.8, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 101, 202, 0.7, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 101, 203, 0.7, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 101, 204, 0.3, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 101, 205, 1, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 101, 206, 0.7, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 101, 207, 0.4, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 101, 208, 0.5, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 101, 209, 0.4, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 101, 210, 0.3, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 101, 211, 0.5, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 101, 212, 0.6, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 101, 213, 0.2, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 101, 214, 0.6, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 101, 215, 0.4, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 101, 216, 0.6, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 101, 217, 0.8, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 101, 218, 0.1, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 101, 219, 0.2, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 101, 220, 0.3, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 102, 221, 1, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 102, 222, 0.9, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 102, 223, 0.9, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 102, 224, 0.8, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 102, 225, 0.9, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 102, 226, 0.8, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 102, 227, 0.9, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 102, 228, 1, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 102, 229, 1, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 102, 230, 0.8, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 102, 231, 1, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 102, 232, 0.7, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 102, 233, 0.9, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 102, 234, 0.8, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 103, 235, 0.7, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 103, 236, 0.6, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 103, 237, 0.4, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 103, 238, 0.5, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 103, 239, 0.6, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 103, 240, 0.4, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 103, 241, 0.5, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 103, 242, 0.7, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 103, 243, 0.8, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 103, 244, 0.1, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 103, 245, 0.2, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 103, 246, 0.8, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 103, 247, 0.6, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 103, 248, 0.4, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 103, 249, 0.5, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 103, 250, 0.6, 0, ''),
(18111045, 'iman', 'Mochamad Iman Nursetiyo', 'IF8B', 103, 251, 0.4, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 101, 201, 0.3, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 101, 202, 0.4, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 101, 203, 0.3, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 101, 204, 0.3, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 101, 205, 0.4, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 101, 206, 0.5, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 101, 207, 0.2, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 101, 208, 0.5, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 101, 209, 0, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 101, 210, 0.1, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 101, 211, 0.3, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 101, 212, 0.2, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 101, 213, 0.2, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 101, 214, 0.2, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 101, 215, 0.4, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 101, 216, 0.3, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 101, 217, 0.6, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 101, 218, 0.3, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 101, 219, 0.6, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 101, 220, 0.2, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 102, 221, 0.8, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 102, 222, 1, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 102, 223, 0.7, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 102, 224, 0.9, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 102, 225, 0.9, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 102, 226, 0.8, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 102, 227, 0.9, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 102, 228, 1, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 102, 229, 1, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 102, 230, 0.8, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 102, 231, 0.9, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 102, 232, 0.7, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 102, 233, 1, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 102, 234, 1, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 103, 235, 0.2, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 103, 236, 0.4, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 103, 237, 0.9, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 103, 238, 0.6, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 103, 239, 0.6, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 103, 240, 0.7, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 103, 241, 0.5, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 103, 242, 0.6, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 103, 243, 0.7, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 103, 244, 0.4, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 103, 245, 0.8, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 103, 246, 0.4, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 103, 247, 0.6, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 103, 248, 0.5, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 103, 249, 0.9, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 103, 250, 0.9, 0, ''),
(18111048, 'ruslan', 'Ruslan Efendi', 'IF8B', 103, 251, 0.8, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 101, 201, 0.7, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 101, 202, 0.7, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 101, 203, 0.8, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 101, 204, 0.7, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 101, 205, 0.6, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 101, 206, 0.7, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 101, 207, 0.2, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 101, 208, 0.2, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 101, 209, 0.4, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 101, 210, 0.5, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 101, 211, 0.1, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 101, 212, 0.5, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 101, 213, 0.4, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 101, 214, 0.7, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 101, 215, 0.4, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 101, 216, 0.6, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 101, 217, 0.3, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 101, 218, 0.5, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 101, 219, 0.5, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 101, 220, 0.7, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 102, 221, 0.6, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 102, 222, 0.4, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 102, 223, 0.5, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 102, 224, 0.4, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 102, 225, 0.6, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 102, 226, 0.7, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 102, 227, 0.6, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 102, 228, 0.4, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 102, 229, 0.4, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 102, 230, 0.7, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 102, 231, 0.6, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 102, 232, 0.3, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 102, 233, 0.6, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 102, 234, 0.5, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 103, 235, 0.7, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 103, 236, 0.1, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 103, 237, 0.6, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 103, 238, 0.4, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 103, 239, 0.4, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 103, 240, 0, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 103, 241, 0.4, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 103, 242, 0.5, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 103, 243, 0.5, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 103, 244, 0.7, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 103, 245, 0.6, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 103, 246, 0.7, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 103, 247, 0.2, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 103, 248, 0.6, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 103, 249, 0.2, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 103, 250, 0.5, 0, ''),
(18111050, 'ujang', 'Ujang Riswanto', 'IF8B', 103, 251, 0.7, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 101, 201, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 101, 202, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 101, 203, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 101, 204, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 101, 205, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 101, 206, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 101, 207, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 101, 208, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 101, 209, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 101, 210, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 101, 211, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 101, 212, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 101, 213, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 101, 214, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 101, 215, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 101, 216, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 101, 217, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 101, 218, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 101, 219, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 101, 220, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 102, 221, 1, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 102, 222, 1, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 102, 223, 1, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 102, 224, 1, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 102, 225, 1, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 102, 226, 1, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 102, 227, 1, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 102, 228, 1, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 102, 229, 1, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 102, 230, 1, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 102, 231, 1, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 102, 232, 1, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 102, 233, 1, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 102, 234, 1, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 103, 235, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 103, 236, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 103, 237, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 103, 238, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 103, 239, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 103, 240, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 103, 241, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 103, 242, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 103, 243, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 103, 244, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 103, 245, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 103, 246, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 103, 247, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 103, 248, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 103, 249, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 103, 250, 0, 0, ''),
(18111055, 'taufik', 'Muhamad Taufik', 'IF8B', 103, 251, 0, 0, '');

-- --------------------------------------------------------

--
-- Struktur dari tabel `konsultasipengajar`
--

CREATE TABLE `konsultasipengajar` (
  `id_pengajar` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `id_gayabelajar` int(11) NOT NULL,
  `id_karakteristik` int(11) NOT NULL,
  `nilai_cf_user` float NOT NULL,
  `nilai_cf_total` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `konsultasipengajar`
--

INSERT INTO `konsultasipengajar` (`id_pengajar`, `username`, `nama`, `id_gayabelajar`, `id_karakteristik`, `nilai_cf_user`, `nilai_cf_total`) VALUES
(28222070, 'nebula', 'Nebula', 101, 201, 1, 0),
(28222070, 'nebula', 'Nebula', 101, 202, 1, 0),
(28222070, 'nebula', 'Nebula', 101, 203, 1, 0),
(28222070, 'nebula', 'Nebula', 101, 204, 1, 0),
(28222070, 'nebula', 'Nebula', 101, 205, 1, 0),
(28222070, 'nebula', 'Nebula', 101, 206, 1, 0),
(28222070, 'nebula', 'Nebula', 101, 207, 1, 0),
(28222070, 'nebula', 'Nebula', 101, 208, 1, 0),
(28222070, 'nebula', 'Nebula', 101, 209, 1, 0),
(28222070, 'nebula', 'Nebula', 101, 210, 1, 0),
(28222070, 'nebula', 'Nebula', 101, 211, 1, 0),
(28222070, 'nebula', 'Nebula', 101, 212, 1, 0),
(28222070, 'nebula', 'Nebula', 101, 213, 1, 0),
(28222070, 'nebula', 'Nebula', 101, 214, 1, 0),
(28222070, 'nebula', 'Nebula', 101, 215, 1, 0),
(28222070, 'nebula', 'Nebula', 101, 216, 1, 0),
(28222070, 'nebula', 'Nebula', 101, 217, 1, 0),
(28222070, 'nebula', 'Nebula', 101, 218, 1, 0),
(28222070, 'nebula', 'Nebula', 101, 219, 1, 0),
(28222070, 'nebula', 'Nebula', 101, 220, 1, 0),
(28222070, 'nebula', 'Nebula', 102, 221, 1, 0),
(28222070, 'nebula', 'Nebula', 102, 222, 1, 0),
(28222070, 'nebula', 'Nebula', 102, 223, 1, 0),
(28222070, 'nebula', 'Nebula', 102, 224, 1, 0),
(28222070, 'nebula', 'Nebula', 102, 225, 1, 0),
(28222070, 'nebula', 'Nebula', 102, 226, 1, 0),
(28222070, 'nebula', 'Nebula', 102, 227, 1, 0),
(28222070, 'nebula', 'Nebula', 102, 228, 1, 0),
(28222070, 'nebula', 'Nebula', 102, 229, 1, 0),
(28222070, 'nebula', 'Nebula', 102, 230, 1, 0),
(28222070, 'nebula', 'Nebula', 102, 231, 1, 0),
(28222070, 'nebula', 'Nebula', 102, 232, 1, 0),
(28222070, 'nebula', 'Nebula', 102, 233, 1, 0),
(28222070, 'nebula', 'Nebula', 102, 234, 1, 0),
(28222070, 'nebula', 'Nebula', 103, 235, 1, 0),
(28222070, 'nebula', 'Nebula', 103, 236, 1, 0),
(28222070, 'nebula', 'Nebula', 103, 237, 1, 0),
(28222070, 'nebula', 'Nebula', 103, 238, 1, 0),
(28222070, 'nebula', 'Nebula', 103, 239, 1, 0),
(28222070, 'nebula', 'Nebula', 103, 240, 1, 0),
(28222070, 'nebula', 'Nebula', 103, 241, 1, 0),
(28222070, 'nebula', 'Nebula', 103, 242, 1, 0),
(28222070, 'nebula', 'Nebula', 103, 243, 1, 0),
(28222070, 'nebula', 'Nebula', 103, 244, 1, 0),
(28222070, 'nebula', 'Nebula', 103, 245, 1, 0),
(28222070, 'nebula', 'Nebula', 103, 246, 1, 0),
(28222070, 'nebula', 'Nebula', 103, 247, 1, 0),
(28222070, 'nebula', 'Nebula', 103, 248, 1, 0),
(28222070, 'nebula', 'Nebula', 103, 249, 1, 0),
(28222070, 'nebula', 'Nebula', 103, 250, 1, 0),
(28222070, 'nebula', 'Nebula', 103, 251, 1, 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `pelajar`
--

CREATE TABLE `pelajar` (
  `id_pelajar` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `kelas` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pelajar`
--

INSERT INTO `pelajar` (`id_pelajar`, `username`, `password`, `nama`, `kelas`) VALUES
(18111031, 'erika', 'erika', 'Erika Nindi Hartono', 'IF8B'),
(18111043, 'gagah', 'gagah', 'Gagah Adi Nugraha', 'IF8B'),
(18111045, 'iman', 'iman', 'Mochamad Iman Nursetiyo', 'IF8B'),
(18111048, 'ruslan', 'ruslan', 'Ruslan Efendi', 'IF8B'),
(18111050, 'ujang', 'ujang', 'Ujang Riswanto', 'IF8B'),
(18111052, 'handika', 'handika', 'Handika M.P Gumilar', 'IF8B'),
(18111055, 'taufik', 'taufik', 'Muhamad Taufik', 'IF8B'),
(18111067, 'dzaki', 'dzaki', 'M. Dzaki Lingga Mahendra', 'IF8B'),
(18111068, 'harits', 'harits', 'Muhammad Haris Fauzan', 'IF8B'),
(18111069, 'farhan', 'farhan', 'Ahmad Farhan', 'IF8B');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengajar`
--

CREATE TABLE `pengajar` (
  `id_pengajar` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pengajar`
--

INSERT INTO `pengajar` (`id_pengajar`, `username`, `password`, `nama`) VALUES
(28222069, 'peterquill', 'quill1234', 'Peter Quill'),
(28222070, 'nebula', 'nebula1234', 'Nebula');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `aturan`
--
ALTER TABLE `aturan`
  ADD KEY `id_gayabelajar` (`id_gayabelajar`),
  ADD KEY `id_karakteristik` (`id_karakteristik`);

--
-- Indeks untuk tabel `gayabelajar`
--
ALTER TABLE `gayabelajar`
  ADD PRIMARY KEY (`id_gayabelajar`);

--
-- Indeks untuk tabel `gayabelajarpelajar`
--
ALTER TABLE `gayabelajarpelajar`
  ADD KEY `id_pelajar` (`id_pelajar`);

--
-- Indeks untuk tabel `karakteristik`
--
ALTER TABLE `karakteristik`
  ADD PRIMARY KEY (`id_karakteristik`);

--
-- Indeks untuk tabel `konsultasipelajar`
--
ALTER TABLE `konsultasipelajar`
  ADD KEY `id_pelajar` (`id_pelajar`),
  ADD KEY `id_gayabelajar` (`id_gayabelajar`),
  ADD KEY `id_karakteristik` (`id_karakteristik`);

--
-- Indeks untuk tabel `konsultasipengajar`
--
ALTER TABLE `konsultasipengajar`
  ADD KEY `id_pengajar` (`id_pengajar`),
  ADD KEY `id_gayabelajar` (`id_gayabelajar`),
  ADD KEY `id_karakteristik` (`id_karakteristik`);

--
-- Indeks untuk tabel `pelajar`
--
ALTER TABLE `pelajar`
  ADD PRIMARY KEY (`id_pelajar`);

--
-- Indeks untuk tabel `pengajar`
--
ALTER TABLE `pengajar`
  ADD PRIMARY KEY (`id_pengajar`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1235;

--
-- AUTO_INCREMENT untuk tabel `gayabelajar`
--
ALTER TABLE `gayabelajar`
  MODIFY `id_gayabelajar` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=104;

--
-- AUTO_INCREMENT untuk tabel `karakteristik`
--
ALTER TABLE `karakteristik`
  MODIFY `id_karakteristik` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=252;

--
-- AUTO_INCREMENT untuk tabel `pelajar`
--
ALTER TABLE `pelajar`
  MODIFY `id_pelajar` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1891823124;

--
-- AUTO_INCREMENT untuk tabel `pengajar`
--
ALTER TABLE `pengajar`
  MODIFY `id_pengajar` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2147483648;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `aturan`
--
ALTER TABLE `aturan`
  ADD CONSTRAINT `aturan_ibfk_1` FOREIGN KEY (`id_gayabelajar`) REFERENCES `gayabelajar` (`id_gayabelajar`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `aturan_ibfk_2` FOREIGN KEY (`id_karakteristik`) REFERENCES `karakteristik` (`id_karakteristik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `gayabelajarpelajar`
--
ALTER TABLE `gayabelajarpelajar`
  ADD CONSTRAINT `gayabelajarpelajar_ibfk_1` FOREIGN KEY (`id_pelajar`) REFERENCES `pelajar` (`id_pelajar`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `konsultasipelajar`
--
ALTER TABLE `konsultasipelajar`
  ADD CONSTRAINT `konsultasipelajar_ibfk_1` FOREIGN KEY (`id_pelajar`) REFERENCES `pelajar` (`id_pelajar`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `konsultasipelajar_ibfk_2` FOREIGN KEY (`id_gayabelajar`) REFERENCES `gayabelajar` (`id_gayabelajar`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `konsultasipelajar_ibfk_3` FOREIGN KEY (`id_karakteristik`) REFERENCES `karakteristik` (`id_karakteristik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `konsultasipengajar`
--
ALTER TABLE `konsultasipengajar`
  ADD CONSTRAINT `konsultasipengajar_ibfk_1` FOREIGN KEY (`id_pengajar`) REFERENCES `pengajar` (`id_pengajar`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `konsultasipengajar_ibfk_2` FOREIGN KEY (`id_gayabelajar`) REFERENCES `gayabelajar` (`id_gayabelajar`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `konsultasipengajar_ibfk_3` FOREIGN KEY (`id_karakteristik`) REFERENCES `karakteristik` (`id_karakteristik`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
