-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 27, 2026 at 03:31 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `peminjaman_alat`
--

-- --------------------------------------------------------

--
-- Table structure for table `alats`
--

CREATE TABLE `alats` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_alat` varchar(255) NOT NULL,
  `kategori_id` bigint(20) UNSIGNED NOT NULL,
  `stok` int(11) NOT NULL,
  `kondisi` enum('baik','rusak_ringan','rusak_berat') NOT NULL DEFAULT 'baik',
  `deskripsi` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `soft_delete` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0 = active, 1 = deleted'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `alats`
--

INSERT INTO `alats` (`id`, `nama_alat`, `kategori_id`, `stok`, `kondisi`, `deskripsi`, `created_at`, `updated_at`, `deleted_at`, `soft_delete`) VALUES
(1, 'Laptop ASUS ROG', 1, 6, 'baik', 'Laptop gaming high performance', '2026-02-26 17:41:36', '2026-02-26 17:45:55', NULL, 0),
(2, 'Printer Epson L3210', 1, 3, 'baik', 'Printer multifungsi', '2026-02-26 17:41:36', '2026-02-26 19:17:51', NULL, 0),
(3, 'Proyektor BenQ', 1, 2, 'baik', 'Proyektor presentasi', '2026-02-26 17:41:36', '2026-02-26 17:41:36', NULL, 0),
(4, 'Meja Kerja', 2, 10, 'baik', 'Meja kerja ergonomis', '2026-02-26 17:41:36', '2026-02-26 19:26:19', '2026-02-26 19:26:19', 0),
(5, 'Kursi Kantor', 2, 15, 'baik', 'Kursi kantor dengan sandaran', '2026-02-26 17:41:36', '2026-02-26 17:41:36', NULL, 0),
(6, 'Filing Cabinet', 2, 4, 'baik', 'Lemari arsip kantor', '2026-02-26 17:41:36', '2026-02-26 18:28:33', NULL, 0),
(7, 'Bor Listrik', 3, 2, 'baik', 'Bor listrik dengan berbagai mata bor', '2026-02-26 17:41:36', '2026-02-26 18:56:53', NULL, 0),
(8, 'Gerinda Tangan', 3, 2, 'baik', 'Gerinda tangan untuk cutting', '2026-02-26 17:41:36', '2026-02-26 19:27:37', '2026-02-26 19:27:37', 0),
(9, 'Palu Godam', 3, 5, 'baik', 'Palu godam untuk konstruksi', '2026-02-26 17:41:36', '2026-02-26 17:41:36', NULL, 0),
(10, 'PC Desktop Core i7', 4, 4, 'baik', 'PC desktop untuk programming', '2026-02-26 17:41:36', '2026-02-26 17:41:36', NULL, 0),
(11, 'Monitor LG 24\"', 4, 6, 'baik', 'Monitor LED 24 inch', '2026-02-26 17:41:36', '2026-02-26 19:22:06', NULL, 0),
(12, 'Keyboard Mechanical', 4, 8, 'baik', 'Keyboard mechanical RGB', '2026-02-26 17:41:36', '2026-02-26 17:41:36', NULL, 0),
(13, 'Speaker Bluetooth', 5, 4, 'baik', 'Speaker bluetooth portable', '2026-02-26 17:41:36', '2026-02-26 17:41:36', NULL, 0),
(14, 'Microphone Wireless', 5, 2, 'baik', 'Microphone wireless untuk presentasi', '2026-02-26 17:41:36', '2026-02-26 17:41:36', NULL, 0),
(15, 'Camera DSLR', 5, 1, 'rusak_ringan', 'Kamera DSLR untuk dokumentasi', '2026-02-26 17:41:36', '2026-02-26 17:41:36', NULL, 0),
(16, 'Basket Ball', 6, 10, 'baik', 'Bola basket standar', '2026-02-26 17:41:36', '2026-02-26 17:41:36', NULL, 0),
(17, 'Sepak Bola', 6, 12, 'baik', 'Bola sepak bola', '2026-02-26 17:41:36', '2026-02-26 18:29:12', NULL, 0),
(18, 'Raket Badminton', 6, 6, 'baik', 'Raket badminton professional', '2026-02-26 17:41:36', '2026-02-26 17:41:36', NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-admin@gmail.com|127.0.0.1', 'i:1;', 1772153168),
('laravel-cache-admin@gmail.com|127.0.0.1:timer', 'i:1772153167;', 1772153167);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kategoris`
--

CREATE TABLE `kategoris` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_kategori` varchar(255) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `soft_delete` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0 = active, 1 = deleted'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kategoris`
--

