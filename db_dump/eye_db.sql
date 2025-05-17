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

-- Zrzucanie danych dla tabeli eye_db.auth_group: ~0 rows (około)

-- Zrzucanie danych dla tabeli eye_db.auth_group_permissions: ~0 rows (około)

-- Zrzucanie danych dla tabeli eye_db.auth_permission: ~60 rows (około)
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
	(25, 'Can add sensor device', 7, 'add_sensordevice'),
	(26, 'Can change sensor device', 7, 'change_sensordevice'),
	(27, 'Can delete sensor device', 7, 'delete_sensordevice'),
	(28, 'Can view sensor device', 7, 'view_sensordevice'),
	(29, 'Can add room', 8, 'add_room'),
	(30, 'Can change room', 8, 'change_room'),
	(31, 'Can delete room', 8, 'delete_room'),
	(32, 'Can view room', 8, 'view_room'),
	(33, 'Can add ens160', 9, 'add_ens160'),
	(34, 'Can change ens160', 9, 'change_ens160'),
	(35, 'Can delete ens160', 9, 'delete_ens160'),
	(36, 'Can view ens160', 9, 'view_ens160'),
	(37, 'Can add gy906', 10, 'add_gy906'),
	(38, 'Can change gy906', 10, 'change_gy906'),
	(39, 'Can delete gy906', 10, 'delete_gy906'),
	(40, 'Can view gy906', 10, 'view_gy906'),
	(41, 'Can add sen22396', 11, 'add_sen22396'),
	(42, 'Can change sen22396', 11, 'change_sen22396'),
	(43, 'Can delete sen22396', 11, 'delete_sen22396'),
	(44, 'Can view sen22396', 11, 'view_sen22396'),
	(45, 'Can add dht11', 12, 'add_dht11'),
	(46, 'Can change dht11', 12, 'change_dht11'),
	(47, 'Can delete dht11', 12, 'delete_dht11'),
	(48, 'Can view dht11', 12, 'view_dht11'),
	(49, 'Can add measurement', 13, 'add_measurement'),
	(50, 'Can change measurement', 13, 'change_measurement'),
	(51, 'Can delete measurement', 13, 'delete_measurement'),
	(52, 'Can view measurement', 13, 'view_measurement'),
	(53, 'Can add parameter range', 14, 'add_parameterrange'),
	(54, 'Can change parameter range', 14, 'change_parameterrange'),
	(55, 'Can delete parameter range', 14, 'delete_parameterrange'),
	(56, 'Can view parameter range', 14, 'view_parameterrange'),
	(57, 'Can add parameter visibility', 15, 'add_parametervisibility'),
	(58, 'Can change parameter visibility', 15, 'change_parametervisibility'),
	(59, 'Can delete parameter visibility', 15, 'delete_parametervisibility'),
	(60, 'Can view parameter visibility', 15, 'view_parametervisibility');

-- Zrzucanie danych dla tabeli eye_db.auth_user: ~2 rows (około)
INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
	(1, 'pbkdf2_sha256$1000000$fmlh51bxM2Iif68uc2VvTT$M/KmD5lz8znHLMv+JQNC+Yb9cRrUsd3z+M6V9/Slnv8=', '2025-05-17 18:34:46.865877', 0, 'Kamil', 'Kamil', 'Grzybek', 'grzybekkam10@wp.pl', 1, 1, '2025-05-17 17:35:47.741899'),
	(2, 'pbkdf2_sha256$1000000$AMxYjdnEje2tL2Bl4OrcqR$0+y91kBO1fdWM6otUp184OQEHZ3g+t2xJEBKB7giW1g=', '2025-05-17 18:24:07.025344', 0, 'Jarek', 'Jarosław', 'Wojciuk', 'jarektest@wp.pl', 0, 1, '2025-05-17 18:08:47.062958');

-- Zrzucanie danych dla tabeli eye_db.auth_user_groups: ~0 rows (około)

-- Zrzucanie danych dla tabeli eye_db.auth_user_user_permissions: ~0 rows (około)

-- Zrzucanie danych dla tabeli eye_db.django_admin_log: ~0 rows (około)

-- Zrzucanie danych dla tabeli eye_db.django_content_type: ~13 rows (około)
INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
	(1, 'admin', 'logentry'),
	(3, 'auth', 'group'),
	(2, 'auth', 'permission'),
	(4, 'auth', 'user'),
	(5, 'contenttypes', 'contenttype'),
	(12, 'eye_app', 'dht11'),
	(9, 'eye_app', 'ens160'),
	(10, 'eye_app', 'gy906'),
	(13, 'eye_app', 'measurement'),
	(14, 'eye_app', 'parameterrange'),
	(15, 'eye_app', 'parametervisibility'),
	(8, 'eye_app', 'room'),
	(11, 'eye_app', 'sen22396'),
	(7, 'eye_app', 'sensordevice'),
	(6, 'sessions', 'session');

