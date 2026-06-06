-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : jeu. 23 avr. 2026 à 21:20
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `carthavoyagebd`
--

-- --------------------------------------------------------

--
-- Structure de la table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `destinations`
--

CREATE TABLE `destinations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `country` varchar(255) NOT NULL,
  `city` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`images`)),
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `destinations`
--

INSERT INTO `destinations` (`id`, `name`, `country`, `city`, `description`, `images`, `latitude`, `longitude`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Eiffel Tower Experience', 'France', 'Paris', 'Experience the magic of the Eiffel Tower and Parisian culture', NULL, 48.85840000, 2.29450000, 1, '2026-04-23 14:46:55', '2026-04-23 14:46:55'),
(2, 'Tokyo City Lights', 'Japan', 'Tokyo', 'Discover the neon-lit streets and traditional temples of Tokyo', NULL, 35.67620000, 139.65030000, 1, '2026-04-23 14:46:55', '2026-04-23 14:46:55'),
(3, 'New York Adventure', 'USA', 'New York', 'Explore the city that never sleeps', NULL, 40.71280000, -74.00600000, 1, '2026-04-23 14:46:55', '2026-04-23 14:46:55'),
(4, 'London Heritage', 'United Kingdom', 'London', 'Visit Buckingham Palace, Big Ben, and the London Eye', NULL, 51.50740000, -0.12780000, 1, '2026-04-23 14:46:55', '2026-04-23 14:46:55'),
(5, 'Rome Eternal City', 'Italy', 'Rome', 'Walk through ancient history at the Colosseum and Vatican', NULL, 41.90280000, 12.49640000, 1, '2026-04-23 14:46:55', '2026-04-23 14:46:55'),
(6, 'Barcelona Beach & Art', 'Spain', 'Barcelona', 'Enjoy Gaudí architecture and Mediterranean beaches', NULL, 41.38510000, 2.17340000, 1, '2026-04-23 14:46:55', '2026-04-23 14:46:55'),
(7, 'Dubai Luxury', 'UAE', 'Dubai', 'Experience luxury shopping and modern architecture', NULL, 25.20480000, 55.27080000, 1, '2026-04-23 14:46:55', '2026-04-23 14:46:55'),
(8, 'Sydney Harbour', 'Australia', 'Sydney', 'Visit the iconic Opera House and harbour bridges', NULL, -33.86880000, 151.20930000, 1, '2026-04-23 14:46:55', '2026-04-23 14:46:55');

-- --------------------------------------------------------

--
-- Structure de la table `failed_jobs`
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
-- Structure de la table `jobs`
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
-- Structure de la table `job_batches`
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
-- Structure de la table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_04_23_151630_create_destinations_table', 1),
(5, '2026_04_23_151713_create_voyages_table', 1),
(6, '2026_04_23_151748_create_reservations_table', 1),
(7, '2026_04_23_151920_create_payments_table', 1),
(8, '2026_04_23_152003_create_reviews_table', 1),
(9, '2026_04_23_152905_create_personal_access_tokens_table', 1);

-- --------------------------------------------------------

--
-- Structure de la table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `reservation_id` bigint(20) UNSIGNED NOT NULL,
  `transaction_id` varchar(255) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `status` enum('pending','completed','failed','refunded') NOT NULL DEFAULT 'pending',
  `payment_method` varchar(255) NOT NULL,
  `payment_provider` varchar(255) DEFAULT NULL,
  `payment_details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`payment_details`)),
  `paid_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `payments`
--

INSERT INTO `payments` (`id`, `reservation_id`, `transaction_id`, `amount`, `status`, `payment_method`, `payment_provider`, `payment_details`, `paid_at`, `created_at`, `updated_at`) VALUES
(1, 6, 'TXN-61C56A3VNGGWHU3', 4260.00, 'completed', 'credit_card', 'Adyen', '\"{\\\"card_last4\\\":4637,\\\"card_brand\\\":\\\"mastercard\\\",\\\"expiry_month\\\":2,\\\"expiry_year\\\":2025,\\\"receipt_url\\\":\\\"https:\\\\\\/\\\\\\/Adyen.com\\\\\\/receipt\\\\\\/CioyyuODI4\\\",\\\"ip_address\\\":\\\"192.168.223.122\\\",\\\"user_agent\\\":\\\"Mozilla\\\\\\/5.0 (compatible)\\\"}\"', '2026-03-24 23:00:00', '2026-03-22 23:00:00', '2026-03-24 23:00:00'),
(2, 10, 'TXN-0QKNMHEDWO0T1TL', 3555.00, 'completed', 'bank_transfer', 'MercadoPago', '\"{\\\"bank_name\\\":\\\"Wells Fargo\\\",\\\"account_last4\\\":3150,\\\"reference_number\\\":\\\"REF-hvQdaIj6\\\",\\\"transfer_date\\\":\\\"2026-04-19\\\",\\\"ip_address\\\":\\\"192.168.103.194\\\",\\\"user_agent\\\":\\\"Mozilla\\\\\\/5.0 (compatible)\\\"}\"', '2026-04-05 23:00:00', '2026-04-04 23:00:00', '2026-04-05 23:00:00'),
(3, 21, 'TXN-5ENJAZDT4ZEUTP3', 4692.00, 'completed', 'mobile_payment', 'MercadoPago', '\"{\\\"provider\\\":\\\"Apple Pay\\\",\\\"device_id\\\":\\\"DEV-cHd2ZZIhw2zD\\\",\\\"biometric_verified\\\":false,\\\"ip_address\\\":\\\"192.168.109.128\\\",\\\"user_agent\\\":\\\"Mozilla\\\\\\/5.0 (compatible)\\\"}\"', '2026-03-12 23:00:00', '2026-03-11 23:00:00', '2026-03-12 23:00:00'),
(4, 23, 'TXN-OXQTRKDLL4WCGFQ', 2604.00, 'completed', 'bank_transfer', 'Razorpay', '\"{\\\"bank_name\\\":\\\"Chase\\\",\\\"account_last4\\\":6320,\\\"reference_number\\\":\\\"REF-gRZJ34Qb\\\",\\\"transfer_date\\\":\\\"2026-04-19\\\",\\\"ip_address\\\":\\\"192.168.173.189\\\",\\\"user_agent\\\":\\\"Mozilla\\\\\\/5.0 (compatible)\\\"}\"', '2026-03-19 23:00:00', '2026-03-19 23:00:00', '2026-03-19 23:00:00'),
(5, 28, 'TXN-UFPGQ8SMFPTEEFB', 3060.00, 'completed', 'credit_card', 'Square', '\"{\\\"card_last4\\\":4329,\\\"card_brand\\\":\\\"visa\\\",\\\"expiry_month\\\":6,\\\"expiry_year\\\":2025,\\\"receipt_url\\\":\\\"https:\\\\\\/\\\\\\/Square.com\\\\\\/receipt\\\\\\/VJp6zAIWgc\\\",\\\"ip_address\\\":\\\"192.168.47.19\\\",\\\"user_agent\\\":\\\"Mozilla\\\\\\/5.0 (compatible)\\\"}\"', '2026-03-26 23:00:00', '2026-03-25 23:00:00', '2026-03-26 23:00:00'),
(6, 29, 'TXN-HDCDZCKUFITY9PJ', 4080.00, 'completed', 'credit_card', 'Adyen', '\"{\\\"card_last4\\\":7335,\\\"card_brand\\\":\\\"amex\\\",\\\"expiry_month\\\":7,\\\"expiry_year\\\":2028,\\\"receipt_url\\\":\\\"https:\\\\\\/\\\\\\/Adyen.com\\\\\\/receipt\\\\\\/JbrRVo6N2V\\\",\\\"ip_address\\\":\\\"192.168.205.143\\\",\\\"user_agent\\\":\\\"Mozilla\\\\\\/5.0 (compatible)\\\"}\"', '2026-03-24 23:00:00', '2026-03-24 23:00:00', '2026-03-24 23:00:00'),
(7, 31, 'TXN-F7MDDCSNWE3YSDH', 9525.00, 'completed', 'credit_card', 'Square', '\"{\\\"card_last4\\\":4188,\\\"card_brand\\\":\\\"amex\\\",\\\"expiry_month\\\":4,\\\"expiry_year\\\":2025,\\\"receipt_url\\\":\\\"https:\\\\\\/\\\\\\/Square.com\\\\\\/receipt\\\\\\/xGRWhMjK7B\\\",\\\"ip_address\\\":\\\"192.168.93.160\\\",\\\"user_agent\\\":\\\"Mozilla\\\\\\/5.0 (compatible)\\\"}\"', '2026-04-05 23:00:00', '2026-04-03 23:00:00', '2026-04-05 23:00:00'),
(8, 36, 'TXN-RSKVYUZ2W098LD2', 11430.00, 'completed', 'credit_card', 'Square', '\"{\\\"card_last4\\\":9178,\\\"card_brand\\\":\\\"mastercard\\\",\\\"expiry_month\\\":2,\\\"expiry_year\\\":2028,\\\"receipt_url\\\":\\\"https:\\\\\\/\\\\\\/Square.com\\\\\\/receipt\\\\\\/TagZocCOh8\\\",\\\"ip_address\\\":\\\"192.168.188.124\\\",\\\"user_agent\\\":\\\"Mozilla\\\\\\/5.0 (compatible)\\\"}\"', '2026-04-05 23:00:00', '2026-04-05 23:00:00', '2026-04-05 23:00:00'),
(9, 39, 'TXN-BT5JTX7WO3B1REW', 3420.00, 'completed', 'debit_card', 'MercadoPago', '\"{\\\"card_last4\\\":6135,\\\"card_brand\\\":\\\"mastercard\\\",\\\"expiry_month\\\":8,\\\"expiry_year\\\":2028,\\\"receipt_url\\\":\\\"https:\\\\\\/\\\\\\/MercadoPago.com\\\\\\/receipt\\\\\\/BBDWf1apfQ\\\",\\\"ip_address\\\":\\\"192.168.251.132\\\",\\\"user_agent\\\":\\\"Mozilla\\\\\\/5.0 (compatible)\\\"}\"', '2026-03-23 23:00:00', '2026-03-22 23:00:00', '2026-03-23 23:00:00'),
(10, 49, 'TXN-GYYNRMWCGS6YDZC', 3180.00, 'completed', 'bank_transfer', 'Stripe', '\"{\\\"bank_name\\\":\\\"Bank of America\\\",\\\"account_last4\\\":8971,\\\"reference_number\\\":\\\"REF-Z2JVpQog\\\",\\\"transfer_date\\\":\\\"2026-04-19\\\",\\\"ip_address\\\":\\\"192.168.215.191\\\",\\\"user_agent\\\":\\\"Mozilla\\\\\\/5.0 (compatible)\\\"}\"', '2026-04-01 23:00:00', '2026-03-31 23:00:00', '2026-04-01 23:00:00'),
(14, 17, 'TXN-Ep1qsOn9ZP4D66X', 8658.00, 'pending', 'pending', NULL, NULL, NULL, '2026-04-23 16:41:44', '2026-04-23 16:41:44'),
(15, 22, 'TXN-U6Rr5z4IGhyvqFj', 8802.00, 'pending', 'pending', NULL, NULL, NULL, '2026-04-23 17:03:51', '2026-04-23 17:03:51'),
(16, 42, 'TXN-tur6Trk6veRsR6e', 2574.00, 'pending', 'pending', NULL, NULL, NULL, '2026-04-23 17:04:20', '2026-04-23 17:04:20');

-- --------------------------------------------------------

--
-- Structure de la table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'api_token', 'dc8c37073642f724463fa2b03c5bb9405a87bede85ff00363b34c0e485b44793', '[\"*\"]', NULL, NULL, '2026-04-23 14:54:34', '2026-04-23 14:54:34'),
(2, 'App\\Models\\User', 1, 'api_token', '77cd3276236c363473a31eb66cfda28598f7dc8ae7a3862b86c0f46aecb2e2cd', '[\"*\"]', NULL, NULL, '2026-04-23 14:54:43', '2026-04-23 14:54:43'),
(3, 'App\\Models\\User', 1, 'api_token', '51e4192b218caf6e3d64c316cf92a969c2d0fe3c491582c8e636a132b1892f69', '[\"*\"]', NULL, NULL, '2026-04-23 14:55:21', '2026-04-23 14:55:21'),
(4, 'App\\Models\\User', 3, 'api_token', 'dabae35553388b00e2c178b65b786115e76194e7d2fbbc475d9ea18cb9fcaebf', '[\"*\"]', '2026-04-23 16:12:21', NULL, '2026-04-23 16:11:21', '2026-04-23 16:12:21'),
(5, 'App\\Models\\User', 1, 'api_token', '03daf3083ea13081e3deea08f32253607890d92eb9c21bd78275e8205f5f4d28', '[\"*\"]', '2026-04-23 16:14:42', NULL, '2026-04-23 16:12:38', '2026-04-23 16:14:42'),
(6, 'App\\Models\\User', 1, 'api_token', 'da38061a571defb53cfe53a4dbd2624fd81b8a97a0c2c11a2adb0b26342d8370', '[\"*\"]', '2026-04-23 16:15:12', NULL, '2026-04-23 16:14:50', '2026-04-23 16:15:12'),
(7, 'App\\Models\\User', 1, 'api_token', '10615ff99f11eeab97d532086b0e9abc525bd4c6a2207e52cb9c2b2e7a57ea9c', '[\"*\"]', '2026-04-23 16:25:48', NULL, '2026-04-23 16:19:16', '2026-04-23 16:25:48'),
(8, 'App\\Models\\User', 1, 'api_token', '5da13b46978e157d9636aae83317484bfbcbf61c62a2dc0f7267df5e03668ba3', '[\"*\"]', '2026-04-23 16:46:15', NULL, '2026-04-23 16:26:09', '2026-04-23 16:46:15'),
(9, 'App\\Models\\User', 2, 'api_token', '31c05441c311e105af6da77354eb3e6e1844418ff7a9bd087f83a61254ae9e6b', '[\"*\"]', '2026-04-23 16:56:31', NULL, '2026-04-23 16:46:27', '2026-04-23 16:56:31'),
(10, 'App\\Models\\User', 2, 'api_token', 'e66b21a1168e13eb52b7f354d52415cb49e564793ff1a426eb3d18e75e6bffab', '[\"*\"]', '2026-04-23 17:08:16', NULL, '2026-04-23 16:57:13', '2026-04-23 17:08:16'),
(11, 'App\\Models\\User', 1, 'api_token', '3d1662154a7ec90ee9cb3ec9593469661914623fe032e551529820a093899541', '[\"*\"]', '2026-04-23 17:08:01', NULL, '2026-04-23 16:57:24', '2026-04-23 17:08:01');

-- --------------------------------------------------------

--
-- Structure de la table `reservations`
--

CREATE TABLE `reservations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `voyage_id` bigint(20) UNSIGNED NOT NULL,
  `reservation_number` varchar(255) NOT NULL,
  `number_of_people` int(11) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `status` enum('pending','confirmed','cancelled','rejected') NOT NULL DEFAULT 'pending',
  `special_requests` text DEFAULT NULL,
  `passenger_details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`passenger_details`)),
  `reservation_date` date NOT NULL,
  `cancelled_at` timestamp NULL DEFAULT NULL, 
  `cancellation_reason` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `reservations`
--

INSERT INTO `reservations` (`id`, `user_id`, `voyage_id`, `reservation_number`, `number_of_people`, `total_price`, `status`, `special_requests`, `passenger_details`, `reservation_date`, `cancelled_at`, `cancellation_reason`, `created_at`, `updated_at`) VALUES
(2, 2, 12, 'RES-OJL8NWXWNH', 6, 8802.00, 'pending', 'Requesting connecting rooms', '\"[{\\\"full_name\\\":\\\"Emma Martinez\\\",\\\"passport_number\\\":\\\"P39128885\\\",\\\"date_of_birth\\\":\\\"1981-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Maria Brown\\\",\\\"passport_number\\\":\\\"P96167284\\\",\\\"date_of_birth\\\":\\\"1975-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Michael Davis\\\",\\\"passport_number\\\":\\\"P52807568\\\",\\\"date_of_birth\\\":\\\"2002-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Maria Johnson\\\",\\\"passport_number\\\":\\\"P27135424\\\",\\\"date_of_birth\\\":\\\"1990-04-23\\\",\\\"special_needs\\\":\\\"Vegetarian meals for all travelers\\\"},{\\\"full_name\\\":\\\"James Smith\\\",\\\"passport_number\\\":\\\"P30400200\\\",\\\"date_of_birth\\\":\\\"1977-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"John Davis\\\",\\\"passport_number\\\":\\\"P81080857\\\",\\\"date_of_birth\\\":\\\"1991-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-03-07', NULL, NULL, '2026-03-07 14:46:55', '2026-03-07 14:46:55'),
(3, 2, 14, 'RES-FBGJOQ0FN8', 1, 1173.00, 'pending', 'Extra pillows requested', '\"[{\\\"full_name\\\":\\\"James Davis\\\",\\\"passport_number\\\":\\\"P97336344\\\",\\\"date_of_birth\\\":\\\"1973-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-04-08', NULL, NULL, '2026-04-08 14:46:55', '2026-04-08 14:46:55'),
(4, 2, 8, 'RES-QO42IQ6HZV', 5, 4120.00, 'cancelled', NULL, '\"[{\\\"full_name\\\":\\\"Lisa Rodriguez\\\",\\\"passport_number\\\":\\\"P58129608\\\",\\\"date_of_birth\\\":\\\"2006-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Jane Jones\\\",\\\"passport_number\\\":\\\"P62680023\\\",\\\"date_of_birth\\\":\\\"1999-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Lisa Brown\\\",\\\"passport_number\\\":\\\"P99392894\\\",\\\"date_of_birth\\\":\\\"1964-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Lisa Williams\\\",\\\"passport_number\\\":\\\"P60026075\\\",\\\"date_of_birth\\\":\\\"1987-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Jane Brown\\\",\\\"passport_number\\\":\\\"P82025026\\\",\\\"date_of_birth\\\":\\\"1987-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-04-10', '2026-04-15 14:46:55', 'Family emergency', '2026-04-10 14:46:55', '2026-04-10 14:46:55'),
(5, 2, 13, 'RES-D95GEOWGAS', 3, 2922.00, 'pending', 'Honeymoon package requested', '\"[{\\\"full_name\\\":\\\"James Davis\\\",\\\"passport_number\\\":\\\"P19484412\\\",\\\"date_of_birth\\\":\\\"1968-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"James Martinez\\\",\\\"passport_number\\\":\\\"P14158176\\\",\\\"date_of_birth\\\":\\\"1998-04-23\\\",\\\"special_needs\\\":\\\"Late check-in requested\\\"},{\\\"full_name\\\":\\\"Emma Brown\\\",\\\"passport_number\\\":\\\"P30244964\\\",\\\"date_of_birth\\\":\\\"2005-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-03-25', NULL, NULL, '2026-03-25 14:46:55', '2026-03-25 14:46:55'),
(6, 2, 18, 'RES-WGWSKIJFET', 4, 4260.00, 'confirmed', 'First floor room needed', '\"[{\\\"full_name\\\":\\\"David Jones\\\",\\\"passport_number\\\":\\\"P55209884\\\",\\\"date_of_birth\\\":\\\"1966-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Lisa Martinez\\\",\\\"passport_number\\\":\\\"P34111903\\\",\\\"date_of_birth\\\":\\\"2006-04-23\\\",\\\"special_needs\\\":\\\"Wheelchair access required\\\"},{\\\"full_name\\\":\\\"Jane Davis\\\",\\\"passport_number\\\":\\\"P69441179\\\",\\\"date_of_birth\\\":\\\"1969-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Michael Martinez\\\",\\\"passport_number\\\":\\\"P41535753\\\",\\\"date_of_birth\\\":\\\"1972-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-03-23', NULL, NULL, '2026-03-23 14:46:55', '2026-03-23 14:46:55'),
(7, 2, 11, 'RES-1VIWH5XFLA', 6, 7722.00, 'cancelled', NULL, '\"[{\\\"full_name\\\":\\\"David Smith\\\",\\\"passport_number\\\":\\\"P93645551\\\",\\\"date_of_birth\\\":\\\"1991-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"David Jones\\\",\\\"passport_number\\\":\\\"P90862181\\\",\\\"date_of_birth\\\":\\\"2004-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"James Johnson\\\",\\\"passport_number\\\":\\\"P27227813\\\",\\\"date_of_birth\\\":\\\"1967-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"David Brown\\\",\\\"passport_number\\\":\\\"P24996422\\\",\\\"date_of_birth\\\":\\\"1978-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Jane Davis\\\",\\\"passport_number\\\":\\\"P59566759\\\",\\\"date_of_birth\\\":\\\"1962-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Emma Johnson\\\",\\\"passport_number\\\":\\\"P41862806\\\",\\\"date_of_birth\\\":\\\"1975-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-04-23', '2026-04-27 14:46:55', 'Health issues', '2026-04-23 14:46:55', '2026-04-23 14:46:55'),
(8, 2, 10, 'RES-KKNVDVEGMM', 2, 2886.00, 'pending', 'Wheelchair access required', '\"[{\\\"full_name\\\":\\\"Emma Miller\\\",\\\"passport_number\\\":\\\"P40950605\\\",\\\"date_of_birth\\\":\\\"1979-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Michael Williams\\\",\\\"passport_number\\\":\\\"P52031237\\\",\\\"date_of_birth\\\":\\\"2001-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-02-27', NULL, NULL, '2026-02-27 14:46:55', '2026-02-27 14:46:55'),
(9, 2, 21, 'RES-IRMH1NAJLY', 3, 5697.00, 'rejected', 'Ocean view room preferred', '\"[{\\\"full_name\\\":\\\"Robert Davis\\\",\\\"passport_number\\\":\\\"P40432773\\\",\\\"date_of_birth\\\":\\\"1962-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"David Garcia\\\",\\\"passport_number\\\":\\\"P12571349\\\",\\\"date_of_birth\\\":\\\"2001-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"David Johnson\\\",\\\"passport_number\\\":\\\"P34709152\\\",\\\"date_of_birth\\\":\\\"2004-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-04-13', NULL, NULL, '2026-04-13 14:46:55', '2026-04-13 14:46:55'),
(10, 2, 5, 'RES-UOJKGTZRFN', 3, 3555.00, 'confirmed', 'Birthday celebration - need cake', '\"[{\\\"full_name\\\":\\\"Michael Smith\\\",\\\"passport_number\\\":\\\"P33470550\\\",\\\"date_of_birth\\\":\\\"1987-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"David Miller\\\",\\\"passport_number\\\":\\\"P15556891\\\",\\\"date_of_birth\\\":\\\"1962-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Maria Jones\\\",\\\"passport_number\\\":\\\"P22978364\\\",\\\"date_of_birth\\\":\\\"1956-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-04-05', NULL, NULL, '2026-04-05 14:46:55', '2026-04-05 14:46:55'),
(11, 2, 4, 'RES-P0TJB0HYF2', 3, 3060.00, 'pending', 'Ocean view room preferred', '\"[{\\\"full_name\\\":\\\"Lisa Brown\\\",\\\"passport_number\\\":\\\"P83693658\\\",\\\"date_of_birth\\\":\\\"1962-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Lisa Garcia\\\",\\\"passport_number\\\":\\\"P22127754\\\",\\\"date_of_birth\\\":\\\"1964-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Lisa Johnson\\\",\\\"passport_number\\\":\\\"P52465023\\\",\\\"date_of_birth\\\":\\\"1990-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-03-21', NULL, NULL, '2026-03-21 14:46:55', '2026-03-21 14:46:55'),
(12, 2, 15, 'RES-3CSQFVFROK', 2, 2984.00, 'rejected', 'Need halal food options', '\"[{\\\"full_name\\\":\\\"John Garcia\\\",\\\"passport_number\\\":\\\"P54602876\\\",\\\"date_of_birth\\\":\\\"1963-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Jane Rodriguez\\\",\\\"passport_number\\\":\\\"P10054121\\\",\\\"date_of_birth\\\":\\\"1972-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-04-20', NULL, NULL, '2026-04-20 14:46:55', '2026-04-20 14:46:55'),
(13, 2, 20, 'RES-41JEND6OWS', 2, 2998.00, 'cancelled', NULL, '\"[{\\\"full_name\\\":\\\"Sarah Davis\\\",\\\"passport_number\\\":\\\"P69983486\\\",\\\"date_of_birth\\\":\\\"1970-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Lisa Rodriguez\\\",\\\"passport_number\\\":\\\"P24152124\\\",\\\"date_of_birth\\\":\\\"2000-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-03-26', '2026-03-28 14:46:55', 'Travel restrictions', '2026-03-26 14:46:55', '2026-03-26 14:46:55'),
(14, 2, 12, 'RES-F3KQ2PW7QB', 1, 1467.00, 'rejected', 'Honeymoon package requested', '\"[{\\\"full_name\\\":\\\"Maria Williams\\\",\\\"passport_number\\\":\\\"P62748323\\\",\\\"date_of_birth\\\":\\\"1979-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-04-08', NULL, NULL, '2026-04-08 14:46:55', '2026-04-23 16:41:32'),
(15, 2, 2, 'RES-NWXDF42F41', 4, 7276.00, 'rejected', 'Honeymoon package requested', '\"[{\\\"full_name\\\":\\\"Emma Smith\\\",\\\"passport_number\\\":\\\"P89682494\\\",\\\"date_of_birth\\\":\\\"1972-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Maria Jones\\\",\\\"passport_number\\\":\\\"P82237605\\\",\\\"date_of_birth\\\":\\\"1992-04-23\\\",\\\"special_needs\\\":\\\"Wheelchair access required\\\"},{\\\"full_name\\\":\\\"Maria Davis\\\",\\\"passport_number\\\":\\\"P97757911\\\",\\\"date_of_birth\\\":\\\"1976-04-23\\\",\\\"special_needs\\\":\\\"Vegetarian meals for all travelers\\\"},{\\\"full_name\\\":\\\"Sarah Rodriguez\\\",\\\"passport_number\\\":\\\"P71636305\\\",\\\"date_of_birth\\\":\\\"2004-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-04-19', NULL, NULL, '2026-04-19 14:46:55', '2026-04-19 14:46:55'),
(16, 2, 14, 'RES-EVZGPHIMCO', 3, 3519.00, 'pending', 'Extra pillows requested', '\"[{\\\"full_name\\\":\\\"Maria Garcia\\\",\\\"passport_number\\\":\\\"P81274890\\\",\\\"date_of_birth\\\":\\\"1988-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Emma Johnson\\\",\\\"passport_number\\\":\\\"P32510691\\\",\\\"date_of_birth\\\":\\\"2006-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Jane Garcia\\\",\\\"passport_number\\\":\\\"P99268086\\\",\\\"date_of_birth\\\":\\\"1972-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-04-03', NULL, NULL, '2026-04-03 14:46:55', '2026-04-03 14:46:55'),
(17, 2, 10, 'RES-QWMXSVP4GH', 6, 8658.00, 'confirmed', 'No pork in meals', '\"[{\\\"full_name\\\":\\\"Sarah Johnson\\\",\\\"passport_number\\\":\\\"P60616637\\\",\\\"date_of_birth\\\":\\\"1981-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"James Rodriguez\\\",\\\"passport_number\\\":\\\"P45145588\\\",\\\"date_of_birth\\\":\\\"1988-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Robert Davis\\\",\\\"passport_number\\\":\\\"P53721785\\\",\\\"date_of_birth\\\":\\\"2003-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Maria Johnson\\\",\\\"passport_number\\\":\\\"P17856543\\\",\\\"date_of_birth\\\":\\\"1986-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"John Miller\\\",\\\"passport_number\\\":\\\"P32328072\\\",\\\"date_of_birth\\\":\\\"1976-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Jane Johnson\\\",\\\"passport_number\\\":\\\"P19621084\\\",\\\"date_of_birth\\\":\\\"1987-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-04-21', NULL, NULL, '2026-04-21 14:46:55', '2026-04-23 16:41:44'),
(18, 2, 8, 'RES-SZNV0AFUHC', 5, 4120.00, 'pending', 'First floor room needed', '\"[{\\\"full_name\\\":\\\"Emma Jones\\\",\\\"passport_number\\\":\\\"P74606695\\\",\\\"date_of_birth\\\":\\\"1995-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Robert Johnson\\\",\\\"passport_number\\\":\\\"P19608019\\\",\\\"date_of_birth\\\":\\\"1990-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Jane Brown\\\",\\\"passport_number\\\":\\\"P57095459\\\",\\\"date_of_birth\\\":\\\"1961-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Jane Miller\\\",\\\"passport_number\\\":\\\"P18920188\\\",\\\"date_of_birth\\\":\\\"1973-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Lisa Jones\\\",\\\"passport_number\\\":\\\"P39339660\\\",\\\"date_of_birth\\\":\\\"1969-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-03-25', NULL, NULL, '2026-03-25 14:46:55', '2026-03-25 14:46:55'),
(19, 2, 21, 'RES-JYG3N6OU3T', 3, 5697.00, 'cancelled', 'Extra pillows requested', '\"[{\\\"full_name\\\":\\\"Emma Smith\\\",\\\"passport_number\\\":\\\"P89773650\\\",\\\"date_of_birth\\\":\\\"2005-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Emma Garcia\\\",\\\"passport_number\\\":\\\"P53729059\\\",\\\"date_of_birth\\\":\\\"1958-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Emma Miller\\\",\\\"passport_number\\\":\\\"P76249175\\\",\\\"date_of_birth\\\":\\\"1996-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-03-13', '2026-03-17 14:46:55', 'Travel restrictions', '2026-03-13 14:46:55', '2026-03-13 14:46:55'),
(20, 2, 10, 'RES-RVUSXVLBTZ', 3, 4329.00, 'cancelled', 'Vegetarian meals for all travelers', '\"[{\\\"full_name\\\":\\\"Emma Williams\\\",\\\"passport_number\\\":\\\"P52044226\\\",\\\"date_of_birth\\\":\\\"1975-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Lisa Martinez\\\",\\\"passport_number\\\":\\\"P64511330\\\",\\\"date_of_birth\\\":\\\"1983-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"David Brown\\\",\\\"passport_number\\\":\\\"P99751663\\\",\\\"date_of_birth\\\":\\\"1970-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-03-12', '2026-03-14 14:46:55', 'Family emergency', '2026-03-12 14:46:55', '2026-03-12 14:46:55'),
(21, 2, 14, 'RES-4MOKAWDOLS', 4, 4692.00, 'confirmed', 'No pork in meals', '\"[{\\\"full_name\\\":\\\"Robert Martinez\\\",\\\"passport_number\\\":\\\"P91547822\\\",\\\"date_of_birth\\\":\\\"1967-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Robert Johnson\\\",\\\"passport_number\\\":\\\"P54583676\\\",\\\"date_of_birth\\\":\\\"1986-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"John Brown\\\",\\\"passport_number\\\":\\\"P42409160\\\",\\\"date_of_birth\\\":\\\"2000-04-23\\\",\\\"special_needs\\\":\\\"Vegetarian meals for all travelers\\\"},{\\\"full_name\\\":\\\"Maria Rodriguez\\\",\\\"passport_number\\\":\\\"P18998725\\\",\\\"date_of_birth\\\":\\\"1993-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-03-12', NULL, NULL, '2026-03-12 14:46:55', '2026-03-12 14:46:55'),
(22, 2, 12, 'RES-QYPWMP7CWD', 6, 8802.00, 'confirmed', 'Birthday celebration - need cake', '\"[{\\\"full_name\\\":\\\"David Smith\\\",\\\"passport_number\\\":\\\"P70530409\\\",\\\"date_of_birth\\\":\\\"1971-04-23\\\",\\\"special_needs\\\":\\\"Late check-in requested\\\"},{\\\"full_name\\\":\\\"Maria Smith\\\",\\\"passport_number\\\":\\\"P29784258\\\",\\\"date_of_birth\\\":\\\"1972-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"James Rodriguez\\\",\\\"passport_number\\\":\\\"P94531601\\\",\\\"date_of_birth\\\":\\\"1990-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Sarah Johnson\\\",\\\"passport_number\\\":\\\"P14535585\\\",\\\"date_of_birth\\\":\\\"2007-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Emma Jones\\\",\\\"passport_number\\\":\\\"P25628859\\\",\\\"date_of_birth\\\":\\\"2007-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"David Williams\\\",\\\"passport_number\\\":\\\"P36162225\\\",\\\"date_of_birth\\\":\\\"1968-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-04-06', NULL, NULL, '2026-04-06 14:46:55', '2026-04-23 17:03:51'),
(23, 2, 9, 'RES-QYKXR0FFJ2', 3, 2604.00, 'confirmed', 'Requesting connecting rooms', '\"[{\\\"full_name\\\":\\\"Lisa Davis\\\",\\\"passport_number\\\":\\\"P63494371\\\",\\\"date_of_birth\\\":\\\"2008-04-23\\\",\\\"special_needs\\\":\\\"Requesting connecting rooms\\\"},{\\\"full_name\\\":\\\"Sarah Jones\\\",\\\"passport_number\\\":\\\"P10205228\\\",\\\"date_of_birth\\\":\\\"2000-04-23\\\",\\\"special_needs\\\":null},{\\\"full_name\\\":\\\"Michael Johnson\\\",\\\"passport_number\\\":\\\"P13255064\\\",\\\"date_of_birth\\\":\\\"1956-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-03-20', NULL, NULL, '2026-03-20 14:46:55', '2026-03-20 14:46:55'),
(24, 2, 2, 'RES-C3IJBS82NR', 2, 3638.00, 'pending', 'Allergic to nuts - please inform restaurants', '\"[{\\\"full_name\\\":\\\"Emma Jones\\\",\\\"passport_number\\\":\\\"P73157389\\\",\\\"date_of_birth\\\":\\\"2001-04-23\\\",\\\"special_needs\\\":null},{\\\"full_name\\\":\\\"Lisa Davis\\\",\\\"passport_number\\\":\\\"P98330106\\\",\\\"date_of_birth\\\":\\\"1965-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-03-13', NULL, NULL, '2026-03-13 14:46:55', '2026-03-13 14:46:55'),
(25, 2, 21, 'RES-ZZXSX0AOUX', 5, 9495.00, 'rejected', 'Allergic to nuts - please inform restaurants', '\"[{\\\"full_name\\\":\\\"Maria Miller\\\",\\\"passport_number\\\":\\\"P89532573\\\",\\\"date_of_birth\\\":\\\"2001-04-23\\\",\\\"special_needs\\\":null},{\\\"full_name\\\":\\\"Emma Davis\\\",\\\"passport_number\\\":\\\"P31279618\\\",\\\"date_of_birth\\\":\\\"1971-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Jane Davis\\\",\\\"passport_number\\\":\\\"P76090382\\\",\\\"date_of_birth\\\":\\\"2001-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Lisa Davis\\\",\\\"passport_number\\\":\\\"P86676910\\\",\\\"date_of_birth\\\":\\\"1988-04-23\\\",\\\"special_needs\\\":\\\"Allergic to nuts - please inform restaurants\\\"},{\\\"full_name\\\":\\\"Emma Smith\\\",\\\"passport_number\\\":\\\"P88859200\\\",\\\"date_of_birth\\\":\\\"1972-04-23\\\",\\\"special_needs\\\":\\\"Honeymoon package requested\\\"}]\"', '2026-03-06', NULL, NULL, '2026-03-06 14:46:55', '2026-03-06 14:46:55'),
(26, 2, 21, 'RES-PBBHDSOT01', 1, 1899.00, 'cancelled', 'Birthday celebration - need cake', '\"[{\\\"full_name\\\":\\\"James Brown\\\",\\\"passport_number\\\":\\\"P35773459\\\",\\\"date_of_birth\\\":\\\"1988-04-23\\\",\\\"special_needs\\\":\\\"Allergic to nuts - please inform restaurants\\\"}]\"', '2026-04-20', '2026-04-23 16:56:11', NULL, '2026-04-20 14:46:55', '2026-04-23 16:56:11'),
(27, 2, 18, 'RES-LFQFCJLK1V', 5, 5325.00, 'rejected', NULL, '\"[{\\\"full_name\\\":\\\"Sarah Rodriguez\\\",\\\"passport_number\\\":\\\"P50792854\\\",\\\"date_of_birth\\\":\\\"2002-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Sarah Rodriguez\\\",\\\"passport_number\\\":\\\"P49036192\\\",\\\"date_of_birth\\\":\\\"1978-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Michael Rodriguez\\\",\\\"passport_number\\\":\\\"P23606293\\\",\\\"date_of_birth\\\":\\\"2000-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"David Williams\\\",\\\"passport_number\\\":\\\"P15406090\\\",\\\"date_of_birth\\\":\\\"1959-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"John Smith\\\",\\\"passport_number\\\":\\\"P10219568\\\",\\\"date_of_birth\\\":\\\"1996-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-04-09', NULL, NULL, '2026-04-09 14:46:55', '2026-04-09 14:46:55'),
(28, 2, 4, 'RES-XDCE4AEBKY', 3, 3060.00, 'confirmed', 'First floor room needed', '\"[{\\\"full_name\\\":\\\"Jane Miller\\\",\\\"passport_number\\\":\\\"P72912397\\\",\\\"date_of_birth\\\":\\\"2006-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Maria Davis\\\",\\\"passport_number\\\":\\\"P34039820\\\",\\\"date_of_birth\\\":\\\"1989-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"David Williams\\\",\\\"passport_number\\\":\\\"P23631776\\\",\\\"date_of_birth\\\":\\\"1973-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-03-26', NULL, NULL, '2026-03-26 14:46:55', '2026-03-26 14:46:55'),
(29, 2, 4, 'RES-PT9PT5JZHV', 4, 4080.00, 'confirmed', 'Wheelchair access required', '\"[{\\\"full_name\\\":\\\"David Smith\\\",\\\"passport_number\\\":\\\"P69495083\\\",\\\"date_of_birth\\\":\\\"1970-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Maria Jones\\\",\\\"passport_number\\\":\\\"P96599127\\\",\\\"date_of_birth\\\":\\\"1970-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Robert Martinez\\\",\\\"passport_number\\\":\\\"P71484026\\\",\\\"date_of_birth\\\":\\\"1985-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"James Jones\\\",\\\"passport_number\\\":\\\"P18094789\\\",\\\"date_of_birth\\\":\\\"2002-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-03-25', NULL, NULL, '2026-03-25 14:46:55', '2026-03-25 14:46:55'),
(30, 2, 12, 'RES-XYUSGHUTXC', 2, 2934.00, 'rejected', 'Honeymoon package requested', '\"[{\\\"full_name\\\":\\\"Emma Williams\\\",\\\"passport_number\\\":\\\"P13459353\\\",\\\"date_of_birth\\\":\\\"1997-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"David Rodriguez\\\",\\\"passport_number\\\":\\\"P22128340\\\",\\\"date_of_birth\\\":\\\"1981-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-04-19', NULL, NULL, '2026-04-19 14:46:55', '2026-04-19 14:46:55'),
(31, 2, 16, 'RES-VDNVBSVDIJ', 5, 9525.00, 'confirmed', 'Ocean view room preferred', '\"[{\\\"full_name\\\":\\\"Sarah Williams\\\",\\\"passport_number\\\":\\\"P17206147\\\",\\\"date_of_birth\\\":\\\"1986-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Maria Davis\\\",\\\"passport_number\\\":\\\"P92542604\\\",\\\"date_of_birth\\\":\\\"2007-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Maria Jones\\\",\\\"passport_number\\\":\\\"P37218545\\\",\\\"date_of_birth\\\":\\\"1988-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Michael Brown\\\",\\\"passport_number\\\":\\\"P75734649\\\",\\\"date_of_birth\\\":\\\"1969-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Robert Martinez\\\",\\\"passport_number\\\":\\\"P93513820\\\",\\\"date_of_birth\\\":\\\"1997-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-04-04', NULL, NULL, '2026-04-04 14:46:55', '2026-04-04 14:46:55'),
(32, 2, 5, 'RES-RTGEKOCPVW', 2, 2370.00, 'rejected', 'First floor room needed', '\"[{\\\"full_name\\\":\\\"Robert Jones\\\",\\\"passport_number\\\":\\\"P12178952\\\",\\\"date_of_birth\\\":\\\"1988-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Sarah Williams\\\",\\\"passport_number\\\":\\\"P52296203\\\",\\\"date_of_birth\\\":\\\"1993-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-03-23', NULL, NULL, '2026-03-23 14:46:55', '2026-03-23 14:46:55'),
(33, 2, 5, 'RES-YS6TCH9KNB', 6, 7110.00, 'pending', NULL, '\"[{\\\"full_name\\\":\\\"John Rodriguez\\\",\\\"passport_number\\\":\\\"P18499563\\\",\\\"date_of_birth\\\":\\\"1958-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"David Martinez\\\",\\\"passport_number\\\":\\\"P20803480\\\",\\\"date_of_birth\\\":\\\"1996-04-23\\\",\\\"special_needs\\\":null},{\\\"full_name\\\":\\\"Sarah Johnson\\\",\\\"passport_number\\\":\\\"P14936407\\\",\\\"date_of_birth\\\":\\\"1956-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Lisa Smith\\\",\\\"passport_number\\\":\\\"P61070901\\\",\\\"date_of_birth\\\":\\\"1970-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Sarah Johnson\\\",\\\"passport_number\\\":\\\"P55503042\\\",\\\"date_of_birth\\\":\\\"1957-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Michael Garcia\\\",\\\"passport_number\\\":\\\"P97162402\\\",\\\"date_of_birth\\\":\\\"1983-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-02-23', NULL, NULL, '2026-02-23 14:46:55', '2026-02-23 14:46:55'),
(34, 2, 4, 'RES-V0RCIPOX9N', 4, 4080.00, 'pending', 'Vegetarian meals for all travelers', '\"[{\\\"full_name\\\":\\\"Sarah Rodriguez\\\",\\\"passport_number\\\":\\\"P45089236\\\",\\\"date_of_birth\\\":\\\"2006-04-23\\\",\\\"special_needs\\\":null},{\\\"full_name\\\":\\\"Emma Miller\\\",\\\"passport_number\\\":\\\"P58755756\\\",\\\"date_of_birth\\\":\\\"1965-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"David Davis\\\",\\\"passport_number\\\":\\\"P68687785\\\",\\\"date_of_birth\\\":\\\"1964-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Lisa Brown\\\",\\\"passport_number\\\":\\\"P69305424\\\",\\\"date_of_birth\\\":\\\"1978-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-03-07', NULL, NULL, '2026-03-07 14:46:55', '2026-03-07 14:46:55'),
(35, 2, 8, 'RES-OTDNRJWESU', 4, 3296.00, 'pending', 'Requesting connecting rooms', '\"[{\\\"full_name\\\":\\\"Robert Smith\\\",\\\"passport_number\\\":\\\"P35787472\\\",\\\"date_of_birth\\\":\\\"1993-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Jane Johnson\\\",\\\"passport_number\\\":\\\"P16118509\\\",\\\"date_of_birth\\\":\\\"1993-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"James Williams\\\",\\\"passport_number\\\":\\\"P60487902\\\",\\\"date_of_birth\\\":\\\"1979-04-23\\\",\\\"special_needs\\\":\\\"Allergic to nuts - please inform restaurants\\\"},{\\\"full_name\\\":\\\"Jane Jones\\\",\\\"passport_number\\\":\\\"P61342113\\\",\\\"date_of_birth\\\":\\\"1999-04-23\\\",\\\"special_needs\\\":\\\"Birthday celebration - need cake\\\"}]\"', '2026-03-26', NULL, NULL, '2026-03-26 14:46:55', '2026-03-26 14:46:55'),
(36, 2, 16, 'RES-CHRJBF8OLY', 6, 11430.00, 'confirmed', 'Extra pillows requested', '\"[{\\\"full_name\\\":\\\"Jane Johnson\\\",\\\"passport_number\\\":\\\"P58181568\\\",\\\"date_of_birth\\\":\\\"1985-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Lisa Martinez\\\",\\\"passport_number\\\":\\\"P31854760\\\",\\\"date_of_birth\\\":\\\"1989-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"David Martinez\\\",\\\"passport_number\\\":\\\"P68114805\\\",\\\"date_of_birth\\\":\\\"1988-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Lisa Brown\\\",\\\"passport_number\\\":\\\"P73421711\\\",\\\"date_of_birth\\\":\\\"1987-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Maria Martinez\\\",\\\"passport_number\\\":\\\"P96137821\\\",\\\"date_of_birth\\\":\\\"1956-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Jane Smith\\\",\\\"passport_number\\\":\\\"P54249818\\\",\\\"date_of_birth\\\":\\\"1966-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-04-06', NULL, NULL, '2026-04-06 14:46:55', '2026-04-06 14:46:55'),
(37, 2, 19, 'RES-PDZY85MX4O', 5, 4330.00, 'rejected', 'Ocean view room preferred', '\"[{\\\"full_name\\\":\\\"Emma Garcia\\\",\\\"passport_number\\\":\\\"P80719125\\\",\\\"date_of_birth\\\":\\\"1987-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Michael Davis\\\",\\\"passport_number\\\":\\\"P24365536\\\",\\\"date_of_birth\\\":\\\"1976-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Jane Martinez\\\",\\\"passport_number\\\":\\\"P14858840\\\",\\\"date_of_birth\\\":\\\"1998-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Emma Miller\\\",\\\"passport_number\\\":\\\"P14349997\\\",\\\"date_of_birth\\\":\\\"1997-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Lisa Smith\\\",\\\"passport_number\\\":\\\"P32727619\\\",\\\"date_of_birth\\\":\\\"1981-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-02-22', NULL, NULL, '2026-02-22 14:46:55', '2026-02-22 14:46:55'),
(38, 2, 3, 'RES-YNXIVSNVL1', 6, 9540.00, 'rejected', 'First floor room needed', '\"[{\\\"full_name\\\":\\\"James Johnson\\\",\\\"passport_number\\\":\\\"P91764055\\\",\\\"date_of_birth\\\":\\\"1961-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Michael Johnson\\\",\\\"passport_number\\\":\\\"P28234747\\\",\\\"date_of_birth\\\":\\\"1978-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"John Garcia\\\",\\\"passport_number\\\":\\\"P65494273\\\",\\\"date_of_birth\\\":\\\"1975-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"John Brown\\\",\\\"passport_number\\\":\\\"P52056724\\\",\\\"date_of_birth\\\":\\\"1965-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Emma Johnson\\\",\\\"passport_number\\\":\\\"P72585695\\\",\\\"date_of_birth\\\":\\\"1999-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Robert Brown\\\",\\\"passport_number\\\":\\\"P98273995\\\",\\\"date_of_birth\\\":\\\"1963-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-02-28', NULL, NULL, '2026-02-28 14:46:55', '2026-02-28 14:46:55'),
(39, 2, 7, 'RES-MNUF4AOEIQ', 3, 3420.00, 'confirmed', 'Ocean view room preferred', '\"[{\\\"full_name\\\":\\\"John Johnson\\\",\\\"passport_number\\\":\\\"P40005851\\\",\\\"date_of_birth\\\":\\\"2004-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Sarah Brown\\\",\\\"passport_number\\\":\\\"P90546289\\\",\\\"date_of_birth\\\":\\\"1971-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"James Davis\\\",\\\"passport_number\\\":\\\"P52343281\\\",\\\"date_of_birth\\\":\\\"1983-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-03-23', NULL, NULL, '2026-03-23 14:46:55', '2026-03-23 14:46:55'),
(40, 2, 4, 'RES-MIYLTHAUM7', 4, 4080.00, 'pending', 'Allergic to nuts - please inform restaurants', '\"[{\\\"full_name\\\":\\\"John Davis\\\",\\\"passport_number\\\":\\\"P72040416\\\",\\\"date_of_birth\\\":\\\"1962-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Jane Davis\\\",\\\"passport_number\\\":\\\"P60910017\\\",\\\"date_of_birth\\\":\\\"2006-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Emma Smith\\\",\\\"passport_number\\\":\\\"P88426941\\\",\\\"date_of_birth\\\":\\\"1957-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"James Williams\\\",\\\"passport_number\\\":\\\"P16677880\\\",\\\"date_of_birth\\\":\\\"1960-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-04-05', NULL, NULL, '2026-04-05 14:46:55', '2026-04-05 14:46:55'),
(41, 2, 11, 'RES-UH221KJM9H', 6, 7722.00, 'cancelled', 'Ocean view room preferred', '\"[{\\\"full_name\\\":\\\"Emma Smith\\\",\\\"passport_number\\\":\\\"P25971078\\\",\\\"date_of_birth\\\":\\\"1964-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Robert Jones\\\",\\\"passport_number\\\":\\\"P16598394\\\",\\\"date_of_birth\\\":\\\"1982-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Michael Smith\\\",\\\"passport_number\\\":\\\"P39779821\\\",\\\"date_of_birth\\\":\\\"1994-04-23\\\",\\\"special_needs\\\":\\\"Late check-in requested\\\"},{\\\"full_name\\\":\\\"John Jones\\\",\\\"passport_number\\\":\\\"P57248235\\\",\\\"date_of_birth\\\":\\\"2002-04-23\\\",\\\"special_needs\\\":\\\"Honeymoon package requested\\\"},{\\\"full_name\\\":\\\"John Williams\\\",\\\"passport_number\\\":\\\"P97792335\\\",\\\"date_of_birth\\\":\\\"1973-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Emma Rodriguez\\\",\\\"passport_number\\\":\\\"P60349691\\\",\\\"date_of_birth\\\":\\\"2000-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-04-11', '2026-04-14 14:46:55', 'Travel restrictions', '2026-04-11 14:46:55', '2026-04-11 14:46:55'),
(42, 2, 11, 'RES-SBAFCQ0YEJ', 2, 2574.00, 'confirmed', 'Vegetarian meals for all travelers', '\"[{\\\"full_name\\\":\\\"Jane Garcia\\\",\\\"passport_number\\\":\\\"P82660195\\\",\\\"date_of_birth\\\":\\\"1985-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Robert Rodriguez\\\",\\\"passport_number\\\":\\\"P13610176\\\",\\\"date_of_birth\\\":\\\"1981-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-04-09', NULL, NULL, '2026-04-09 14:46:55', '2026-04-23 17:04:20'),
(43, 2, 4, 'RES-M2Q1XVO7PO', 1, 1020.00, 'cancelled', 'Allergic to nuts - please inform restaurants', '\"[{\\\"full_name\\\":\\\"Lisa Brown\\\",\\\"passport_number\\\":\\\"P82473275\\\",\\\"date_of_birth\\\":\\\"1988-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-03-16', '2026-03-23 14:46:55', 'Budget constraints', '2026-03-16 14:46:55', '2026-03-16 14:46:55'),
(44, 2, 2, 'RES-DICEHAYAI4', 1, 1819.00, 'rejected', 'Allergic to nuts - please inform restaurants', '\"[{\\\"full_name\\\":\\\"Michael Rodriguez\\\",\\\"passport_number\\\":\\\"P17607936\\\",\\\"date_of_birth\\\":\\\"1978-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-03-29', NULL, NULL, '2026-03-29 14:46:55', '2026-03-29 14:46:55'),
(45, 2, 6, 'RES-YCIM1HQLJC', 6, 8520.00, 'pending', 'Honeymoon package requested', '\"[{\\\"full_name\\\":\\\"Michael Williams\\\",\\\"passport_number\\\":\\\"P70994080\\\",\\\"date_of_birth\\\":\\\"1968-04-23\\\",\\\"special_needs\\\":\\\"Honeymoon package requested\\\"},{\\\"full_name\\\":\\\"Jane Jones\\\",\\\"passport_number\\\":\\\"P28295044\\\",\\\"date_of_birth\\\":\\\"1989-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"James Brown\\\",\\\"passport_number\\\":\\\"P86541509\\\",\\\"date_of_birth\\\":\\\"1974-04-23\\\",\\\"special_needs\\\":\\\"Honeymoon package requested\\\"},{\\\"full_name\\\":\\\"Emma Jones\\\",\\\"passport_number\\\":\\\"P65723618\\\",\\\"date_of_birth\\\":\\\"1956-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Emma Brown\\\",\\\"passport_number\\\":\\\"P15405592\\\",\\\"date_of_birth\\\":\\\"1993-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Maria Rodriguez\\\",\\\"passport_number\\\":\\\"P82360518\\\",\\\"date_of_birth\\\":\\\"2006-04-23\\\",\\\"special_needs\\\":\\\"Allergic to nuts - please inform restaurants\\\"}]\"', '2026-02-28', NULL, NULL, '2026-02-28 14:46:55', '2026-02-28 14:46:55'),
(46, 2, 7, 'RES-KRI0HBFC6K', 3, 3420.00, 'cancelled', 'Ocean view room preferred', '\"[{\\\"full_name\\\":\\\"Jane Martinez\\\",\\\"passport_number\\\":\\\"P70975018\\\",\\\"date_of_birth\\\":\\\"1984-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Maria Davis\\\",\\\"passport_number\\\":\\\"P98005346\\\",\\\"date_of_birth\\\":\\\"2006-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Emma Rodriguez\\\",\\\"passport_number\\\":\\\"P91760664\\\",\\\"date_of_birth\\\":\\\"1992-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-03-10', '2026-03-16 14:46:55', 'Family emergency', '2026-03-10 14:46:55', '2026-03-10 14:46:55'),
(47, 2, 19, 'RES-UDULOOSTZ0', 5, 4330.00, 'rejected', 'Extra pillows requested', '\"[{\\\"full_name\\\":\\\"Michael Rodriguez\\\",\\\"passport_number\\\":\\\"P21366682\\\",\\\"date_of_birth\\\":\\\"1992-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"James Smith\\\",\\\"passport_number\\\":\\\"P65557520\\\",\\\"date_of_birth\\\":\\\"2006-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"John Martinez\\\",\\\"passport_number\\\":\\\"P63698525\\\",\\\"date_of_birth\\\":\\\"1993-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Robert Williams\\\",\\\"passport_number\\\":\\\"P72314032\\\",\\\"date_of_birth\\\":\\\"1984-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"James Williams\\\",\\\"passport_number\\\":\\\"P89826844\\\",\\\"date_of_birth\\\":\\\"1987-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-03-26', NULL, NULL, '2026-03-26 14:46:55', '2026-03-26 14:46:55'),
(48, 2, 5, 'RES-95YUAS6AEL', 6, 7110.00, 'cancelled', 'Ocean view room preferred', '\"[{\\\"full_name\\\":\\\"James Rodriguez\\\",\\\"passport_number\\\":\\\"P38179731\\\",\\\"date_of_birth\\\":\\\"1964-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Lisa Garcia\\\",\\\"passport_number\\\":\\\"P39207003\\\",\\\"date_of_birth\\\":\\\"1965-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Emma Garcia\\\",\\\"passport_number\\\":\\\"P50876002\\\",\\\"date_of_birth\\\":\\\"1989-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"James Smith\\\",\\\"passport_number\\\":\\\"P90418133\\\",\\\"date_of_birth\\\":\\\"2004-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"James Rodriguez\\\",\\\"passport_number\\\":\\\"P63884305\\\",\\\"date_of_birth\\\":\\\"2000-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Jane Williams\\\",\\\"passport_number\\\":\\\"P84776464\\\",\\\"date_of_birth\\\":\\\"1992-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-04-16', '2026-04-25 14:46:55', 'Work conflict', '2026-04-16 14:46:55', '2026-04-16 14:46:55'),
(49, 2, 3, 'RES-CCFD8DQ62R', 2, 3180.00, 'confirmed', 'Ocean view room preferred', '\"[{\\\"full_name\\\":\\\"Maria Martinez\\\",\\\"passport_number\\\":\\\"P49488898\\\",\\\"date_of_birth\\\":\\\"2000-04-23\\\",\\\"special_needs\\\":\\\"None\\\"},{\\\"full_name\\\":\\\"Michael Jones\\\",\\\"passport_number\\\":\\\"P22880005\\\",\\\"date_of_birth\\\":\\\"1975-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-04-01', NULL, NULL, '2026-04-01 14:46:55', '2026-04-01 14:46:55'),
(50, 2, 15, 'RES-IBUPPU0X9Z', 3, 4476.00, 'pending', 'Extra pillows requested', '\"[{\\\"full_name\\\":\\\"Emma Miller\\\",\\\"passport_number\\\":\\\"P15851924\\\",\\\"date_of_birth\\\":\\\"1999-04-23\\\",\\\"special_needs\\\":\\\"Requesting connecting rooms\\\"},{\\\"full_name\\\":\\\"Maria Davis\\\",\\\"passport_number\\\":\\\"P91825887\\\",\\\"date_of_birth\\\":\\\"1956-04-23\\\",\\\"special_needs\\\":\\\"Wheelchair access required\\\"},{\\\"full_name\\\":\\\"David Rodriguez\\\",\\\"passport_number\\\":\\\"P52816031\\\",\\\"date_of_birth\\\":\\\"2003-04-23\\\",\\\"special_needs\\\":\\\"None\\\"}]\"', '2026-03-13', NULL, NULL, '2026-03-13 14:46:55', '2026-03-13 14:46:55'),
(52, 2, 2, 'RES-ztEI0pijqk', 2, 3638.00, 'pending', 'sdsqdsqdqs', '[{\"full_name\":\"fsd\",\"passport_number\":\"45454\",\"date_of_birth\":\"2002-02-25\",\"special_needs\":null},{\"full_name\":\"qdsd\",\"passport_number\":\"444\",\"date_of_birth\":\"2002-05-04\",\"special_needs\":null}]', '2026-04-23', NULL, NULL, '2026-04-23 17:07:45', '2026-04-23 17:07:45');

-- --------------------------------------------------------

--
-- Structure de la table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `voyage_id` bigint(20) UNSIGNED NOT NULL,
  `reservation_id` bigint(20) UNSIGNED NOT NULL,
  `rating` int(11) NOT NULL,
  `comment` text NOT NULL,
  `images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`images`)),
  `is_verified_purchase` tinyint(1) NOT NULL DEFAULT 1,
  `is_approved` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('client','admin') NOT NULL DEFAULT 'client',
  `phone` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `phone`, `address`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Nour Faker', 'nour@example.com', '$2y$12$s.GI1amslxoKBWbBMVwfOOhacEQg.eGbORzFYZ1XWfz6w9KQBI1o2', 'admin', '25896741', 'ariana', NULL, '2026-04-23 14:46:55', '2026-04-23 14:46:55'),
