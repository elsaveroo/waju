-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 28, 2024 at 02:41 PM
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
-- Table structure for table `datatoko`
--

CREATE TABLE `datatoko` (
  `id` int NOT NULL,
  `nama_toko` varchar(300) NOT NULL,
  `deskripsi_toko` text,
  `rating_toko` int DEFAULT NULL,
  `jumlah_produk` int DEFAULT NULL,
  `jam_buka` int DEFAULT NULL,
  `jam_tutup` int DEFAULT NULL,
  `tanggal_daftar` int DEFAULT NULL,
  `kontak_toko` varchar(300) DEFAULT NULL,
  `alamat_toko` varchar(300) DEFAULT NULL,
  `foto_toko` varchar(300) DEFAULT NULL,
  `email_toko` varchar(300) NOT NULL,
  `kata_sandi` varchar(300) NOT NULL,
  `bulan_daftar` varchar(300) DEFAULT NULL,
  `tahun_daftar` varchar(300) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `datatoko`
--

INSERT INTO `datatoko` (`id`, `nama_toko`, `deskripsi_toko`, `rating_toko`, `jumlah_produk`, `jam_buka`, `jam_tutup`, `tanggal_daftar`, `kontak_toko`, `alamat_toko`, `foto_toko`, `email_toko`, `kata_sandi`, `bulan_daftar`, `tahun_daftar`) VALUES
(1, 'Achul', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'arulnasrullah2468@gmail.com', '202cb962ac59075b964b07152d234b70', NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `datatoko`
--
ALTER TABLE `datatoko`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `datatoko`
--
ALTER TABLE `datatoko`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
