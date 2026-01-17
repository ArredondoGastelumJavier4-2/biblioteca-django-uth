-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         11.8.5-MariaDB - MariaDB Server
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.10.0.7000
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- Volcando estructura para tabla biblioteca_db.auth_group
DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla biblioteca_db.auth_group: ~0 rows (aproximadamente)

-- Volcando estructura para tabla biblioteca_db.auth_group_permissions
DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla biblioteca_db.auth_group_permissions: ~0 rows (aproximadamente)

-- Volcando estructura para tabla biblioteca_db.auth_permission
DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla biblioteca_db.auth_permission: ~44 rows (aproximadamente)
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
	(25, 'Can add autor', 7, 'add_autor'),
	(26, 'Can change autor', 7, 'change_autor'),
	(27, 'Can delete autor', 7, 'delete_autor'),
	(28, 'Can view autor', 7, 'view_autor'),
	(29, 'Can add categoria', 8, 'add_categoria'),
	(30, 'Can change categoria', 8, 'change_categoria'),
	(31, 'Can delete categoria', 8, 'delete_categoria'),
	(32, 'Can view categoria', 8, 'view_categoria'),
	(33, 'Can add editorial', 9, 'add_editorial'),
	(34, 'Can change editorial', 9, 'change_editorial'),
	(35, 'Can delete editorial', 9, 'delete_editorial'),
	(36, 'Can view editorial', 9, 'view_editorial'),
	(37, 'Can add libro', 10, 'add_libro'),
	(38, 'Can change libro', 10, 'change_libro'),
	(39, 'Can delete libro', 10, 'delete_libro'),
	(40, 'Can view libro', 10, 'view_libro'),
	(41, 'Can add prestamo', 11, 'add_prestamo'),
	(42, 'Can change prestamo', 11, 'change_prestamo'),
	(43, 'Can delete prestamo', 11, 'delete_prestamo'),
	(44, 'Can view prestamo', 11, 'view_prestamo');

