-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 20, 2025 at 08:54 AM
-- Server version: 8.3.0
-- PHP Version: 8.2.18

CREATE DATABASE IF NOT EXISTS `blog_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `blog_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auth_group`
--

INSERT INTO `auth_group` (`id`, `name`) VALUES
(1, 'Firsts group');

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissions_group_id_b120cbf9` (`group_id`),
  KEY `auth_group_permissions_permission_id_84c5c92e` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  KEY `auth_permission_content_type_id_2f476e4b` (`content_type_id`)
) ENGINE=MyISAM AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 3, 'add_permission'),
(6, 'Can change permission', 3, 'change_permission'),
(7, 'Can delete permission', 3, 'delete_permission'),
(8, 'Can view permission', 3, 'view_permission'),
(9, 'Can add group', 2, 'add_group'),
(10, 'Can change group', 2, 'change_group'),
(11, 'Can delete group', 2, 'delete_group'),
(12, 'Can view group', 2, 'view_group'),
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
(25, 'Can add post', 9, 'add_post'),
(26, 'Can change post', 9, 'change_post'),
(27, 'Can delete post', 9, 'delete_post'),
(28, 'Can view post', 9, 'view_post'),
(29, 'Can add category', 7, 'add_category'),
(30, 'Can change category', 7, 'change_category'),
(31, 'Can delete category', 7, 'delete_category'),
(32, 'Can view category', 7, 'view_category'),
(33, 'Can add profile', 10, 'add_profile'),
(34, 'Can change profile', 10, 'change_profile'),
(35, 'Can delete profile', 10, 'delete_profile'),
(36, 'Can view profile', 10, 'view_profile'),
(37, 'Can add comment', 8, 'add_comment'),
(38, 'Can change comment', 8, 'change_comment'),
(39, 'Can delete comment', 8, 'delete_comment'),
(40, 'Can view comment', 8, 'view_comment');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
CREATE TABLE IF NOT EXISTS `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$1200000$3jQ3alHlKHHHb22uPovBLc$Vkcnva8shwYKV8c+p3P5VXxJGN5eMmphB+Iy4AjX79Q=', '2025-12-20 05:51:27.998622', 1, 'emmaIlu', 'Emmanuel', 'Ilunga', 'emilunga142@gmail.com', 1, 1, '2025-12-14 16:00:05.854851'),
(2, 'pbkdf2_sha256$1200000$K1JcT8spBY9WUbVYjFNZjp$wpV/I57OzIxgS6z2BaEoXE3yIB6wN2pU6HVzQzmE6Qk=', '2025-12-20 08:07:38.329579', 1, 'christmonymode', 'Christelle', 'Ilunga', 'kiesejonathan80@gmail.com', 1, 1, '2025-12-14 16:12:21.314798'),
(6, 'pbkdf2_sha256$1200000$gAOsv0JRzWVFjqYc30uibP$+9UwD41lcuVhLxnvIZHRrpNZCCtiWGBx8UYcnVlfhFY=', NULL, 0, 'helena0412', 'Helena', 'Nsonga Ilunga', 'emiluunga143@gmail.com', 0, 1, '2025-12-17 14:23:25.077789'),
(7, 'pbkdf2_sha256$1200000$M22SH6SW99Tb4wjPfdmq4n$wju22ROM8ZPwlhh1rIrws0hFG2xT5W2kuNk6AwH39YI=', '2025-12-20 05:47:48.462396', 0, 'jonavid', 'David', 'Lutuba', 'david@gmail.com', 0, 1, '2025-12-20 05:25:03.650670'),
(8, 'pbkdf2_sha256$1200000$BBN7RVpIJxQ9CL9AfaP9Mu$S1PIO4NQJa2BBfOQ/GbdVOD22/KZkV7F4fEi3VGUxy4=', '2025-12-20 07:25:05.468332', 0, 'sangampaudel', 'Sangam', 'Paudel', 'sangam@gmail.com', 0, 1, '2025-12-20 05:47:43.327327'),
(9, 'pbkdf2_sha256$1200000$BtnOWrQSiwfKbIFzmr5Fp7$WKERBmEF+mjgv15+507llMINkqMSLG9B69KrDZ3dVW8=', '2025-12-20 08:04:30.800904', 1, 'magarkrishna', 'Krishna', 'Magar', 'krishnamagar0216@gmail.com', 0, 1, '2025-12-20 08:04:18.265072'),
(10, 'pbkdf2_sha256$1200000$nQcURlhixXpTlCwuqhPrBe$bRvc8wdaW9fkxn5PKGSoDMJPWlQwDHyTXUZcn3wRNYE=', '2025-12-20 08:23:13.922259', 0, 'sakhawathosen', 'Sakhawat', 'Hosen', 'shakawatshowmik@gmail.com', 0, 1, '2025-12-20 08:23:04.760662');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_user_id_6a12ed8b` (`user_id`),
  KEY `auth_user_groups_group_id_97559544` (`group_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permissions_user_id_a95ead1b` (`user_id`),
  KEY `auth_user_user_permissions_permission_id_1fbb5f2c` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blog_category`
--

DROP TABLE IF EXISTS `blog_category`;
CREATE TABLE IF NOT EXISTS `blog_category` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blog_category`
--

INSERT INTO `blog_category` (`id`, `name`) VALUES
(1, 'Lifestyle'),
(2, 'Coding'),
(3, 'Music');

-- --------------------------------------------------------

--
-- Table structure for table `blog_comment`
--

DROP TABLE IF EXISTS `blog_comment`;
CREATE TABLE IF NOT EXISTS `blog_comment` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `date_added` datetime(6) NOT NULL,
  `post_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `blog_comment_post_id_580e96ef` (`post_id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blog_comment`
--

INSERT INTO `blog_comment` (`id`, `name`, `body`, `date_added`, `post_id`) VALUES
(1, 'Christelle', 'Me too\r\nIt\'s fine to see that i\'m not alone, that\'s great', '2025-12-14 16:14:42.807332', 2),
(2, 'Emmanuel', 'Nice nice nice', '2025-12-15 05:46:09.557279', 4),
(3, 'Christelle', 'Nice one', '2025-12-16 05:44:02.484020', 7),
(4, 'Emmaunel', 'hjhgkghj', '2025-12-16 08:12:29.819480', 7),
(5, 'Emmanuel', 'fgdfgdf', '2025-12-16 13:05:02.237617', 5),
(6, 'David', 'sdiugkegjnegkjbvmjnqffdfbljh\r\negvhkbgs', '2025-12-20 06:50:02.621025', 1),
(7, 'nice', 'Nice', '2025-12-20 08:23:57.090960', 10);

-- --------------------------------------------------------

--
-- Table structure for table `blog_post`
--

DROP TABLE IF EXISTS `blog_post`;
CREATE TABLE IF NOT EXISTS `blog_post` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` longtext COLLATE utf8mb4_unicode_ci,
  `author_id` int NOT NULL,
  `title_tag` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `post_date` date NOT NULL,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `snippet` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `header_image` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `blog_post_author_id_dd7a8485` (`author_id`)
) ENGINE=MyISAM AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blog_post`
--

INSERT INTO `blog_post` (`id`, `title`, `body`, `author_id`, `title_tag`, `post_date`, `category`, `snippet`, `header_image`) VALUES
(1, 'Today again', '<p>Today again try to stay strong</p>', 1, 'todayagain', '2025-12-15', 'lifestyle', 'Today again', 'images/pexels-vladbagacian-1061631_MhDBTPz.jpg'),
(2, 'Alive', '<p>I don&#39;t know about you, but when i&#39;m on my computer writing code i feel alive</p>\r\n\r\n<p>I feel like i hqve the control to create anything i want</p>\r\n\r\n<p>What about you ??</p>', 1, 'alive', '2025-12-15', 'coding', 'Coding is my life', ''),
(9, 'Krishna is trying to add a post', '<p>Don&#39;t forget to add the save post feature&nbsp;</p>\r\n\r\n<p>&nbsp;</p>', 2, 'New post', '2025-12-20', 'Lifestyle', 'Post', ''),
(4, 'Music', '<p>I like listening to music</p>\r\n\r\n<p>What about you ??</p>', 2, 'music', '2025-12-15', 'Music', 'music', ''),
(5, 'I love music', '<p>Music is like a passion for me</p>', 2, 'music', '2025-12-15', 'Music', 'music', ''),
(6, 'Boring ?', '<p>Listen to music can make you happy</p>', 1, 'music', '2025-12-15', 'Music', 'music', ''),
(7, 'DEV Protip: automatically format with keyboard shortcuts!', '<p>A 27-million parameter model beat the hardest AI benchmarks using brain-inspired hierarchical reasoning. Researchers celebrated the breakthrough. Then someone asked:&nbsp;<strong>Where are the ablations?</strong></p>\r\n\r\n<p><a href=\"https://arxiv.org/abs/2506.21734\" rel=\"noopener ugc nofollow\" target=\"_blank\"><strong>Hierarchical Reasoning Models (HRM)</strong></a>&nbsp;seemed revolutionary &mdash; two coordinated models that mimic human dual-system thinking, adaptive computation budgets, and reinforcement learning for stopping criteria. Complex, sophisticated, biological.</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>Then&nbsp;<a href=\"https://arxiv.org/abs/2510.04871\" rel=\"noopener ugc nofollow\" target=\"_blank\"><strong>Tiny Recursive Models (TRM</strong>)</a>&nbsp;systematically removed each &ldquo;essential&rdquo; component and discovered something embarrassing: nearly all of it was unnecessary.</p>', 2, 'codinge', '2025-12-16', 'Coding', 'coding', 'images/illustration-artificial-technology-deep-learning-background_1150601-167.jpg'),
(8, 'I don\'t have a profile, but i\'m trying', '<p>Do you have a profile ?</p>', 8, 'profile', '2025-12-20', 'Lifestyle', 'profile', ''),
(10, 'Finding Home Far Away: My Life as an International Student in China', '<p>Moving to a new country sounds exciting and it is but it&rsquo;s also confusing, emotional, and sometimes lonely. When I first arrived in China as an international student, everything felt new: the language, the food, the classrooms, and even the way people communicated.</p>\r\n\r\n<p>At the beginning, small things felt big. Ordering food was a challenge. Asking for directions felt like a test. Even introducing myself in Chinese made my heart race. But slowly, day by day, those challenges turned into lessons.</p>\r\n\r\n<p>One of the biggest changes for me was learning to live independently. Back home, family is always close. In China, I had to manage my time, studies, and emotions on my own. That wasn&rsquo;t easy&mdash;but it helped me grow faster than I ever imagined.</p>\r\n\r\n<p>Studying software engineering added another layer to this journey. Technology became my second language when words failed. Coding late at night, working on group projects, and solving problems with classmates from different cultures taught me the value of teamwork and patience.</p>\r\n\r\n<p>What surprised me most was how welcoming people were. A classmate explaining homework, a teacher encouraging me to speak more Chinese, or a stranger helping me find the right bus these moments made China feel less foreign and more like home.</p>\r\n\r\n<p>Living abroad doesn&rsquo;t mean forgetting where you come from. It means carrying your culture with you while learning to respect others. Somewhere between missed home meals and new friendships, I found a stronger version of myself.</p>\r\n\r\n<p>This journey is still ongoing but one thing is clear: sometimes, you have to travel far to truly understand who you are.</p>', 9, 'first post', '2025-12-20', 'Lifestyle', 'Living abroad doesn’t mean forgetting where you come from. It means carrying your culture with you while learning to respect others. Somewhere between missed home meals and new friendships, I found a stronger version of myself.', 'images/YUNNAN_DEC.jpg'),
(12, 'FirstPost', '<p>大家好，我叫恩乐。很高兴认识你。</p>', 10, 'post', '2025-12-20', 'Lifestyle', '大家好。', '');

-- --------------------------------------------------------

--
-- Table structure for table `blog_post_likes`
--

DROP TABLE IF EXISTS `blog_post_likes`;
CREATE TABLE IF NOT EXISTS `blog_post_likes` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `post_id` bigint NOT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `blog_post_likes_post_id_user_id_54f740f5_uniq` (`post_id`,`user_id`),
  KEY `blog_post_likes_post_id_d038881a` (`post_id`),
  KEY `blog_post_likes_user_id_bfe15394` (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blog_post_likes`
