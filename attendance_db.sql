-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Sep 26, 2025 at 07:10 AM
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
-- Database: `attendance_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` int NOT NULL,
  `event_id` int NOT NULL,
  `user_id` int NOT NULL,
  `status_id` int NOT NULL,
  `check_in` datetime NOT NULL,
  `check_out` datetime DEFAULT NULL,
  `notes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`id`, `event_id`, `user_id`, `status_id`, `check_in`, `check_out`, `notes`, `created_at`) VALUES
(1, 1, 3, 1, '2023-10-15 08:55:00', '2023-10-15 12:05:00', NULL, '2025-09-26 06:21:20'),
(2, 1, 4, 2, '2023-10-15 09:15:00', '2023-10-15 12:00:00', 'Terlambat karena macet', '2025-09-26 06:21:20'),
(3, 1, 5, 1, '2023-10-15 08:50:00', '2023-10-15 12:10:00', NULL, '2025-09-26 06:21:20'),
(4, 1, 6, 3, '2023-10-15 00:00:00', NULL, 'Tidak hadir tanpa keterangan', '2025-09-26 06:21:20'),
(5, 2, 3, 1, '2023-10-20 12:55:00', '2023-10-20 17:10:00', NULL, '2025-09-26 06:21:20'),
(6, 2, 5, 1, '2023-10-20 12:50:00', '2023-10-20 17:05:00', NULL, '2025-09-26 06:21:20'),
(7, 2, 7, 4, '2023-10-20 00:00:00', NULL, 'Izin karena ada keperluan keluarga', '2025-09-26 06:21:20'),
(8, 3, 3, 1, '2023-11-05 08:45:00', NULL, NULL, '2025-09-26 06:21:20'),
(9, 3, 4, 1, '2023-11-05 08:50:00', NULL, NULL, '2025-09-26 06:21:20'),
(10, 3, 6, 2, '2023-11-05 09:10:00', NULL, NULL, '2025-09-26 06:21:20'),
(11, 3, 8, 5, '2023-11-05 00:00:00', NULL, 'Sakit', '2025-09-26 06:21:20'),
(12, 4, 3, 1, '2023-11-10 07:55:00', NULL, NULL, '2025-09-26 06:21:20'),
(13, 4, 4, 1, '2023-11-10 08:00:00', NULL, NULL, '2025-09-26 06:21:20'),
(14, 4, 5, 1, '2023-11-10 07:50:00', NULL, NULL, '2025-09-26 06:21:20'),
(15, 4, 6, 1, '2023-11-10 08:05:00', NULL, NULL, '2025-09-26 06:21:20'),
(16, 4, 7, 1, '2023-11-10 08:00:00', NULL, NULL, '2025-09-26 06:21:20'),
(17, 4, 8, 1, '2023-11-10 08:10:00', NULL, NULL, '2025-09-26 06:21:20'),
(18, 1, 9, 1, '2025-09-26 13:43:55', NULL, NULL, '2025-09-26 06:43:55');

-- --------------------------------------------------------

--
-- Table structure for table `attendance_statistics`
--

CREATE TABLE `attendance_statistics` (
  `id` int NOT NULL,
  `stat_date` date NOT NULL,
  `period_type` enum('daily','weekly','monthly','yearly') NOT NULL,
  `event_id` int DEFAULT NULL,
  `total_participants` int DEFAULT '0',
  `present_count` int DEFAULT '0',
  `absent_count` int DEFAULT '0',
  `late_count` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `attendance_statistics`
--

INSERT INTO `attendance_statistics` (`id`, `stat_date`, `period_type`, `event_id`, `total_participants`, `present_count`, `absent_count`, `late_count`, `created_at`) VALUES
(1, '2023-10-15', 'daily', 1, 4, 2, 1, 1, '2025-09-26 06:21:20'),
(2, '2023-10-20', 'daily', 2, 3, 2, 1, 0, '2025-09-26 06:21:20'),
(3, '2023-11-05', 'daily', 3, 4, 2, 1, 1, '2025-09-26 06:21:20'),
(4, '2023-11-10', 'daily', 4, 6, 6, 0, 0, '2025-09-26 06:21:20'),
(5, '2023-10-15', 'weekly', NULL, 7, 4, 2, 1, '2025-09-26 06:21:20'),
(6, '2023-11-05', 'weekly', NULL, 10, 8, 1, 1, '2025-09-26 06:21:20'),
(7, '2023-10-01', 'monthly', NULL, 7, 4, 2, 1, '2025-09-26 06:21:20'),
(8, '2023-11-01', 'monthly', NULL, 10, 8, 1, 1, '2025-09-26 06:21:20'),
(9, '2023-01-01', 'yearly', NULL, 17, 12, 3, 2, '2025-09-26 06:21:20');

-- --------------------------------------------------------

--
-- Table structure for table `attendance_status`
--

CREATE TABLE `attendance_status` (
  `id` int NOT NULL,
  `name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `attendance_status`