-- Volcando estructura para tabla biblioteca_db.auth_user
DROP TABLE IF EXISTS `auth_user`;
CREATE TABLE IF NOT EXISTS `auth_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla biblioteca_db.auth_user: ~1 rows (aproximadamente)
INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
	(1, 'pbkdf2_sha256$600000$pBJggZvKzSHX5zkU4xliQG$D39/IDFel0oO2QukxvLih9rtQPSCCrPsSJUsDdfgP9c=', NULL, 1, 'admin', '', '', 'admin@biblioteca.com', 1, 1, '2026-01-17 08:32:06.796984');

-- Volcando estructura para tabla biblioteca_db.auth_user_groups
DROP TABLE IF EXISTS `auth_user_groups`;
CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla biblioteca_db.auth_user_groups: ~0 rows (aproximadamente)

-- Volcando estructura para tabla biblioteca_db.auth_user_user_permissions
DROP TABLE IF EXISTS `auth_user_user_permissions`;
CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla biblioteca_db.auth_user_user_permissions: ~0 rows (aproximadamente)

-- Volcando estructura para tabla biblioteca_db.django_admin_log
DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla biblioteca_db.django_admin_log: ~23 rows (aproximadamente)
INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
	(1, '2026-01-13 14:09:14.971739', '1', 'James Clear', 1, '[{"added": {}}]', 7, 1),
	(2, '2026-01-13 14:11:21.097185', '1', 'Desarrollo personal', 1, '[{"added": {}}]', 8, 1),
	(3, '2026-01-13 14:13:41.305428', '1', 'Avery Publishing Group', 1, '[{"added": {}}]', 9, 1),
	(4, '2026-01-13 14:20:18.014529', '1', 'Hábitos Atómicos', 1, '[{"added": {}}]', 10, 1),
	(5, '2026-01-13 14:23:35.885253', '1', 'Hábitos Atómicos', 2, '[{"changed": {"fields": ["Portada"]}}]', 10, 1),
	(6, '2026-01-13 14:24:01.471702', '1', 'Hábitos Atómicos', 2, '[{"changed": {"fields": ["Calificacion"]}}]', 10, 1),
	(7, '2026-01-13 17:31:58.691963', '2', 'JuanBlanco@gmail.com', 1, '[{"added": {}}]', 4, 1),
	(8, '2026-01-13 17:32:37.335763', '1', 'Hábitos Atómicos - Juan Blanco', 1, '[{"added": {}}]', 11, 1),
	(9, '2026-01-13 17:44:53.901451', '2', 'Robert T. Kiyosaki', 1, '[{"added": {}}]', 7, 1),
	(10, '2026-01-13 17:46:27.153574', '3', 'Eckhart Tolle', 1, '[{"added": {}}]', 7, 1),
	(11, '2026-01-13 17:47:34.867924', '4', 'Don Miguel Ruiz', 1, '[{"added": {}}]', 7, 1),
	(12, '2026-01-13 17:50:08.612730', '5', 'Antoine de Saint-Exupéry', 1, '[{"added": {}}]', 7, 1),
	(13, '2026-01-13 18:01:13.173823', '2', 'El principito', 1, '[{"added": {}}]', 10, 1),
	(14, '2026-01-13 18:02:17.669550', '3', 'Los cuatro acuerdos', 1, '[{"added": {}}]', 10, 1),
	(15, '2026-01-13 18:03:27.384443', '4', 'El poder del ahora', 1, '[{"added": {}}]', 10, 1),
	(16, '2026-01-13 18:04:38.212637', '5', 'Padre Rico, Padre Pobre', 1, '[{"added": {}}]', 10, 1),
	(17, '2026-01-13 18:04:51.183567', '3', 'Los cuatro acuerdos', 2, '[{"changed": {"fields": ["Portada"]}}]', 10, 1),
	(18, '2026-01-13 18:05:14.448823', '2', 'El principito - Javier Arredondo', 1, '[{"added": {}}]', 11, 1),
	(19, '2026-01-13 18:05:30.582584', '3', 'Los cuatro acuerdos - Leslie Cota', 1, '[{"added": {}}]', 11, 1),
	(20, '2026-01-13 18:05:55.693091', '4', 'El poder del ahora - Iris Ortega', 1, '[{"added": {}}]', 11, 1),
	(21, '2026-01-13 18:06:08.383278', '5', 'Padre Rico, Padre Pobre - ANgel Sandoval', 1, '[{"added": {}}]', 11, 1),
	(22, '2026-01-13 18:06:50.541473', '5', 'Padre Rico, Padre Pobre', 2, '[{"changed": {"fields": ["Portada"]}}]', 10, 1),
	(23, '2026-01-13 18:07:11.165330', '4', 'El poder del ahora', 2, '[{"changed": {"fields": ["Portada"]}}]', 10, 1);

-- Volcando estructura para tabla biblioteca_db.django_content_type
DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla biblioteca_db.django_content_type: ~11 rows (aproximadamente)
INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
	(1, 'admin', 'logentry'),
	(3, 'auth', 'group'),
	(2, 'auth', 'permission'),
	(4, 'auth', 'user'),
	(5, 'contenttypes', 'contenttype'),
	(7, 'libros', 'autor'),
	(8, 'libros', 'categoria'),
	(9, 'libros', 'editorial'),
	(10, 'libros', 'libro'),
	(11, 'libros', 'prestamo'),
	(6, 'sessions', 'session');

-- Volcando estructura para tabla biblioteca_db.django_migrations
DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla biblioteca_db.django_migrations: ~19 rows (aproximadamente)
INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
	(1, 'contenttypes', '0001_initial', '2026-01-17 08:31:28.401197'),
	(2, 'auth', '0001_initial', '2026-01-17 08:31:29.070940'),
	(3, 'admin', '0001_initial', '2026-01-17 08:31:29.227647'),
	(4, 'admin', '0002_logentry_remove_auto_add', '2026-01-17 08:31:29.237916'),
	(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-01-17 08:31:29.250682'),
	(6, 'contenttypes', '0002_remove_content_type_name', '2026-01-17 08:31:29.362933'),
	(7, 'auth', '0002_alter_permission_name_max_length', '2026-01-17 08:31:29.431325'),
	(8, 'auth', '0003_alter_user_email_max_length', '2026-01-17 08:31:29.476759'),
	(9, 'auth', '0004_alter_user_username_opts', '2026-01-17 08:31:29.489047'),
	(10, 'auth', '0005_alter_user_last_login_null', '2026-01-17 08:31:29.561699'),
	(11, 'auth', '0006_require_contenttypes_0002', '2026-01-17 08:31:29.567133'),
	(12, 'auth', '0007_alter_validators_add_error_messages', '2026-01-17 08:31:29.577810'),
	(13, 'auth', '0008_alter_user_username_max_length', '2026-01-17 08:31:29.629709'),
	(14, 'auth', '0009_alter_user_last_name_max_length', '2026-01-17 08:31:29.674528'),
	(15, 'auth', '0010_alter_group_name_max_length', '2026-01-17 08:31:29.721587'),
	(16, 'auth', '0011_update_proxy_permissions', '2026-01-17 08:31:29.734455'),
	(17, 'auth', '0012_alter_user_first_name_max_length', '2026-01-17 08:31:29.775034'),
	(18, 'libros', '0001_initial', '2026-01-17 08:31:30.265388'),
	(19, 'sessions', '0001_initial', '2026-01-17 08:31:30.330422');

-- Volcando estructura para tabla biblioteca_db.django_session
DROP TABLE IF EXISTS `django_session`;
CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla biblioteca_db.django_session: ~1 rows (aproximadamente)
INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
	('k4uyxno634yiyhk32lo91c7d8gmmgu1r', '.eJxVjEEOwiAQRe_C2hBg0IJL956BzDCDVA1NSrsy3l2bdKHb_977L5VwXWpau8xpZHVWVh1-N8L8kLYBvmO7TTpPbZlH0puid9r1dWJ5Xnb376Bir996ALbeUBASE9Bl66zzECRC9MCRAAUjFZFisos-8xFMMAPZ4sjSyav3B-B2N-4:1vfMMZ:5XKT8x7UKV7o-GeLItdy9nNIZcULH6WOoFTElSYrA0E', '2026-01-26 18:09:59.243730');

-- Volcando estructura para tabla biblioteca_db.libros_autor
DROP TABLE IF EXISTS `libros_autor`;
CREATE TABLE IF NOT EXISTS `libros_autor` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `pais_origen` varchar(100) NOT NULL,
  `biografia` longtext NOT NULL,
  `foto` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla biblioteca_db.libros_autor: ~5 rows (aproximadamente)
INSERT INTO `libros_autor` (`id`, `nombre`, `fecha_nacimiento`, `pais_origen`, `biografia`, `foto`) VALUES
	(1, 'James Clear', '1986-01-22', 'Estados Unidos de America', 'James Clear es un escritor y conferencista estadounidense, reconocido mundialmente por su trabajo sobre hábitos, comportamiento humano y mejora personal. Es el autor del libro Atomic Habits (Hábitos Atómicos), uno de los libros de desarrollo personal más influyentes de los últimos años, donde explica cómo pequeños cambios constantes pueden generar resultados extraordinarios.', 'autores/james-clear-hh2.jpg'),
	(2, 'Robert T. Kiyosaki', '1947-04-08', 'Estados Unidos', 'Empresario, inversionista y autor enfocado en educación financiera. Sus libros promueven la independencia económica, el pensamiento emprendedor y el aprendizaje sobre inversiones, activos y finanzas personales.', 'autores/Robert_T._Kiyosaki.png'),
	(3, 'Eckhart Tolle', '1948-02-16', 'Alemania', 'Escritor y maestro espiritual reconocido a nivel mundial. Sus obras se centran en la conciencia plena, el autoconocimiento y la importancia de vivir en el presente como camino hacia el bienestar emocional.', 'autores/Eckhart_Tolle.jpg'),
	(4, 'Don Miguel Ruiz', '1952-08-27', 'Mexico', 'Escritor mexicano y maestro espiritual inspirado en la sabiduría tolteca. Sus libros combinan filosofía ancestral con desarrollo personal, enfocándose en la libertad emocional y el crecimiento interior.', 'autores/Don_Miguel_Ruiz.jpeg'),
	(5, 'Antoine de Saint-Exupéry', '1900-06-29', 'Francia', 'Escritor, aviador y poeta francés. Es conocido por combinar elementos filosóficos y humanos en sus obras, destacando valores como la amistad, la responsabilidad y la imaginación.', 'autores/antoine-de-saint-exupéry.jpg');

-- Volcando estructura para tabla biblioteca_db.libros_categoria
DROP TABLE IF EXISTS `libros_categoria`;
CREATE TABLE IF NOT EXISTS `libros_categoria` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` longtext NOT NULL,
  `activa` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla biblioteca_db.libros_categoria: ~10 rows (aproximadamente)