--

INSERT INTO `blog_post_likes` (`id`, `post_id`, `user_id`) VALUES
(2, 2, 1),
(65, 2, 2),
(4, 4, 2),
(5, 5, 2),
(62, 1, 2),
(70, 9, 9),
(66, 7, 2),
(63, 7, 1),
(57, 5, 1),
(61, 6, 2),
(64, 6, 1),
(67, 7, 8),
(68, 1, 8),
(69, 2, 8),
(71, 10, 9),
(72, 10, 10);

-- --------------------------------------------------------

--
-- Table structure for table `blog_profile`
--

DROP TABLE IF EXISTS `blog_profile`;
CREATE TABLE IF NOT EXISTS `blog_profile` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `bio` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` int DEFAULT NULL,
  `facebook_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `instagram_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pinterest_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `profile_pic` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `twitter_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `website_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blog_profile`
--

INSERT INTO `blog_profile` (`id`, `bio`, `user_id`, `facebook_url`, `instagram_url`, `pinterest_url`, `profile_pic`, `twitter_url`, `website_url`) VALUES
(1, 'Hello!\r\nI\'m Emmanuel Ilunga\r\nI\'m a freelance designer with a focus on web design and development, branding, and visual storytelling.', 1, NULL, NULL, NULL, 'images/profile/pexels-casnafu-31528802.jpg', NULL, 'http://127.0.0.1:5500/index.html'),
(2, 'Hi!\r\nMy name is Christelle\r\nI\'m a FullStack Software Engineer (React, NextJs, Flutter, Python, Javascript) ! Also passionate about AR, BlockChain and Google products.', 2, NULL, NULL, NULL, 'images/profile/pexels-ifeyinkastudios-29852807.jpg', NULL, NULL),
(3, 'Paul is a leader in conversion rate optimisation and user experience design thinking. He has over 25 years experience', 6, NULL, NULL, NULL, 'images/profile/pexels-pixabay-247124.jpg', NULL, NULL),
(4, 'Hello i\'m David', 7, NULL, NULL, NULL, '', NULL, NULL),
(5, '宇泽', 9, NULL, NULL, NULL, '', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext COLLATE utf8mb4_unicode_ci,
  `object_repr` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_flag` smallint UNSIGNED NOT NULL,
  `change_message` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6` (`user_id`)
) ;

