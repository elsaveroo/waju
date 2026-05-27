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
-- Table structure for table `dataakun`
--

CREATE TABLE `dataakun` (
  `id` int NOT NULL,
  `nama_pengguna` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `kata_sandi` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `nomor_telepon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nik_pengguna` varchar(300) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `alamat_pengguna` varchar(300) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `foto_pengguna` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '..\\img\\icon\\profile.jpg',
  `status_admin` tinyint(1) DEFAULT NULL,
  `status_update` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dataakun`
--

INSERT INTO `dataakun` (`id`, `nama_pengguna`, `kata_sandi`, `email`, `nomor_telepon`, `nik_pengguna`, `alamat_pengguna`, `foto_pengguna`, `status_admin`, `status_update`) VALUES
(1, 'achul', '202cb962ac59075b964b07152d234b70', 'arulnasrullah2468@gmail.com', '+6289668914466', '1267357162536712', 'Jalan Putri Hijau', '../img/data_pengguna/kazuhalagi.gif', 1, 0),
(3, 'politeknik', '202cb962ac59075b964b07152d234b70', 'politeknik@gmail.com', '+62123123123123', '1267357162536712', 'Polikteknik Negeri Batam', '../img/data_pengguna/Gedung.jpg', NULL, 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dataakun`
--
ALTER TABLE `dataakun`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `dataakun`
--
ALTER TABLE `dataakun`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
