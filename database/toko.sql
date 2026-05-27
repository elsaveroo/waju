-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 28, 2024 at 01:42 PM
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
-- Table structure for table `toko`
--

CREATE TABLE `toko` (
  `id_baju` int NOT NULL,
  `nama_baju` varchar(300) DEFAULT NULL,
  `kategori_baju` varchar(300) DEFAULT NULL,
  `harga_baju` int DEFAULT NULL,
  `rating_baju` int DEFAULT NULL,
  `foto_baju` varchar(300) DEFAULT NULL,
  `deskripsi_baju` text,
  `status_tersedia` tinyint(1) DEFAULT '1',
  `nama_pemilik` varchar(300) DEFAULT NULL,
  `kontak_pemilik` varchar(300) DEFAULT NULL,
  `alamat_pemilik` varchar(300) DEFAULT NULL,
  `id_pemilik` int DEFAULT NULL,
  `ukuran_s` int DEFAULT NULL,
  `ukuran_m` int DEFAULT NULL,
  `ukuran_l` int DEFAULT NULL,
  `jumlah_baju` int GENERATED ALWAYS AS (((`ukuran_s` + `ukuran_m`) + `ukuran_l`)) STORED,
  `tersewa_baju_s` int DEFAULT NULL,
  `tersewa_baju_m` int DEFAULT NULL,
  `tersewa_baju_l` int DEFAULT NULL,
  `jumlah_tersewa` int GENERATED ALWAYS AS (((`tersewa_baju_s` + `tersewa_baju_m`) + `tersewa_baju_l`)) STORED,
  `tanggal_1_s` int DEFAULT NULL,
  `tanggal_1_m` int DEFAULT NULL,
  `tanggal_1_l` int DEFAULT NULL,
  `tanggal_1` int GENERATED ALWAYS AS (((`tanggal_1_s` + `tanggal_1_m`) + `tanggal_1_l`)) STORED,
  `tanggal_2_s` int DEFAULT NULL,
  `tanggal_2_m` int DEFAULT NULL,
  `tanggal_2_l` int DEFAULT NULL,
  `tanggal_2` int GENERATED ALWAYS AS (((`tanggal_2_s` + `tanggal_2_m`) + `tanggal_2_l`)) STORED,
  `tanggal_3_s` int DEFAULT NULL,
  `tanggal_3_m` int DEFAULT NULL,
  `tanggal_3_l` int DEFAULT NULL,
  `tanggal_3` int GENERATED ALWAYS AS (((`tanggal_3_s` + `tanggal_3_m`) + `tanggal_3_l`)) STORED,
  `tanggal_4_s` int DEFAULT NULL,
  `tanggal_4_m` int DEFAULT NULL,
  `tanggal_4_l` int DEFAULT NULL,
  `tanggal_4` int GENERATED ALWAYS AS (((`tanggal_4_s` + `tanggal_4_m`) + `tanggal_4_l`)) STORED,
  `tanggal_5_s` int DEFAULT NULL,
  `tanggal_5_m` int DEFAULT NULL,
  `tanggal_5_l` int DEFAULT NULL,
  `tanggal_5` int GENERATED ALWAYS AS (((`tanggal_5_s` + `tanggal_5_m`) + `tanggal_5_l`)) STORED,
  `tanggal_6_s` int DEFAULT NULL,
  `tanggal_6_m` int DEFAULT NULL,
  `tanggal_6_l` int DEFAULT NULL,
  `tanggal_6` int GENERATED ALWAYS AS (((`tanggal_6_s` + `tanggal_6_m`) + `tanggal_6_l`)) STORED,
  `tanggal_7_s` int DEFAULT NULL,
  `tanggal_7_m` int DEFAULT NULL,
  `tanggal_7_l` int DEFAULT NULL,
  `tanggal_7` int GENERATED ALWAYS AS (((`tanggal_7_s` + `tanggal_7_m`) + `tanggal_7_l`)) STORED,
  `tanggal_8_s` int DEFAULT NULL,
  `tanggal_8_m` int DEFAULT NULL,
  `tanggal_8_l` int DEFAULT NULL,
  `tanggal_8` int GENERATED ALWAYS AS (((`tanggal_8_s` + `tanggal_8_m`) + `tanggal_8_l`)) STORED,
  `tanggal_9_s` int DEFAULT NULL,
  `tanggal_9_m` int DEFAULT NULL,
  `tanggal_9_l` int DEFAULT NULL,
  `tanggal_9` int GENERATED ALWAYS AS (((`tanggal_9_s` + `tanggal_9_m`) + `tanggal_9_l`)) STORED,
  `tanggal_10_s` int DEFAULT NULL,
  `tanggal_10_m` int DEFAULT NULL,
  `tanggal_10_l` int DEFAULT NULL,
  `tanggal_10` int GENERATED ALWAYS AS (((`tanggal_10_s` + `tanggal_10_m`) + `tanggal_10_l`)) STORED,
  `tanggal_11_s` int DEFAULT NULL,
  `tanggal_11_m` int DEFAULT NULL,
  `tanggal_11_l` int DEFAULT NULL,
  `tanggal_11` int GENERATED ALWAYS AS (((`tanggal_11_s` + `tanggal_11_m`) + `tanggal_11_l`)) STORED,
  `tanggal_12_s` int DEFAULT NULL,
  `tanggal_12_m` int DEFAULT NULL,
  `tanggal_12_l` int DEFAULT NULL,
  `tanggal_12` int GENERATED ALWAYS AS (((`tanggal_12_s` + `tanggal_12_m`) + `tanggal_12_l`)) STORED,
  `tanggal_13_s` int DEFAULT NULL,
  `tanggal_13_m` int DEFAULT NULL,
  `tanggal_13_l` int DEFAULT NULL,
  `tanggal_13` int GENERATED ALWAYS AS (((`tanggal_13_s` + `tanggal_13_m`) + `tanggal_13_l`)) STORED,
  `tanggal_14_s` int DEFAULT NULL,
  `tanggal_14_m` int DEFAULT NULL,
  `tanggal_14_l` int DEFAULT NULL,
  `tanggal_14` int GENERATED ALWAYS AS (((`tanggal_14_s` + `tanggal_14_m`) + `tanggal_14_l`)) STORED,
  `tanggal_15_s` int DEFAULT NULL,
  `tanggal_15_m` int DEFAULT NULL,
  `tanggal_15_l` int DEFAULT NULL,
  `tanggal_15` int GENERATED ALWAYS AS (((`tanggal_15_s` + `tanggal_15_m`) + `tanggal_15_l`)) STORED,
  `tanggal_16_s` int DEFAULT NULL,
  `tanggal_16_m` int DEFAULT NULL,
  `tanggal_16_l` int DEFAULT NULL,
  `tanggal_16` int GENERATED ALWAYS AS (((`tanggal_16_s` + `tanggal_16_m`) + `tanggal_16_l`)) STORED,
  `tanggal_17_s` int DEFAULT NULL,
  `tanggal_17_m` int DEFAULT NULL,
  `tanggal_17_l` int DEFAULT NULL,
  `tanggal_17` int GENERATED ALWAYS AS (((`tanggal_17_s` + `tanggal_17_m`) + `tanggal_17_l`)) STORED,
  `tanggal_18_s` int DEFAULT NULL,
  `tanggal_18_m` int DEFAULT NULL,
  `tanggal_18_l` int DEFAULT NULL,
  `tanggal_18` int GENERATED ALWAYS AS (((`tanggal_18_s` + `tanggal_18_m`) + `tanggal_18_l`)) STORED,
  `tanggal_19_s` int DEFAULT NULL,
  `tanggal_19_m` int DEFAULT NULL,
  `tanggal_19_l` int DEFAULT NULL,
  `tanggal_19` int GENERATED ALWAYS AS (((`tanggal_19_s` + `tanggal_19_m`) + `tanggal_19_l`)) STORED,
  `tanggal_20_s` int DEFAULT NULL,
  `tanggal_20_m` int DEFAULT NULL,
  `tanggal_20_l` int DEFAULT NULL,
  `tanggal_20` int GENERATED ALWAYS AS (((`tanggal_20_s` + `tanggal_20_m`) + `tanggal_20_l`)) STORED,
  `tanggal_21_s` int DEFAULT NULL,
  `tanggal_21_m` int DEFAULT NULL,
  `tanggal_21_l` int DEFAULT NULL,
  `tanggal_21` int GENERATED ALWAYS AS (((`tanggal_21_s` + `tanggal_21_m`) + `tanggal_21_l`)) STORED,
  `tanggal_22_s` int DEFAULT NULL,
  `tanggal_22_m` int DEFAULT NULL,
  `tanggal_22_l` int DEFAULT NULL,
  `tanggal_22` int GENERATED ALWAYS AS (((`tanggal_22_s` + `tanggal_22_m`) + `tanggal_22_l`)) STORED,
  `tanggal_23_s` int DEFAULT NULL,
  `tanggal_23_m` int DEFAULT NULL,
  `tanggal_23_l` int DEFAULT NULL,
  `tanggal_23` int GENERATED ALWAYS AS (((`tanggal_23_s` + `tanggal_23_m`) + `tanggal_23_l`)) STORED,
  `tanggal_24_s` int DEFAULT NULL,
  `tanggal_24_m` int DEFAULT NULL,
  `tanggal_24_l` int DEFAULT NULL,
  `tanggal_24` int GENERATED ALWAYS AS (((`tanggal_24_s` + `tanggal_24_m`) + `tanggal_24_l`)) STORED,
  `tanggal_25_s` int DEFAULT NULL,
  `tanggal_25_m` int DEFAULT NULL,
  `tanggal_25_l` int DEFAULT NULL,
  `tanggal_25` int GENERATED ALWAYS AS (((`tanggal_25_s` + `tanggal_25_m`) + `tanggal_25_l`)) STORED,
  `tanggal_26_s` int DEFAULT NULL,
  `tanggal_26_m` int DEFAULT NULL,
  `tanggal_26_l` int DEFAULT NULL,
  `tanggal_26` int GENERATED ALWAYS AS (((`tanggal_26_s` + `tanggal_26_m`) + `tanggal_26_l`)) STORED,
  `tanggal_27_s` int DEFAULT NULL,
  `tanggal_27_m` int DEFAULT NULL,
  `tanggal_27_l` int DEFAULT NULL,
  `tanggal_27` int GENERATED ALWAYS AS (((`tanggal_27_s` + `tanggal_27_m`) + `tanggal_27_l`)) STORED,
  `tanggal_28_s` int DEFAULT NULL,
  `tanggal_28_m` int DEFAULT NULL,
  `tanggal_28_l` int DEFAULT NULL,
  `tanggal_28` int GENERATED ALWAYS AS (((`tanggal_28_s` + `tanggal_28_m`) + `tanggal_28_l`)) STORED,
  `tanggal_29_s` int DEFAULT NULL,
  `tanggal_29_m` int DEFAULT NULL,
  `tanggal_29_l` int DEFAULT NULL,
  `tanggal_29` int GENERATED ALWAYS AS (((`tanggal_29_s` + `tanggal_29_m`) + `tanggal_29_l`)) STORED,
  `tanggal_30_s` int DEFAULT NULL,
  `tanggal_30_m` int DEFAULT NULL,
  `tanggal_30_l` int DEFAULT NULL,
  `tanggal_30` int GENERATED ALWAYS AS (((`tanggal_30_s` + `tanggal_30_m`) + `tanggal_30_l`)) STORED,
  `tanggal_31_s` int DEFAULT NULL,
  `tanggal_31_m` int DEFAULT NULL,
  `tanggal_31_l` int DEFAULT NULL,
  `tanggal_31` int GENERATED ALWAYS AS (((`tanggal_31_s` + `tanggal_31_m`) + `tanggal_31_l`)) STORED
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `toko`
--
ALTER TABLE `toko`
  ADD PRIMARY KEY (`id_baju`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `toko`
--
ALTER TABLE `toko`
  MODIFY `id_baju` int NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