--

INSERT INTO `attendance_status` (`id`, `name`) VALUES
(1, 'Hadir'),
(2, 'Terlambat'),
(3, 'Tidak Hadir'),
(4, 'Izin'),
(5, 'Sakit');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text,
  `location` varchar(255) DEFAULT NULL,
  `start_time` datetime NOT NULL,
  `end_time` datetime NOT NULL,
  `category_id` int DEFAULT NULL,
  `status` enum('draft','published','ongoing','completed','cancelled') DEFAULT 'draft',
  `max_participants` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `title`, `description`, `location`, `start_time`, `end_time`, `category_id`, `status`, `max_participants`, `created_at`, `created_by`) VALUES
(1, 'Seminar Digital Marketing', 'Strategi pemasaran digital era modern', 'Auditorium A', '2023-10-15 09:00:00', '2023-10-15 12:00:00', 1, 'completed', 100, '2025-09-26 06:21:20', 2),
(2, 'Workshop Web Development', 'Pengembangan website dengan HTML, CSS, JavaScript', 'Lab Komputer 1', '2023-10-20 13:00:00', '2023-10-20 17:00:00', 2, 'completed', 30, '2025-09-26 06:21:20', 2),
(3, 'Pelatihan Public Speaking', 'Teknik berbicara di depan umum', 'Ruang Rapat 2', '2023-11-05 09:00:00', '2023-11-05 16:00:00', 3, 'ongoing', 25, '2025-09-26 06:21:20', 2),
(4, 'Konferensi Teknologi 2023', 'Perkembangan teknologi terkini', 'Convention Center', '2023-11-10 08:00:00', '2023-11-10 18:00:00', 4, 'published', 500, '2025-09-26 06:21:20', 2),
(5, 'Seminar Kewirausahaan', 'Membangun bisnis dari nol', 'Auditorium B', '2023-12-01 14:00:00', '2023-12-01 17:00:00', 1, 'draft', 80, '2025-09-26 06:21:20', 2),
(6, 'Tech Conference 2023', 'Annual technology conference', 'Convention Center', '2023-12-15 09:00:00', '2023-12-15 17:00:00', 4, 'published', 500, '2025-09-26 06:40:26', 9);

-- --------------------------------------------------------

--
-- Table structure for table `event_categories`
--