INSERT INTO `libros_categoria` (`id`, `nombre`, `descripcion`, `activa`) VALUES
	(1, 'Desarrollo personal', 'Libros enfocados en mejorar la vida personal a través de cambios de comportamiento, hábitos y mentalidad. Usan ejemplos reales y bases de psicología para lograr mejoras pequeñas pero constantes.', 1),
	(2, 'Finanzas personales', 'Libros orientados a la administración del dinero, ahorro, inversión y educación financiera. Ayudan a mejorar la relación con el dinero y a tomar decisiones económicas más inteligentes.', 1),
	(3, 'Psicología', 'Libros que exploran el comportamiento humano, la mente y las emociones. Incluyen temas como autoestima, relaciones, motivación y salud mental desde un enfoque científico y práctico.', 1),
	(4, 'Productividad', 'Libros enfocados en la gestión del tiempo, organización personal y optimización de hábitos laborales y académicos. Buscan mejorar el rendimiento y la eficiencia diaria.', 1),
	(5, 'Emprendimiento', 'Libros dirigidos a personas que desean iniciar o mejorar un negocio. Tratan temas como liderazgo, innovación, modelos de negocio y desarrollo profesional.', 1),
	(6, 'Romance', 'Libros centrados en historias de amor y relaciones emocionales. Exploran vínculos afectivos, conflictos sentimentales y el crecimiento personal a través del amor.', 1),
	(7, 'Drama', 'Libros que presentan situaciones intensas y conflictos emocionales profundos. Abordan temas como pérdida, sacrificio, dilemas morales y relaciones humanas complejas.', 1),
	(8, 'Miedo psicológico', 'Libros que generan tensión y angustia a través de la mente y las emociones, más que por el terror explícito. Se enfocan en el suspenso, la paranoia y los conflictos internos.', 1),
	(9, 'Ciencia ficción', 'Libros basados en avances científicos y tecnológicos, mundos futuros o realidades alternativas. Exploran el impacto de la ciencia en la sociedad y el ser humano.', 1),
	(10, 'Fantasía', 'Libros ambientados en mundos imaginarios con elementos mágicos, criaturas extraordinarias y aventuras épicas. Suelen centrarse en héroes, mitologías y batallas entre el bien y el mal.', 1);