--
-- Dumping data for table `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2025-12-17 13:36:28.693170', '2', 'christmonymode', 2, '[{\"changed\": {\"fields\": [\"password\"]}}]', 4, 1),
(2, '2025-12-17 13:40:59.531408', '5', 'helena0412', 2, '[{\"changed\": {\"fields\": [\"Staff status\"]}}]', 4, 1),
(3, '2025-12-17 13:51:48.980668', '1', 'Firsts group', 1, '[{\"added\": {}}]', 2, 1),
(4, '2025-12-17 13:54:53.831363', '2', 'christmonymode', 2, '[{\"changed\": {\"fields\": [\"Bio\"]}}]', 10, 1),
(5, '2025-12-17 13:55:21.759983', '1', 'emmaIlu', 2, '[{\"changed\": {\"fields\": [\"Bio\"]}}]', 10, 1),
(6, '2025-12-17 14:25:20.819728', '3', 'helena0412', 1, '[{\"added\": {}}]', 10, 1),
(7, '2025-12-20 05:25:55.630152', '4', 'jonavid', 1, '[{\"added\": {}}]', 10, 1),
(8, '2025-12-20 07:57:19.326134', '3', 'Enjoy | christmonymode', 3, '', 9, 2);

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(2, 'auth', 'group'),
(3, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session'),
(7, 'blog', 'category'),
(8, 'blog', 'comment'),
(9, 'blog', 'post'),
(10, 'blog', 'profile');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-12-14 15:57:19.946582'),
(2, 'auth', '0001_initial', '2025-12-14 15:57:20.648428'),
(3, 'admin', '0001_initial', '2025-12-14 15:57:20.841463'),
(4, 'admin', '0002_logentry_remove_auto_add', '2025-12-14 15:57:20.846947'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2025-12-14 15:57:20.850765'),
(6, 'contenttypes', '0002_remove_content_type_name', '2025-12-14 15:57:20.929209'),
(7, 'auth', '0002_alter_permission_name_max_length', '2025-12-14 15:57:20.973360'),
(8, 'auth', '0003_alter_user_email_max_length', '2025-12-14 15:57:21.022790'),
(9, 'auth', '0004_alter_user_username_opts', '2025-12-14 15:57:21.027301'),
(10, 'auth', '0005_alter_user_last_login_null', '2025-12-14 15:57:21.065300'),
(11, 'auth', '0006_require_contenttypes_0002', '2025-12-14 15:57:21.067562'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2025-12-14 15:57:21.072575'),
(13, 'auth', '0008_alter_user_username_max_length', '2025-12-14 15:57:21.113886'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2025-12-14 15:57:21.154213'),
(15, 'auth', '0010_alter_group_name_max_length', '2025-12-14 15:57:21.199058'),
(16, 'auth', '0011_update_proxy_permissions', '2025-12-14 15:57:21.204845'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2025-12-14 15:57:21.243176'),
(18, 'blog', '0001_initial', '2025-12-14 15:57:21.325515'),
(19, 'blog', '0002_post_title_tag', '2025-12-14 15:57:21.381775'),
(20, 'blog', '0003_auto_20210831_0630', '2025-12-14 15:57:21.463920'),
(21, 'blog', '0004_auto_20210831_0733', '2025-12-14 15:57:21.529992'),
(22, 'blog', '0005_post_likes', '2025-12-14 15:57:21.722872'),
(23, 'blog', '0006_alter_post_body', '2025-12-14 15:57:21.766395'),
(24, 'blog', '0007_post_snippet', '2025-12-14 15:57:21.824743'),
(25, 'blog', '0008_auto_20210907_0703', '2025-12-14 15:57:21.874532'),
(26, 'blog', '0009_profile', '2025-12-14 15:57:21.932914'),
(27, 'blog', '0010_auto_20210907_0757', '2025-12-14 15:57:22.202447'),
(28, 'blog', '0011_comment', '2025-12-14 15:57:22.299717'),
(29, 'sessions', '0001_initial', '2025-12-14 15:57:22.348127');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('7i4vnunn6jnxhlm2ufutv7d7n4bxzm3w', '.eJxVjDsOwjAQBe_iGlm2179Q0nMGa9cfHEC2FCcV4u4QKQW0b2beiwXc1hq2kZcwJ3Zmhp1-N8L4yG0H6Y7t1nnsbV1m4rvCDzr4taf8vBzu30HFUb81CIUalE8ZrCKYYJK-2CRU9JCLpaiFlOBi0hKNMYWKcpGyFF6QcQrZ-wPGBDdc:1vVro8:W4UanlZ2U6NLA4-inllCbUTYpo2arghGLiS7PfJkp8g', '2025-12-31 13:43:12.861481'),
('phyep3mno2q8lm6ynkkljh6ljamokgas', '.eJxVjMsOwiAURP-FtSE8Li-X7vsNBC4gVQNJaVfGf7dNutDlzDkzb-LDtla_jbz4OZErkeTy28WAz9wOkB6h3TvF3tZljvRQ6EkHnXrKr9vp_h3UMOq-ZhDAFsUUdwJAWo7RaiVi3DPnJWE2VsUkjEMHwJzROgtuLBZkjBlJPl-xiDaH:1vVPYn:t9ua6gpLUJGiwB-wEgzxodeWF9DGZZoP03zQDVcELq8', '2025-12-30 07:33:29.101120'),
('oc8clrzcgyqd6374wy5u6fompv5fhkih', '.eJxVjMsOwiAURP-FtSE8Li-X7vsNBC4gVQNJaVfGf7dNutDlzDkzb-LDtla_jbz4OZErkeTy28WAz9wOkB6h3TvF3tZljvRQ6EkHnXrKr9vp_h3UMOq-ZhDAFsUUdwJAWo7RaiVi3DPnJWE2VsUkjEMHwJzROgtuLBZkjBlJPl-xiDaH:1vVQ0v:Qam96Ni84n8iWYqHlFx3uMiNT34XIo8T7yS9K0XroV4', '2025-12-30 08:02:33.685233'),
('qdykkmwzpz9skwda2xkh6kja8740qj3p', '.eJxVjMsOwiAQRf-FtSG8EZfu-w1kBgapGkhKuzL-uzbpQrf3nHNfLMK21rgNWuKc2YUZdvrdENKD2g7yHdqt89TbuszId4UfdPCpZ3peD_fvoMKo39olqb11UCigRHVOAS0JjRKKMskqqxzp4sBqJ4K0WWYFPgiPqMkon9n7A9_cN5c:1vVQ3i:8Zn52BZU298gF7vSXqP6T8mGsdb3ZAvQY_rgqOsUCfs', '2025-12-30 08:05:26.943520'),
('sd152xr30nmz0lj8nrtrnzxn7dsxfhj5', '.eJxVjMsOwiAQRf-FtSG8EZfu-w1kBgapGkhKuzL-uzbpQrf3nHNfLMK21rgNWuKc2YUZdvrdENKD2g7yHdqt89TbuszId4UfdPCpZ3peD_fvoMKo39olqb11UCigRHVOAS0JjRKKMskqqxzp4sBqJ4K0WWYFPgiPqMkon9n7A9_cN5c:1vVQ4L:1nWo6qwInNgBBak3-Ybobd_jgLejmSIn6oRGDYGpQfE', '2025-12-30 08:06:05.001311'),
('tqqetkb1z2777nf8301l67m5mtce5pey', '.eJxVjDsOwjAQBe_iGlm2179Q0nMGa9cfHEC2FCcV4u4QKQW0b2beiwXc1hq2kZcwJ3Zmhp1-N8L4yG0H6Y7t1nnsbV1m4rvCDzr4taf8vBzu30HFUb81CIUalE8ZrCKYYJK-2CRU9JCLpaiFlOBi0hKNMYWKcpGyFF6QcQrZ-wPGBDdc:1vVrk5:eCKoP-AkzrcdbpM3lslLJIp1xXCA3r1jho4Wur6Oqo8', '2025-12-31 13:39:01.866425'),
('phx96fwydrt6of075rgk71gwp9ntzp1g', '.eJxVjDsOwjAQBe_iGln-ZYMp6TmDtWuvcQDZUpxUiLuTSCmgnZn33iLgupSwdp7DlMRFaHH6ZYTxyXUX6YH13mRsdZknknsiD9vlrSV-XY_276BgL9salDeerc8JiIE0qiEzGKWYXDx7y9rkTMxOAYzODdoToIUxWdyQSuLzBeKoN6A:1vVsO8:dOcRd30SLbe8N9W46VsWE1_s8RU7LpSFQVjNqdOD6wk', '2025-12-31 14:20:24.231882'),
('qgj26yez709r3qcyv9q39jya4z1jheqo', '.eJxVjEsOwjAMBe-SNYrSNK4NS_Y9Q-XEDi2gROpnhbg7VOoCtm9m3ssMvK3jsC06D5OYi_Hm9LtFTg8tO5A7l1u1qZZ1nqLdFXvQxfZV9Hk93L-DkZfxW2N2iAQRc26iQ3KSAwT2bYsKLNIxSUtKsdPQMKgCAiEEguT17Brz_gDfIzeO:1vVtL6:mjnReD75v2vmGW8LBK1BGqdaxW9Ka072OHmDeWwO7qo', '2025-12-31 15:21:20.619500'),
('zaw6ku1lig8g7x6hdtowck8i9uzr9p7i', '.eJxVjEsOwjAMBe-SNYrSNK4NS_Y9Q-XEDi2gROpnhbg7VOoCtm9m3ssMvK3jsC06D5OYi_Hm9LtFTg8tO5A7l1u1qZZ1nqLdFXvQxfZV9Hk93L-DkZfxW2N2iAQRc26iQ3KSAwT2bYsKLNIxSUtKsdPQMKgCAiEEguT17Brz_gDfIzeO:1vWQD3:al7DXbH8F3YIiKnl2OET-64d8xHocZQRjSwvPc97muQ', '2026-01-02 02:27:13.252760'),
('thss3xi1yr0vuzl5vdbqnlvganld9u1u', '.eJxVjDsOwjAQBe_iGln-ZYMp6TmDtWuvcQDZUpxUiLuTSCmgnZn33iLgupSwdp7DlMRFaHH6ZYTxyXUX6YH13mRsdZknknsiD9vlrSV-XY_276BgL9salDeerc8JiIE0qiEzGKWYXDx7y9rkTMxOAYzODdoToIUxWdyQSuLzBeKoN6A:1vWpPZ:E_UyY4nWlrzH-EqUS1Rvz_ItHh1FxRAqRmx65gpcGow', '2026-01-03 05:21:49.688163'),
('d1nkpfra2yafmadyqhegf8ki8mfclx8z', '.eJxVjDsOwjAQBe_iGln-ZYMp6TmDtWuvcQDZUpxUiLuTSCmgnZn33iLgupSwdp7DlMRFaHH6ZYTxyXUX6YH13mRsdZknknsiD9vlrSV-XY_276BgL9salDeerc8JiIE0qiEzGKWYXDx7y9rkTMxOAYzODdoToIUxWdyQSuLzBeKoN6A:1vWpsF:5iBd3dm_P-gKyv5wFipR2bum9ykTP7cQsgRS4a9l0j4', '2026-01-03 05:51:27.999626'),
('494y3og4xwvgprmg7yfzubz4ddet5dkp', '.eJxVjMsOwiAUBf-FtSFU4AZcuvcbCNyHVA1NSrtq_Hdt0oVuz8ycTaW8LjWtnec0krqooE6_W8n45LYDeuR2nzRObZnHondFH7Tr20T8uh7u30HNvX5rRCseJQ7OU2FvwEDg6G2wEJGloEcDjgKwWBkcGhGIACEShGLcWb0_90k3_Q:1vWpsh:2sweh_0_LWFZD4lkGAfYHSQ4qnmmUfmWdLpK7Vx1lA4', '2026-01-03 05:51:55.404052'),
('0u3y09i6y43uc319zxsu0zoge5q9ch98', '.eJxVjEsOwjAMBe-SNYrSNK4NS_Y9Q-XEDi2gROpnhbg7VOoCtm9m3ssMvK3jsC06D5OYi_Hm9LtFTg8tO5A7l1u1qZZ1nqLdFXvQxfZV9Hk93L-DkZfxW2N2iAQRc26iQ3KSAwT2bYsKLNIxSUtKsdPQMKgCAiEEguT17Brz_gDfIzeO:1vWrpH:6UrpU0ktXD-ykuPFLWyLW-DSJ-cC0T5rzzV8QTzeegE', '2026-01-03 07:56:31.772964'),
('53gnogu2mt8b0wxrak1m09ganc8m57jf', '.eJxVjMsOwiAQAP-FsyFbQB4evfsNzS4LUjWQlPZk_HdD0oNeZybzFjPuW5n3ntZ5YXERE4jTLySMz1SH4QfWe5Ox1W1dSI5EHrbLW-P0uh7t36BgL-PrgoIA5F3O2ljKyMYli2AZU9DMFK3GRKAseOtZB6enEKJRpEGdnfh8AQYyN6g:1vWsF7:CUGQCG2rDRwhtZVWChAqhqW7_B3IgA_DQe0xiu14hWc', '2026-01-03 08:23:13.923834'),
('q1y0rxnzneg2hcf4wx40i5xbpeuupuhn', '.eJxVjEsOwjAMBe-SNYrSNK4NS_Y9Q-XEDi2gROpnhbg7VOoCtm9m3ssMvK3jsC06D5OYi_Hm9LtFTg8tO5A7l1u1qZZ1nqLdFXvQxfZV9Hk93L-DkZfxW2N2iAQRc26iQ3KSAwT2bYsKLNIxSUtKsdPQMKgCAiEEguT17Brz_gDfIzeO:1vWs02:1IN8QdTGf1ViaN1LZHQ-Sfmtgj1FIimPs66ir7vd5bU', '2026-01-03 08:07:38.332640');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