(2, 'Badis Hajji', 'badis@example.com', '$2y$12$msRjMqbjVKW7DMSMgdAaMety0wsvelj04FhqiAQjVBBICX/1VaaJq', 'client', NULL, NULL, NULL, '2026-04-23 14:46:55', '2026-04-23 14:46:55'),
(3, 'amen', 'sqdqs@qsd.qsdqs', '$2y$12$E1m.uER8l3ib62uzq15Y0etITIjBp4xQYaQVanjHg7.hRF.1O8Rom', 'client', '44444444', '4444444', NULL, '2026-04-23 16:11:21', '2026-04-23 16:11:21');

-- --------------------------------------------------------

--
-- Structure de la table `voyages`
--

CREATE TABLE `voyages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `destination_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `duration_days` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `available_spots` int(11) NOT NULL,
  `total_spots` int(11) NOT NULL,
  `included_services` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`included_services`)),
  `excluded_services` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`excluded_services`)),
  `status` enum('draft','published','completed','cancelled') NOT NULL DEFAULT 'draft',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `voyages`
--

INSERT INTO `voyages` (`id`, `destination_id`, `title`, `description`, `price`, `duration_days`, `start_date`, `end_date`, `available_spots`, `total_spots`, `included_services`, `excluded_services`, `status`, `created_at`, `updated_at`) VALUES
(2, 1, 'Paris Discovery Tour 2', 'Experience the best of Paris with our comprehensive tour package. Visit all major attractions, enjoy local cuisine, and immerse yourself in the culture.', 1819.00, 11, '2026-05-25', '2026-06-05', 22, 22, '\"[\\\"Accommodation\\\",\\\"Breakfast\\\",\\\"Local transportation\\\",\\\"Professional guide\\\",\\\"Travel insurance\\\",\\\"Entrance fees\\\"]\"', '\"[\\\"International flights\\\",\\\"Lunch and dinner\\\",\\\"Personal expenses\\\",\\\"Visa fees\\\"]\"', 'published', '2026-04-21 14:46:55', '2026-04-23 14:46:55'),
(3, 1, 'Paris Discovery Tour 3', 'Experience the best of Paris with our comprehensive tour package. Visit all major attractions, enjoy local cuisine, and immerse yourself in the culture.', 1590.00, 4, '2026-10-14', '2026-10-18', 40, 40, '\"[\\\"Accommodation\\\",\\\"Breakfast\\\",\\\"Local transportation\\\",\\\"Professional guide\\\",\\\"Airport transfer\\\",\\\"Travel insurance\\\",\\\"Entrance fees\\\"]\"', '\"[\\\"International flights\\\",\\\"Lunch and dinner\\\",\\\"Personal expenses\\\",\\\"Visa fees\\\"]\"', 'published', '2026-04-22 14:46:55', '2026-04-23 14:46:55'),
(4, 2, 'Tokyo Discovery Tour 1', 'Experience the best of Tokyo with our comprehensive tour package. Visit all major attractions, enjoy local cuisine, and immerse yourself in the culture.', 1020.00, 12, '2026-06-15', '2026-06-27', 35, 35, '\"[\\\"Accommodation\\\",\\\"Breakfast\\\",\\\"Local transportation\\\",\\\"Professional guide\\\",\\\"Travel insurance\\\"]\"', '\"[\\\"International flights\\\",\\\"Lunch and dinner\\\",\\\"Personal expenses\\\",\\\"Visa fees\\\"]\"', 'published', '2026-02-21 14:46:55', '2026-04-23 14:46:55'),
(5, 2, 'Tokyo Discovery Tour 2', 'Experience the best of Tokyo with our comprehensive tour package. Visit all major attractions, enjoy local cuisine, and immerse yourself in the culture.', 1185.00, 13, '2026-09-12', '2026-09-25', 13, 13, '\"[\\\"Accommodation\\\",\\\"Breakfast\\\",\\\"Local transportation\\\",\\\"Professional guide\\\",\\\"Airport transfer\\\",\\\"Travel insurance\\\",\\\"Entrance fees\\\"]\"', '\"[\\\"International flights\\\",\\\"Lunch and dinner\\\",\\\"Personal expenses\\\",\\\"Visa fees\\\"]\"', 'published', '2026-04-15 14:46:55', '2026-04-23 14:46:55'),
(6, 3, 'New York Discovery Tour 1', 'Experience the best of New York with our comprehensive tour package. Visit all major attractions, enjoy local cuisine, and immerse yourself in the culture.', 1420.00, 5, '2026-07-02', '2026-07-07', 20, 20, '\"[\\\"Accommodation\\\",\\\"Breakfast\\\",\\\"Local transportation\\\",\\\"Professional guide\\\",\\\"Airport transfer\\\",\\\"Entrance fees\\\"]\"', '\"[\\\"International flights\\\",\\\"Lunch and dinner\\\",\\\"Personal expenses\\\",\\\"Visa fees\\\"]\"', 'published', '2026-02-22 14:46:55', '2026-04-23 14:46:55'),
(7, 3, 'New York Discovery Tour 2', 'Experience the best of New York with our comprehensive tour package. Visit all major attractions, enjoy local cuisine, and immerse yourself in the culture.', 1140.00, 9, '2026-06-10', '2026-06-19', 43, 43, '\"[\\\"Accommodation\\\",\\\"Breakfast\\\",\\\"Local transportation\\\",\\\"Professional guide\\\",\\\"Travel insurance\\\"]\"', '\"[\\\"International flights\\\",\\\"Lunch and dinner\\\",\\\"Personal expenses\\\",\\\"Visa fees\\\"]\"', 'published', '2026-03-20 14:46:55', '2026-04-23 14:46:55'),
(8, 4, 'London Discovery Tour 1', 'Experience the best of London with our comprehensive tour package. Visit all major attractions, enjoy local cuisine, and immerse yourself in the culture.', 824.00, 7, '2026-10-04', '2026-10-11', 31, 31, '\"[\\\"Accommodation\\\",\\\"Breakfast\\\",\\\"Local transportation\\\",\\\"Professional guide\\\"]\"', '\"[\\\"International flights\\\",\\\"Lunch and dinner\\\",\\\"Personal expenses\\\",\\\"Visa fees\\\"]\"', 'published', '2026-03-06 14:46:55', '2026-04-23 14:46:55'),
(9, 4, 'London Discovery Tour 2', 'Experience the best of London with our comprehensive tour package. Visit all major attractions, enjoy local cuisine, and immerse yourself in the culture.', 868.00, 8, '2026-09-20', '2026-09-28', 45, 45, '\"[\\\"Accommodation\\\",\\\"Breakfast\\\",\\\"Local transportation\\\",\\\"Professional guide\\\",\\\"Airport transfer\\\"]\"', '\"[\\\"International flights\\\",\\\"Lunch and dinner\\\",\\\"Personal expenses\\\",\\\"Visa fees\\\"]\"', 'published', '2026-02-16 14:46:55', '2026-04-23 14:46:55'),
(10, 5, 'Rome Discovery Tour 1', 'Experience the best of Rome with our comprehensive tour package. Visit all major attractions, enjoy local cuisine, and immerse yourself in the culture.', 1443.00, 10, '2026-06-22', '2026-07-02', 46, 46, '\"[\\\"Accommodation\\\",\\\"Breakfast\\\",\\\"Local transportation\\\",\\\"Professional guide\\\",\\\"Airport transfer\\\",\\\"Travel insurance\\\"]\"', '\"[\\\"International flights\\\",\\\"Lunch and dinner\\\",\\\"Personal expenses\\\",\\\"Visa fees\\\"]\"', 'published', '2026-01-25 14:46:55', '2026-04-23 14:46:55'),
(11, 5, 'Rome Discovery Tour 2', 'Experience the best of Rome with our comprehensive tour package. Visit all major attractions, enjoy local cuisine, and immerse yourself in the culture.', 1287.00, 11, '2026-09-02', '2026-09-13', 34, 34, '\"[\\\"Accommodation\\\",\\\"Breakfast\\\",\\\"Local transportation\\\",\\\"Professional guide\\\"]\"', '\"[\\\"International flights\\\",\\\"Lunch and dinner\\\",\\\"Personal expenses\\\",\\\"Visa fees\\\"]\"', 'published', '2026-03-09 14:46:55', '2026-04-23 14:46:55'),
(12, 6, 'Barcelona Discovery Tour 1', 'Experience the best of Barcelona with our comprehensive tour package. Visit all major attractions, enjoy local cuisine, and immerse yourself in the culture.', 1467.00, 3, '2026-06-22', '2026-06-25', 20, 20, '\"[\\\"Accommodation\\\",\\\"Breakfast\\\",\\\"Local transportation\\\",\\\"Professional guide\\\",\\\"Travel insurance\\\"]\"', '\"[\\\"International flights\\\",\\\"Lunch and dinner\\\",\\\"Personal expenses\\\",\\\"Visa fees\\\"]\"', 'published', '2026-02-22 14:46:55', '2026-04-23 14:46:55'),
(13, 6, 'Barcelona Discovery Tour 2', 'Experience the best of Barcelona with our comprehensive tour package. Visit all major attractions, enjoy local cuisine, and immerse yourself in the culture.', 974.00, 14, '2026-09-01', '2026-09-15', 49, 49, '\"[\\\"Accommodation\\\",\\\"Breakfast\\\",\\\"Local transportation\\\",\\\"Professional guide\\\",\\\"Airport transfer\\\",\\\"Travel insurance\\\"]\"', '\"[\\\"International flights\\\",\\\"Lunch and dinner\\\",\\\"Personal expenses\\\",\\\"Visa fees\\\"]\"', 'published', '2026-02-07 14:46:55', '2026-04-23 14:46:55'),
(14, 7, 'Dubai Discovery Tour 1', 'Experience the best of Dubai with our comprehensive tour package. Visit all major attractions, enjoy local cuisine, and immerse yourself in the culture.', 1173.00, 6, '2026-06-27', '2026-07-03', 18, 18, '\"[\\\"Accommodation\\\",\\\"Breakfast\\\",\\\"Local transportation\\\",\\\"Professional guide\\\",\\\"Entrance fees\\\"]\"', '\"[\\\"International flights\\\",\\\"Lunch and dinner\\\",\\\"Personal expenses\\\",\\\"Visa fees\\\"]\"', 'published', '2026-03-26 14:46:55', '2026-04-23 14:46:55'),
(15, 7, 'Dubai Discovery Tour 2', 'Experience the best of Dubai with our comprehensive tour package. Visit all major attractions, enjoy local cuisine, and immerse yourself in the culture.', 1492.00, 14, '2026-07-18', '2026-08-01', 17, 17, '\"[\\\"Accommodation\\\",\\\"Breakfast\\\",\\\"Local transportation\\\",\\\"Professional guide\\\",\\\"Airport transfer\\\",\\\"Travel insurance\\\",\\\"Entrance fees\\\"]\"', '\"[\\\"International flights\\\",\\\"Lunch and dinner\\\",\\\"Personal expenses\\\",\\\"Visa fees\\\"]\"', 'published', '2026-04-18 14:46:55', '2026-04-23 14:46:55'),
(16, 7, 'Dubai Discovery Tour 3', 'Experience the best of Dubai with our comprehensive tour package. Visit all major attractions, enjoy local cuisine, and immerse yourself in the culture.', 500.00, 4, '2026-06-27', '2026-07-01', 41, 41, '\"[\\\"Accommodation\\\",\\\"Breakfast\\\",\\\"Local transportation\\\",\\\"Professional guide\\\",\\\"Airport transfer\\\",\\\"Travel insurance\\\",\\\"Entrance fees\\\"]\"', '\"[\\\"International flights\\\",\\\"Lunch and dinner\\\",\\\"Personal expenses\\\",\\\"Visa fees\\\"]\"', 'published', '2026-02-03 14:46:55', '2026-04-23 16:43:11'),
(17, 7, 'Dubai Discovery Tour 4', 'Experience the best of Dubai with our comprehensive tour package. Visit all major attractions, enjoy local cuisine, and immerse yourself in the culture.', 2067.00, 12, '2026-07-04', '2026-07-16', 41, 41, '\"[\\\"Accommodation\\\",\\\"Breakfast\\\",\\\"Local transportation\\\",\\\"Professional guide\\\",\\\"Travel insurance\\\",\\\"Entrance fees\\\"]\"', '\"[\\\"International flights\\\",\\\"Lunch and dinner\\\",\\\"Personal expenses\\\",\\\"Visa fees\\\"]\"', 'published', '2026-02-03 14:46:55', '2026-04-23 14:46:55'),
(18, 8, 'Sydney Discovery Tour 1', 'Experience the best of Sydney with our comprehensive tour package. Visit all major attractions, enjoy local cuisine, and immerse yourself in the culture.', 1065.00, 7, '2026-09-30', '2026-10-07', 50, 50, '\"[\\\"Accommodation\\\",\\\"Breakfast\\\",\\\"Local transportation\\\",\\\"Professional guide\\\",\\\"Airport transfer\\\"]\"', '\"[\\\"International flights\\\",\\\"Lunch and dinner\\\",\\\"Personal expenses\\\",\\\"Visa fees\\\"]\"', 'published', '2026-03-18 14:46:55', '2026-04-23 14:46:55'),
(19, 8, 'Sydney Discovery Tour 2', 'Experience the best of Sydney with our comprehensive tour package. Visit all major attractions, enjoy local cuisine, and immerse yourself in the culture.', 866.00, 8, '2026-06-30', '2026-07-08', 24, 24, '\"[\\\"Accommodation\\\",\\\"Breakfast\\\",\\\"Local transportation\\\",\\\"Professional guide\\\"]\"', '\"[\\\"International flights\\\",\\\"Lunch and dinner\\\",\\\"Personal expenses\\\",\\\"Visa fees\\\"]\"', 'published', '2026-02-02 14:46:55', '2026-04-23 14:46:55'),
(20, 1, 'Romantic Paris Getaway - Valentine Special', 'Special romantic package including Seine river cruise, dinner at Eiffel Tower, and champagne tasting', 1499.00, 5, '2026-06-22', '2026-06-27', 20, 20, '\"[\\\"Luxury hotel\\\",\\\"Romantic dinner\\\",\\\"Wine tasting\\\",\\\"Photoshoot\\\"]\"', '\"[\\\"Flights\\\",\\\"Personal shopping\\\"]\"', 'published', '2026-04-23 14:46:55', '2026-04-23 14:46:55'),
(21, 2, 'Sakura Cherry Blossom Tour', 'Witness the beautiful cherry blossoms in full bloom across Tokyo', 1899.00, 7, '2026-12-23', '2026-12-30', 15, 15, '\"[\\\"Traditional Ryokan stay\\\",\\\"Tea ceremony\\\",\\\"Kimono rental\\\"]\"', '\"[\\\"International flights\\\",\\\"Travel insurance\\\"]\"', 'published', '2026-04-23 14:46:55', '2026-04-23 14:46:55'),
(22, 3, 'New Year\'s Eve in Times Square', 'Celebrate New Year\'s Eve in the heart of New York City', 2999.00, 4, '2026-12-31', '2027-01-04', 30, 30, '\"[\\\"NYE party access\\\",\\\"Hotel\\\",\\\"City tour\\\",\\\"Broadway show\\\"]\"', '\"[\\\"Flights\\\",\\\"Extra meals\\\"]\"', 'published', '2026-04-23 14:46:55', '2026-04-23 14:46:55'),
(23, 4, 'nice', 'qsdqsdqs', 45.00, 2, '2026-04-24', '2026-04-25', 45, 45, NULL, NULL, 'draft', '2026-04-23 16:14:10', '2026-04-23 16:14:10'),
(24, 8, 'dsqdqs', 'qsdqsdqsdqs', 4888.00, 2, '2026-04-24', '2026-04-25', 5, 5, NULL, NULL, 'draft', '2026-04-23 16:59:08', '2026-04-23 16:59:08');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Index pour la table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Index pour la table `destinations`
--
ALTER TABLE `destinations`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Index pour la table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Index pour la table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Index pour la table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payments_transaction_id_unique` (`transaction_id`),
  ADD KEY `payments_reservation_id_foreign` (`reservation_id`);

--
-- Index pour la table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Index pour la table `reservations`
--
ALTER TABLE `reservations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `reservations_reservation_number_unique` (`reservation_number`),
  ADD KEY `reservations_user_id_foreign` (`user_id`),
  ADD KEY `reservations_voyage_id_foreign` (`voyage_id`);

--
-- Index pour la table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_user_id_foreign` (`user_id`),
  ADD KEY `reviews_voyage_id_foreign` (`voyage_id`),
  ADD KEY `reviews_reservation_id_foreign` (`reservation_id`);

--
-- Index pour la table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Index pour la table `voyages`
--
ALTER TABLE `voyages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `voyages_destination_id_foreign` (`destination_id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `destinations`
--
ALTER TABLE `destinations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT pour la table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT pour la table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT pour la table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT pour la table `reservations`
--
ALTER TABLE `reservations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT pour la table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `voyages`
--
ALTER TABLE `voyages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_reservation_id_foreign` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `reservations`
--
ALTER TABLE `reservations`
  ADD CONSTRAINT `reservations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reservations_voyage_id_foreign` FOREIGN KEY (`voyage_id`) REFERENCES `voyages` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_reservation_id_foreign` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_voyage_id_foreign` FOREIGN KEY (`voyage_id`) REFERENCES `voyages` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `voyages`
--
ALTER TABLE `voyages`
  ADD CONSTRAINT `voyages_destination_id_foreign` FOREIGN KEY (`destination_id`) REFERENCES `destinations` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
