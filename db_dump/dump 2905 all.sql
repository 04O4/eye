-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Wersja serwera:               8.0.41 - MySQL Community Server - GPL
-- Serwer OS:                    Win64
-- HeidiSQL Wersja:              12.10.0.7000
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Zrzut struktury bazy danych eye_db
CREATE DATABASE IF NOT EXISTS `eye_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_polish_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `eye_db`;

-- Zrzut struktury tabela eye_db.auth_group
CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_polish_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.auth_group: ~0 rows (około)

-- Zrzut struktury tabela eye_db.auth_group_permissions
CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.auth_group_permissions: ~0 rows (około)

-- Zrzut struktury tabela eye_db.auth_permission
CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_polish_ci NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) COLLATE utf8mb4_polish_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.auth_permission: ~72 rows (około)
INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
	(1, 'Can add log entry', 1, 'add_logentry'),
	(2, 'Can change log entry', 1, 'change_logentry'),
	(3, 'Can delete log entry', 1, 'delete_logentry'),
	(4, 'Can view log entry', 1, 'view_logentry'),
	(5, 'Can add permission', 2, 'add_permission'),
	(6, 'Can change permission', 2, 'change_permission'),
	(7, 'Can delete permission', 2, 'delete_permission'),
	(8, 'Can view permission', 2, 'view_permission'),
	(9, 'Can add group', 3, 'add_group'),
	(10, 'Can change group', 3, 'change_group'),
	(11, 'Can delete group', 3, 'delete_group'),
	(12, 'Can view group', 3, 'view_group'),
	(13, 'Can add user', 4, 'add_user'),
	(14, 'Can change user', 4, 'change_user'),
	(15, 'Can delete user', 4, 'delete_user'),
	(16, 'Can view user', 4, 'view_user'),
	(17, 'Can add content type', 5, 'add_contenttype'),
	(18, 'Can change content type', 5, 'change_contenttype'),
	(19, 'Can delete content type', 5, 'delete_contenttype'),
	(20, 'Can view content type', 5, 'view_contenttype'),
	(21, 'Can add session', 6, 'add_session'),
	(22, 'Can change session', 6, 'change_session'),
	(23, 'Can delete session', 6, 'delete_session'),
	(24, 'Can view session', 6, 'view_session'),
	(25, 'Can add dht11', 7, 'add_dht11'),
	(26, 'Can change dht11', 7, 'change_dht11'),
	(27, 'Can delete dht11', 7, 'delete_dht11'),
	(28, 'Can view dht11', 7, 'view_dht11'),
	(29, 'Can add ens160', 8, 'add_ens160'),
	(30, 'Can change ens160', 8, 'change_ens160'),
	(31, 'Can delete ens160', 8, 'delete_ens160'),
	(32, 'Can view ens160', 8, 'view_ens160'),
	(33, 'Can add gy906', 9, 'add_gy906'),
	(34, 'Can change gy906', 9, 'change_gy906'),
	(35, 'Can delete gy906', 9, 'delete_gy906'),
	(36, 'Can view gy906', 9, 'view_gy906'),
	(37, 'Can add room', 10, 'add_room'),
	(38, 'Can change room', 10, 'change_room'),
	(39, 'Can delete room', 10, 'delete_room'),
	(40, 'Can view room', 10, 'view_room'),
	(41, 'Can add sen22396', 11, 'add_sen22396'),
	(42, 'Can change sen22396', 11, 'change_sen22396'),
	(43, 'Can delete sen22396', 11, 'delete_sen22396'),
	(44, 'Can view sen22396', 11, 'view_sen22396'),
	(45, 'Can add sensor device', 12, 'add_sensordevice'),
	(46, 'Can change sensor device', 12, 'change_sensordevice'),
	(47, 'Can delete sensor device', 12, 'delete_sensordevice'),
	(48, 'Can view sensor device', 12, 'view_sensordevice'),
	(49, 'Can add access', 13, 'add_access'),
	(50, 'Can change access', 13, 'change_access'),
	(51, 'Can delete access', 13, 'delete_access'),
	(52, 'Can view access', 13, 'view_access'),
	(53, 'Can add room actions', 14, 'add_roomactions'),
	(54, 'Can change room actions', 14, 'change_roomactions'),
	(55, 'Can delete room actions', 14, 'delete_roomactions'),
	(56, 'Can view room actions', 14, 'view_roomactions'),
	(57, 'Can add room qualities', 15, 'add_roomqualities'),
	(58, 'Can change room qualities', 15, 'change_roomqualities'),
	(59, 'Can delete room qualities', 15, 'delete_roomqualities'),
	(60, 'Can view room qualities', 15, 'view_roomqualities'),
	(61, 'Can add measurement', 16, 'add_measurement'),
	(62, 'Can change measurement', 16, 'change_measurement'),
	(63, 'Can delete measurement', 16, 'delete_measurement'),
	(64, 'Can view measurement', 16, 'view_measurement'),
	(65, 'Can add parameter visibility', 17, 'add_parametervisibility'),
	(66, 'Can change parameter visibility', 17, 'change_parametervisibility'),
	(67, 'Can delete parameter visibility', 17, 'delete_parametervisibility'),
	(68, 'Can view parameter visibility', 17, 'view_parametervisibility'),
	(69, 'Can add parameter range', 18, 'add_parameterrange'),
	(70, 'Can change parameter range', 18, 'change_parameterrange'),
	(71, 'Can delete parameter range', 18, 'delete_parameterrange'),
	(72, 'Can view parameter range', 18, 'view_parameterrange');

-- Zrzut struktury tabela eye_db.auth_user
CREATE TABLE IF NOT EXISTS `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) COLLATE utf8mb4_polish_ci NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) COLLATE utf8mb4_polish_ci NOT NULL,
  `first_name` varchar(150) COLLATE utf8mb4_polish_ci NOT NULL,
  `last_name` varchar(150) COLLATE utf8mb4_polish_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_polish_ci NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.auth_user: ~4 rows (około)
INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
	(1, 'pbkdf2_sha256$870000$HIJq93pidjH8M9QGZtEqhE$yKmA2Fw+NbgznVZ34E1VqraXRf400Sbf0sIiV4kmPBg=', '2025-05-19 21:20:15.587260', 0, 'Kamil', 'Kamil', 'Grzybek', 'grzybekkam10@wp.pl', 1, 1, '2025-05-17 17:35:47.741899'),
	(2, 'pbkdf2_sha256$1000000$AMxYjdnEje2tL2Bl4OrcqR$0+y91kBO1fdWM6otUp184OQEHZ3g+t2xJEBKB7giW1g=', '2025-05-17 18:24:07.025344', 0, 'Jarek', 'Jarosław', 'Wojciuk', 'jarektest@wp.pl', 0, 1, '2025-05-17 18:08:47.062958'),
	(3, 'pbkdf2_sha256$1000000$Qc5SRZDYRA42zsIYfN9SJx$NhStuFc7uFLMMYsLJBniBxjXITJ0tbGnTMF66YcPJJE=', '2025-05-29 18:12:00.285799', 0, 'grzesiekk013', 'Grzegorz', 'Lademann', 'grzesiekk013@gmail.com', 1, 1, '2025-05-18 12:54:47.135465'),
	(4, 'pbkdf2_sha256$1000000$htnhGfpfjwfhnpgskJ8xxW$EDf8FESEfbN7nEXBrQX03N8HKAM62K0+6dgd7pyogcw=', '2025-05-20 11:33:46.151264', 0, 'test', 'test', 'test', 'test@tesr.text', 0, 1, '2025-05-18 15:54:23.589562');

-- Zrzut struktury tabela eye_db.auth_user_groups
CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.auth_user_groups: ~0 rows (około)

-- Zrzut struktury tabela eye_db.auth_user_user_permissions
CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.auth_user_user_permissions: ~0 rows (około)

-- Zrzut struktury tabela eye_db.django_admin_log
CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext COLLATE utf8mb4_polish_ci,
  `object_repr` varchar(200) COLLATE utf8mb4_polish_ci NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext COLLATE utf8mb4_polish_ci NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.django_admin_log: ~0 rows (około)

-- Zrzut struktury tabela eye_db.django_content_type
CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) COLLATE utf8mb4_polish_ci NOT NULL,
  `model` varchar(100) COLLATE utf8mb4_polish_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.django_content_type: ~18 rows (około)
INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
	(1, 'admin', 'logentry'),
	(3, 'auth', 'group'),
	(2, 'auth', 'permission'),
	(4, 'auth', 'user'),
	(5, 'contenttypes', 'contenttype'),
	(13, 'eye_app', 'access'),
	(7, 'eye_app', 'dht11'),
	(8, 'eye_app', 'ens160'),
	(9, 'eye_app', 'gy906'),
	(16, 'eye_app', 'measurement'),
	(18, 'eye_app', 'parameterrange'),
	(17, 'eye_app', 'parametervisibility'),
	(10, 'eye_app', 'room'),
	(14, 'eye_app', 'roomactions'),
	(15, 'eye_app', 'roomqualities'),
	(11, 'eye_app', 'sen22396'),
	(12, 'eye_app', 'sensordevice'),
	(6, 'sessions', 'session');

-- Zrzut struktury tabela eye_db.django_migrations
CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) COLLATE utf8mb4_polish_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_polish_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.django_migrations: ~28 rows (około)
INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
	(1, 'contenttypes', '0001_initial', '2025-05-20 06:47:08.436779'),
	(2, 'auth', '0001_initial', '2025-05-20 06:47:10.004945'),
	(3, 'admin', '0001_initial', '2025-05-20 06:47:10.375997'),
	(4, 'admin', '0002_logentry_remove_auto_add', '2025-05-20 06:47:10.396655'),
	(5, 'admin', '0003_logentry_add_action_flag_choices', '2025-05-20 06:47:10.416958'),
	(6, 'contenttypes', '0002_remove_content_type_name', '2025-05-20 06:47:10.681155'),
	(7, 'auth', '0002_alter_permission_name_max_length', '2025-05-20 06:47:10.859046'),
	(8, 'auth', '0003_alter_user_email_max_length', '2025-05-20 06:47:10.984408'),
	(9, 'auth', '0004_alter_user_username_opts', '2025-05-20 06:47:11.000980'),
	(10, 'auth', '0005_alter_user_last_login_null', '2025-05-20 06:47:11.164662'),
	(11, 'auth', '0006_require_contenttypes_0002', '2025-05-20 06:47:11.173028'),
	(12, 'auth', '0007_alter_validators_add_error_messages', '2025-05-20 06:47:11.190903'),
	(13, 'auth', '0008_alter_user_username_max_length', '2025-05-20 06:47:11.383947'),
	(14, 'auth', '0009_alter_user_last_name_max_length', '2025-05-20 06:47:11.585099'),
	(15, 'auth', '0010_alter_group_name_max_length', '2025-05-20 06:47:11.648727'),
	(16, 'auth', '0011_update_proxy_permissions', '2025-05-20 06:47:11.670821'),
	(17, 'auth', '0012_alter_user_first_name_max_length', '2025-05-20 06:47:11.843895'),
	(18, 'eye_app', '0001_initial', '2025-05-20 06:47:14.417177'),
	(19, 'eye_app', '0002_remove_roomqualities_bad_aqi_and_more', '2025-05-20 06:47:21.311796'),
	(20, 'eye_app', '0003_rename_max_bad_aqi_roomqualities_max_good_aqi_and_more', '2025-05-20 06:47:23.868850'),
	(21, 'sessions', '0001_initial', '2025-05-20 06:47:23.979030'),
	(22, 'eye_app', '0004_alter_room_device_id_alter_roomqualities_room', '2025-05-20 07:15:04.516530'),
	(23, 'eye_app', '0005_alter_room_device_id', '2025-05-29 18:14:21.869221'),
	(24, 'eye_app', '0006_roomqualities_min_bad3_temp_zbliz', '2025-05-29 18:14:22.090101'),
	(25, 'eye_app', '0007_remove_roomqualities_min_bad3_temp_zbliz', '2025-05-29 18:14:22.193824'),
	(26, 'eye_app', '0008_alter_sensordevice_key', '2025-05-29 18:14:22.574815'),
	(27, 'eye_app', '0009_alter_sensordevice_device_uuid', '2025-05-29 18:14:22.743741'),
	(28, 'eye_app', '0010_remove_roomactions_type_roomactions_custom_name_and_more', '2025-05-29 18:14:23.391862');