-- Volcando estructura para tabla biblioteca_db.libros_editorial
DROP TABLE IF EXISTS `libros_editorial`;
CREATE TABLE IF NOT EXISTS `libros_editorial` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) NOT NULL,
  `pais` varchar(100) NOT NULL,
  `sitio_web` varchar(200) DEFAULT NULL,
  `email` varchar(254) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla biblioteca_db.libros_editorial: ~9 rows (aproximadamente)
INSERT INTO `libros_editorial` (`id`, `nombre`, `pais`, `sitio_web`, `email`) VALUES
	(1, 'Avery Publishing Group', 'Estados Unidos', 'https://www.penguin.com/avery-overview/?utm_source=chatgpt.com', 'Avery_publishig_group@gmail.com'),
	(2, 'Penguin Random House', 'Estados Unidos', 'https://www.penguinrandomhouse.com', 'info@penguinrandomhouse.com'),
	(3, 'Editorial Planeta', 'España', 'https://www.planetadelibros.com', 'contacto@planetadelibros.com'),
	(4, 'HarperCollins', 'Estados Unidos', 'https://www.harpercollins.com', 'info@harpercollins.com'),
	(5, 'Grupo Anaya', 'España', 'https://www.anaya.es', 'info@anaya.es'),
	(6, 'Alfaguara', 'España', 'https://www.alfaguara.com', 'contacto@alfaguara.com'),
	(7, 'Fondo de Cultura Económica', 'México', 'https://www.fce.com.mx', 'contacto@fce.com.mx'),
	(8, 'Editorial Trillas', 'México', 'https://www.trillas.com.mx', 'info@trillas.com.mx'),
	(9, 'Siglo XXI Editores', 'México', 'https://www.sigloxxieditores.com.mx', 'contacto@sigloxxieditores.com.mx');