INSERT INTO `kategoris` (`id`, `nama_kategori`, `deskripsi`, `created_at`, `updated_at`, `deleted_at`, `soft_delete`) VALUES
(1, 'Elektronik', 'Peralatan elektronik dan gadget', '2026-02-26 17:41:36', '2026-02-26 17:41:36', NULL, 0),
(2, 'Peralatan Kantor', 'Peralatan untuk kebutuhan kantor', '2026-02-26 17:41:36', '2026-02-26 17:41:36', NULL, 0),
(3, 'Alat Berat', 'Peralatan konstruksi dan alat berat', '2026-02-26 17:41:36', '2026-02-26 17:41:36', NULL, 0),
(4, 'Komputer & IT', 'Peralatan komputer dan teknologi informasi', '2026-02-26 17:41:36', '2026-02-26 17:41:36', NULL, 0),
(5, 'Audio Visual', 'Peralatan audio dan visual', '2026-02-26 17:41:36', '2026-02-26 17:41:36', NULL, 0),
(6, 'Olahraga', 'Peralatan olahraga dan fitness', '2026-02-26 17:41:36', '2026-02-26 17:41:36', NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `log_activities`
--

CREATE TABLE `log_activities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `aktivitas` varchar(255) NOT NULL,
  `waktu` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `log_activities`
--

INSERT INTO `log_activities` (`id`, `user_id`, `aktivitas`, `waktu`, `created_at`, `updated_at`) VALUES
(1, 1, 'Melihat daftar pengembalian', '2026-02-26 17:43:43', '2026-02-26 17:43:43', '2026-02-26 17:43:43'),
(2, 3, 'Melihat daftar alat tersedia', '2026-02-26 17:44:29', '2026-02-26 17:44:29', '2026-02-26 17:44:29'),
(3, 3, 'Melihat daftar peminjaman saya', '2026-02-26 17:44:32', '2026-02-26 17:44:32', '2026-02-26 17:44:32'),
(4, 3, 'Mengajukan pengembalian: Laptop ASUS ROG', '2026-02-26 17:44:49', '2026-02-26 17:44:49', '2026-02-26 17:44:49'),
(5, 3, 'Melihat daftar peminjaman saya', '2026-02-26 17:44:50', '2026-02-26 17:44:50', '2026-02-26 17:44:50'),
(6, 1, 'Melihat daftar pengembalian', '2026-02-26 17:45:25', '2026-02-26 17:45:26', '2026-02-26 17:45:26'),
(7, 1, 'Memverifikasi pengembalian: Laptop ASUS ROG oleh User Test', '2026-02-26 17:45:55', '2026-02-26 17:45:55', '2026-02-26 17:45:55'),
(8, 1, 'Melihat daftar pengembalian', '2026-02-26 17:45:55', '2026-02-26 17:45:55', '2026-02-26 17:45:55'),
(9, 3, 'Melihat daftar peminjaman saya', '2026-02-26 17:46:25', '2026-02-26 17:46:25', '2026-02-26 17:46:25'),
(10, 3, 'Melihat daftar alat tersedia', '2026-02-26 17:46:31', '2026-02-26 17:46:31', '2026-02-26 17:46:31'),
(11, 3, 'Melihat daftar peminjaman saya', '2026-02-26 17:46:37', '2026-02-26 17:46:37', '2026-02-26 17:46:37'),
(12, 3, 'Melihat daftar alat tersedia', '2026-02-26 17:46:48', '2026-02-26 17:46:48', '2026-02-26 17:46:48'),
(13, 3, 'Melihat daftar peminjaman saya', '2026-02-26 17:46:56', '2026-02-26 17:46:56', '2026-02-26 17:46:56'),
(14, 3, 'Mengklaim telah membayar denda - menunggu konfirmasi admin', '2026-02-26 17:47:01', '2026-02-26 17:47:01', '2026-02-26 17:47:01'),
(15, 3, 'Melihat daftar peminjaman saya', '2026-02-26 17:47:02', '2026-02-26 17:47:02', '2026-02-26 17:47:02'),
(16, 1, 'Melihat daftar pengembalian', '2026-02-26 17:47:27', '2026-02-26 17:47:27', '2026-02-26 17:47:27'),
(17, 1, 'Mengonfirmasi pembayaran denda untuk pengembalian #5', '2026-02-26 17:47:33', '2026-02-26 17:47:33', '2026-02-26 17:47:33'),
(18, 1, 'Melihat daftar pengembalian', '2026-02-26 17:47:34', '2026-02-26 17:47:34', '2026-02-26 17:47:34'),
(19, 1, 'Melihat daftar user', '2026-02-26 17:47:52', '2026-02-26 17:47:52', '2026-02-26 17:47:52'),
(20, 1, 'Melihat laporan log activity', '2026-02-26 17:48:12', '2026-02-26 17:48:12', '2026-02-26 17:48:12'),
(21, 3, 'Melihat daftar alat tersedia', '2026-02-26 18:13:30', '2026-02-26 18:13:30', '2026-02-26 18:13:30'),
(22, 3, 'Melihat daftar peminjaman saya', '2026-02-26 18:13:40', '2026-02-26 18:13:40', '2026-02-26 18:13:40'),
(23, 3, 'Melihat daftar alat tersedia', '2026-02-26 18:13:50', '2026-02-26 18:13:50', '2026-02-26 18:13:50'),
(24, 3, 'Mengajukan peminjaman: Bor Listrik (2 unit)', '2026-02-26 18:14:07', '2026-02-26 18:14:07', '2026-02-26 18:14:07'),
(25, 3, 'Melihat daftar peminjaman saya', '2026-02-26 18:14:07', '2026-02-26 18:14:07', '2026-02-26 18:14:07'),
(26, 8, 'Melihat daftar pengembalian', '2026-02-26 18:16:16', '2026-02-26 18:16:16', '2026-02-26 18:16:16'),
(27, 8, 'Melihat daftar peminjaman', '2026-02-26 18:16:20', '2026-02-26 18:16:20', '2026-02-26 18:16:20'),
(28, 8, 'Menyetujui peminjaman: Bor Listrik (2 unit) oleh User Test', '2026-02-26 18:16:25', '2026-02-26 18:16:25', '2026-02-26 18:16:25'),
(29, 8, 'Melihat daftar peminjaman', '2026-02-26 18:16:26', '2026-02-26 18:16:26', '2026-02-26 18:16:26'),
(30, 1, 'Melihat daftar alat', '2026-02-26 18:16:59', '2026-02-26 18:16:59', '2026-02-26 18:16:59'),
(31, 1, 'Melihat daftar user', '2026-02-26 18:27:37', '2026-02-26 18:27:37', '2026-02-26 18:27:37'),
(32, 1, 'Melihat daftar kategori', '2026-02-26 18:27:42', '2026-02-26 18:27:42', '2026-02-26 18:27:42'),
(33, 1, 'Melihat daftar alat', '2026-02-26 18:27:45', '2026-02-26 18:27:45', '2026-02-26 18:27:45'),
(34, 1, 'Mengupdate alat: Filing Cabinet', '2026-02-26 18:28:33', '2026-02-26 18:28:33', '2026-02-26 18:28:33'),
(35, 1, 'Melihat daftar alat', '2026-02-26 18:28:34', '2026-02-26 18:28:34', '2026-02-26 18:28:34'),
(36, 1, 'Melihat daftar alat', '2026-02-26 18:28:38', '2026-02-26 18:28:38', '2026-02-26 18:28:38'),
(37, 1, 'Melihat daftar alat', '2026-02-26 18:28:52', '2026-02-26 18:28:52', '2026-02-26 18:28:52'),
(38, 1, 'Melihat daftar alat', '2026-02-26 18:28:56', '2026-02-26 18:28:56', '2026-02-26 18:28:56'),
(39, 1, 'Mengupdate alat: Sepak Bola', '2026-02-26 18:29:12', '2026-02-26 18:29:12', '2026-02-26 18:29:12'),
(40, 1, 'Melihat daftar alat', '2026-02-26 18:29:12', '2026-02-26 18:29:12', '2026-02-26 18:29:12'),
(41, 1, 'Melihat daftar alat', '2026-02-26 18:29:17', '2026-02-26 18:29:17', '2026-02-26 18:29:17'),
(42, 1, 'Melihat daftar pengembalian', '2026-02-26 18:35:36', '2026-02-26 18:35:36', '2026-02-26 18:35:36'),
(43, 3, 'Melihat daftar alat tersedia', '2026-02-26 18:36:38', '2026-02-26 18:36:38', '2026-02-26 18:36:38'),
(44, 3, 'Melihat daftar alat tersedia', '2026-02-26 18:37:18', '2026-02-26 18:37:18', '2026-02-26 18:37:18'),
(45, 3, 'Mengajukan peminjaman: Laptop ASUS ROG (1 unit)', '2026-02-26 18:37:33', '2026-02-26 18:37:33', '2026-02-26 18:37:33'),
(46, 3, 'Melihat daftar peminjaman saya', '2026-02-26 18:37:34', '2026-02-26 18:37:34', '2026-02-26 18:37:34'),
(47, 3, 'Membatalkan pengajuan peminjaman', '2026-02-26 18:37:38', '2026-02-26 18:37:38', '2026-02-26 18:37:38'),
(48, 3, 'Melihat daftar peminjaman saya', '2026-02-26 18:37:38', '2026-02-26 18:37:38', '2026-02-26 18:37:38'),
(49, 3, 'Melihat daftar alat tersedia', '2026-02-26 18:37:45', '2026-02-26 18:37:45', '2026-02-26 18:37:45'),
(50, 3, 'Mengajukan peminjaman: Printer Epson L3210 (1 unit)', '2026-02-26 18:38:01', '2026-02-26 18:38:01', '2026-02-26 18:38:01'),
(51, 3, 'Melihat daftar peminjaman saya', '2026-02-26 18:38:01', '2026-02-26 18:38:01', '2026-02-26 18:38:01'),
(52, 8, 'Melihat daftar peminjaman', '2026-02-26 18:38:30', '2026-02-26 18:38:30', '2026-02-26 18:38:30'),
(53, 8, 'Menyetujui peminjaman: Printer Epson L3210 (1 unit) oleh User Test', '2026-02-26 18:38:45', '2026-02-26 18:38:45', '2026-02-26 18:38:45'),
(54, 3, 'Melihat daftar alat tersedia', '2026-02-26 18:39:11', '2026-02-26 18:39:11', '2026-02-26 18:39:11'),
(55, 3, 'Melihat daftar peminjaman saya', '2026-02-26 18:39:14', '2026-02-26 18:39:14', '2026-02-26 18:39:14'),
(56, 3, 'Mengajukan pengembalian: Printer Epson L3210', '2026-02-26 18:39:24', '2026-02-26 18:39:24', '2026-02-26 18:39:24'),
(57, 3, 'Melihat daftar peminjaman saya', '2026-02-26 18:39:24', '2026-02-26 18:39:24', '2026-02-26 18:39:24'),
(58, 1, 'Melihat daftar peminjaman', '2026-02-26 18:39:47', '2026-02-26 18:39:47', '2026-02-26 18:39:47'),
(59, 1, 'Melihat daftar pengembalian', '2026-02-26 18:39:56', '2026-02-26 18:39:56', '2026-02-26 18:39:56'),
(60, 1, 'Memverifikasi pengembalian: Printer Epson L3210 oleh User Test', '2026-02-26 18:40:24', '2026-02-26 18:40:24', '2026-02-26 18:40:24'),
(61, 1, 'Melihat daftar pengembalian', '2026-02-26 18:40:24', '2026-02-26 18:40:24', '2026-02-26 18:40:24'),
(62, 3, 'Melihat daftar peminjaman saya', '2026-02-26 18:40:55', '2026-02-26 18:40:55', '2026-02-26 18:40:55'),
(63, 3, 'Mengklaim telah membayar denda - menunggu konfirmasi admin', '2026-02-26 18:41:07', '2026-02-26 18:41:07', '2026-02-26 18:41:07'),
(64, 1, 'Melihat daftar alat', '2026-02-26 18:41:24', '2026-02-26 18:41:24', '2026-02-26 18:41:24'),
(65, 1, 'Melihat daftar pengembalian', '2026-02-26 18:41:27', '2026-02-26 18:41:27', '2026-02-26 18:41:27'),
(66, 1, 'Mengonfirmasi pembayaran denda untuk pengembalian #6', '2026-02-26 18:41:30', '2026-02-26 18:41:30', '2026-02-26 18:41:30'),
(67, 1, 'Melihat daftar pengembalian', '2026-02-26 18:41:30', '2026-02-26 18:41:30', '2026-02-26 18:41:30'),
(68, 1, 'Melihat daftar user', '2026-02-26 18:44:20', '2026-02-26 18:44:20', '2026-02-26 18:44:20'),
(69, 1, 'Melihat daftar user', '2026-02-26 18:44:29', '2026-02-26 18:44:29', '2026-02-26 18:44:29'),
(70, 1, 'Melihat daftar user', '2026-02-26 18:45:00', '2026-02-26 18:45:00', '2026-02-26 18:45:00'),
(71, 1, 'Melihat daftar kategori', '2026-02-26 18:45:03', '2026-02-26 18:45:03', '2026-02-26 18:45:03'),
(72, 1, 'Melihat daftar alat', '2026-02-26 18:45:43', '2026-02-26 18:45:43', '2026-02-26 18:45:43'),
(73, 1, 'Melihat daftar peminjaman', '2026-02-26 18:46:01', '2026-02-26 18:46:01', '2026-02-26 18:46:01'),
(74, 1, 'Melihat daftar alat', '2026-02-26 18:46:06', '2026-02-26 18:46:06', '2026-02-26 18:46:06'),
(75, 1, 'Melihat daftar alat', '2026-02-26 18:46:11', '2026-02-26 18:46:11', '2026-02-26 18:46:11'),
(76, 1, 'Melihat daftar peminjaman', '2026-02-26 18:47:21', '2026-02-26 18:47:21', '2026-02-26 18:47:21'),
(77, 1, 'Melihat daftar pengembalian', '2026-02-26 18:47:26', '2026-02-26 18:47:26', '2026-02-26 18:47:26'),
(78, 3, 'Melihat daftar peminjaman saya', '2026-02-26 18:47:55', '2026-02-26 18:47:55', '2026-02-26 18:47:55'),
(79, 3, 'Mengajukan pengembalian: Bor Listrik', '2026-02-26 18:48:00', '2026-02-26 18:48:00', '2026-02-26 18:48:00'),
(80, 3, 'Melihat daftar peminjaman saya', '2026-02-26 18:48:00', '2026-02-26 18:48:00', '2026-02-26 18:48:00'),
(81, 8, 'Melihat daftar pengembalian', '2026-02-26 18:48:17', '2026-02-26 18:48:17', '2026-02-26 18:48:17'),
(82, 8, 'Melihat daftar peminjaman', '2026-02-26 18:54:30', '2026-02-26 18:54:30', '2026-02-26 18:54:30'),
(83, 8, 'Menyetujui peminjaman: Printer Epson L3210 (0 unit) oleh John Doe', '2026-02-26 18:54:37', '2026-02-26 18:54:37', '2026-02-26 18:54:37'),
(84, 8, 'Melihat daftar peminjaman', '2026-02-26 18:54:37', '2026-02-26 18:54:37', '2026-02-26 18:54:37'),
(85, 8, 'Melihat daftar pengembalian', '2026-02-26 18:54:43', '2026-02-26 18:54:43', '2026-02-26 18:54:43'),
(86, 8, 'Melihat daftar pengembalian', '2026-02-26 18:55:16', '2026-02-26 18:55:16', '2026-02-26 18:55:16'),
(87, 8, 'Memverifikasi pengembalian: Bor Listrik oleh User Test', '2026-02-26 18:56:53', '2026-02-26 18:56:53', '2026-02-26 18:56:53'),
(88, 8, 'Melihat daftar pengembalian', '2026-02-26 18:56:54', '2026-02-26 18:56:54', '2026-02-26 18:56:54'),
(89, 8, 'Melihat daftar pengembalian', '2026-02-26 18:57:07', '2026-02-26 18:57:07', '2026-02-26 18:57:07'),
(90, 1, 'Melihat daftar pengembalian', '2026-02-26 18:57:28', '2026-02-26 18:57:28', '2026-02-26 18:57:28'),
(91, 3, 'Melihat daftar peminjaman saya', '2026-02-26 18:57:56', '2026-02-26 18:57:56', '2026-02-26 18:57:56'),
(92, 3, 'Mengklaim telah membayar denda - menunggu konfirmasi admin', '2026-02-26 18:58:00', '2026-02-26 18:58:00', '2026-02-26 18:58:00'),
(93, 3, 'Melihat daftar peminjaman saya', '2026-02-26 18:58:00', '2026-02-26 18:58:00', '2026-02-26 18:58:00'),
(94, 1, 'Melihat daftar peminjaman', '2026-02-26 18:58:19', '2026-02-26 18:58:19', '2026-02-26 18:58:19'),
(95, 1, 'Melihat daftar pengembalian', '2026-02-26 18:58:23', '2026-02-26 18:58:23', '2026-02-26 18:58:23'),
(96, 1, 'Mengonfirmasi pembayaran denda untuk pengembalian #7', '2026-02-26 18:58:25', '2026-02-26 18:58:25', '2026-02-26 18:58:25'),
(97, 1, 'Melihat daftar pengembalian', '2026-02-26 18:58:26', '2026-02-26 18:58:26', '2026-02-26 18:58:26'),
(98, 7, 'Melihat daftar alat tersedia', '2026-02-26 19:00:03', '2026-02-26 19:00:03', '2026-02-26 19:00:03'),
(99, 7, 'Mengajukan peminjaman: Meja Kerja (1 unit)', '2026-02-26 19:01:07', '2026-02-26 19:01:07', '2026-02-26 19:01:07'),
(100, 7, 'Melihat daftar peminjaman saya', '2026-02-26 19:01:08', '2026-02-26 19:01:08', '2026-02-26 19:01:08'),
(101, 8, 'Melihat daftar pengembalian', '2026-02-26 19:01:30', '2026-02-26 19:01:30', '2026-02-26 19:01:30'),
(102, 8, 'Melihat daftar peminjaman', '2026-02-26 19:02:28', '2026-02-26 19:02:28', '2026-02-26 19:02:28'),
(103, 8, 'Menyetujui peminjaman: Meja Kerja (1 unit) oleh Siti Nurhaliza', '2026-02-26 19:02:32', '2026-02-26 19:02:32', '2026-02-26 19:02:32'),
(104, 8, 'Melihat daftar peminjaman', '2026-02-26 19:02:33', '2026-02-26 19:02:33', '2026-02-26 19:02:33'),
(105, 8, 'Melihat daftar pengembalian', '2026-02-26 19:02:37', '2026-02-26 19:02:37', '2026-02-26 19:02:37'),
(106, 7, 'Melihat daftar peminjaman saya', '2026-02-26 19:03:03', '2026-02-26 19:03:03', '2026-02-26 19:03:03'),
(107, 7, 'Mengajukan pengembalian: Meja Kerja', '2026-02-26 19:03:07', '2026-02-26 19:03:07', '2026-02-26 19:03:07'),
(108, 7, 'Melihat daftar peminjaman saya', '2026-02-26 19:03:08', '2026-02-26 19:03:08', '2026-02-26 19:03:08'),
(109, 8, 'Melihat daftar pengembalian', '2026-02-26 19:03:27', '2026-02-26 19:03:27', '2026-02-26 19:03:27'),
(110, 8, 'Melihat daftar peminjaman', '2026-02-26 19:03:34', '2026-02-26 19:03:34', '2026-02-26 19:03:34'),
(111, 1, 'Melihat daftar peminjaman', '2026-02-26 19:03:52', '2026-02-26 19:03:52', '2026-02-26 19:03:52'),
(112, 1, 'Melihat daftar pengembalian', '2026-02-26 19:03:57', '2026-02-26 19:03:57', '2026-02-26 19:03:57'),
(113, 1, 'Memverifikasi pengembalian: Meja Kerja oleh Siti Nurhaliza', '2026-02-26 19:04:10', '2026-02-26 19:04:10', '2026-02-26 19:04:10'),
(114, 1, 'Melihat daftar pengembalian', '2026-02-26 19:04:11', '2026-02-26 19:04:11', '2026-02-26 19:04:11'),
(115, 1, 'Melihat laporan log activity', '2026-02-26 19:04:19', '2026-02-26 19:04:19', '2026-02-26 19:04:19'),
(116, 7, 'Melihat daftar peminjaman saya', '2026-02-26 19:04:57', '2026-02-26 19:04:57', '2026-02-26 19:04:57'),
(117, 7, 'Mengklaim telah membayar denda - menunggu konfirmasi admin', '2026-02-26 19:05:41', '2026-02-26 19:05:41', '2026-02-26 19:05:41'),
(118, 7, 'Melihat daftar peminjaman saya', '2026-02-26 19:05:41', '2026-02-26 19:05:41', '2026-02-26 19:05:41'),
(119, 8, 'Melihat daftar pengembalian', '2026-02-26 19:06:08', '2026-02-26 19:06:08', '2026-02-26 19:06:08'),
(120, 1, 'Melihat daftar alat', '2026-02-26 19:06:26', '2026-02-26 19:06:26', '2026-02-26 19:06:26'),
(121, 1, 'Melihat daftar pengembalian', '2026-02-26 19:06:30', '2026-02-26 19:06:30', '2026-02-26 19:06:30'),
(122, 1, 'Mengonfirmasi pembayaran denda untuk pengembalian #8', '2026-02-26 19:06:33', '2026-02-26 19:06:33', '2026-02-26 19:06:33'),
(123, 1, 'Melihat daftar pengembalian', '2026-02-26 19:06:33', '2026-02-26 19:06:33', '2026-02-26 19:06:33'),
(124, 3, 'Melihat daftar alat tersedia', '2026-02-26 19:07:51', '2026-02-26 19:07:51', '2026-02-26 19:07:51'),
(125, 3, 'Melihat daftar alat tersedia', '2026-02-26 19:08:15', '2026-02-26 19:08:15', '2026-02-26 19:08:15'),
(126, 3, 'Melihat daftar alat tersedia', '2026-02-26 19:08:53', '2026-02-26 19:08:53', '2026-02-26 19:08:53'),
(127, 3, 'Melihat daftar alat tersedia', '2026-02-26 19:08:59', '2026-02-26 19:08:59', '2026-02-26 19:08:59'),
(128, 3, 'Melihat daftar peminjaman saya', '2026-02-26 19:09:24', '2026-02-26 19:09:24', '2026-02-26 19:09:24'),
(129, 1, 'Melihat daftar peminjaman', '2026-02-26 19:09:55', '2026-02-26 19:09:55', '2026-02-26 19:09:55'),
(130, 1, 'Melihat daftar pengembalian', '2026-02-26 19:10:05', '2026-02-26 19:10:05', '2026-02-26 19:10:05'),
(131, 1, 'Melihat laporan log activity', '2026-02-26 19:10:19', '2026-02-26 19:10:19', '2026-02-26 19:10:19'),
(132, 1, 'Melihat daftar pengembalian', '2026-02-26 19:15:59', '2026-02-26 19:15:59', '2026-02-26 19:15:59'),
(133, 5, 'Melihat daftar peminjaman saya', '2026-02-26 19:16:26', '2026-02-26 19:16:26', '2026-02-26 19:16:26'),
(134, 5, 'Melihat daftar alat tersedia', '2026-02-26 19:16:30', '2026-02-26 19:16:30', '2026-02-26 19:16:30'),
(135, 5, 'Mengajukan peminjaman: Printer Epson L3210 (1 unit)', '2026-02-26 19:16:42', '2026-02-26 19:16:42', '2026-02-26 19:16:42'),
(136, 5, 'Melihat daftar peminjaman saya', '2026-02-26 19:16:43', '2026-02-26 19:16:43', '2026-02-26 19:16:43'),
(137, 8, 'Melihat daftar peminjaman', '2026-02-26 19:17:01', '2026-02-26 19:17:01', '2026-02-26 19:17:01'),
(138, 8, 'Menyetujui peminjaman: Printer Epson L3210 (1 unit) oleh Jane Smith', '2026-02-26 19:17:04', '2026-02-26 19:17:04', '2026-02-26 19:17:04'),
(139, 8, 'Melihat daftar peminjaman', '2026-02-26 19:17:04', '2026-02-26 19:17:04', '2026-02-26 19:17:04'),
(140, 5, 'Melihat daftar peminjaman saya', '2026-02-26 19:17:19', '2026-02-26 19:17:19', '2026-02-26 19:17:19'),
(141, 5, 'Mengajukan pengembalian: Printer Epson L3210', '2026-02-26 19:17:22', '2026-02-26 19:17:22', '2026-02-26 19:17:22'),
(142, 5, 'Melihat daftar peminjaman saya', '2026-02-26 19:17:22', '2026-02-26 19:17:22', '2026-02-26 19:17:22'),
(143, 1, 'Melihat daftar peminjaman', '2026-02-26 19:17:36', '2026-02-26 19:17:36', '2026-02-26 19:17:36'),
(144, 1, 'Melihat daftar pengembalian', '2026-02-26 19:17:38', '2026-02-26 19:17:38', '2026-02-26 19:17:38'),
(145, 1, 'Memverifikasi pengembalian: Printer Epson L3210 oleh Jane Smith', '2026-02-26 19:17:51', '2026-02-26 19:17:51', '2026-02-26 19:17:51'),
(146, 1, 'Melihat daftar pengembalian', '2026-02-26 19:17:52', '2026-02-26 19:17:52', '2026-02-26 19:17:52'),
(147, 1, 'Melihat daftar pengembalian', '2026-02-26 19:19:50', '2026-02-26 19:19:50', '2026-02-26 19:19:50'),
(148, 3, 'Melihat daftar peminjaman saya', '2026-02-26 19:20:29', '2026-02-26 19:20:29', '2026-02-26 19:20:29'),
(149, 3, 'Melihat daftar alat tersedia', '2026-02-26 19:20:34', '2026-02-26 19:20:34', '2026-02-26 19:20:34'),
(150, 3, 'Mengajukan peminjaman: Monitor LG 24\" (1 unit)', '2026-02-26 19:20:47', '2026-02-26 19:20:47', '2026-02-26 19:20:47'),
(151, 3, 'Melihat daftar peminjaman saya', '2026-02-26 19:20:48', '2026-02-26 19:20:48', '2026-02-26 19:20:48'),
(152, 8, 'Melihat daftar pengembalian', '2026-02-26 19:21:06', '2026-02-26 19:21:06', '2026-02-26 19:21:06'),
(153, 8, 'Melihat daftar peminjaman', '2026-02-26 19:21:09', '2026-02-26 19:21:09', '2026-02-26 19:21:09'),
(154, 8, 'Menyetujui peminjaman: Monitor LG 24\" (1 unit) oleh User Test', '2026-02-26 19:21:12', '2026-02-26 19:21:12', '2026-02-26 19:21:12'),
(155, 8, 'Melihat daftar peminjaman', '2026-02-26 19:21:13', '2026-02-26 19:21:13', '2026-02-26 19:21:13'),
(156, 3, 'Melihat daftar peminjaman saya', '2026-02-26 19:21:29', '2026-02-26 19:21:29', '2026-02-26 19:21:29'),
(157, 3, 'Mengajukan pengembalian: Monitor LG 24\"', '2026-02-26 19:21:33', '2026-02-26 19:21:33', '2026-02-26 19:21:33'),
(158, 3, 'Melihat daftar peminjaman saya', '2026-02-26 19:21:33', '2026-02-26 19:21:33', '2026-02-26 19:21:33'),
(159, 1, 'Melihat daftar pengembalian', '2026-02-26 19:21:52', '2026-02-26 19:21:52', '2026-02-26 19:21:52'),
(160, 1, 'Memverifikasi pengembalian: Monitor LG 24\" oleh User Test', '2026-02-26 19:22:06', '2026-02-26 19:22:06', '2026-02-26 19:22:06'),
(161, 1, 'Melihat daftar pengembalian', '2026-02-26 19:22:07', '2026-02-26 19:22:07', '2026-02-26 19:22:07'),
(162, 1, 'Melihat daftar user', '2026-02-26 19:23:50', '2026-02-26 19:23:50', '2026-02-26 19:23:50'),
(163, 1, 'Melihat daftar kategori', '2026-02-26 19:23:54', '2026-02-26 19:23:54', '2026-02-26 19:23:54'),
(164, 1, 'Melihat daftar alat', '2026-02-26 19:23:58', '2026-02-26 19:23:58', '2026-02-26 19:23:58'),
(165, 1, 'Melihat daftar alat', '2026-02-26 19:25:43', '2026-02-26 19:25:43', '2026-02-26 19:25:43'),
(166, 1, 'Menghapus alat: Meja Kerja', '2026-02-26 19:26:19', '2026-02-26 19:26:19', '2026-02-26 19:26:19'),
(167, 1, 'Melihat daftar alat', '2026-02-26 19:26:19', '2026-02-26 19:26:19', '2026-02-26 19:26:19'),
(168, 1, 'Melihat daftar alat', '2026-02-26 19:27:31', '2026-02-26 19:27:31', '2026-02-26 19:27:31'),
(169, 1, 'Menghapus alat: Gerinda Tangan', '2026-02-26 19:27:37', '2026-02-26 19:27:37', '2026-02-26 19:27:37'),
(170, 1, 'Melihat daftar alat', '2026-02-26 19:27:38', '2026-02-26 19:27:38', '2026-02-26 19:27:38'),
(171, 1, 'Melihat daftar alat', '2026-02-26 19:27:44', '2026-02-26 19:27:44', '2026-02-26 19:27:44'),
(172, 1, 'Melihat daftar peminjaman', '2026-02-26 19:27:48', '2026-02-26 19:27:48', '2026-02-26 19:27:48'),
(173, 1, 'Melihat daftar pengembalian', '2026-02-26 19:27:52', '2026-02-26 19:27:52', '2026-02-26 19:27:52');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_02_25_101432_create_kategoris_table', 1),
(5, '2026_02_25_101434_create_alats_table', 1),
(6, '2026_02_25_101437_create_peminjamen_table', 1),
(7, '2026_02_25_101439_create_pengembalian_table', 1),
(8, '2026_02_25_101441_create_log_activities_table', 1),
(14, '2026_02_26_000000_add_denda_fields_to_pengembalian_table', 2),
(15, '2026_02_26_000001_add_menunggu_konfirmasi_status_to_peminjamen', 2),
(16, '2026_02_26_000001_add_soft_deletes_to_alats_and_kategoris', 2),
(17, '2026_02_26_000002_add_catatan_to_pengembalian_table', 2),
(18, '2026_02_26_000003_add_menunggu_konfirmasi_to_status_denda', 2),
(19, '2026_02_26_020000_add_soft_deletes_to_core_tables', 3),
(20, '2026_02_26_120000_add_soft_delete_column_to_alats_and_kategoris', 3),
(21, '2026_02_26_130000_update_roles_and_add_stok_to_peminjaman', 3),
(22, '2026_02_26_140000_update_users_role_column', 3);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `peminjamen`
--

CREATE TABLE `peminjamen` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `alat_id` bigint(20) UNSIGNED NOT NULL,
  `stok` int(11) NOT NULL DEFAULT 0 COMMENT 'Jumlah stok yang dipinjam pada saat peminjaman',
  `tanggal_pinjam` date NOT NULL,
  `tanggal_kembali` date NOT NULL,
  `status` enum('pending','disetujui','ditolak','dikembalikan','menunggu_konfirmasi_pengembalian') DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `peminjamen`
--

INSERT INTO `peminjamen` (`id`, `user_id`, `alat_id`, `stok`, `tanggal_pinjam`, `tanggal_kembali`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 3, 1, 0, '2026-02-22', '2026-03-01', 'dikembalikan', '2026-02-26 17:41:36', '2026-02-26 17:45:55', NULL),
(2, 4, 2, 0, '2026-02-24', '2026-03-03', 'disetujui', '2026-02-26 17:41:36', '2026-02-26 18:54:37', NULL),
(3, 5, 3, 0, '2026-02-20', '2026-02-26', 'dikembalikan', '2026-02-26 17:41:36', '2026-02-26 17:41:36', NULL),
(4, 6, 10, 0, '2026-02-25', '2026-03-04', 'disetujui', '2026-02-26 17:41:36', '2026-02-26 17:41:36', NULL),
(5, 7, 13, 0, '2026-02-26', '2026-03-02', 'ditolak', '2026-02-26 17:41:36', '2026-02-26 17:41:36', NULL),
(6, 3, 7, 2, '2026-02-27', '2026-03-02', 'dikembalikan', '2026-02-26 18:14:06', '2026-02-26 18:56:53', NULL),
(7, 3, 1, 1, '2026-02-27', '2026-03-06', 'pending', '2026-02-26 18:37:33', '2026-02-26 18:37:38', '2026-02-26 18:37:38'),
(8, 3, 2, 1, '2026-02-27', '2026-03-01', 'dikembalikan', '2026-02-26 18:38:01', '2026-02-26 18:40:24', NULL),
(9, 7, 4, 1, '2026-02-28', '2026-03-03', 'dikembalikan', '2026-02-26 19:01:07', '2026-02-26 19:04:10', NULL),
(10, 5, 2, 1, '2026-02-27', '2026-03-11', 'dikembalikan', '2026-02-26 19:16:42', '2026-02-26 19:17:51', NULL),
(11, 3, 11, 1, '2026-02-27', '2026-03-20', 'dikembalikan', '2026-02-26 19:20:47', '2026-02-26 19:22:06', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pengembalian`
--

CREATE TABLE `pengembalian` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `peminjaman_id` bigint(20) UNSIGNED NOT NULL,
  `tanggal_dikembalikan` date NOT NULL,
  `kondisi_setelah` enum('baik','rusak_ringan','rusak_berat') NOT NULL,
  `denda` decimal(10,2) DEFAULT NULL,
  `denda_keterlambatan` decimal(10,2) DEFAULT NULL,
  `denda_kerusakan` decimal(10,2) DEFAULT NULL,
  `total_denda` decimal(10,2) DEFAULT NULL,
  `status_denda` enum('belum_bayar','menunggu_konfirmasi','sudah_bayar') DEFAULT 'sudah_bayar',
  `catatan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pengembalian`
--

INSERT INTO `pengembalian` (`id`, `peminjaman_id`, `tanggal_dikembalikan`, `kondisi_setelah`, `denda`, `denda_keterlambatan`, `denda_kerusakan`, `total_denda`, `status_denda`, `catatan`, `created_at`, `updated_at`, `deleted_at`) VALUES
(2, 3, '2026-02-26', 'baik', 0.00, NULL, NULL, NULL, 'sudah_bayar', NULL, '2026-02-26 17:41:36', '2026-02-26 17:41:36', NULL),
(3, 1, '2026-02-27', 'baik', 0.00, 0.00, 0.00, 0.00, 'sudah_bayar', 'test', '2026-02-26 17:41:52', '2026-02-26 17:41:52', NULL),
(4, 2, '2026-02-27', 'rusak_berat', 100000.00, 0.00, 100000.00, 100000.00, 'belum_bayar', 'rusak woi', '2026-02-26 17:42:30', '2026-02-26 17:42:30', NULL),
(5, 1, '2026-02-27', 'rusak_berat', 10000000.00, 0.00, 10000000.00, 10000000.00, 'sudah_bayar', 'RUSAKK WAI', '2026-02-26 17:45:55', '2026-02-26 17:47:33', NULL),
(6, 8, '2026-03-02', 'baik', 10000.00, 10000.00, 0.00, 10000.00, 'sudah_bayar', NULL, '2026-02-26 18:40:24', '2026-02-26 18:41:30', NULL),
(7, 6, '2026-03-11', 'baik', 36000.00, 36000.00, 0.00, 36000.00, 'sudah_bayar', NULL, '2026-02-26 18:56:53', '2026-02-26 18:58:25', NULL),
(8, 9, '2026-03-04', 'baik', 4000.00, 4000.00, 0.00, 4000.00, 'sudah_bayar', NULL, '2026-02-26 19:04:10', '2026-02-26 19:06:33', NULL),
(9, 10, '2026-03-14', 'baik', 12000.00, 12000.00, 0.00, 12000.00, 'belum_bayar', NULL, '2026-02-26 19:17:51', '2026-02-26 19:17:51', NULL),
(10, 11, '2026-03-25', 'baik', 25000.00, 25000.00, 0.00, 25000.00, 'belum_bayar', NULL, '2026-02-26 19:22:06', '2026-02-26 19:22:06', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('e5OWf1ndXzw79a2xWJsa2kz7RpFH5JSl2FQd2kt1', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTTFsODZVZXNVUllGNjBqcmRBb0Zwa3hhd1BCNkVsRFVscDhReWljUyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fX0=', 1772159277);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'user',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Admin', 'admin@admin.com', NULL, '$2y$12$CWu2SCZYY2/iPRsJpdJbcOj7vpMVxYZ910ybd/uuaxl7v8G7no4Jm', 'admin', NULL, '2026-02-26 17:41:32', '2026-02-26 17:41:32', NULL),
(2, 'Super Admin', 'super@admin.com', NULL, '$2y$12$Ns.z8pSWotgc6r0fAm5m.eM7GA1JUw9FKpqXAFEViCzzOigNc621u', 'admin', NULL, '2026-02-26 17:41:32', '2026-02-26 17:41:32', NULL),
(3, 'User Test', 'user@user.com', NULL, '$2y$12$WKo.e9vxgRY9iP/mg11BeOAcYBNPBpGu8WcZI3jJiCU9CTqqMhRLG', 'user', 'vrcg1FNtqWOEB8ff1Qm4rZewg0KH073WRaJctJ8LcVQGtxrJl8QTUBEcFPPL', '2026-02-26 17:41:33', '2026-02-26 17:41:33', NULL),
(4, 'John Doe', 'john@user.com', NULL, '$2y$12$W1bXVz2xucOLiCaO7ZK5c.E15keealGHJF8NysG2FfqWYfOR.GVAO', 'user', NULL, '2026-02-26 17:41:34', '2026-02-26 17:41:34', NULL),
(5, 'Jane Smith', 'jane@user.com', NULL, '$2y$12$rquSabqQpLRkL98lUsSGFuQcK7Pg3vykkO8tUG71lKDPixqAePDTC', 'user', 'DQzxX6LxGtR7cjv0UqSVKEJgZFM9aHFOadt6GR9CC0DEczrFTZV05tvmhF6Y', '2026-02-26 17:41:34', '2026-02-26 17:41:34', NULL),
(6, 'Budi Santoso', 'budi@user.com', NULL, '$2y$12$OSgwm0JUqeXAaQGKpuOTHu.iXdXXvX8U2/YV4ktiTQUOw5ixpr4im', 'user', NULL, '2026-02-26 17:41:35', '2026-02-26 17:41:35', NULL),
(7, 'Siti Nurhaliza', 'siti@user.com', NULL, '$2y$12$2hpwnXou4mOZeP6JfyC8oOq34UpMTjjAffpG76BjpXNDPGGxzbzbe', 'user', NULL, '2026-02-26 17:41:35', '2026-02-26 17:41:35', NULL),
(8, 'Petugas', 'petugas@example.com', '2026-02-26 17:41:36', '$2y$12$Nx5bUgirVdEzJryKLO.gSOlswnwAS9Hql22mJ72CCrXcnl0BdwxKC', 'petugas', 'VTqvl5AkOJZtP7lBc2asuCDbhlK1aNlYcjdbpcRUfJTqEXrXxLtuvdCVreNz', '2026-02-26 17:41:36', '2026-02-26 17:41:36', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `alats`
--
ALTER TABLE `alats`
  ADD PRIMARY KEY (`id`),
  ADD KEY `alats_kategori_id_foreign` (`kategori_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kategoris`
--
ALTER TABLE `kategoris`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `log_activities`
--
ALTER TABLE `log_activities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `log_activities_user_id_foreign` (`user_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `peminjamen`
--
ALTER TABLE `peminjamen`
  ADD PRIMARY KEY (`id`),
  ADD KEY `peminjamen_user_id_foreign` (`user_id`),
  ADD KEY `peminjamen_alat_id_foreign` (`alat_id`);

--
-- Indexes for table `pengembalian`
--
ALTER TABLE `pengembalian`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pengembalian_peminjaman_id_foreign` (`peminjaman_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `alats`
--
ALTER TABLE `alats`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kategoris`
--
ALTER TABLE `kategoris`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `log_activities`
--
ALTER TABLE `log_activities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=174;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `peminjamen`
--
ALTER TABLE `peminjamen`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `pengembalian`
--
ALTER TABLE `pengembalian`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `alats`
--
ALTER TABLE `alats`
  ADD CONSTRAINT `alats_kategori_id_foreign` FOREIGN KEY (`kategori_id`) REFERENCES `kategoris` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `log_activities`
--
ALTER TABLE `log_activities`
  ADD CONSTRAINT `log_activities_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `peminjamen`
--
ALTER TABLE `peminjamen`
  ADD CONSTRAINT `peminjamen_alat_id_foreign` FOREIGN KEY (`alat_id`) REFERENCES `alats` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `peminjamen_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pengembalian`
--
ALTER TABLE `pengembalian`
  ADD CONSTRAINT `pengembalian_peminjaman_id_foreign` FOREIGN KEY (`peminjaman_id`) REFERENCES `peminjamen` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