-- Zrzut struktury tabela eye_db.django_session
CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) COLLATE utf8mb4_polish_ci NOT NULL,
  `session_data` longtext COLLATE utf8mb4_polish_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.django_session: ~5 rows (około)
INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
	('0hriirpjwge6fbbyf0f1atis933keeqi', '.eJxVjMsOwiAQRf-FtSHypi7d9xvIDANSNZCUdmX8dyXpQpf3npPzYgH2rYS9pzUsxC5Ms9PvhxAfqQ5Ad6i3xmOr27ogHwo_aOdzo_S8Hu5foEAvI-uly-cUk9GTdd8F0mNELwml8lk4cjobo4xMkxFCR1TZSusILJAmYO8P0U03sA:1uHLEA:iSoKs8MFp34Gczm77fAuh2NG8Fygn-ynCtL-nZ6XjK4', '2025-06-03 11:33:46.170214'),
	('45kbxk1xgecyfy5p8ph1677gv48kmtg6', '.eJxVjDEOwjAMRe-SGUVOneCWkZ0zVE5sSAElUtNOiLtDpQ6w_vfef5mR1yWPa9N5nMScDJrD7xY5PbRsQO5cbtWmWpZ5inZT7E6bvVTR53l3_w4yt_ytybnBAXUgCECKR0-kLNeeGL1i10nvNQhHGZQGEKAEPnqNGDAFD-b9AbvSNzU:1uGiHy:4wKSZXFfzl3b55aHZkyPy4iyhkZhyo47Hvz5YDY7rR4', '2025-06-01 17:59:06.733234'),
	('91eq41jtzmkixevjw9f15cukbefyed9n', '.eJxVjDEOwjAMRe-SGUVOneCWkZ0zVE5sSAElUtNOiLtDpQ6w_vfef5mR1yWPa9N5nMScDJrD7xY5PbRsQO5cbtWmWpZ5inZT7E6bvVTR53l3_w4yt_ytybnBAXUgCECKR0-kLNeeGL1i10nvNQhHGZQGEKAEPnqNGDAFD-b9AbvSNzU:1uGhzV:yfwZcY3XJ77sqOoEibqqD51SX7gLdnX4soLA8MCeeok', '2025-06-01 17:40:01.649500'),
	('sylywghxwsoncr5atepm78ncijwxb5xb', '.eJxVjDkOwjAUBe_iGlmxf2wHSvqcwfqbcQAlUpYKcXeIlALaNzPvZTJua83bonMexFwMmNPvRsgPHXcgdxxvk-VpXOeB7K7Ygy62n0Sf18P9O6i41G9NMboYEjoFBY_gqSmN09g44eKJgrSYQF3ilktwTL4wdAkgSujORcz7A-NUOB8:1uKhjU:apP-iby0n234Ge0brZNwl2wTVG5U705acNRCN-ABtO0', '2025-06-12 18:12:00.297469'),
	('t0ir3498h0ce33mdw8utlehlxrwn8p34', '.eJxVjEEOwiAQRe_C2hDaKQIu3fcMzTAzSNVAUtqV8e7apAvd_vfef6kJtzVPW5NlmlldVKdOv1tEekjZAd-x3KqmWtZljnpX9EGbHivL83q4fwcZW_7WAbxLlq3xgR104iUxiqC3SYCCgwSC1PtgiPvAXqKAwDlSGhh4MOr9AQH9ORM:1uH7uB:8GtaObBkSGV4ik9PEv1pr7Jnu95zDLAQW_ftwTtsoeU', '2025-06-02 21:20:15.596787');