-- Volcando estructura para tabla biblioteca_db.libros_libro
DROP TABLE IF EXISTS `libros_libro`;
CREATE TABLE IF NOT EXISTS `libros_libro` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `isbn` varchar(13) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `fecha_publicacion` date NOT NULL,
  `numero_paginas` int(10) unsigned NOT NULL CHECK (`numero_paginas` >= 0),
  `sinopsis` longtext NOT NULL,
  `portada` varchar(100) DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock` int(10) unsigned NOT NULL CHECK (`stock` >= 0),
  `estado` varchar(20) NOT NULL,
  `calificacion` double NOT NULL,
  `autor_id` bigint(20) NOT NULL,
  `editorial_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `isbn` (`isbn`),
  KEY `libros_libro_autor_id_e687beda_fk_libros_autor_id` (`autor_id`),
  KEY `libros_libro_editorial_id_94f04520_fk_libros_editorial_id` (`editorial_id`),
  CONSTRAINT `libros_libro_autor_id_e687beda_fk_libros_autor_id` FOREIGN KEY (`autor_id`) REFERENCES `libros_autor` (`id`),
  CONSTRAINT `libros_libro_editorial_id_94f04520_fk_libros_editorial_id` FOREIGN KEY (`editorial_id`) REFERENCES `libros_editorial` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla biblioteca_db.libros_libro: ~5 rows (aproximadamente)
INSERT INTO `libros_libro` (`id`, `isbn`, `titulo`, `fecha_publicacion`, `numero_paginas`, `sinopsis`, `portada`, `precio`, `stock`, `estado`, `calificacion`, `autor_id`, `editorial_id`) VALUES
	(1, '978-841811803', 'Hábitos Atómicos', '2019-09-03', 352, 'Hábitos Atómicos explica cómo pequeños cambios diarios pueden producir resultados extraordinarios. James Clear presenta un sistema práctico para crear buenos hábitos, eliminar los malos y mejorar continuamente a través de la constancia, el entorno y la identidad personal.', 'portadas/Habitos_Habitos.jpg', 399.00, 10, 'disponible', 4.8, 1, 1),
	(2, '978-015601398', 'El principito', '1946-04-06', 96, 'Un piloto queda varado en el desierto y conoce a un pequeño príncipe que viaja de planeta en planeta. A través de conversaciones sencillas y profundas, el libro habla de la amistad, el amor, la pérdida y lo esencial que muchas veces los adultos olvidan.', 'portadas/El_principito.jpeg', 299.00, 5, 'disponible', 4, 5, 3),
	(3, '978-187842431', 'Los cuatro acuerdos', '1997-11-07', 160, 'Basado en la sabiduría tolteca, propone cuatro principios para mejorar la vida diaria: cuidar la palabra, no tomar nada personal, no suponer y dar siempre lo mejor. Es una guía práctica para romper creencias limitantes y ganar libertad emocional.', 'portadas/los_cuatro_acuerdos.jpg', 350.00, 4, 'disponible', 4.2, 4, 8),
	(4, '978-157731480', 'El poder del ahora', '1997-01-01', 236, 'Invita a dejar de vivir atrapado en la mente y el pasado/futuro para enfocarse en el presente. Explica cómo la atención plena y la conciencia pueden reducir ansiedad, sufrimiento emocional y ayudar a construir una vida más tranquila y significativa.', 'portadas/El_poder_del_ahora.jpg', 250.00, 2, 'disponible', 3.9, 3, 5),
	(5, '978-161268019', 'Padre Rico, Padre Pobre', '2018-10-16', 320, 'Contrasta dos formas de pensar sobre el dinero: la mentalidad tradicional de trabajar por un sueldo y la mentalidad de construir activos e invertir. Enseña conceptos básicos de educación financiera, emprendimiento y cómo tomar decisiones más inteligentes con el dinero.', 'portadas/Padre_rico_padre_pobre.jpg', 499.00, 5, 'disponible', 4.8, 2, 1);

