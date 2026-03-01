-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 01, 2026 at 06:52 AM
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
-- Database: `peminjaman_sepeda`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_kategori` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id`, `nama_kategori`, `created_at`, `updated_at`) VALUES
(3, 'Sepeda balap', '2026-02-24 20:26:31', '2026-02-24 20:26:31'),
(4, 'Sepeda Gunung', '2026-02-24 21:38:43', '2026-02-24 21:38:43'),
(5, 'Sepeda BMX', '2026-02-24 21:40:03', '2026-02-24 21:40:03'),
(6, 'Sepeda Listrik', '2026-02-24 21:46:51', '2026-02-24 21:46:51'),
(7, 'Sepeda Touring', '2026-02-26 07:27:14', '2026-02-26 07:27:14');

-- --------------------------------------------------------

--
-- Table structure for table `log_aktivitas`
--

CREATE TABLE `log_aktivitas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `aktivitas` varchar(255) NOT NULL,
  `tanggal` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `log_aktivitas`
--

INSERT INTO `log_aktivitas` (`id`, `user_id`, `aktivitas`, `tanggal`, `created_at`, `updated_at`) VALUES
(1, 1, 'Login ke sistem', '2026-02-24 20:15:17', '2026-02-24 20:15:17', '2026-02-24 20:15:17'),
(2, 1, 'Menambahkan kategori: Sepeda Listrik (ID: 6)', '2026-02-24 21:46:51', '2026-02-24 21:46:51', '2026-02-24 21:46:51'),
(3, 1, 'Memperbarui user: Lyntric Bezhan (ID: 5)', '2026-02-25 04:51:20', '2026-02-25 04:51:20', '2026-02-25 04:51:20'),
(4, 1, 'Logout dari sistem', '2026-02-25 04:51:57', '2026-02-25 04:51:57', '2026-02-25 04:51:57'),
(5, 2, 'Login ke sistem', '2026-02-25 04:58:24', '2026-02-25 04:58:24', '2026-02-25 04:58:24'),
(6, 2, 'Logout dari sistem', '2026-02-25 04:58:55', '2026-02-25 04:58:55', '2026-02-25 04:58:55'),
(7, 3, 'Login ke sistem', '2026-02-25 04:59:20', '2026-02-25 04:59:20', '2026-02-25 04:59:20'),
(8, 3, 'Logout dari sistem', '2026-02-25 06:09:33', '2026-02-25 06:09:33', '2026-02-25 06:09:33'),
(9, 3, 'Login ke sistem', '2026-02-25 06:23:18', '2026-02-25 06:23:18', '2026-02-25 06:23:18'),
(10, 3, 'Logout dari sistem', '2026-02-25 06:23:24', '2026-02-25 06:23:24', '2026-02-25 06:23:24'),
(11, 3, 'Login ke sistem', '2026-02-25 06:25:14', '2026-02-25 06:25:14', '2026-02-25 06:25:14'),
(12, 3, 'Membuat peminjaman ID: 1 untuk sepeda 2 oleh user 3', '2026-02-25 06:43:27', '2026-02-25 06:43:27', '2026-02-25 06:43:27'),
(13, 3, 'Logout dari sistem', '2026-02-25 06:49:34', '2026-02-25 06:49:34', '2026-02-25 06:49:34'),
(14, 2, 'Login ke sistem', '2026-02-25 06:49:44', '2026-02-25 06:49:44', '2026-02-25 06:49:44'),
(15, 2, 'Menyetujui peminjaman ID: 1 oleh user 3', '2026-02-25 06:55:15', '2026-02-25 06:55:15', '2026-02-25 06:55:15'),
(16, 2, 'Logout dari sistem', '2026-02-25 06:56:01', '2026-02-25 06:56:01', '2026-02-25 06:56:01'),
(17, 3, 'Login ke sistem', '2026-02-25 06:56:17', '2026-02-25 06:56:17', '2026-02-25 06:56:17'),
(18, 3, 'Membuat peminjaman ID: 2 untuk sepeda 4 oleh user 3', '2026-02-25 07:03:52', '2026-02-25 07:03:52', '2026-02-25 07:03:52'),
(19, 3, 'Logout dari sistem', '2026-02-25 07:04:18', '2026-02-25 07:04:18', '2026-02-25 07:04:18'),
(20, 2, 'Login ke sistem', '2026-02-25 07:04:28', '2026-02-25 07:04:28', '2026-02-25 07:04:28'),
(21, 2, 'Menyetujui peminjaman ID: 2 oleh user 3', '2026-02-25 07:04:53', '2026-02-25 07:04:53', '2026-02-25 07:04:53'),
(22, 2, 'Logout dari sistem', '2026-02-25 07:04:58', '2026-02-25 07:04:58', '2026-02-25 07:04:58'),
(23, 3, 'Login ke sistem', '2026-02-25 07:05:07', '2026-02-25 07:05:07', '2026-02-25 07:05:07'),
(24, 3, 'Login ke sistem', '2026-02-26 07:07:27', '2026-02-26 07:07:27', '2026-02-26 07:07:27'),
(25, 3, 'Login ke sistem', '2026-02-26 07:08:39', '2026-02-26 07:08:39', '2026-02-26 07:08:39'),
(26, 3, 'Mengajukan pengembalian untuk peminjaman ID: 2', '2026-02-26 07:13:21', '2026-02-26 07:13:21', '2026-02-26 07:13:21'),
(27, 3, 'Logout dari sistem', '2026-02-26 07:13:34', '2026-02-26 07:13:34', '2026-02-26 07:13:34'),
(28, 2, 'Login ke sistem', '2026-02-26 07:13:41', '2026-02-26 07:13:41', '2026-02-26 07:13:41'),
(29, 2, 'Mengonfirmasi pengembalian peminjaman ID: 2 oleh user 3', '2026-02-26 07:14:55', '2026-02-26 07:14:55', '2026-02-26 07:14:55'),
(30, 2, 'Logout dari sistem', '2026-02-26 07:15:03', '2026-02-26 07:15:03', '2026-02-26 07:15:03'),
(31, 1, 'Login ke sistem', '2026-02-26 07:15:13', '2026-02-26 07:15:13', '2026-02-26 07:15:13'),
(32, 1, 'Menambahkan sepeda: sepeda (No. Seri: 003)', '2026-02-26 07:19:12', '2026-02-26 07:19:12', '2026-02-26 07:19:12'),
(33, 1, 'Memperbarui sepeda: Sepeda (ID: 4)', '2026-02-26 07:19:28', '2026-02-26 07:19:28', '2026-02-26 07:19:28'),
(34, 1, 'Menambahkan sepeda: Sepeda (No. Seri: 004)', '2026-02-26 07:20:00', '2026-02-26 07:20:00', '2026-02-26 07:20:00'),
(35, 1, 'Menambahkan kategori: Sepeda Touring (ID: 7)', '2026-02-26 07:27:14', '2026-02-26 07:27:14', '2026-02-26 07:27:14'),
(36, 1, 'Menambahkan sepeda: sepeda (No. Seri: 005)', '2026-02-26 07:27:32', '2026-02-26 07:27:32', '2026-02-26 07:27:32'),
(37, 1, 'Menambahkan user: Arkana (ID: 8)', '2026-02-26 07:36:04', '2026-02-26 07:36:04', '2026-02-26 07:36:04'),
(38, 1, 'Menambahkan user: Zyren (ID: 9)', '2026-02-26 07:36:53', '2026-02-26 07:36:53', '2026-02-26 07:36:53'),
(39, 1, 'Menambahkan user: Ravion (ID: 10)', '2026-02-26 07:37:20', '2026-02-26 07:37:20', '2026-02-26 07:37:20'),
(40, 1, 'Menambahkan user: Elzara (ID: 11)', '2026-02-26 07:38:01', '2026-02-26 07:38:01', '2026-02-26 07:38:01'),
(41, 1, 'Menambahkan user: Kaivan (ID: 12)', '2026-02-26 07:38:37', '2026-02-26 07:38:37', '2026-02-26 07:38:37'),
(42, 1, 'Menambahkan sepeda: sepeda (No. Seri: 006)', '2026-02-26 07:39:15', '2026-02-26 07:39:15', '2026-02-26 07:39:15'),
(43, 1, 'Menambahkan sepeda: sepeda (No. Seri: 007)', '2026-02-26 07:39:32', '2026-02-26 07:39:32', '2026-02-26 07:39:32'),
(44, 1, 'Menambahkan sepeda: sepeda (No. Seri: 008)', '2026-02-26 07:40:11', '2026-02-26 07:40:11', '2026-02-26 07:40:11'),
(45, 1, 'Menambahkan sepeda: Sepeda (No. Seri: 009)', '2026-02-26 07:40:29', '2026-02-26 07:40:29', '2026-02-26 07:40:29'),
(46, 1, 'Menambahkan sepeda: Sepeda (No. Seri: 010)', '2026-02-26 07:40:56', '2026-02-26 07:40:56', '2026-02-26 07:40:56'),
(47, 1, 'Logout dari sistem', '2026-02-26 07:43:29', '2026-02-26 07:43:29', '2026-02-26 07:43:29'),
(48, 1, 'Login ke sistem', '2026-02-27 01:03:52', '2026-02-27 01:03:52', '2026-02-27 01:03:52'),
(49, 1, 'Menambahkan user: hani (ID: 13)', '2026-02-27 01:07:50', '2026-02-27 01:07:50', '2026-02-27 01:07:50'),
(50, 1, 'Logout dari sistem', '2026-02-27 01:18:42', '2026-02-27 01:18:42', '2026-02-27 01:18:42'),
(51, 2, 'Login ke sistem', '2026-02-27 01:18:53', '2026-02-27 01:18:53', '2026-02-27 01:18:53'),
(52, 2, 'Logout dari sistem', '2026-02-27 01:23:50', '2026-02-27 01:23:50', '2026-02-27 01:23:50'),
(53, 5, 'Login ke sistem', '2026-02-27 01:24:01', '2026-02-27 01:24:01', '2026-02-27 01:24:01'),
(54, 5, 'Logout dari sistem', '2026-02-27 01:24:07', '2026-02-27 01:24:07', '2026-02-27 01:24:07'),
(55, 9, 'Login ke sistem', '2026-02-27 01:24:56', '2026-02-27 01:24:56', '2026-02-27 01:24:56'),
(56, 9, 'Membuat peminjaman ID: 3 untuk sepeda 4 oleh user 9', '2026-02-27 01:31:25', '2026-02-27 01:31:25', '2026-02-27 01:31:25'),
(57, 9, 'Membuat peminjaman ID: 4 untuk sepeda 5 oleh user 9', '2026-02-27 01:31:52', '2026-02-27 01:31:52', '2026-02-27 01:31:52'),
(58, 9, 'Logout dari sistem', '2026-02-27 01:57:09', '2026-02-27 01:57:09', '2026-02-27 01:57:09'),
(59, 1, 'Login ke sistem', '2026-02-27 01:58:50', '2026-02-27 01:58:50', '2026-02-27 01:58:50'),
(60, 1, 'Logout dari sistem', '2026-02-27 02:00:54', '2026-02-27 02:00:54', '2026-02-27 02:00:54'),
(61, 3, 'Login ke sistem', '2026-02-27 02:01:03', '2026-02-27 02:01:03', '2026-02-27 02:01:03'),
(62, 3, 'Login ke sistem', '2026-03-01 02:15:03', '2026-03-01 02:15:03', '2026-03-01 02:15:03'),
(63, 3, 'Login ke sistem', '2026-03-01 02:15:53', '2026-03-01 02:15:53', '2026-03-01 02:15:53'),
(64, 3, 'Mengajukan pengembalian untuk peminjaman ID: 1', '2026-03-01 02:36:36', '2026-03-01 02:36:36', '2026-03-01 02:36:36'),
(65, 3, 'Logout dari sistem', '2026-03-01 02:39:30', '2026-03-01 02:39:30', '2026-03-01 02:39:30'),
(66, 2, 'Login ke sistem', '2026-03-01 02:39:38', '2026-03-01 02:39:38', '2026-03-01 02:39:38'),
(67, 2, 'Mengonfirmasi pengembalian peminjaman ID: 1 oleh user 3', '2026-03-01 02:41:01', '2026-03-01 02:41:01', '2026-03-01 02:41:01'),
(68, 2, 'Logout dari sistem', '2026-03-01 02:41:05', '2026-03-01 02:41:05', '2026-03-01 02:41:05'),
(69, 3, 'Login ke sistem', '2026-03-01 02:41:13', '2026-03-01 02:41:13', '2026-03-01 02:41:13'),
(70, 3, 'Membuat peminjaman ID: 5 untuk sepeda 5 oleh user 3', '2026-02-28 02:42:24', '2026-02-28 02:42:24', '2026-02-28 02:42:24'),
(71, 3, 'Logout dari sistem', '2026-02-28 02:42:31', '2026-02-28 02:42:31', '2026-02-28 02:42:31'),
(72, 2, 'Login ke sistem', '2026-02-28 02:42:44', '2026-02-28 02:42:44', '2026-02-28 02:42:44'),
(73, 2, 'Menyetujui peminjaman ID: 5 oleh user 3', '2026-02-28 02:43:02', '2026-02-28 02:43:02', '2026-02-28 02:43:02'),
(74, 3, 'Login ke sistem', '2026-03-01 02:43:33', '2026-03-01 02:43:33', '2026-03-01 02:43:33'),
(75, 3, 'Login ke sistem', '2026-03-01 02:43:56', '2026-03-01 02:43:56', '2026-03-01 02:43:56'),
(76, 3, 'Login ke sistem', '2026-03-02 02:44:39', '2026-03-02 02:44:39', '2026-03-02 02:44:39'),
(77, 3, 'Mengajukan pengembalian untuk peminjaman ID: 5', '2026-03-02 02:44:48', '2026-03-02 02:44:48', '2026-03-02 02:44:48'),
(78, 3, 'Logout dari sistem', '2026-03-02 02:44:51', '2026-03-02 02:44:51', '2026-03-02 02:44:51'),
(79, 2, 'Login ke sistem', '2026-03-02 02:45:01', '2026-03-02 02:45:01', '2026-03-02 02:45:01'),
(80, 2, 'Login ke sistem', '2026-03-02 02:47:56', '2026-03-02 02:47:56', '2026-03-02 02:47:56'),
(81, 2, 'Mengonfirmasi pengembalian peminjaman ID: 5 oleh user 3', '2026-03-02 02:50:46', '2026-03-02 02:50:46', '2026-03-02 02:50:46'),
(82, 2, 'Menyetujui peminjaman ID: 3 oleh user 9', '2026-03-02 02:51:11', '2026-03-02 02:51:11', '2026-03-02 02:51:11'),
(83, 2, 'Menyetujui peminjaman ID: 4 oleh user 9', '2026-03-02 02:51:17', '2026-03-02 02:51:17', '2026-03-02 02:51:17'),
(84, 2, 'Logout dari sistem', '2026-03-02 02:51:20', '2026-03-02 02:51:20', '2026-03-02 02:51:20'),
(85, 9, 'Login ke sistem', '2026-03-02 02:51:31', '2026-03-02 02:51:31', '2026-03-02 02:51:31'),
(86, 9, 'Logout dari sistem', '2026-03-02 02:52:29', '2026-03-02 02:52:29', '2026-03-02 02:52:29'),
(87, 1, 'Login ke sistem', '2026-03-02 02:52:37', '2026-03-02 02:52:37', '2026-03-02 02:52:37'),
(88, 1, 'Logout dari sistem', '2026-03-02 04:14:56', '2026-03-02 04:14:56', '2026-03-02 04:14:56'),
(89, 2, 'Login ke sistem', '2026-03-02 04:15:04', '2026-03-02 04:15:04', '2026-03-02 04:15:04'),
(90, 2, 'Logout dari sistem', '2026-03-02 04:15:13', '2026-03-02 04:15:13', '2026-03-02 04:15:13'),
(91, 4, 'Login ke sistem', '2026-03-02 04:15:28', '2026-03-02 04:15:28', '2026-03-02 04:15:28'),
(92, 4, 'Logout dari sistem', '2026-03-02 04:15:33', '2026-03-02 04:15:33', '2026-03-02 04:15:33'),
(93, 9, 'Login ke sistem', '2026-03-02 04:15:42', '2026-03-02 04:15:42', '2026-03-02 04:15:42'),
(94, 9, 'Membuat peminjaman ID: 6 untuk sepeda 2 oleh user 9', '2026-02-26 04:17:29', '2026-02-26 04:17:29', '2026-02-26 04:17:29'),
(95, 2, 'Login ke sistem', '2026-03-01 04:18:29', '2026-03-01 04:18:29', '2026-03-01 04:18:29'),
(96, 2, 'Logout dari sistem', '2026-03-01 04:18:38', '2026-03-01 04:18:38', '2026-03-01 04:18:38'),
(97, 9, 'Login ke sistem', '2026-03-01 04:18:46', '2026-03-01 04:18:46', '2026-03-01 04:18:46'),
(98, 9, 'Mengajukan pengembalian untuk peminjaman ID: 3', '2026-03-01 04:18:59', '2026-03-01 04:18:59', '2026-03-01 04:18:59'),
(99, 9, 'Logout dari sistem', '2026-03-01 04:19:02', '2026-03-01 04:19:02', '2026-03-01 04:19:02'),
(100, 1, 'Login ke sistem', '2026-03-01 04:19:09', '2026-03-01 04:19:09', '2026-03-01 04:19:09'),
(101, 1, 'Logout dari sistem', '2026-03-01 04:26:24', '2026-03-01 04:26:24', '2026-03-01 04:26:24'),
(102, 2, 'Login ke sistem', '2026-03-01 04:26:31', '2026-03-01 04:26:31', '2026-03-01 04:26:31'),
(103, 2, 'Logout dari sistem', '2026-03-01 04:36:34', '2026-03-01 04:36:34', '2026-03-01 04:36:34'),
(104, 3, 'Login ke sistem', '2026-03-01 04:36:43', '2026-03-01 04:36:43', '2026-03-01 04:36:43'),
(105, 3, 'Logout dari sistem', '2026-03-01 04:54:48', '2026-03-01 04:54:48', '2026-03-01 04:54:48'),
(106, 1, 'Login ke sistem', '2026-03-01 05:09:45', '2026-03-01 05:09:45', '2026-03-01 05:09:45'),
(107, 1, 'Logout dari sistem', '2026-03-01 05:23:05', '2026-03-01 05:23:05', '2026-03-01 05:23:05');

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
(17, '0001_01_01_000000_create_users_table', 1),
(18, '0001_01_01_000001_create_cache_table', 1),
(19, '0001_01_01_000002_create_jobs_table', 1),
(20, '2026_02_25_000001_create_kategori_table', 1),
(21, '2026_02_25_000002_create_sepeda_table', 1),
(22, '2026_02_25_000003_create_peminjaman_table', 1),
(23, '2026_02_25_000004_create_pengembalian_table', 1),
(24, '2026_02_25_000005_create_log_aktivitas_table', 1),
(25, '2026_02_25_031252_update_peminjaman_table', 2),
(26, '2026_02_25_000006_add_nomor_seri_to_sepeda_table', 3),
(27, '2026_02_25_040000_drop_tanggal_pinjam_from_peminjaman_table', 4),
(28, '2026_02_25_050000_fix_peminjaman_table_columns', 4),
(29, '2026_03_01_000000_add_bukti_transfer_to_peminjaman_table', 5),
(30, '2026_03_01_000001_add_bukti_to_pengembalian_table', 5);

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
-- Table structure for table `peminjaman`
--

CREATE TABLE `peminjaman` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `sepeda_id` bigint(20) UNSIGNED NOT NULL,
  `tanggal_peminjaman` datetime DEFAULT NULL,
  `tanggal_pengembalian_direncanakan` datetime DEFAULT NULL,
  `status` enum('pending','disetujui','ditolak','dipinjam','dikembalikan','selesai','menunggu') NOT NULL DEFAULT 'pending',
  `catatan_pengembalian` text DEFAULT NULL,
  `bukti_transfer` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `peminjaman`
--

INSERT INTO `peminjaman` (`id`, `user_id`, `sepeda_id`, `tanggal_peminjaman`, `tanggal_pengembalian_direncanakan`, `status`, `catatan_pengembalian`, `bukti_transfer`, `created_at`, `updated_at`) VALUES
(1, 3, 2, '2026-02-25 00:00:00', '2026-02-28 00:00:00', 'selesai', NULL, 'bukti_transfers/2IvnzWQGl36PjtNkQZQALSEi2xfFRes3IUBkwRUi.png', '2026-02-25 06:43:27', '2026-03-01 02:41:01'),
(2, 3, 4, '2026-02-25 00:00:00', '2026-02-26 00:00:00', 'selesai', NULL, NULL, '2026-02-25 07:03:52', '2026-02-26 07:14:55'),
(3, 9, 4, '2026-02-27 00:00:00', '2026-02-28 00:00:00', 'dikembalikan', NULL, 'bukti_transfers/YH4zAqrzyyf8vCqS9nGdX4sbY6v0X5M6MzNvMWev.png', '2026-02-27 01:31:25', '2026-03-01 04:18:59'),
(4, 9, 5, '2026-02-27 00:00:00', '2026-02-28 00:00:00', 'disetujui', NULL, NULL, '2026-02-27 01:31:52', '2026-03-02 02:51:17'),
(5, 3, 5, '2026-02-28 00:00:00', '2026-03-01 00:00:00', 'selesai', NULL, 'bukti_transfers/JfQ1esbPa9KFResUN8ffbWMARWC2HQ9EP9omtPsj.png', '2026-02-28 02:42:24', '2026-03-02 02:50:46'),
(6, 9, 2, '2026-02-26 00:00:00', '2026-03-02 00:00:00', 'pending', NULL, NULL, '2026-02-26 04:17:29', '2026-02-26 04:17:29');

-- --------------------------------------------------------

--
-- Table structure for table `pengembalian`
--

CREATE TABLE `pengembalian` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `peminjaman_id` bigint(20) UNSIGNED NOT NULL,
  `tanggal_kembali` datetime NOT NULL,
  `kondisi_kembali` varchar(255) DEFAULT NULL,
  `denda` decimal(10,2) NOT NULL DEFAULT 0.00,
  `bukti_transfer` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pengembalian`