-- Zrzut struktury tabela eye_db.eye_app_access
CREATE TABLE IF NOT EXISTS `eye_app_access` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `has_read_access` tinyint(1) NOT NULL,
  `has_read_write_access` tinyint(1) NOT NULL,
  `user_id` int NOT NULL,
  `room_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `eye_app_access_user_id_a18217bd_fk_auth_user_id` (`user_id`),
  KEY `eye_app_access_room_id_5f8b0adb_fk_eye_app_room_id` (`room_id`),
  CONSTRAINT `eye_app_access_room_id_5f8b0adb_fk_eye_app_room_id` FOREIGN KEY (`room_id`) REFERENCES `eye_app_room` (`id`),
  CONSTRAINT `eye_app_access_user_id_a18217bd_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.eye_app_access: ~15 rows (około)
INSERT INTO `eye_app_access` (`id`, `has_read_access`, `has_read_write_access`, `user_id`, `room_id`) VALUES
	(6, 1, 0, 1, 1),
	(7, 1, 0, 4, 1),
	(10, 1, 1, 1, 3),
	(11, 1, 1, 3, 3),
	(12, 1, 0, 4, 3),
	(13, 1, 1, 1, 2),
	(14, 1, 1, 3, 2),
	(15, 1, 0, 4, 2),
	(16, 1, 1, 1, 4),
	(17, 1, 1, 2, 4),
	(18, 1, 1, 3, 4),
	(19, 1, 1, 4, 4),
	(20, 1, 1, 1, 5),
	(21, 1, 1, 3, 5);

-- Zrzut struktury tabela eye_db.eye_app_dht11
CREATE TABLE IF NOT EXISTS `eye_app_dht11` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `humidity` int NOT NULL,
  `temperature` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.eye_app_dht11: ~10 rows (około)
INSERT INTO `eye_app_dht11` (`id`, `humidity`, `temperature`) VALUES
	(1, 24, 18),
	(2, 23, 19),
	(3, 31, 21),
	(4, 21, 16),
	(5, 43, 27),
	(6, 39, 24),
	(7, 35, 21),
	(8, 28, 23),
	(9, 34, 27),
	(10, 57, 32);

-- Zrzut struktury tabela eye_db.eye_app_ens160
CREATE TABLE IF NOT EXISTS `eye_app_ens160` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tvoc` int NOT NULL,
  `eco2` int NOT NULL,
  `aqi` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.eye_app_ens160: ~10 rows (około)
INSERT INTO `eye_app_ens160` (`id`, `tvoc`, `eco2`, `aqi`) VALUES
	(1, 20, 418, 1),
	(2, 127, 787, 2),
	(3, 378, 642, 3),
	(4, 17, 327, 1),
	(5, 42, 297, 1),
	(6, 94, 821, 2),
	(7, 68, 587, 2),
	(8, 53, 357, 1),
	(9, 793, 4987, 4),
	(10, 975, 6287, 5);

-- Zrzut struktury tabela eye_db.eye_app_gy906
CREATE TABLE IF NOT EXISTS `eye_app_gy906` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `temperature` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.eye_app_gy906: ~10 rows (około)
INSERT INTO `eye_app_gy906` (`id`, `temperature`) VALUES
	(1, 30),
	(2, 12),
	(3, 24),
	(4, 31),
	(5, 16),
	(6, 22),
	(7, 17),
	(8, 15),
	(9, 14),
	(10, 34);

-- Zrzut struktury tabela eye_db.eye_app_measurement
CREATE TABLE IF NOT EXISTS `eye_app_measurement` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `timestamp` datetime(6) NOT NULL,
  `dht11_id` bigint DEFAULT NULL,
  `ens160_id` bigint DEFAULT NULL,
  `gy906_id` bigint DEFAULT NULL,
  `sen22396_id` bigint DEFAULT NULL,
  `dev_id_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `eye_app_measurement_dht11_id_6dfa044d_fk_eye_app_dht11_id` (`dht11_id`),
  KEY `eye_app_measurement_ens160_id_959e293e_fk_eye_app_ens160_id` (`ens160_id`),
  KEY `eye_app_measurement_gy906_id_de51fc73_fk_eye_app_gy906_id` (`gy906_id`),
  KEY `eye_app_measurement_sen22396_id_70a08bf1_fk_eye_app_sen22396_id` (`sen22396_id`),
  KEY `eye_app_measurement_dev_id_id_4fcef8be_fk_eye_app_s` (`dev_id_id`),
  CONSTRAINT `eye_app_measurement_dev_id_id_4fcef8be_fk_eye_app_s` FOREIGN KEY (`dev_id_id`) REFERENCES `eye_app_sensordevice` (`id`),
  CONSTRAINT `eye_app_measurement_dht11_id_6dfa044d_fk_eye_app_dht11_id` FOREIGN KEY (`dht11_id`) REFERENCES `eye_app_dht11` (`id`),
  CONSTRAINT `eye_app_measurement_ens160_id_959e293e_fk_eye_app_ens160_id` FOREIGN KEY (`ens160_id`) REFERENCES `eye_app_ens160` (`id`),
  CONSTRAINT `eye_app_measurement_gy906_id_de51fc73_fk_eye_app_gy906_id` FOREIGN KEY (`gy906_id`) REFERENCES `eye_app_gy906` (`id`),
  CONSTRAINT `eye_app_measurement_sen22396_id_70a08bf1_fk_eye_app_sen22396_id` FOREIGN KEY (`sen22396_id`) REFERENCES `eye_app_sen22396` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.eye_app_measurement: ~10 rows (około)