-- Volcando estructura para tabla biblioteca_db.libros_libro_categorias
DROP TABLE IF EXISTS `libros_libro_categorias`;
CREATE TABLE IF NOT EXISTS `libros_libro_categorias` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `libro_id` bigint(20) NOT NULL,
  `categoria_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `libros_libro_categorias_libro_id_categoria_id_fe01a424_uniq` (`libro_id`,`categoria_id`),
  KEY `libros_libro_categor_categoria_id_6ebbdca3_fk_libros_ca` (`categoria_id`),
  CONSTRAINT `libros_libro_categor_categoria_id_6ebbdca3_fk_libros_ca` FOREIGN KEY (`categoria_id`) REFERENCES `libros_categoria` (`id`),
  CONSTRAINT `libros_libro_categorias_libro_id_e7fba0aa_fk_libros_libro_id` FOREIGN KEY (`libro_id`) REFERENCES `libros_libro` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla biblioteca_db.libros_libro_categorias: ~9 rows (aproximadamente)
INSERT INTO `libros_libro_categorias` (`id`, `libro_id`, `categoria_id`) VALUES
	(1, 1, 1),
	(3, 2, 7),
	(2, 2, 10),
	(4, 3, 1),
	(5, 3, 3),
	(6, 4, 1),
	(7, 4, 3),
	(8, 5, 1),
	(9, 5, 4);

-- Volcando estructura para tabla biblioteca_db.libros_prestamo
DROP TABLE IF EXISTS `libros_prestamo`;
CREATE TABLE IF NOT EXISTS `libros_prestamo` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre_usuario` varchar(150) NOT NULL,
  `email_usuario` varchar(254) NOT NULL,
  `fecha_prestamo` datetime(6) NOT NULL,
  `fecha_devolucion_esperada` date NOT NULL,
  `estado` varchar(15) NOT NULL,
  `libro_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `libros_prestamo_libro_id_16aaab94_fk_libros_libro_id` (`libro_id`),
  CONSTRAINT `libros_prestamo_libro_id_16aaab94_fk_libros_libro_id` FOREIGN KEY (`libro_id`) REFERENCES `libros_libro` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla biblioteca_db.libros_prestamo: ~5 rows (aproximadamente)
INSERT INTO `libros_prestamo` (`id`, `nombre_usuario`, `email_usuario`, `fecha_prestamo`, `fecha_devolucion_esperada`, `estado`, `libro_id`) VALUES
	(1, 'Juan Blanco', 'Juanblanco@gmail.com', '2026-01-13 17:32:37.334811', '2026-01-20', 'activo', 1),
	(2, 'Javier Arredondo', 'Javier@gmail.com', '2026-01-13 18:05:14.447706', '2026-01-21', 'activo', 2),
	(3, 'Leslie Cota', 'leslie@gmail.com', '2026-01-13 18:05:30.581318', '2026-01-22', 'activo', 3),
	(4, 'Iris Ortega', 'Iris.ortega@gmail.com', '2026-01-13 18:05:55.691949', '2026-01-20', 'activo', 4),
	(5, 'ANgel Sandoval', 'angel@gmail.com', '2026-01-13 18:06:08.382429', '2026-01-21', 'activo', 5);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
