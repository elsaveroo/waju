-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 27, 2024 at 09:01 PM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `waju`
--

-- --------------------------------------------------------

--
-- Table structure for table `databaju`
--

CREATE TABLE `databaju` (
  `id` int NOT NULL,
  `nama_baju` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `kategori_baju` varchar(300) NOT NULL,
  `tersewa_baju` int NOT NULL,
  `rating_baju` int NOT NULL,
  `harga_baju` int NOT NULL,
  `foto_baju` varchar(300) NOT NULL,
  `deskripsi_baju` text NOT NULL,
  `ukuran_s` int NOT NULL,
  `ukuran_m` int NOT NULL,
  `ukuran_l` int NOT NULL,
  `pilih_ukuran_s` tinyint(1) NOT NULL DEFAULT '1',
  `pilih_ukuran_m` tinyint(1) NOT NULL DEFAULT '1',
  `pilih_ukuran_l` tinyint(1) NOT NULL DEFAULT '1',
  `pemilik_baju` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `foto_pemilik` varchar(300) NOT NULL,
  `deskripsi_toko` text NOT NULL,
  `alamat_toko` varchar(300) NOT NULL,
  `kontak_pemilik` varchar(300) NOT NULL,
  `status_tersedia` tinyint(1) NOT NULL DEFAULT '1',
  `tanggal_1_s` int NOT NULL DEFAULT '0',
  `tanggal_1_m` int NOT NULL DEFAULT '0',
  `tanggal_1_l` int NOT NULL DEFAULT '0',
  `tanggal_1` int GENERATED ALWAYS AS (((`tanggal_1_s` + `tanggal_1_m`) + `tanggal_1_l`)) STORED,
  `tanggal_2_s` int NOT NULL DEFAULT '0',
  `tanggal_2_m` int NOT NULL DEFAULT '0',
  `tanggal_2_l` int NOT NULL DEFAULT '0',
  `tanggal_2` int GENERATED ALWAYS AS (((`tanggal_2_s` + `tanggal_2_m`) + `tanggal_2_l`)) STORED,
  `tanggal_3_s` int NOT NULL DEFAULT '0',
  `tanggal_3_m` int NOT NULL DEFAULT '0',
  `tanggal_3_l` int NOT NULL DEFAULT '0',
  `tanggal_3` int GENERATED ALWAYS AS (((`tanggal_3_s` + `tanggal_3_m`) + `tanggal_3_l`)) STORED,
  `tanggal_4_s` int NOT NULL DEFAULT '0',
  `tanggal_4_m` int NOT NULL DEFAULT '0',
  `tanggal_4_l` int NOT NULL DEFAULT '0',
  `tanggal_4` int GENERATED ALWAYS AS (((`tanggal_4_s` + `tanggal_4_m`) + `tanggal_4_l`)) STORED,
  `tanggal_5_s` int NOT NULL DEFAULT '0',
  `tanggal_5_m` int NOT NULL DEFAULT '0',
  `tanggal_5_l` int NOT NULL DEFAULT '0',
  `tanggal_5` int GENERATED ALWAYS AS (((`tanggal_5_s` + `tanggal_5_m`) + `tanggal_5_l`)) STORED,
  `tanggal_6_s` int NOT NULL DEFAULT '0',
  `tanggal_6_m` int NOT NULL DEFAULT '0',
  `tanggal_6_l` int NOT NULL DEFAULT '0',
  `tanggal_6` int GENERATED ALWAYS AS (((`tanggal_6_s` + `tanggal_6_m`) + `tanggal_6_l`)) STORED,
  `tanggal_7_s` int NOT NULL DEFAULT '0',
  `tanggal_7_m` int NOT NULL DEFAULT '0',
  `tanggal_7_l` int NOT NULL DEFAULT '0',
  `tanggal_7` int GENERATED ALWAYS AS (((`tanggal_7_s` + `tanggal_7_m`) + `tanggal_7_l`)) STORED,
  `tanggal_8_s` int NOT NULL DEFAULT '0',
  `tanggal_8_m` int NOT NULL DEFAULT '0',
  `tanggal_8_l` int NOT NULL DEFAULT '0',
  `tanggal_8` int GENERATED ALWAYS AS (((`tanggal_8_s` + `tanggal_8_m`) + `tanggal_8_l`)) STORED,
  `tanggal_9_s` int NOT NULL DEFAULT '0',
  `tanggal_9_m` int NOT NULL DEFAULT '0',
  `tanggal_9_l` int NOT NULL DEFAULT '0',
  `tanggal_9` int GENERATED ALWAYS AS (((`tanggal_9_s` + `tanggal_9_m`) + `tanggal_9_l`)) STORED,
  `tanggal_10_s` int NOT NULL DEFAULT '0',
  `tanggal_10_m` int NOT NULL DEFAULT '0',
  `tanggal_10_l` int NOT NULL DEFAULT '0',
  `tanggal_10` int GENERATED ALWAYS AS (((`tanggal_10_s` + `tanggal_10_m`) + `tanggal_10_l`)) STORED,
  `tanggal_11_s` int NOT NULL DEFAULT '0',
  `tanggal_11_m` int NOT NULL DEFAULT '0',
  `tanggal_11_l` int NOT NULL DEFAULT '0',
  `tanggal_11` int GENERATED ALWAYS AS (((`tanggal_11_s` + `tanggal_11_m`) + `tanggal_11_l`)) STORED,
  `tanggal_12_s` int NOT NULL DEFAULT '0',
  `tanggal_12_m` int NOT NULL DEFAULT '0',
  `tanggal_12_l` int NOT NULL DEFAULT '0',
  `tanggal_12` int GENERATED ALWAYS AS (((`tanggal_12_s` + `tanggal_12_m`) + `tanggal_12_l`)) STORED,
  `tanggal_13_s` int NOT NULL DEFAULT '0',
  `tanggal_13_m` int NOT NULL DEFAULT '0',
  `tanggal_13_l` int NOT NULL DEFAULT '0',
  `tanggal_13` int GENERATED ALWAYS AS (((`tanggal_13_s` + `tanggal_13_m`) + `tanggal_13_l`)) STORED,
  `tanggal_14_s` int NOT NULL DEFAULT '0',
  `tanggal_14_m` int NOT NULL DEFAULT '0',
  `tanggal_14_l` int NOT NULL DEFAULT '0',
  `tanggal_14` int GENERATED ALWAYS AS (((`tanggal_14_s` + `tanggal_14_m`) + `tanggal_14_l`)) STORED,
  `tanggal_15_s` int NOT NULL DEFAULT '0',
  `tanggal_15_m` int NOT NULL DEFAULT '0',
  `tanggal_15_l` int NOT NULL DEFAULT '0',
  `tanggal_15` int GENERATED ALWAYS AS (((`tanggal_15_s` + `tanggal_15_m`) + `tanggal_15_l`)) STORED,
  `tanggal_16_s` int NOT NULL DEFAULT '0',
  `tanggal_16_m` int NOT NULL DEFAULT '0',
  `tanggal_16_l` int NOT NULL DEFAULT '0',
  `tanggal_16` int GENERATED ALWAYS AS (((`tanggal_16_s` + `tanggal_16_m`) + `tanggal_16_l`)) STORED,
  `tanggal_17_s` int NOT NULL DEFAULT '0',
  `tanggal_17_m` int NOT NULL DEFAULT '0',
  `tanggal_17_l` int NOT NULL DEFAULT '0',
  `tanggal_17` int GENERATED ALWAYS AS (((`tanggal_17_s` + `tanggal_17_m`) + `tanggal_17_l`)) STORED,
  `tanggal_18_s` int NOT NULL DEFAULT '0',
  `tanggal_18_m` int NOT NULL DEFAULT '0',
  `tanggal_18_l` int NOT NULL DEFAULT '0',
  `tanggal_18` int GENERATED ALWAYS AS (((`tanggal_18_s` + `tanggal_18_m`) + `tanggal_18_l`)) STORED,
  `tanggal_19_s` int NOT NULL DEFAULT '0',
  `tanggal_19_m` int NOT NULL DEFAULT '0',
  `tanggal_19_l` int NOT NULL DEFAULT '0',
  `tanggal_19` int GENERATED ALWAYS AS (((`tanggal_19_s` + `tanggal_19_m`) + `tanggal_19_l`)) STORED,
  `tanggal_20_s` int NOT NULL DEFAULT '0',
  `tanggal_20_m` int NOT NULL DEFAULT '0',
  `tanggal_20_l` int NOT NULL DEFAULT '0',
  `tanggal_20` int GENERATED ALWAYS AS (((`tanggal_20_s` + `tanggal_20_m`) + `tanggal_20_l`)) STORED,
  `tanggal_21_s` int NOT NULL DEFAULT '0',
  `tanggal_21_m` int NOT NULL DEFAULT '0',
  `tanggal_21_l` int NOT NULL DEFAULT '0',
  `tanggal_21` int GENERATED ALWAYS AS (((`tanggal_21_s` + `tanggal_21_m`) + `tanggal_21_l`)) STORED,
  `tanggal_22_s` int NOT NULL DEFAULT '0',
  `tanggal_22_m` int NOT NULL DEFAULT '0',
  `tanggal_22_l` int NOT NULL DEFAULT '0',
  `tanggal_22` int GENERATED ALWAYS AS (((`tanggal_22_s` + `tanggal_22_m`) + `tanggal_22_l`)) STORED,
  `tanggal_23_s` int NOT NULL DEFAULT '0',
  `tanggal_23_m` int NOT NULL DEFAULT '0',
  `tanggal_23_l` int NOT NULL DEFAULT '0',
  `tanggal_23` int GENERATED ALWAYS AS (((`tanggal_23_s` + `tanggal_23_m`) + `tanggal_23_l`)) STORED,
  `tanggal_24_s` int NOT NULL DEFAULT '0',
  `tanggal_24_m` int NOT NULL DEFAULT '0',
  `tanggal_24_l` int NOT NULL DEFAULT '0',
  `tanggal_24` int GENERATED ALWAYS AS (((`tanggal_24_s` + `tanggal_24_m`) + `tanggal_24_l`)) STORED,
  `tanggal_25_s` int NOT NULL DEFAULT '0',
  `tanggal_25_m` int NOT NULL DEFAULT '0',
  `tanggal_25_l` int NOT NULL DEFAULT '0',
  `tanggal_25` int GENERATED ALWAYS AS (((`tanggal_25_s` + `tanggal_25_m`) + `tanggal_25_l`)) STORED,
  `tanggal_26_s` int NOT NULL DEFAULT '0',
  `tanggal_26_m` int NOT NULL DEFAULT '0',
  `tanggal_26_l` int NOT NULL DEFAULT '0',
  `tanggal_26` int GENERATED ALWAYS AS (((`tanggal_26_s` + `tanggal_26_m`) + `tanggal_26_l`)) STORED,
  `tanggal_27_s` int NOT NULL DEFAULT '0',
  `tanggal_27_m` int NOT NULL DEFAULT '0',
  `tanggal_27_l` int NOT NULL DEFAULT '0',
  `tanggal_27` int GENERATED ALWAYS AS (((`tanggal_27_s` + `tanggal_27_m`) + `tanggal_27_l`)) STORED,
  `tanggal_28_s` int NOT NULL DEFAULT '0',
  `tanggal_28_m` int NOT NULL DEFAULT '0',
  `tanggal_28_l` int NOT NULL DEFAULT '0',
  `tanggal_28` int GENERATED ALWAYS AS (((`tanggal_28_s` + `tanggal_28_m`) + `tanggal_28_l`)) STORED,
  `tanggal_29_s` int NOT NULL DEFAULT '0',
  `tanggal_29_m` int NOT NULL DEFAULT '0',
  `tanggal_29_l` int NOT NULL DEFAULT '0',
  `tanggal_29` int GENERATED ALWAYS AS (((`tanggal_29_s` + `tanggal_29_m`) + `tanggal_29_l`)) STORED,
  `tanggal_30_s` int NOT NULL DEFAULT '0',
  `tanggal_30_m` int NOT NULL DEFAULT '0',
  `tanggal_30_l` int NOT NULL DEFAULT '0',
  `tanggal_30` int GENERATED ALWAYS AS (((`tanggal_30_s` + `tanggal_30_m`) + `tanggal_30_l`)) STORED,
  `tanggal_31_s` int NOT NULL DEFAULT '0',
  `tanggal_31_m` int NOT NULL DEFAULT '0',
  `tanggal_31_l` int NOT NULL DEFAULT '0',
  `tanggal_31` int GENERATED ALWAYS AS (((`tanggal_31_s` + `tanggal_31_m`) + `tanggal_31_l`)) STORED
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `databaju`
--

INSERT INTO `databaju` (`id`, `nama_baju`, `kategori_baju`, `tersewa_baju`, `rating_baju`, `harga_baju`, `foto_baju`, `deskripsi_baju`, `ukuran_s`, `ukuran_m`, `ukuran_l`, `pilih_ukuran_s`, `pilih_ukuran_m`, `pilih_ukuran_l`, `pemilik_baju`, `foto_pemilik`, `deskripsi_toko`, `alamat_toko`, `kontak_pemilik`, `status_tersedia`, `tanggal_1_s`, `tanggal_1_m`, `tanggal_1_l`, `tanggal_2_s`, `tanggal_2_m`, `tanggal_2_l`, `tanggal_3_s`, `tanggal_3_m`, `tanggal_3_l`, `tanggal_4_s`, `tanggal_4_m`, `tanggal_4_l`, `tanggal_5_s`, `tanggal_5_m`, `tanggal_5_l`, `tanggal_6_s`, `tanggal_6_m`, `tanggal_6_l`, `tanggal_7_s`, `tanggal_7_m`, `tanggal_7_l`, `tanggal_8_s`, `tanggal_8_m`, `tanggal_8_l`, `tanggal_9_s`, `tanggal_9_m`, `tanggal_9_l`, `tanggal_10_s`, `tanggal_10_m`, `tanggal_10_l`, `tanggal_11_s`, `tanggal_11_m`, `tanggal_11_l`, `tanggal_12_s`, `tanggal_12_m`, `tanggal_12_l`, `tanggal_13_s`, `tanggal_13_m`, `tanggal_13_l`, `tanggal_14_s`, `tanggal_14_m`, `tanggal_14_l`, `tanggal_15_s`, `tanggal_15_m`, `tanggal_15_l`, `tanggal_16_s`, `tanggal_16_m`, `tanggal_16_l`, `tanggal_17_s`, `tanggal_17_m`, `tanggal_17_l`, `tanggal_18_s`, `tanggal_18_m`, `tanggal_18_l`, `tanggal_19_s`, `tanggal_19_m`, `tanggal_19_l`, `tanggal_20_s`, `tanggal_20_m`, `tanggal_20_l`, `tanggal_21_s`, `tanggal_21_m`, `tanggal_21_l`, `tanggal_22_s`, `tanggal_22_m`, `tanggal_22_l`, `tanggal_23_s`, `tanggal_23_m`, `tanggal_23_l`, `tanggal_24_s`, `tanggal_24_m`, `tanggal_24_l`, `tanggal_25_s`, `tanggal_25_m`, `tanggal_25_l`, `tanggal_26_s`, `tanggal_26_m`, `tanggal_26_l`, `tanggal_27_s`, `tanggal_27_m`, `tanggal_27_l`, `tanggal_28_s`, `tanggal_28_m`, `tanggal_28_l`, `tanggal_29_s`, `tanggal_29_m`, `tanggal_29_l`, `tanggal_30_s`, `tanggal_30_m`, `tanggal_30_l`, `tanggal_31_s`, `tanggal_31_m`, `tanggal_31_l`) VALUES
(1, 'Kaedehara Kazuha - Genshin Impact', 'Cosplay', 5, 5, 100000, '..\\img\\data_kostum\\kazuha.jpg', 'Transformasikan penampilan Anda menjadi karakter Kaedehara Kazuha, seorang ronin elegan dari Genshin Impact! Kostum ini dirancang dengan detail tinggi dan material berkualitas premium untuk memberikan tampilan yang autentik dan nyaman dipakai.\r\n\r\nSpesifikasi Produk:\r\nDetail Kostum: Atasan, celana pendek, pelindung lengan, sarung tangan, dan aksesoris khas Kazuha.\r\nMaterial: Kombinasi kain polyester dan katun berkualitas tinggi, ringan, dan nyaman dipakai seharian.\r\nUkuran Tersedia: S, M, L (dilengkapi panduan ukuran untuk memastikan kesesuaian).\r\nWarna & Desain: Mengikuti desain asli dari Kaedehara Kazuha dengan warna-warna mencolok seperti merah, hitam, dan sentuhan emas.\r\nHarga Sewa:\r\nRp100.000 per hari.\r\n\r\nDapatkan pengalaman cosplay terbaik dengan kostum ini, cocok untuk acara cosplay, photoshoot, atau sekadar memenuhi hobi Anda sebagai Traveler di dunia Teyvat! Segera pesan sekarang sebelum kehabisan!', 2, 3, 4, 1, 1, 1, 'Achul', '..\\img\\data_toko\\pp_toko\\Achul.jpg', 'Belilahhhhhhhhhhhhhhhhhhhhh......', 'Jalan Kemerdekaan 3, Batu Hijau, Seguling-guling, Ajo City', '6289668914466', 1, 2, 3, 0, 1, 0, 0, 3, 0, 0, 0, 0, 2, 0, 1, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 2, 0, 0, 0, 3, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 3, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 2, 0, 0, 0, 0, 1, 0, 3, 0, 1, 0, 4),
(2, 'Admin KECE (kurangin KECEpatan)', 'Admin', 1000, 5, 1000, '..\\img\\data_kostum\\admin bgt.jpg', 'MAS GITA.... MASS GITA..... HMPPSSSS SYEDDIHHHH SANGAT LANSOISNAONSAOINSOASN\r\n\r\nDI SAKITIN AMA MAS N ASYEDIHHHH\r\n\r\nSYEDIGGHH MENANGIS LAHH KAU KAN JUGA MANUSIA.', 1, 2, 3, 1, 1, 1, 'Bungek Mucikari Store', '..\\img\\data_toko\\pp_toko\\bunga mucikari.png', 'SENGGOL DIKIT TUSUK REWEL DIKIT SUSUK', 'Kos kosan Bunga', '1234567', 1, 5, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `databaju`
--
ALTER TABLE `databaju`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `databaju`
--
ALTER TABLE `databaju`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