-- Zrzucanie danych dla tabeli eye_db.django_migrations: ~18 rows (około)
INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
	(1, 'contenttypes', '0001_initial', '2025-04-15 14:12:24.519206'),
	(2, 'auth', '0001_initial', '2025-04-15 14:12:25.912468'),
	(3, 'admin', '0001_initial', '2025-04-15 14:12:26.238327'),
	(4, 'admin', '0002_logentry_remove_auto_add', '2025-04-15 14:12:26.253840'),
	(5, 'admin', '0003_logentry_add_action_flag_choices', '2025-04-15 14:12:26.266444'),
	(6, 'contenttypes', '0002_remove_content_type_name', '2025-04-15 14:12:26.481697'),
	(7, 'auth', '0002_alter_permission_name_max_length', '2025-04-15 14:12:26.617593'),
	(8, 'auth', '0003_alter_user_email_max_length', '2025-04-15 14:12:26.654071'),
	(9, 'auth', '0004_alter_user_username_opts', '2025-04-15 14:12:26.666115'),
	(10, 'auth', '0005_alter_user_last_login_null', '2025-04-15 14:12:26.778898'),
	(11, 'auth', '0006_require_contenttypes_0002', '2025-04-15 14:12:26.787428'),
	(12, 'auth', '0007_alter_validators_add_error_messages', '2025-04-15 14:12:26.800621'),
	(13, 'auth', '0008_alter_user_username_max_length', '2025-04-15 14:12:26.933967'),
	(14, 'auth', '0009_alter_user_last_name_max_length', '2025-04-15 14:12:27.075587'),
	(15, 'auth', '0010_alter_group_name_max_length', '2025-04-15 14:12:27.105754'),
	(16, 'auth', '0011_update_proxy_permissions', '2025-04-15 14:12:27.119187'),
	(17, 'auth', '0012_alter_user_first_name_max_length', '2025-04-15 14:12:27.269672'),
	(18, 'sessions', '0001_initial', '2025-04-15 14:12:27.344535'),
	(19, 'eye_app', '0001_initial', '2025-04-15 14:19:44.983034'),
	(20, 'eye_app', '0002_parameterrange', '2025-05-07 12:25:41.404813'),
	(21, 'eye_app', '0003_parametervisibility', '2025-05-07 18:46:14.779951');

-- Zrzucanie danych dla tabeli eye_db.django_session: ~1 rows (około)
INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
	('ogtuyqoiyfjf1wje5o03yuukuo5wk4my', '.eJxVjDsOwjAQBe_iGln-ZYMp6XMGy-td4wCypTipEHeHSCmgfTPzXiLEbS1h67yEmcRFaHH63TCmB9cd0D3WW5Op1XWZUe6KPGiXUyN-Xg_376DEXr41J6TzYMi65HTGnJEZwEHMpCmO3qZsDSoDADho5bVGVmwdKI88GifeHxJVOFQ:1uGMMw:ViZ6F8rrZwQOmHsCoSn2b8ep_WAaisl2khwRbC4Ax40', '2025-05-31 18:34:46.875881');

-- Zrzucanie danych dla tabeli eye_db.eye_app_dht11: ~8 rows (około)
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

-- Zrzucanie danych dla tabeli eye_db.eye_app_ens160: ~8 rows (około)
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

-- Zrzucanie danych dla tabeli eye_db.eye_app_gy906: ~8 rows (około)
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

-- Zrzucanie danych dla tabeli eye_db.eye_app_parameterrange: ~6 rows (około)
INSERT INTO `eye_app_parameterrange` (`id`, `parameter`, `quality`, `min_value`, `max_value`, `room_id`) VALUES
	(1, 'temperature', 'bad', -10, 0, 2),
	(2, 'temperature', 'medium', 1, 15, 2),
	(3, 'temperature', 'good', 16, 35, 2),
	(4, 'humidity', 'bad', NULL, NULL, 2),
	(5, 'humidity', 'medium', NULL, NULL, 2),
	(6, 'humidity', 'good', NULL, NULL, 2);

-- Zrzucanie danych dla tabeli eye_db.eye_app_parametervisibility: ~14 rows (około)
INSERT INTO `eye_app_parametervisibility` (`id`, `parameter`, `visible`, `room_id`) VALUES
	(1, 'temperature_ambient', 1, 1),
	(2, 'temperature_close', 1, 1),
	(3, 'humidity', 1, 1),
	(4, 'co2', 1, 1),
	(5, 'tvoc', 1, 1),
	(6, 'eco2', 1, 1),
	(7, 'aqi', 1, 1),
	(8, 'temperature_ambient', 1, 2),
	(9, 'temperature_close', 1, 2),
	(10, 'humidity', 1, 2),
	(11, 'co2', 1, 2),
	(12, 'tvoc', 1, 2),
	(13, 'eco2', 1, 2),
	(14, 'aqi', 1, 2);

-- Zrzucanie danych dla tabeli eye_db.eye_app_room: ~8 rows (około)
INSERT INTO `eye_app_room` (`id`, `room_number`, `floor`, `capacity`, `description`, `device_id_id`) VALUES
	(1, 'C 122', 1, 50, 'Sala Wykładowa', 3),
	(2, 'C 133', 1, 40, 'Sala Wykładowa', 2),
	(3, 'C 244', 2, 22, 'Sala Laboratoryjna', 3),
	(4, 'C 47', 0, 14, 'Sala Laboratoryjna', 1),
	(5, 'C251', 2, 80, 'Sala Wykładowa', 2),
	(6, 'B 206', 2, 70, 'Sala Wykładowa', 3),
	(7, 'C 135a', 1, 24, 'Sala Laboratoryjna', 1),
	(8, 'B 202', 2, 90, 'Sala Wykładowa', 2);

-- Zrzucanie danych dla tabeli eye_db.eye_app_sen22396: ~8 rows (około)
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

-- Zrzucanie danych dla tabeli eye_db.eye_app_sensordevice: ~2 rows (około)
INSERT INTO `eye_app_sensordevice` (`id`, `device_uuid`, `ip`, `key`, `last_seen`) VALUES
	(1, '4f5a1a68-3b92-4f7f-8f72-2b4cfcb511f3', '192.168.1.42', 43981, '2025-04-15 16:27:59.000000'),
	(2, '7f5a1a68-3b92-4f7f-8f72-2b4cfcb511f3', '192.168.1.43', 46602, '2025-04-15 16:42:52.000000'),
	(3, '2f5a1a68-3b92-4f7f-8f72-2b4cfcb511f3', '192.168.1.44', 65278, '2025-04-15 16:43:10.000000');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