--

INSERT INTO `pengembalian` (`id`, `peminjaman_id`, `tanggal_kembali`, `kondisi_kembali`, `denda`, `bukti_transfer`, `created_at`, `updated_at`) VALUES
(1, 1, '2026-03-01 09:41:01', 'baik', 50000.00, 'bukti_transfers/2IvnzWQGl36PjtNkQZQALSEi2xfFRes3IUBkwRUi.png', '2026-03-01 02:41:01', '2026-03-01 02:41:01'),
(2, 5, '2026-03-02 09:50:46', 'baik', 50000.00, 'bukti_transfers/JfQ1esbPa9KFResUN8ffbWMARWC2HQ9EP9omtPsj.png', '2026-03-02 02:50:46', '2026-03-02 02:50:46');

-- --------------------------------------------------------

--
-- Table structure for table `sepeda`
--

CREATE TABLE `sepeda` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_sepeda` varchar(255) NOT NULL,
  `nomor_seri` varchar(255) DEFAULT NULL,
  `kategori_id` bigint(20) UNSIGNED NOT NULL,
  `kondisi` varchar(255) NOT NULL DEFAULT 'baik',
  `status` enum('tersedia','dipinjam','rusak') NOT NULL DEFAULT 'tersedia',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sepeda`
--

INSERT INTO `sepeda` (`id`, `nama_sepeda`, `nomor_seri`, `kategori_id`, `kondisi`, `status`, `created_at`, `updated_at`) VALUES
(2, 'sepeda', '001', 3, 'baik', 'tersedia', '2026-02-24 21:01:40', '2026-03-01 02:41:01'),
(4, 'Sepeda', '002', 4, 'baik', 'dipinjam', '2026-02-24 21:38:05', '2026-03-02 02:51:11'),
(5, 'sepeda', '003', 5, 'baik', 'dipinjam', '2026-02-26 07:19:12', '2026-03-02 02:51:17'),
(6, 'Sepeda', '004', 6, 'baik', 'tersedia', '2026-02-26 07:20:00', '2026-02-26 07:20:00'),
(7, 'sepeda', '005', 7, 'baik', 'tersedia', '2026-02-26 07:27:32', '2026-02-26 07:27:32'),
(8, 'sepeda', '006', 4, 'baik', 'tersedia', '2026-02-26 07:39:14', '2026-02-26 07:39:14'),
(9, 'sepeda', '007', 7, 'baik', 'tersedia', '2026-02-26 07:39:32', '2026-02-26 07:39:32'),
(10, 'sepeda', '008', 6, 'baik', 'tersedia', '2026-02-26 07:40:11', '2026-02-26 07:40:11'),
(11, 'Sepeda', '009', 5, 'baik', 'tersedia', '2026-02-26 07:40:29', '2026-02-26 07:40:29'),
(12, 'Sepeda', '010', 3, 'baik', 'tersedia', '2026-02-26 07:40:56', '2026-02-26 07:40:56');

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
('G58lWiwPht1eHJBzCLUQZeVYddyULY26F9nN429w', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiQ09oQk51RzBPT3RkS3FOaEJTbm9JdU9ONlBMeUhGbWZDMlcyOFJIaSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wZXR1Z2FzL3BlbmdlbWJhbGlhbiI7czo1OiJyb3V0ZSI7czoyNjoicGV0dWdhcy5wZW5nZW1iYWxpYW4uaW5kZXgiO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO30=', 1772419504),
('mL701JDuXC4G3DkDzJVQp2GxGshwIg3FiSnKYBHu', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWDJjWlBrWkpheUJPWUNzZ05McmZUcFZkUFM5SVc4NDNHMjlMVjJXMCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fX0=', 1772338688),
('t42L5EQEuQoKAlo2w7wc5EnJcUn2epKsSzUhnxGu', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV2lzOWw0YUl2ZGRwM05tOEQ3M2hOZGVwYm5KQ0xvYUVvMzZ3Y1NPUyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fX0=', 1772343846);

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
  `role` enum('admin','petugas','peminjam') NOT NULL DEFAULT 'peminjam',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@example.com', NULL, '$2y$12$H4sRZo7yoUUtF1m/EFBc.eloHdAYDPMgCBpACYAgHS6gSDLIpqVGe', 'admin', NULL, '2026-02-24 20:14:07', '2026-02-24 20:54:42'),
(2, 'Petugas', 'petugas@example.com', NULL, '$2y$12$zxcV3HMM2/Dv1SasmnKGfusViwwUa0RMPBjT/nBTehT4JDCK.9MLK', 'petugas', NULL, '2026-02-24 20:14:08', '2026-02-24 20:54:47'),
(3, 'Peminjam', 'peminjam@example.com', NULL, '$2y$12$r76m3WotniLjrbDWSL4gV.NCilmboAtjUziSReZbTwTUNwg1.rpPW', 'peminjam', NULL, '2026-02-24 20:14:08', '2026-02-24 20:54:53'),
(4, 'Jian', 'Jian@peminjaman.com', NULL, '$2y$12$KkL0KjRfHAutvwzfpEWvse3LYxb7aPoUzfsc/DBbJKT2gIy8Dk7Me', 'admin', NULL, '2026-02-24 20:17:28', '2026-02-24 20:17:28'),
(5, 'Lyntric Bezhan', 'bezhan@gmail.com', NULL, '$2y$12$47tiCUw18b2OPgegynVtzeflSzxQcd33mcgFKAX4erG4CTfgxgxSC', 'petugas', NULL, '2026-02-24 21:24:56', '2026-02-25 04:51:20'),
(8, 'Arkana', 'Arkana@example.com', NULL, '$2y$12$RYfYYPnYI0L0UxGZQdXPueZNI0w5Gci/uh6d/qrkg7NS0ZfmOJDf6', 'petugas', NULL, '2026-02-26 07:36:04', '2026-02-26 07:36:04'),
(9, 'Zyren', 'Zyren@example.com', NULL, '$2y$12$aygLKnFp7faxPG5E6rJX2Ok3Q9cbDwaP7TZ9PYL6VEgAO0vCA8vzu', 'peminjam', NULL, '2026-02-26 07:36:53', '2026-02-26 07:36:53'),
(10, 'Ravion', 'Ravion@example.com', NULL, '$2y$12$eh3n4Ev8F9IIsn72C7bF1e0yn30Zkd9vaLSrTGK/58Vpd03R/Ss6y', 'peminjam', NULL, '2026-02-26 07:37:20', '2026-02-26 07:37:20'),
(11, 'Elzara', 'Elzara@example.com', NULL, '$2y$12$WaboJcRhibhOPUWZaEdXYOnBsWd.ov7js5xaVEymScXFdmpyN.DsC', 'peminjam', NULL, '2026-02-26 07:38:01', '2026-02-26 07:38:01'),
(12, 'Kaivan', 'Kaivan@example.com', NULL, '$2y$12$Aq6CtPliTTw4eM7MwEy0suCy/av/W.YCGhI3veDOfFPFXSc10dMBO', 'peminjam', NULL, '2026-02-26 07:38:37', '2026-02-26 07:38:37'),
(13, 'hani', 'hani@example.com', NULL, '$2y$12$fMTpEDAPkWtEficT3t1iz.6kTArQT4dhkGxzrlmKHS.2Ww3BL4O1m', 'peminjam', NULL, '2026-02-27 01:07:50', '2026-02-27 01:07:50'),
(14, 'User14', 'user14@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(15, 'User15', 'user15@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(16, 'User16', 'user16@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(17, 'User17', 'user17@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(18, 'User18', 'user18@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'admin', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(19, 'User19', 'user19@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(20, 'User20', 'user20@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(21, 'User21', 'user21@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(22, 'User22', 'user22@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(23, 'User23', 'user23@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(24, 'User24', 'user24@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(25, 'User25', 'user25@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(26, 'User26', 'user26@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'admin', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(27, 'User27', 'user27@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(28, 'User28', 'user28@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(29, 'User29', 'user29@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(30, 'User30', 'user30@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(31, 'User31', 'user31@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(32, 'User32', 'user32@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(33, 'User33', 'user33@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(34, 'User34', 'user34@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(35, 'User35', 'user35@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'admin', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(36, 'User36', 'user36@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(37, 'User37', 'user37@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(38, 'User38', 'user38@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(39, 'User39', 'user39@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(40, 'User40', 'user40@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(41, 'User41', 'user41@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(42, 'User42', 'user42@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(43, 'User43', 'user43@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(44, 'User44', 'user44@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(45, 'User45', 'user45@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'admin', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(46, 'User46', 'user46@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(47, 'User47', 'user47@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(48, 'User48', 'user48@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(49, 'User49', 'user49@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(50, 'User50', 'user50@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(51, 'User51', 'user51@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(52, 'User52', 'user52@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(53, 'User53', 'user53@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(54, 'User54', 'user54@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(55, 'User55', 'user55@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'admin', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(56, 'User56', 'user56@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(57, 'User57', 'user57@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(58, 'User58', 'user58@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(59, 'User59', 'user59@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(60, 'User60', 'user60@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(61, 'User61', 'user61@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(62, 'User62', 'user62@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(63, 'User63', 'user63@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(64, 'User64', 'user64@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(65, 'User65', 'user65@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'admin', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(66, 'User66', 'user66@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(67, 'User67', 'user67@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(68, 'User68', 'user68@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(69, 'User69', 'user69@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(70, 'User70', 'user70@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(71, 'User71', 'user71@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(72, 'User72', 'user72@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(73, 'User73', 'user73@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(74, 'User74', 'user74@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(75, 'User75', 'user75@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'admin', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(76, 'User76', 'user76@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(77, 'User77', 'user77@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(78, 'User78', 'user78@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(79, 'User79', 'user79@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(80, 'User80', 'user80@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(81, 'User81', 'user81@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(82, 'User82', 'user82@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(83, 'User83', 'user83@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(84, 'User84', 'user84@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(85, 'User85', 'user85@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'admin', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(86, 'User86', 'user86@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(87, 'User87', 'user87@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(88, 'User88', 'user88@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(89, 'User89', 'user89@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(90, 'User90', 'user90@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(91, 'User91', 'user91@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(92, 'User92', 'user92@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(93, 'User93', 'user93@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:06:14', '2026-03-01 05:06:14'),
(730, 'User94', 'user94@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:11:04', '2026-03-01 05:11:04'),
(731, 'User95', 'user95@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:11:04', '2026-03-01 05:11:04'),
(732, 'User96', 'user96@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:11:04', '2026-03-01 05:11:04'),
(733, 'User97', 'user97@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'admin', NULL, '2026-03-01 05:11:04', '2026-03-01 05:11:04'),
(734, 'User98', 'user98@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:11:04', '2026-03-01 05:11:04'),
(735, 'User99', 'user99@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:11:04', '2026-03-01 05:11:04'),
(736, 'User100', 'user100@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:11:04', '2026-03-01 05:11:04'),
(737, 'User101', 'user101@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'peminjam', NULL, '2026-03-01 05:11:04', '2026-03-01 05:11:04'),
(738, 'User102', 'user102@example.com', NULL, '$2y$12$examplehashedpasswordstring1234567890abcd', 'petugas', NULL, '2026-03-01 05:11:04', '2026-03-01 05:11:04');

--
-- Indexes for dumped tables
--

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
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `log_aktivitas_user_id_foreign` (`user_id`);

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
-- Indexes for table `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD PRIMARY KEY (`id`),
  ADD KEY `peminjaman_user_id_foreign` (`user_id`),
  ADD KEY `peminjaman_sepeda_id_foreign` (`sepeda_id`);

--
-- Indexes for table `pengembalian`
--
ALTER TABLE `pengembalian`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pengembalian_peminjaman_id_foreign` (`peminjaman_id`);

--
-- Indexes for table `sepeda`
--
ALTER TABLE `sepeda`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sepeda_nomor_seri_unique` (`nomor_seri`),
  ADD KEY `sepeda_kategori_id_foreign` (`kategori_id`);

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
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=108;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `peminjaman`
--
ALTER TABLE `peminjaman`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `pengembalian`
--
ALTER TABLE `pengembalian`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `sepeda`
--
ALTER TABLE `sepeda`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=739;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  ADD CONSTRAINT `log_aktivitas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD CONSTRAINT `peminjaman_sepeda_id_foreign` FOREIGN KEY (`sepeda_id`) REFERENCES `sepeda` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `peminjaman_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pengembalian`
--
ALTER TABLE `pengembalian`
  ADD CONSTRAINT `pengembalian_peminjaman_id_foreign` FOREIGN KEY (`peminjaman_id`) REFERENCES `peminjaman` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sepeda`
--
ALTER TABLE `sepeda`
  ADD CONSTRAINT `sepeda_kategori_id_foreign` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
