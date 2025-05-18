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

-- Eksport danych został odznaczony.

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

-- Eksport danych został odznaczony.

-- Zrzut struktury tabela eye_db.auth_permission
CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_polish_ci NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) COLLATE utf8mb4_polish_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=69 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Eksport danych został odznaczony.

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
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Eksport danych został odznaczony.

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

-- Eksport danych został odznaczony.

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

-- Eksport danych został odznaczony.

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

-- Eksport danych został odznaczony.

-- Zrzut struktury tabela eye_db.django_content_type
CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) COLLATE utf8mb4_polish_ci NOT NULL,
  `model` varchar(100) COLLATE utf8mb4_polish_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Eksport danych został odznaczony.

-- Zrzut struktury tabela eye_db.django_migrations
CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) COLLATE utf8mb4_polish_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_polish_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Eksport danych został odznaczony.

-- Zrzut struktury tabela eye_db.django_session
CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) COLLATE utf8mb4_polish_ci NOT NULL,
  `session_data` longtext COLLATE utf8mb4_polish_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Eksport danych został odznaczony.

-- Zrzut struktury tabela eye_db.eye_app_access
CREATE TABLE IF NOT EXISTS `eye_app_access` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `has_read_access` tinyint(1) NOT NULL,
  `has_read_write_access` tinyint(1) NOT NULL,
  `room_id` bigint NOT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `eye_app_access_user_id_a18217bd_fk_auth_user_id` (`user_id`),
  KEY `eye_app_access_room_id_5f8b0adb_fk_eye_app_room_id` (`room_id`),
  CONSTRAINT `eye_app_access_room_id_5f8b0adb_fk_eye_app_room_id` FOREIGN KEY (`room_id`) REFERENCES `eye_app_room` (`id`),
  CONSTRAINT `eye_app_access_user_id_a18217bd_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Eksport danych został odznaczony.

-- Zrzut struktury tabela eye_db.eye_app_dht11
CREATE TABLE IF NOT EXISTS `eye_app_dht11` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `humidity` int NOT NULL,
  `temperature` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Eksport danych został odznaczony.

-- Zrzut struktury tabela eye_db.eye_app_ens160
CREATE TABLE IF NOT EXISTS `eye_app_ens160` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tvoc` int NOT NULL,
  `eco2` int NOT NULL,
  `aqi` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Eksport danych został odznaczony.

-- Zrzut struktury tabela eye_db.eye_app_gy906
CREATE TABLE IF NOT EXISTS `eye_app_gy906` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `temperature` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Eksport danych został odznaczony.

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

-- Eksport danych został odznaczony.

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

-- Eksport danych został odznaczony.

-- Zrzut struktury tabela eye_db.eye_app_parametervisibility
CREATE TABLE IF NOT EXISTS `eye_app_parametervisibility` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `parameter` varchar(50) COLLATE utf8mb4_polish_ci NOT NULL,
  `visible` tinyint(1) NOT NULL,
  `room_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `eye_app_parametervisibility_room_id_parameter_f73adabd_uniq` (`room_id`,`parameter`),
  CONSTRAINT `eye_app_parametervisibility_room_id_1997126f_fk_eye_app_room_id` FOREIGN KEY (`room_id`) REFERENCES `eye_app_room` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Eksport danych został odznaczony.

-- Zrzut struktury tabela eye_db.eye_app_room
CREATE TABLE IF NOT EXISTS `eye_app_room` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `room_number` varchar(10) COLLATE utf8mb4_polish_ci NOT NULL,
  `floor` int NOT NULL,
  `capacity` int NOT NULL,
  `description` varchar(100) COLLATE utf8mb4_polish_ci NOT NULL,
  `device_id_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `eye_app_room_device_id_id_0bf2e294_fk_eye_app_sensordevice_id` (`device_id_id`),
  CONSTRAINT `eye_app_room_device_id_id_0bf2e294_fk_eye_app_sensordevice_id` FOREIGN KEY (`device_id_id`) REFERENCES `eye_app_sensordevice` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Eksport danych został odznaczony.

-- Zrzut struktury tabela eye_db.eye_app_sen22396
CREATE TABLE IF NOT EXISTS `eye_app_sen22396` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `co2` int NOT NULL,
  `humidity` int NOT NULL,
  `temperature` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Eksport danych został odznaczony.

-- Zrzut struktury tabela eye_db.eye_app_sensordevice
CREATE TABLE IF NOT EXISTS `eye_app_sensordevice` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `device_uuid` varchar(50) COLLATE utf8mb4_polish_ci NOT NULL,
  `ip` varchar(50) COLLATE utf8mb4_polish_ci NOT NULL,
  `key` int DEFAULT NULL,
  `last_seen` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `device_uuid` (`device_uuid`),
  UNIQUE KEY `ip` (`ip`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

-- Eksport danych został odznaczony.

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