CREATE TABLE `event_categories` (
  `id` int NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `event_categories`
--

INSERT INTO `event_categories` (`id`, `name`, `description`) VALUES
(1, 'Seminar', 'Acara presentasi dengan pembicara'),
(2, 'Workshop', 'Pelatihan praktis dengan sesi hands-on'),
(3, 'Pelatihan', 'Pengembangan keterampilan intensif'),
(4, 'Konferensi', 'Pertemuan profesional skala besar');

-- --------------------------------------------------------

--
-- Table structure for table `event_participants`
--

CREATE TABLE `event_participants` (
  `id` int NOT NULL,
  `event_id` int NOT NULL,
  `user_id` int NOT NULL,
  `registration_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `event_participants`
--

INSERT INTO `event_participants` (`id`, `event_id`, `user_id`, `registration_date`) VALUES
(1, 1, 3, '2025-09-26 06:21:20'),
(2, 1, 4, '2025-09-26 06:21:20'),
(3, 1, 5, '2025-09-26 06:21:20'),
(4, 1, 6, '2025-09-26 06:21:20'),
(5, 2, 3, '2025-09-26 06:21:20'),
(6, 2, 5, '2025-09-26 06:21:20'),
(7, 2, 7, '2025-09-26 06:21:20'),
(8, 3, 3, '2025-09-26 06:21:20'),
(9, 3, 4, '2025-09-26 06:21:20'),
(10, 3, 6, '2025-09-26 06:21:20'),
(11, 3, 8, '2025-09-26 06:21:20'),
(12, 4, 3, '2025-09-26 06:21:20'),
(13, 4, 4, '2025-09-26 06:21:20'),
(14, 4, 5, '2025-09-26 06:21:20'),
(15, 4, 6, '2025-09-26 06:21:20'),
(16, 4, 7, '2025-09-26 06:21:20'),
(17, 4, 8, '2025-09-26 06:21:20'),
(18, 5, 3, '2025-09-26 06:21:20'),
(19, 5, 4, '2025-09-26 06:21:20'),
(20, 5, 5, '2025-09-26 06:21:20');

-- --------------------------------------------------------

--
-- Table structure for table `monthly_attendance_summary`
--

CREATE TABLE `monthly_attendance_summary` (
  `id` int NOT NULL,
  `year` int NOT NULL,
  `month` int NOT NULL,
  `user_id` int NOT NULL,
  `total_events` int DEFAULT '0',
  `present_count` int DEFAULT '0',
  `absent_count` int DEFAULT '0',
  `late_count` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `monthly_attendance_summary`
--

INSERT INTO `monthly_attendance_summary` (`id`, `year`, `month`, `user_id`, `total_events`, `present_count`, `absent_count`, `late_count`, `created_at`) VALUES
(1, 2023, 10, 3, 2, 2, 0, 0, '2025-09-26 06:21:20'),
(2, 2023, 10, 4, 1, 0, 0, 1, '2025-09-26 06:21:20'),
(3, 2023, 10, 5, 1, 1, 0, 0, '2025-09-26 06:21:20'),
(4, 2023, 10, 6, 1, 0, 1, 0, '2025-09-26 06:21:20'),
(5, 2023, 10, 7, 1, 0, 1, 0, '2025-09-26 06:21:20'),
(6, 2023, 11, 3, 2, 2, 0, 0, '2025-09-26 06:21:20'),
(7, 2023, 11, 4, 2, 1, 0, 1, '2025-09-26 06:21:20'),
(8, 2023, 11, 6, 1, 0, 0, 1, '2025-09-26 06:21:20'),
(9, 2023, 11, 8, 1, 0, 1, 0, '2025-09-26 06:21:20');

-- --------------------------------------------------------

--
-- Table structure for table `participant_categories`
--

CREATE TABLE `participant_categories` (
  `id` int NOT NULL,
  `name` varchar(50) NOT NULL,
  `detail` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `participant_categories`
--

INSERT INTO `participant_categories` (`id`, `name`, `detail`) VALUES
(1, 'SD', 'SD kelas 1-6'),
(2, 'SMP', 'SMP kelas 1-3'),
(3, 'SMA', 'SMA kelas 1-3'),
(4, 'Mahasiswa', 'Semua jenjang'),
(5, 'Umum', 'Umum');

-- --------------------------------------------------------

--
-- Table structure for table `role_categories`
--

CREATE TABLE `role_categories` (
  `id` int NOT NULL,
  `name` varchar(50) NOT NULL,
  `role` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `role_categories`
--

INSERT INTO `role_categories` (`id`, `name`, `role`) VALUES
(1, 'Admin', 1),
(2, 'Event Manager', 2),
(3, 'Participant', 3);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role_id` int NOT NULL,
  `participant_category_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `email`, `password`, `role_id`, `participant_category_id`, `created_at`) VALUES
(1, 'Admin Sistem', 'admin@example.com', 'hashed_password_1', 1, NULL, '2025-09-26 06:21:20'),
(2, 'Budi Santoso', 'budi@example.com', 'hashed_password_2', 2, NULL, '2025-09-26 06:21:20'),
(3, 'Siti Aminah', 'siti@example.com', 'hashed_password_3', 3, 2, '2025-09-26 06:21:20'),
(4, 'Ahmad Fauzi', 'ahmad@example.com', 'hashed_password_4', 3, 3, '2025-09-26 06:21:20'),
(5, 'Dewi Lestari', 'dewi@example.com', 'hashed_password_5', 3, 4, '2025-09-26 06:21:20'),
(6, 'Eko Prasetyo', 'eko@example.com', 'hashed_password_6', 3, 5, '2025-09-26 06:21:20'),
(7, 'Fitri Handayani', 'fitri@example.com', 'hashed_password_7', 3, 1, '2025-09-26 06:21:20'),
(8, 'Gunawan Wijaya', 'gunawan@example.com', 'hashed_password_8', 3, 2, '2025-09-26 06:21:20'),
(9, 'John Doe', 'john@example.com', '$2b$10$Ls61TwLJJXtBDqkLH5Z92eE8qdhnUz9yuLV.zCWU7M.pHkXaQATQ.', 3, 2, '2025-09-26 06:38:45');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_attendance` (`event_id`,`user_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `status_id` (`status_id`);

--
-- Indexes for table `attendance_statistics`
--
ALTER TABLE `attendance_statistics`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_stat_period` (`stat_date`,`period_type`,`event_id`),
  ADD KEY `event_id` (`event_id`);

--
-- Indexes for table `attendance_status`
--
ALTER TABLE `attendance_status`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `event_categories`
--
ALTER TABLE `event_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `event_participants`
--
ALTER TABLE `event_participants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_event_user` (`event_id`,`user_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `monthly_attendance_summary`
--
ALTER TABLE `monthly_attendance_summary`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_monthly_user` (`year`,`month`,`user_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `participant_categories`
--
ALTER TABLE `participant_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `role_categories`
--
ALTER TABLE `role_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `role_id` (`role_id`),
  ADD KEY `participant_category_id` (`participant_category_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `attendance_statistics`
--
ALTER TABLE `attendance_statistics`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `attendance_status`
--
ALTER TABLE `attendance_status`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `event_categories`
--
ALTER TABLE `event_categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `event_participants`
--
ALTER TABLE `event_participants`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `monthly_attendance_summary`
--
ALTER TABLE `monthly_attendance_summary`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `participant_categories`
--
ALTER TABLE `participant_categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `role_categories`
--
ALTER TABLE `role_categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attendance`
--
ALTER TABLE `attendance`
  ADD CONSTRAINT `attendance_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `attendance_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `attendance_ibfk_3` FOREIGN KEY (`status_id`) REFERENCES `attendance_status` (`id`);

--
-- Constraints for table `attendance_statistics`
--
ALTER TABLE `attendance_statistics`
  ADD CONSTRAINT `attendance_statistics_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`);

--
-- Constraints for table `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `events_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `event_categories` (`id`),
  ADD CONSTRAINT `events_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `event_participants`
--
ALTER TABLE `event_participants`
  ADD CONSTRAINT `event_participants_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `event_participants_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `monthly_attendance_summary`
--
ALTER TABLE `monthly_attendance_summary`
  ADD CONSTRAINT `monthly_attendance_summary_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `role_categories` (`id`),
  ADD CONSTRAINT `users_ibfk_2` FOREIGN KEY (`participant_category_id`) REFERENCES `participant_categories` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