INSERT INTO `eye_app_measurement` (`id`, `timestamp`, `dht11_id`, `ens160_id`, `gy906_id`, `sen22396_id`, `dev_id_id`) VALUES
	(1, '2025-04-15 16:39:35.000000', 1, 3, 1, 2, 3),
	(2, '2025-04-15 16:40:02.000000', 3, 2, 2, 3, 1),
	(3, '2025-04-16 20:05:45.000000', 2, 1, 3, 4, 1),
	(4, '2025-04-16 20:05:58.000000', 7, 10, 4, 1, 2),
	(5, '2025-04-16 20:06:07.000000', 9, 5, 5, 7, 3),
	(6, '2025-04-16 20:06:15.000000', 8, 7, 6, 5, 1),
	(7, '2025-04-16 20:06:26.000000', 10, 6, 7, 6, 2),
	(8, '2025-04-16 20:06:39.000000', 4, 4, 8, 9, 3),
	(9, '2025-04-16 20:06:48.000000', 5, 8, 9, 10, 1),
	(10, '2025-04-16 20:06:56.000000', 6, 9, 10, 8, 2);

-- Zrzut struktury tabela eye_db.eye_app_parameterrange
CREATE TABLE IF NOT EXISTS `eye_app_parameterrange` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `parameter` varchar(20) COLLATE utf8mb4_polish_ci NOT NULL,
  `quality` varchar(10) COLLATE utf8mb4_polish_ci NOT NULL,
  `min_value` double DEFAULT NULL,
  `max_value` double DEFAULT NULL,
  `room_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `eye_app_parameterrange_room_id_parameter_quality_602c574c_uniq` (`room_id`,`parameter`,`quality`),
  CONSTRAINT `eye_app_parameterrange_room_id_c343cb99_fk_eye_app_room_id` FOREIGN KEY (`room_id`) REFERENCES `eye_app_room` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.eye_app_parameterrange: ~6 rows (około)
INSERT INTO `eye_app_parameterrange` (`id`, `parameter`, `quality`, `min_value`, `max_value`, `room_id`) VALUES
	(1, 'temperature', 'bad', -10, 0, 2),
	(2, 'temperature', 'medium', 1, 15, 2),
	(3, 'temperature', 'good', 16, 35, 2),
	(4, 'humidity', 'bad', NULL, NULL, 2),
	(5, 'humidity', 'medium', NULL, NULL, 2),
	(6, 'humidity', 'good', NULL, NULL, 2);

-- Zrzut struktury tabela eye_db.eye_app_parametervisibility
CREATE TABLE IF NOT EXISTS `eye_app_parametervisibility` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `parameter` varchar(50) COLLATE utf8mb4_polish_ci NOT NULL,
  `visible` tinyint(1) NOT NULL,
  `room_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `eye_app_parametervisibility_room_id_parameter_f73adabd_uniq` (`room_id`,`parameter`),
  CONSTRAINT `eye_app_parametervisibility_room_id_1997126f_fk_eye_app_room_id` FOREIGN KEY (`room_id`) REFERENCES `eye_app_room` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=85 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.eye_app_parametervisibility: ~83 rows (około)
INSERT INTO `eye_app_parametervisibility` (`id`, `parameter`, `visible`, `room_id`) VALUES
	(1, 'temperature_ambient', 1, 1),
	(2, 'temperature_close', 1, 1),
	(3, 'humidity', 1, 1),
	(4, 'co2', 1, 1),
	(5, 'tvoc', 1, 1),
	(6, 'eco2', 1, 1),
	(7, 'aqi', 1, 1),
	(8, 'temperature_ambient', 0, 2),
	(9, 'temperature_close', 1, 2),
	(10, 'humidity', 1, 2),
	(11, 'co2', 1, 2),
	(12, 'tvoc', 1, 2),
	(13, 'eco2', 1, 2),
	(14, 'aqi', 1, 2),
	(15, 'temperature_ambient', 1, 3),
	(16, 'temperature_close', 1, 3),
	(17, 'humidity', 1, 3),
	(18, 'co2', 1, 3),
	(19, 'tvoc', 1, 3),
	(20, 'eco2', 1, 3),
	(21, 'aqi', 1, 3),
	(22, 'temperature_ambient', 1, 4),
	(23, 'temperature_close', 1, 4),
	(24, 'humidity', 1, 4),
	(25, 'co2', 1, 4),
	(26, 'tvoc', 1, 4),
	(27, 'eco2', 1, 4),
	(28, 'aqi', 1, 4),
	(29, 'temperature_ambient', 1, 11),
	(30, 'temperature_close', 1, 11),
	(31, 'humidity', 1, 11),
	(32, 'co2', 1, 11),
	(33, 'tvoc', 1, 11),
	(34, 'eco2', 1, 11),
	(35, 'aqi', 1, 11),
	(36, 'temperature_ambient', 1, 12),
	(37, 'temperature_close', 1, 12),
	(38, 'humidity', 1, 12),
	(39, 'co2', 1, 12),
	(40, 'tvoc', 1, 12),
	(41, 'eco2', 1, 12),
	(42, 'aqi', 1, 12),
	(43, 'temperature_ambient', 1, 13),
	(44, 'temperature_close', 1, 13),
	(45, 'humidity', 1, 13),
	(46, 'co2', 1, 13),
	(47, 'tvoc', 1, 13),
	(48, 'eco2', 1, 13),
	(49, 'aqi', 1, 13),
	(50, 'temperature_ambient', 1, 14),
	(51, 'temperature_close', 1, 14),
	(52, 'humidity', 1, 14),
	(53, 'co2', 1, 14),
	(54, 'tvoc', 1, 14),
	(55, 'eco2', 1, 14),
	(56, 'aqi', 1, 14),
	(57, 'temperature_ambient', 1, 15),
	(58, 'temperature_close', 1, 15),
	(59, 'humidity', 1, 15),
	(60, 'co2', 1, 15),
	(61, 'tvoc', 1, 15),
	(62, 'eco2', 1, 15),
	(63, 'aqi', 1, 15),
	(64, 'temperature_ambient', 1, 16),
	(65, 'temperature_close', 1, 16),
	(66, 'humidity', 1, 16),
	(67, 'co2', 1, 16),
	(68, 'tvoc', 1, 16),
	(69, 'eco2', 1, 16),
	(70, 'aqi', 1, 16),
	(71, 'temperature_ambient', 1, 17),
	(72, 'temperature_close', 1, 17),
	(73, 'humidity', 1, 17),
	(74, 'co2', 1, 17),
	(75, 'tvoc', 1, 17),
	(76, 'eco2', 1, 17),
	(77, 'aqi', 1, 17),
	(78, 'temperature_ambient', 1, 18),
	(79, 'temperature_close', 1, 18),
	(80, 'humidity', 1, 18),
	(81, 'co2', 1, 18),
	(82, 'tvoc', 1, 18),
	(83, 'eco2', 1, 18),
	(84, 'aqi', 1, 18);

-- Zrzut struktury tabela eye_db.eye_app_room
CREATE TABLE IF NOT EXISTS `eye_app_room` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `room_number` varchar(10) COLLATE utf8mb4_polish_ci NOT NULL,
  `floor` int NOT NULL,
  `capacity` int NOT NULL,
  `description` varchar(100) COLLATE utf8mb4_polish_ci NOT NULL,
  `device_id_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `eye_app_room_device_id_id_0bf2e294_fk_eye_app_sensordevice_id` (`device_id_id`),
  CONSTRAINT `eye_app_room_device_id_id_0bf2e294_fk_eye_app_sensordevice_id` FOREIGN KEY (`device_id_id`) REFERENCES `eye_app_sensordevice` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.eye_app_room: ~18 rows (około)
INSERT INTO `eye_app_room` (`id`, `room_number`, `floor`, `capacity`, `description`, `device_id_id`) VALUES
	(1, 'C 122', 1, 50, 'Sala Wykładowa', 1),
	(2, 'C 133b', 1, 40, 'Sala Wykładowa', 3),
	(3, 'C 244', 2, 22, 'Sala Laboratoryjna', 3),
	(4, 'C 47', 0, 14, 'Sala Laboratoryjna', 3),
	(5, 'C251', 2, 80, 'Sala Wykładowa', 2),
	(6, 'B 206', 2, 70, 'Sala Wykładowa', 3),
	(7, 'C 135a', 1, 24, 'Sala Laboratoryjna', 1),
	(8, 'B 202', 2, 90, 'Sala Wykładowa', 2),
	(9, 'test', 0, 0, '0', NULL),
	(10, 'test', 0, 0, '0', NULL),
	(11, 'test', 0, 0, '0', NULL),
	(12, 'test2', 0, 0, '0', NULL),
	(13, 'test2', 0, 0, '0', NULL),
	(14, 'test2', 0, 0, '0', NULL),
	(15, 'test2', 0, 0, '0', NULL),
	(16, 'test2', 0, 0, '0', NULL),
	(17, 'abcd', 0, 0, '0', NULL),
	(18, 'noweP', 0, 0, '0', NULL);

-- Zrzut struktury tabela eye_db.eye_app_roomactions
CREATE TABLE IF NOT EXISTS `eye_app_roomactions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `min` double NOT NULL,
  `max` double NOT NULL,
  `url` varchar(200) COLLATE utf8mb4_polish_ci NOT NULL,
  `port` int unsigned NOT NULL,
  `room_id` bigint NOT NULL,
  `custom_name` varchar(100) COLLATE utf8mb4_polish_ci NOT NULL,
  `parameter` varchar(50) COLLATE utf8mb4_polish_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `eye_app_roomactions_room_id_08e4774c_fk_eye_app_room_id` (`room_id`),
  CONSTRAINT `eye_app_roomactions_room_id_08e4774c_fk_eye_app_room_id` FOREIGN KEY (`room_id`) REFERENCES `eye_app_room` (`id`),
  CONSTRAINT `eye_app_roomactions_chk_1` CHECK ((`port` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.eye_app_roomactions: ~1 rows (około)
INSERT INTO `eye_app_roomactions` (`id`, `min`, `max`, `url`, `port`, `room_id`, `custom_name`, `parameter`) VALUES
	(1, 0, 5, 'https://www.facebook.com/', 80, 2, 'Temperatura x', 'temperature_ambient');

-- Zrzut struktury tabela eye_db.eye_app_roomqualities
CREATE TABLE IF NOT EXISTS `eye_app_roomqualities` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `room_id` bigint NOT NULL,
  `max_good_aqi` double NOT NULL,
  `max_good_co2` double NOT NULL,
  `max_good_eco2` double NOT NULL,
  `max_bad_temp_otocz` double NOT NULL,
  `max_bad_temp_zbliz` double NOT NULL,
  `max_good_temp_otocz` double NOT NULL,
  `max_bad_wiglotnosc` double NOT NULL,
  `max_mid_aqi` double NOT NULL,
  `max_mid_co2` double NOT NULL,
  `max_mid_eco2` double NOT NULL,
  `max_mid_temp_otocz` double NOT NULL,
  `max_mid_temp_zbliz` double NOT NULL,
  `max_mid_tvoc` double NOT NULL,
  `max_mid_wiglotnosc` double NOT NULL,
  `max_good_temp_zbliz` double NOT NULL,
  `max_good_tvoc` double NOT NULL,
  `max_good_wiglotnosc` double NOT NULL,
  `min_good_temp_otocz` double NOT NULL,
  `min_good_temp_zbliz` double NOT NULL,
  `max_mid2_temp_otocz` double NOT NULL,
  `min_good_wiglotnosc` double NOT NULL,
  `min_mid_aqi` double NOT NULL,
  `min_mid_co2` double NOT NULL,
  `min_mid_eco2` double NOT NULL,
  `min_mid_temp_otocz` double NOT NULL,
  `min_mid_temp_zbliz` double NOT NULL,
  `min_mid_tvoc` double NOT NULL,
  `min_mid_wiglotnosc` double NOT NULL,
  `max_mid2_temp_zbliz` double NOT NULL,
  `max_mid2_wiglotnosc` double NOT NULL,
  `min_bad2_temp_otocz` double NOT NULL,
  `min_bad2_temp_zbliz` double NOT NULL,
  `min_bad2_wiglotnosc` double NOT NULL,
  `min_bad_aqi` double NOT NULL,
  `min_bad_co2` double NOT NULL,
  `min_bad_eco2` double NOT NULL,
  `min_bad_tvoc` double NOT NULL,
  `min_mid2_temp_otocz` double NOT NULL,
  `min_mid2_temp_zbliz` double NOT NULL,
  `min_mid2_wiglotnosc` double NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `eye_app_roomqualities_room_id_de439cdc_uniq` (`room_id`),
  CONSTRAINT `eye_app_roomqualities_room_id_de439cdc_fk_eye_app_room_id` FOREIGN KEY (`room_id`) REFERENCES `eye_app_room` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.eye_app_roomqualities: ~17 rows (około)
INSERT INTO `eye_app_roomqualities` (`id`, `room_id`, `max_good_aqi`, `max_good_co2`, `max_good_eco2`, `max_bad_temp_otocz`, `max_bad_temp_zbliz`, `max_good_temp_otocz`, `max_bad_wiglotnosc`, `max_mid_aqi`, `max_mid_co2`, `max_mid_eco2`, `max_mid_temp_otocz`, `max_mid_temp_zbliz`, `max_mid_tvoc`, `max_mid_wiglotnosc`, `max_good_temp_zbliz`, `max_good_tvoc`, `max_good_wiglotnosc`, `min_good_temp_otocz`, `min_good_temp_zbliz`, `max_mid2_temp_otocz`, `min_good_wiglotnosc`, `min_mid_aqi`, `min_mid_co2`, `min_mid_eco2`, `min_mid_temp_otocz`, `min_mid_temp_zbliz`, `min_mid_tvoc`, `min_mid_wiglotnosc`, `max_mid2_temp_zbliz`, `max_mid2_wiglotnosc`, `min_bad2_temp_otocz`, `min_bad2_temp_zbliz`, `min_bad2_wiglotnosc`, `min_bad_aqi`, `min_bad_co2`, `min_bad_eco2`, `min_bad_tvoc`, `min_mid2_temp_otocz`, `min_mid2_temp_zbliz`, `min_mid2_wiglotnosc`) VALUES
	(1, 1, 1, 600, 600, 15, 15, 22, 20, 3, 1000, 1000, 18, 18, 750, 39, 22, 50, 60, 19, 19, 25, 40, 2, 601, 601, 16, 16, 51, 21, 25, 80, 26, 26, 81, 4, 1001, 1001, 751, 23, 23, 61),
	(2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
	(3, 3, 1, 600, 600, 15, 15, 22, 20, 3, 1000, 1000, 18, 18, 750, 39, 22, 50, 60, 19, 19, 25, 40, 2, 601, 601, 16, 16, 51, 21, 25, 80, 26, 26, 81, 4, 1001, 1001, 751, 23, 23, 61),
	(4, 4, 1, 600, 600, 15, 15, 22, 20, 3, 1000, 1000, 18, 18, 750, 39, 22, 50, 60, 19, 19, 25, 40, 2, 601, 601, 16, 16, 51, 21, 25, 80, 26, 26, 81, 4, 1001, 1001, 751, 23, 23, 61),
	(5, 5, 1, 600, 600, 15, 15, 22, 20, 3, 1000, 1000, 18, 18, 750, 39, 22, 50, 60, 19, 19, 25, 40, 2, 601, 601, 16, 16, 51, 21, 25, 80, 26, 26, 81, 4, 1001, 1001, 751, 23, 23, 61),
	(6, 6, 1, 600, 600, 15, 15, 22, 20, 3, 1000, 1000, 18, 18, 750, 39, 22, 50, 60, 19, 19, 25, 40, 2, 601, 601, 16, 16, 51, 21, 25, 80, 26, 26, 81, 4, 1001, 1001, 751, 23, 23, 61),
	(7, 7, 1, 600, 600, 15, 15, 22, 20, 3, 1000, 1000, 18, 18, 750, 39, 22, 50, 60, 19, 19, 25, 40, 2, 601, 601, 16, 16, 51, 21, 25, 80, 26, 26, 81, 4, 1001, 1001, 751, 23, 23, 61),
	(8, 8, 1, 600, 600, 15, 15, 22, 20, 3, 1000, 1000, 18, 18, 750, 39, 22, 50, 60, 19, 19, 25, 40, 2, 601, 601, 16, 16, 51, 21, 25, 80, 26, 26, 81, 4, 1001, 1001, 751, 23, 23, 61),
	(9, 10, 1, 600, 600, 15, 15, 22, 20, 3, 1000, 1000, 18, 18, 750, 39, 22, 50, 60, 19, 19, 25, 40, 2, 601, 601, 16, 16, 51, 21, 25, 80, 26, 26, 81, 4, 1001, 1001, 751, 23, 23, 61),
	(10, 11, 1, 600, 600, 15, 15, 22, 20, 3, 1000, 1000, 18, 18, 750, 39, 22, 50, 60, 19, 19, 25, 40, 2, 601, 601, 16, 16, 51, 21, 25, 80, 26, 26, 81, 4, 1001, 1001, 751, 23, 23, 61),
	(11, 12, 1, 600, 600, 15, 15, 22, 20, 3, 1000, 1000, 18, 18, 750, 39, 22, 50, 60, 19, 19, 25, 40, 2, 601, 601, 16, 16, 51, 21, 25, 80, 26, 26, 81, 4, 1001, 1001, 751, 23, 23, 61),
	(12, 13, 1, 600, 600, 15, 15, 22, 20, 3, 1000, 1000, 18, 18, 750, 39, 22, 50, 60, 19, 19, 25, 40, 2, 601, 601, 16, 16, 51, 21, 25, 80, 26, 26, 81, 4, 1001, 1001, 751, 23, 23, 61),
	(13, 14, 1, 600, 600, 15, 15, 22, 20, 3, 1000, 1000, 18, 18, 750, 39, 22, 50, 60, 19, 19, 25, 40, 2, 601, 601, 16, 16, 51, 21, 25, 80, 26, 26, 81, 4, 1001, 1001, 751, 23, 23, 61),
	(14, 15, 1, 600, 600, 15, 15, 22, 20, 3, 1000, 1000, 18, 18, 750, 39, 22, 50, 60, 19, 19, 25, 40, 2, 601, 601, 16, 16, 51, 21, 25, 80, 26, 26, 81, 4, 1001, 1001, 751, 23, 23, 61),
	(15, 16, 1, 600, 600, 15, 15, 22, 20, 3, 1000, 1000, 18, 18, 750, 39, 22, 50, 60, 19, 19, 25, 40, 2, 601, 601, 16, 16, 51, 21, 25, 80, 26, 26, 81, 4, 1001, 1001, 751, 23, 23, 61),
	(16, 17, 1, 600, 600, 15, 15, 22, 20, 3, 1000, 1000, 18, 18, 750, 39, 22, 50, 60, 19, 19, 25, 40, 2, 601, 601, 16, 16, 51, 21, 25, 80, 26, 26, 81, 4, 1001, 1001, 751, 23, 23, 61),
	(17, 18, 1, 600, 600, 15, 15, 22, 20, 3, 1000, 1000, 18, 18, 750, 39, 22, 50, 60, 19, 19, 25, 40, 2, 601, 601, 16, 16, 51, 21, 25, 80, 26, 26, 81, 4, 1001, 1001, 751, 23, 23, 61);

-- Zrzut struktury tabela eye_db.eye_app_sen22396
CREATE TABLE IF NOT EXISTS `eye_app_sen22396` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `co2` int NOT NULL,
  `humidity` int NOT NULL,
  `temperature` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.eye_app_sen22396: ~10 rows (około)
INSERT INTO `eye_app_sen22396` (`id`, `co2`, `humidity`, `temperature`) VALUES
	(1, 452, 10, 18),
	(2, 523, 12, 16),
	(3, 426, 22, 23),
	(4, 607, 7, 13),
	(5, 753, 25, 25),
	(6, 318, 13, 22),
	(7, 956, 5, 28),
	(8, 2865, 16, 29),
	(9, 4637, 3, 37),
	(10, 8799, 2, 58);

-- Zrzut struktury tabela eye_db.eye_app_sensordevice
CREATE TABLE IF NOT EXISTS `eye_app_sensordevice` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `device_uuid` varchar(64) COLLATE utf8mb4_polish_ci NOT NULL,
  `ip` varchar(50) COLLATE utf8mb4_polish_ci NOT NULL,
  `key` varchar(64) COLLATE utf8mb4_polish_ci NOT NULL,
  `last_seen` datetime(6) NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_polish_ci DEFAULT NULL,
  `room_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `device_uuid` (`device_uuid`),
  UNIQUE KEY `ip` (`ip`),
  KEY `eye_app_sensordevice_room_id_82dfe896_fk_eye_app_room_id` (`room_id`),
  CONSTRAINT `eye_app_sensordevice_room_id_82dfe896_fk_eye_app_room_id` FOREIGN KEY (`room_id`) REFERENCES `eye_app_room` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Zrzucanie danych dla tabeli eye_db.eye_app_sensordevice: ~3 rows (około)
INSERT INTO `eye_app_sensordevice` (`id`, `device_uuid`, `ip`, `key`, `last_seen`, `description`, `room_id`) VALUES
	(1, '4f5a1a68-3b92-4f7f-8f72-2b4cfcb511f3', '192.168.1.42', '43981', '2025-04-15 16:27:59.000000', NULL, NULL),
	(2, '7f5a1a68-3b92-4f7f-8f72-2b4cfcb511f3', '192.168.1.43', '46602', '2025-04-15 16:42:52.000000', NULL, NULL),
	(3, '2f5a1a68-3b92-4f7f-8f72-2b4cfcb511f3', '192.168.1.44', '65278', '2025-04-15 16:43:10.000000', NULL, NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
