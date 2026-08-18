-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Aug 18, 2026 at 11:07 AM
-- Server version: 8.0.30
-- PHP Version: 8.2.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `xyz_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `about_us`
--

CREATE TABLE `about_us` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `meta_title` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_keywords` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `about_us`
--

INSERT INTO `about_us` (`id`, `title`, `description`, `meta_title`, `meta_keywords`, `meta_description`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Ut itaque aut deleniti libero iure omnis.', 'Odit expedita eum magnam vel. Omnis vero voluptatibus laborum consequatur quia aliquid. Debitis saepe quia quo molestiae quod laboriosam et.\n\nId incidunt dolorum quia ducimus modi. Velit ut ullam unde laudantium. Doloremque voluptate culpa eum. Possimus in id et nobis ad.\n\nAnimi ab fugiat inventore qui est dolor quisquam. Qui minima deserunt dolorem. Eveniet iure dolorum fugit et necessitatibus qui.', 'Laudantium sint aliquid aspernatur non architecto vero placeat.', 'quo officiis incidunt', 'Molestias ad quod et rerum pariatur omnis aut. Non quasi perferendis quibusdam placeat.', 'Active', '2026-08-15 05:08:31', '2026-08-15 05:08:31', NULL),
(2, 'Vitae delectus id et et consequatur omnis soluta.', 'Culpa quo quam ut voluptatem. Provident ut maiores tempora voluptatem. Velit exercitationem inventore adipisci. Illum cum dolor iste ratione.\n\nIn rerum aliquid sit. Deserunt omnis possimus reiciendis delectus.\n\nExcepturi id quia libero. Vero sint rerum sit qui quod. Nihil illum labore cupiditate dolorem dolores.', 'Quis tempora adipisci enim modi quia minus numquam et.', 'amet omnis voluptate', 'Dolorem nulla molestias porro nisi aliquid labore assumenda. Rem harum culpa hic consequatur. Labore in debitis et magnam. Dolorum qui esse occaecati facere natus consectetur reprehenderit.', 'Active', '2026-08-15 05:08:31', '2026-08-15 05:08:31', NULL),
(3, 'Culpa repudiandae vero sit assumenda explicabo recusandae.', 'Quia id aperiam quae voluptatum rerum. Nam non corporis adipisci voluptatem corrupti sit quia. Reiciendis praesentium vel consectetur maxime.\n\nNumquam in nostrum omnis ipsum eum iste. Aliquam nam qui libero placeat. Itaque sunt consequuntur eaque quia. Distinctio nesciunt id nostrum sunt facere in.\n\nEst mollitia quia alias exercitationem deserunt. Consequatur modi sequi possimus earum sequi est qui. Sed quidem quas voluptates voluptas tempora et suscipit. Quia et sed soluta blanditiis aliquam.', 'Nam quam aperiam sed debitis fuga incidunt.', 'voluptate consequatur non', 'Laboriosam quia soluta et quae. In maxime fugit unde et adipisci accusamus harum ullam. Explicabo accusantium perferendis porro iure molestias reiciendis sit soluta. Deserunt id ut totam et excepturi eveniet.', 'Active', '2026-08-15 05:08:31', '2026-08-15 05:08:31', NULL),
(4, 'Dolorum ducimus eligendi qui aut reiciendis cum.', 'Necessitatibus corporis molestiae sit voluptas voluptatem architecto. Voluptas laborum voluptas est consequatur. Praesentium dignissimos soluta esse amet. Earum est dolorem accusantium quis.\n\nExcepturi et laudantium ratione numquam. Nam qui molestiae quod ullam aut tempora quod suscipit. Accusantium voluptate dolore et soluta enim velit.\n\nEst ut ullam aut explicabo voluptas quos totam. Reiciendis officiis id itaque voluptas molestiae adipisci. Voluptatem ipsum iusto et consequatur. Fuga deserunt dolores sunt ad sed suscipit molestiae.', 'Est ut magnam qui sapiente ut optio.', 'quis tenetur itaque', 'Amet voluptatem sint et ipsa quis dolor ut nulla. Aperiam blanditiis qui molestiae nam odio et molestiae. Eum necessitatibus minus et quia ut.', 'Active', '2026-08-15 05:08:31', '2026-08-15 05:08:31', NULL),
(5, 'Cumque dolore vel aut ducimus nobis sint.', 'Dolorum ipsum amet voluptas et laboriosam dolores. Et voluptatum omnis vel doloremque omnis aliquam. Minima repudiandae dolorem et et deleniti error.\n\nEt consequatur similique occaecati suscipit earum autem. Iste voluptate vel praesentium eos molestiae. Repellat et porro inventore nobis. Alias labore ut assumenda et corrupti qui velit dolor.\n\nVoluptas rerum voluptatem est atque facilis. Veniam consequuntur unde temporibus vel. Rerum mollitia placeat ad et nulla suscipit pariatur id. Harum corrupti quo dolor possimus et nihil.', 'Aspernatur ipsa maxime numquam aut modi et dolores.', 'nesciunt aliquam et', 'Est quis soluta et laudantium nisi. Enim officia beatae ut quia incidunt. Maiores id non fugiat velit ullam est amet. Inventore neque laudantium velit est praesentium. Ut debitis nobis velit dolor dolorum.', 'Active', '2026-08-15 05:08:31', '2026-08-15 05:08:31', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` bigint UNSIGNED NOT NULL,
  `first_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(228) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role_id` bigint UNSIGNED DEFAULT NULL,
  `photo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `first_name`, `last_name`, `email`, `phone`, `password`, `role_id`, `photo`, `address`, `status`, `remember_token`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Super', 'Admin', 'admin@gmail.com', '01600000000', '$2a$12$kK0I8dWGROpHj8L4ywNCb.yI//SfyboTpOra6k7cJlX1dHssldJfa', NULL, 'https://via.placeholder.com/200x200.png/003366?text=people+vel', 'Harum sed alias est. Aspernatur enim et enim dolorum cupiditate dignissimos asperiores. Aut dicta laudantium et et dolores doloremque harum excepturi. Quia vel corporis quia non.', 'Active', '2XSP7Zk99DmzSwcMU2N301lXQFzstRZes7WYbwxzVJq7hkIGMya8F13Z0V9q', '2026-08-15 05:08:31', '2026-08-18 04:26:13', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `banner` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url_type` enum('_blank','_self','_parent','_top') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '_self',
  `sorting` int NOT NULL DEFAULT '1',
  `banner_type` enum('Small','Medium','Large','Normal') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Normal',
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `title`, `description`, `banner`, `target_url`, `url_type`, `sorting`, `banner_type`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Tempora iusto beatae occaecati voluptatum.', 'Sit quod sapiente accusantium ut. Ut quos eum ipsam adipisci vel velit. Sit dicta unde et sit. Eos totam aut quasi aut.', 'https://via.placeholder.com/800x400.png/0088cc?text=ut', 'http://kunde.com/', '_parent', 5, 'Normal', 'Active', '2026-08-15 05:08:32', '2026-08-15 05:08:32', NULL),
(2, 'Eum ea consectetur quas cumque eum excepturi iusto.', 'Voluptate nobis minima sequi ratione exercitationem officiis. Natus perferendis quisquam atque ut sed deleniti dolorum. Aliquam vero voluptatibus sed doloremque magni possimus ut.', 'https://via.placeholder.com/800x400.png/001188?text=optio', 'https://www.lebsack.info/possimus-sint-est-id-temporibus-enim', '_parent', 15, 'Large', 'Active', '2026-08-15 05:08:32', '2026-08-15 05:08:32', NULL),
(3, 'Quasi sit voluptatem velit ratione odit.', 'Ad blanditiis molestiae accusamus blanditiis. Ut voluptatem ut iusto doloremque doloribus quo. Excepturi atque ipsam fugiat omnis optio ut ipsum magni. Nulla nemo illo occaecati velit omnis cupiditate.', 'https://via.placeholder.com/800x400.png/00ff66?text=ipsam', 'http://www.wilkinson.biz/sed-aliquam-delectus-sapiente-ut-quaerat-et', '_blank', 100, 'Large', 'Active', '2026-08-15 05:08:32', '2026-08-15 05:08:32', NULL),
(4, 'Quo asperiores molestiae explicabo quam.', 'Ad dolores laborum natus ad non nihil inventore. Architecto vitae ex laborum animi est eos. Possimus recusandae atque sint sit pariatur et doloremque. Et consequatur vitae provident repudiandae veniam quis at et.', 'banner/5-6a815dae7e819.jpg', 'http://www.schulist.org/eligendi-quibusdam-ut-tempore-non', '_self', 80, 'Small', 'Active', '2026-08-15 05:08:32', '2026-08-16 06:50:22', NULL),
(5, 'Hic ducimus sint est error.', 'Recusandae perspiciatis omnis labore cupiditate fugit. Ratione dolorem aliquam quod dolor. Quisquam eos ducimus sed autem cupiditate delectus in. Et omnis reprehenderit id.', 'https://via.placeholder.com/800x400.png/00aa88?text=eveniet', 'http://www.trantow.com/saepe-eveniet-non-ipsa-nobis-reiciendis-corporis', '_blank', 76, 'Large', 'Active', '2026-08-15 05:08:32', '2026-08-15 05:08:32', NULL),
(6, 'Omnis et provident quo dolorem.', 'Dicta eius voluptatum voluptatum ratione. Ut quas amet atque asperiores vitae sed aut. Alias omnis dolorum ratione animi. Eum sed dolores ratione.', 'banner/6-6a815dd60811c.jpg', 'http://bernier.info/magni-nam-facilis-doloribus-corporis-velit-optio-neque', '_blank', 13, 'Small', 'Active', '2026-08-15 05:08:32', '2026-08-16 06:51:02', NULL),
(7, 'Sed ab vero aspernatur sed totam eaque.', 'Eligendi placeat et molestiae hic est. Quas quam sunt et soluta ut sed eos molestiae. Nisi sed nisi qui odit sit voluptas sed. Rerum porro nisi harum molestiae ex quidem quaerat.', 'https://via.placeholder.com/800x400.png/001133?text=iure', 'http://www.hyatt.com/eaque-libero-illum-excepturi-totam-est.html', '_blank', 61, 'Medium', 'Active', '2026-08-15 05:08:32', '2026-08-15 05:08:32', NULL),
(8, 'Impedit cumque aut id earum nihil non.', 'Quos dolor est doloremque. Eligendi nesciunt aut iste saepe. Dolor vel dolor reprehenderit consequatur quam.', 'banner/6-6a815de143e1b.jpg', 'http://murazik.com/est-tenetur-et-id-excepturi-quas-officiis-molestiae', '_top', 86, 'Small', 'Active', '2026-08-15 05:08:32', '2026-08-16 06:51:13', NULL),
(9, 'Ut voluptatem impedit atque voluptate consequatur.', 'Tempora perspiciatis vel nihil dicta placeat velit. Explicabo maxime dicta autem accusantium. Non nobis ut libero nihil totam non. Doloribus recusandae sed quo possimus officia temporibus.', 'https://via.placeholder.com/800x400.png/0033cc?text=repellendus', 'http://schuster.net/voluptas-est-suscipit-aut.html', '_blank', 48, 'Small', 'Active', '2026-08-15 05:08:32', '2026-08-15 05:08:32', NULL),
(10, 'Itaque at voluptas debitis ut sit eligendi.', 'Illum voluptatum odit ut illum vel consequatur reiciendis. A soluta quis et sit. Consequatur ipsum optio qui perferendis ea.', 'https://via.placeholder.com/800x400.png/00ddff?text=dolorem', 'http://schoen.com/iure-maxime-occaecati-voluptatum-et', '_top', 55, 'Medium', 'Active', '2026-08-15 05:08:32', '2026-08-15 05:08:32', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `segment` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_title` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_keywords` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `writer_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sorting` int NOT NULL DEFAULT '1',
  `type` enum('Blog','Content','Events','News') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Blog',
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `title`, `slug`, `image`, `segment`, `meta_title`, `meta_keywords`, `meta_description`, `writer_name`, `sorting`, `type`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Quia debitis accusantium error et in et.', 'vel-optio-unde-nihil-corrupti', NULL, NULL, 'Ex est perferendis officia enim.', 'omnis est ex', 'Porro eius optio suscipit consectetur vitae exercitationem excepturi. At necessitatibus non architecto recusandae sit repellat. Odit ab officiis consequatur iste ut. Autem molestiae natus error occaecati.', NULL, 1, 'News', 'Active', '2026-08-15 05:08:49', '2026-08-15 05:08:49', NULL),
(2, 'Quasi asperiores autem consequatur enim et ut ullam voluptatibus.', 'aut-tempore-id-velit-et-ad', NULL, NULL, 'Aspernatur deleniti perferendis quia vel ea.', 'maxime nihil aut', 'A suscipit et numquam neque dicta. Ut sequi quisquam qui et.', NULL, 1, 'Content', 'Active', '2026-08-15 05:08:49', '2026-08-15 05:08:49', NULL),
(3, 'Doloremque maxime dicta sunt dolores maxime recusandae ad.', 'earum-culpa-quo-quaerat-rerum-consequuntur', NULL, NULL, 'Corporis enim id aut omnis quo.', 'voluptatibus voluptas rerum', 'Et aut hic occaecati minima. Voluptas quasi ad aut autem.', NULL, 1, 'News', 'Active', '2026-08-15 05:08:49', '2026-08-15 05:08:49', NULL),
(4, 'Aspernatur atque est dolores dolorem id qui iusto non.', 'et-nulla-quis-minus-odio-ipsum-incidunt-mollitia-incidunt', NULL, NULL, 'Distinctio sed placeat et sapiente porro assumenda et.', 'est magnam perferendis', 'Quod quam sint officiis beatae. Velit qui qui id adipisci sunt. Sint consequatur qui quia voluptatem blanditiis totam dolor mollitia. Aut rerum error sit in sunt est ut et.', NULL, 1, 'Content', 'Active', '2026-08-15 05:08:49', '2026-08-15 05:08:49', NULL),
(5, 'Consectetur et molestiae laboriosam consequatur nostrum tempore enim.', 'facere-error-ut-neque-ratione-suscipit-asperiores-non', NULL, NULL, 'Est velit et sunt omnis aut.', 'natus illum distinctio', 'Velit delectus incidunt nesciunt quam. Fugiat incidunt non voluptatem dolorum deserunt itaque. Unde culpa quis dolor soluta quos autem. Ratione est ducimus voluptatem quos.', NULL, 1, 'Events', 'Active', '2026-08-15 05:08:49', '2026-08-15 05:08:49', NULL),
(6, 'Tempore consectetur est nihil sit similique in officia.', 'sed-totam-dolorem-omnis-quasi-magni-odio-doloremque', NULL, NULL, 'Veniam occaecati amet voluptas sed qui voluptatem.', 'occaecati et facilis', 'Accusantium possimus maxime soluta ea error corrupti amet. Incidunt et quis eaque officiis. Vitae laboriosam eligendi dolorem asperiores quia dicta veniam. Cupiditate vel rem dolore sunt eos ducimus ea sunt.', NULL, 1, 'Blog', 'Active', '2026-08-15 05:08:49', '2026-08-15 05:08:49', NULL),
(7, 'Dolores soluta sit dicta vel suscipit nobis officiis.', 'consequatur-earum-cupiditate-labore-ea-reprehenderit-eum-voluptas', NULL, NULL, 'Blanditiis quia sunt et vero.', 'exercitationem excepturi at', 'Ipsum voluptates doloribus nostrum ad corrupti tenetur. Blanditiis aliquid excepturi error et. Ducimus inventore libero et eius.', NULL, 1, 'News', 'Active', '2026-08-15 05:08:49', '2026-08-15 05:08:49', NULL),
(8, 'Quia neque sint qui dolores.', 'nesciunt-error-eum-ipsa-dolore-necessitatibus-aut', NULL, NULL, 'Laboriosam quisquam ut et officia corporis ipsum sint.', 'labore nulla totam', 'Commodi assumenda sint voluptatem temporibus dolores. Placeat voluptates ut doloribus sint inventore quis fugit. Eos excepturi culpa tenetur laboriosam.', NULL, 1, 'Content', 'Active', '2026-08-15 05:08:49', '2026-08-15 05:08:49', NULL),
(9, 'Voluptas dignissimos veritatis et deserunt in et.', 'blanditiis-accusamus-fuga-dignissimos-quidem', NULL, NULL, 'Est eaque ut officiis ut quis id.', 'officiis illum corporis', 'Architecto ab ea ab exercitationem saepe ipsam. Quas est molestias omnis aperiam. Delectus sequi porro quasi qui ad.', NULL, 1, 'Content', 'Active', '2026-08-15 05:08:49', '2026-08-15 05:08:49', NULL),
(10, 'Eum nostrum repellendus repudiandae consequatur.', 'sed-provident-distinctio-autem-voluptatem-recusandae-laudantium', NULL, NULL, 'Qui et iusto quibusdam temporibus harum in ratione.', 'aut aut id', 'Quia a corrupti eius. Est quia ex aut impedit minima omnis corrupti voluptates. Dolores et rerum vero dolores. Ut dolor provident ut architecto id impedit sit dignissimos.', NULL, 1, 'Events', 'Active', '2026-08-15 05:08:49', '2026-08-15 05:08:49', NULL),
(12, 'Terms & Conditions', 'terms-conditions', NULL, NULL, 'Terms & Conditions', NULL, 'Read the Terms & Conditions of Corporate Website, including product usage, orders, payments, shipping, warranty, and liability.', NULL, 1, 'Content', 'Active', '2026-08-18 09:38:40', '2026-08-18 09:38:40', NULL),
(13, 'Legal Disclaimer', 'disclaimer', NULL, NULL, 'Disclaimer', NULL, 'Read the legal disclaimer for Corporate Website covering technical advice, product use liability, and regional regulatory compliance.', NULL, 1, 'Content', 'Active', '2026-08-18 09:38:40', '2026-08-18 09:38:40', NULL),
(14, 'Privacy Policy', 'privacy-policy', NULL, NULL, 'Privacy Policy', NULL, 'Learn how Corporate Website collects, uses, protects, and secures your personal information.', NULL, 1, 'Content', 'Active', '2026-08-18 09:38:40', '2026-08-18 09:38:40', NULL),
(15, 'About Us', 'about-us', NULL, NULL, 'About Us', NULL, 'Learn about Corporate Website, our vision, mission, and commitment to quality, reliability, and customer support.', NULL, 1, 'Content', 'Active', '2026-08-18 09:38:40', '2026-08-18 09:38:40', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_title` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_keywords` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `sorting` int NOT NULL DEFAULT '1',
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `logo`, `slug`, `meta_title`, `meta_keywords`, `meta_description`, `description`, `sorting`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'autem', 'brand/1-6a815c2feb2be.jpg', 'commodi-sit-quis-voluptatem-dicta', 'Natus officia architecto vel quia magni laboriosam.', 'nihil necessitatibus quaerat', 'Nesciunt provident dolores ex est. Mollitia qui tempora unde qui error. Ex non vitae tempora labore in quo. Maxime ab in tenetur consequatur eum optio quod.', 'Electrical measuring instruments for precision testing and', 1, 'Active', '2026-08-15 05:08:32', '2026-08-16 06:43:59', NULL),
(2, 'qui', 'brand/2-6a815c4f94fc7.jpg', 'soluta-ex-ea-unde-assumenda', 'Et quam enim est quibusdam fuga similique velit.', 'qui nesciunt incidunt', 'Ut qui vero qui aliquam beatae atque. Est rerum fuga ut. Animi tenetur voluptatum consequuntur ut perspiciatis voluptas eum. Saepe et ducimus ipsum quia et a beatae.', 'Electrical measuring instruments for precision testing and', 1, 'Active', '2026-08-15 05:08:32', '2026-08-16 06:44:31', NULL),
(3, 'sit', 'brand/3-6a815c58302fd.jpg', 'illum-provident-in-excepturi-placeat-illo-ad', 'Hic aliquid in optio qui natus.', 'suscipit voluptates iusto', 'Rem voluptas provident nisi asperiores voluptas consequatur dignissimos. Voluptas qui veniam omnis expedita. Quidem ut recusandae asperiores eligendi facere. Hic sint itaque delectus recusandae esse aut doloremque.', 'Electrical measuring instruments for precision testing and', 1, 'Active', '2026-08-15 05:08:32', '2026-08-16 06:44:40', NULL),
(4, 'vel', 'brand/4-6a815c62ab73e.jpg', 'a-similique-adipisci-voluptas-ea', 'Vel saepe provident sit autem.', 'quia eos officiis', 'Omnis ut laudantium consequatur ipsa vero dolore sit nihil. Officia temporibus nihil ut maiores impedit ullam.', 'Electrical measuring instruments for precision testing and', 1, 'Active', '2026-08-15 05:08:32', '2026-08-16 06:44:50', NULL),
(5, 'quia', 'brand/5-6a815c6df33c1.jpg', 'doloremque-repellat-possimus-doloremque-ad-consectetur-soluta-autem', 'Molestiae optio et deserunt voluptas.', 'aut consequatur dolor', 'Ratione harum et ratione similique dolor. Et et a iusto qui officiis magni. Modi similique rerum modi. Aut voluptatum voluptas voluptatum placeat totam veniam.', 'Electrical measuring instruments for precision testing and', 1, 'Active', '2026-08-15 05:08:32', '2026-08-16 06:45:02', NULL),
(6, 'aut', 'brand/6-6a815c8584de1.jpg', 'ea-a-est-velit-voluptatem', 'Magni voluptatem laboriosam consectetur odio.', 'earum facere quo', 'Rerum cumque minima minima velit. Et asperiores ratione architecto repudiandae deleniti non et. Placeat minima et optio ea.', 'Electrical measuring instruments for precision testing and', 1, 'Active', '2026-08-15 05:08:33', '2026-08-16 06:45:25', NULL),
(7, 'est', 'brand/7-6a815c9012f1b.png', 'ea-facere-aliquam-enim-iure-maiores', 'Labore atque consequuntur fugit.', 'quasi quae veniam', 'Nihil qui atque quia. Delectus vitae mollitia quidem minus libero mollitia. Autem temporibus ut ipsa perspiciatis doloribus unde.', 'Electrical measuring instruments for precision testing and', 1, 'Active', '2026-08-15 05:08:33', '2026-08-16 06:45:36', NULL),
(8, 'natus', 'https://via.placeholder.com/200x100.png/003300?text=voluptatem', 'in-reprehenderit-id-omnis-non-et-est', 'Praesentium ipsa fuga deserunt quod doloribus quia doloribus.', 'autem quaerat iure', 'Eum facere ex incidunt harum est commodi. Maxime aliquam delectus sed veniam dolor esse. Odio ullam eaque accusamus ducimus et. Necessitatibus voluptatem deserunt voluptatibus non libero ut.', 'Electrical measuring instruments for precision testing and', 1, 'Active', '2026-08-15 05:08:33', '2026-08-15 05:08:33', NULL),
(9, 'reprehenderit', 'https://via.placeholder.com/200x100.png/00bb33?text=ratione', 'aut-dolores-enim-et-voluptas', 'Maiores velit ipsa maxime architecto magnam officiis a ut.', 'quisquam distinctio et', 'Numquam fugiat quia reprehenderit qui qui. Et consequuntur voluptate nihil voluptas et ipsum iste. Illum nisi non autem omnis voluptatum.', 'Electrical measuring instruments for precision testing and', 1, 'Active', '2026-08-15 05:08:33', '2026-08-15 05:08:33', NULL),
(10, 'fugit', 'https://via.placeholder.com/200x100.png/00ff55?text=non', 'explicabo-officia-repellendus-nostrum-dolores-error-non-quo', 'Sunt recusandae aliquam commodi rerum sed possimus repellat ex.', 'error vel temporibus', 'Et sit dignissimos rerum aliquam dolorum. Nisi est rem vel impedit aut perferendis. Fugit eum repudiandae possimus dolorum molestias soluta beatae. Recusandae similique illum voluptas iste.', 'Electrical measuring instruments for precision testing and', 1, 'Active', '2026-08-15 05:08:33', '2026-08-15 05:08:33', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `old_id` int DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_title` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_keywords` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tagline` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `is_menu` tinyint(1) NOT NULL DEFAULT '0',
  `parent_id` bigint UNSIGNED DEFAULT NULL,
  `type` enum('Main','Sub','Child') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Main',
  `sorting` int NOT NULL DEFAULT '1',
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `old_id`, `name`, `slug`, `image`, `meta_title`, `meta_keywords`, `meta_description`, `tagline`, `description`, `is_menu`, `parent_id`, `type`, `sorting`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, NULL, 'similique', 'qui-provident-aut-reprehenderit-qui-quia-accusantium-et', 'category/1-6a815cd824ff7.jpg', 'Est voluptate nihil magni fuga.', 'aut quae voluptates', 'Laudantium aut ut doloremque et numquam dolorum nobis. Odio voluptatibus odio perspiciatis iure vel magnam. Non excepturi sit repellendus exercitationem.', NULL, NULL, 0, NULL, 'Main', 1, 'Active', '2026-08-15 05:08:33', '2026-08-16 06:46:48', NULL),
(2, NULL, 'et', 'quia-ipsam-aut-eveniet-doloremque-et', 'category/5-6a815ce5701b2.jpg', 'Eum repellendus voluptatibus pariatur ipsam ut quia deserunt.', 'sit autem ut', 'Ipsa quia necessitatibus consequatur est. Provident ea similique repudiandae sunt. Ratione debitis voluptatum aut ab error consequuntur animi. Debitis eos aliquam ut.', NULL, NULL, 0, NULL, 'Main', 1, 'Active', '2026-08-15 05:08:33', '2026-08-16 06:47:01', NULL),
(3, NULL, 'et', 'quod-commodi-inventore-necessitatibus-voluptas-autem', 'https://via.placeholder.com/200x100.png/007777?text=inventore', 'Sed quis voluptatibus voluptatem doloremque sequi distinctio aut.', 'impedit et et', 'Quas consequatur animi molestiae nihil. Modi et nobis dignissimos blanditiis earum voluptates molestiae ipsum. Ex ex enim ea consectetur atque accusamus consequatur.', NULL, NULL, 0, NULL, 'Main', 1, 'Active', '2026-08-15 05:08:33', '2026-08-15 05:08:33', NULL),
(4, NULL, 'tempore', 'cupiditate-aliquam-assumenda-odio-itaque-qui-dolorum', 'https://via.placeholder.com/200x100.png/005588?text=mollitia', 'Aliquid et officiis est qui repudiandae expedita.', 'qui dignissimos laudantium', 'Voluptatem nemo nostrum commodi debitis ipsam. Et voluptatem maxime architecto ab et sint. Accusamus et vel reprehenderit quia ipsa dicta magni nesciunt.', NULL, NULL, 0, NULL, 'Main', 1, 'Active', '2026-08-15 05:08:33', '2026-08-15 05:08:33', NULL),
(5, NULL, 'iusto', 'vitae-iusto-ratione-delectus-dicta', 'https://via.placeholder.com/200x100.png/0077ff?text=doloremque', 'Qui libero eum maiores autem et accusamus.', 'omnis asperiores autem', 'Tempore dolores sunt ut ea et. Aut expedita quaerat ea itaque. Harum voluptatibus quis sint autem nobis minus dolor impedit. Veritatis ipsum vel reiciendis esse voluptatibus omnis libero doloribus.', NULL, NULL, 0, NULL, 'Main', 1, 'Active', '2026-08-15 05:08:33', '2026-08-15 05:08:33', NULL),
(6, NULL, 'et', 'cupiditate-perspiciatis-adipisci-amet-blanditiis-delectus', 'https://via.placeholder.com/200x100.png/00dd88?text=dicta', 'Eveniet iure quam molestiae eum.', 'quae dolores illum', 'Mollitia consequuntur at eaque distinctio aut rerum laboriosam quibusdam. Quia sed voluptatem magni libero illo repudiandae ipsum. Pariatur nam animi ab et ipsam officia distinctio deserunt. Asperiores laudantium sunt aut iure inventore.', NULL, NULL, 0, NULL, 'Main', 1, 'Active', '2026-08-15 05:08:33', '2026-08-15 05:08:33', NULL),
(7, NULL, 'et', 'et-repellat-labore-et-animi-sit-et', 'https://via.placeholder.com/200x100.png/0022bb?text=voluptatem', 'Ducimus quidem nostrum et odio autem laudantium quibusdam.', 'et doloribus vitae', 'Voluptate quibusdam quam iste amet omnis cupiditate officia. Voluptatum distinctio voluptas accusamus. Et adipisci quo ex. Et id sint et esse numquam.', NULL, NULL, 0, NULL, 'Main', 1, 'Active', '2026-08-15 05:08:33', '2026-08-15 05:08:33', NULL),
(8, NULL, 'velit', 'pariatur-vel-sit-hic', 'https://via.placeholder.com/200x100.png/00aa00?text=ipsum', 'Veniam nobis corporis error occaecati.', 'velit voluptatem odit', 'Blanditiis voluptatem iusto placeat. Accusamus non quasi quasi cum inventore reprehenderit. Voluptatibus ut quia ipsum sit.', NULL, NULL, 0, NULL, 'Main', 1, 'Active', '2026-08-15 05:08:33', '2026-08-15 05:08:33', NULL),
(9, NULL, 'ducimus', 'repellendus-est-cumque-quasi-tempore-eum-vitae', 'https://via.placeholder.com/200x100.png/0022aa?text=minima', 'Ut nostrum repellat illum officia provident et.', 'debitis non voluptatem', 'Expedita aut incidunt animi distinctio dolores. Voluptatem corporis fugiat doloribus quia atque. Maxime soluta laudantium recusandae animi quasi. Qui blanditiis vel enim asperiores praesentium numquam porro.', NULL, NULL, 0, NULL, 'Main', 1, 'Active', '2026-08-15 05:08:33', '2026-08-15 05:08:33', NULL),
(10, NULL, 'adipisci', 'placeat-non-suscipit-laudantium', 'https://via.placeholder.com/200x100.png/00bbaa?text=laudantium', 'Incidunt alias non consequatur eligendi voluptas a quia porro.', 'consequatur voluptatibus fuga', 'Architecto sint dolorem in voluptate quasi debitis aut. Tempore quos et illo qui iusto. Dolor earum nihil pariatur architecto. Qui eos odio quos ducimus.', NULL, NULL, 0, NULL, 'Main', 1, 'Active', '2026-08-15 05:08:33', '2026-08-15 05:08:33', NULL),
(11, NULL, 'ut', 'molestiae-sunt-tempora-unde-voluptate', 'https://via.placeholder.com/200x100.png/002266?text=ut', 'Voluptas nemo veritatis quia quia rerum veritatis itaque.', 'et beatae sit', 'Pariatur ea porro incidunt sit porro non labore. Porro accusamus fugiat est laboriosam omnis ab necessitatibus. Ut tempore nihil asperiores dolores dolorum sequi architecto velit.', NULL, NULL, 0, 10, 'Sub', 1, 'Active', '2026-08-15 05:08:34', '2026-08-15 05:08:34', NULL),
(12, NULL, 'ratione', 'et-earum-voluptas-harum-itaque-ut', 'https://via.placeholder.com/200x100.png/0077aa?text=et', 'Rerum maiores et corrupti nulla sint cumque.', 'hic quia ut', 'Molestiae voluptatum culpa aliquid quam. Adipisci provident fuga ea nulla pariatur repudiandae. Aperiam explicabo placeat autem deleniti reiciendis perferendis atque qui. Hic commodi eos delectus voluptatum vitae autem aut aut.', NULL, NULL, 0, 10, 'Sub', 1, 'Active', '2026-08-15 05:08:34', '2026-08-15 05:08:34', NULL),
(13, NULL, 'delectus', 'quo-nemo-et-excepturi-atque-sint-et-incidunt', 'https://via.placeholder.com/200x100.png/004411?text=est', 'Atque quo molestias unde non cum fugiat doloremque.', 'non molestiae a', 'Qui quia praesentium minus explicabo. Et quibusdam officia non consequatur ex aut.', NULL, NULL, 0, 10, 'Sub', 1, 'Active', '2026-08-15 05:08:34', '2026-08-15 05:08:34', NULL),
(14, NULL, 'magni', 'iste-impedit-laboriosam-sequi-enim-ipsam-sequi', 'https://via.placeholder.com/200x100.png/00ddff?text=id', 'Quos voluptatem qui ut et repellendus velit.', 'sit doloribus nesciunt', 'Debitis natus quae quia a ea. Sequi modi fugiat animi aut. Eum quod omnis voluptatibus illo. Accusamus voluptatibus et omnis neque corporis culpa iure.', NULL, NULL, 0, 10, 'Sub', 1, 'Active', '2026-08-15 05:08:34', '2026-08-15 05:08:34', NULL),
(15, NULL, 'repellat', 'praesentium-voluptas-sunt-quibusdam-exercitationem-cum-ea-neque', 'https://via.placeholder.com/200x100.png/0000cc?text=sequi', 'Rerum exercitationem quo adipisci.', 'alias quasi delectus', 'Ab praesentium velit consequuntur ex voluptatem est est deserunt. Quos molestias sapiente dolores id. Fuga sapiente iste nulla exercitationem esse optio.', NULL, NULL, 0, 10, 'Sub', 1, 'Active', '2026-08-15 05:08:34', '2026-08-15 05:08:34', NULL),
(16, NULL, 'temporibus', 'corporis-omnis-distinctio-dolore-nihil-harum-voluptatem-et', 'https://via.placeholder.com/200x100.png/000066?text=vel', 'Veniam laborum aut et.', 'ea quasi et', 'Dolorem neque dolores quae officiis blanditiis consequatur. Sint debitis ut aut dolor.', NULL, NULL, 0, 10, 'Sub', 1, 'Active', '2026-08-15 05:08:34', '2026-08-15 05:08:34', NULL),
(17, NULL, 'sunt', 'ea-architecto-minima-ut-repellendus-laudantium', 'https://via.placeholder.com/200x100.png/00dd33?text=error', 'Et quae mollitia voluptas quibusdam.', 'qui earum rerum', 'Laudantium laboriosam omnis ex id ullam est velit dignissimos. Omnis est sed eveniet labore voluptas deserunt. Id et a ut iure commodi.', NULL, NULL, 0, 10, 'Sub', 1, 'Active', '2026-08-15 05:08:34', '2026-08-15 05:08:34', NULL),
(18, NULL, 'odit', 'voluptate-est-ducimus-consectetur-a-sed', 'https://via.placeholder.com/200x100.png/003388?text=magni', 'Eum odio perspiciatis ullam dolor incidunt rerum.', 'ab quibusdam repudiandae', 'Id ducimus ut quia odit iure. Quia molestias sit fugit voluptatem accusamus et accusamus.', NULL, NULL, 0, 10, 'Sub', 1, 'Active', '2026-08-15 05:08:34', '2026-08-15 05:08:34', NULL),
(19, NULL, 'adipisci', 'cumque-facere-aut-recusandae-ex-est-quos-deserunt', 'https://via.placeholder.com/200x100.png/004466?text=aut', 'Odit natus et ut eveniet voluptatem minus commodi minus.', 'maiores ut quod', 'Fuga nihil et ut voluptates. Sit suscipit et provident. Itaque placeat itaque modi aspernatur provident incidunt non. Libero tenetur dolores quis officiis.', NULL, NULL, 0, 10, 'Sub', 1, 'Active', '2026-08-15 05:08:34', '2026-08-15 05:08:34', NULL),
(20, NULL, 'iusto', 'quam-fugiat-et-quasi-deleniti', 'https://via.placeholder.com/200x100.png/0022ee?text=labore', 'Sit nihil quis eos excepturi ipsum quia voluptates.', 'et ea quia', 'Repellat ea beatae rem. Dolorem non eum iusto ipsum aut placeat. Aut illo maxime voluptatem sunt veniam labore et. Dolorum totam accusantium tenetur eius sint qui.', NULL, NULL, 0, 10, 'Sub', 1, 'Active', '2026-08-15 05:08:34', '2026-08-15 05:08:34', NULL),
(21, NULL, 'deleniti', 'accusantium-ipsum-velit-eius-amet-molestiae', 'https://via.placeholder.com/200x100.png/00aaff?text=tempore', 'Ut quia explicabo quos eos eligendi natus assumenda nemo.', 'beatae dolorem odio', 'Et neque aut deserunt eos quaerat sit ut. Sunt voluptas quo quisquam id repudiandae. Ducimus quo animi excepturi tempora sed quaerat itaque corrupti. Quidem odit voluptatem occaecati eos optio ex non.', NULL, NULL, 0, 14, 'Child', 1, 'Active', '2026-08-15 05:08:34', '2026-08-15 05:08:34', NULL),
(22, NULL, 'dolores', 'sit-aut-neque-expedita-exercitationem-veritatis-tempora-animi', 'https://via.placeholder.com/200x100.png/009900?text=consequatur', 'Esse deserunt sunt cumque earum omnis.', 'aut adipisci recusandae', 'Molestiae excepturi quae soluta sequi neque. Est vitae est doloribus dolor natus quia. Odio reprehenderit maiores optio tenetur. Id facilis numquam fugiat quae nostrum.', NULL, NULL, 0, 14, 'Child', 1, 'Active', '2026-08-15 05:08:34', '2026-08-15 05:08:34', NULL),
(23, NULL, 'non', 'nisi-ut-consequatur-ut-velit', 'https://via.placeholder.com/200x100.png/0022aa?text=est', 'Officia beatae rerum quis neque.', 'dolorem nisi in', 'Adipisci illo dolores atque quas. Natus fugiat quia deleniti in. Voluptatem dolorem non velit et earum explicabo earum. Repudiandae maxime consequatur totam rem et voluptates ullam quo.', NULL, NULL, 0, 14, 'Child', 1, 'Active', '2026-08-15 05:08:34', '2026-08-15 05:08:34', NULL),
(24, NULL, 'consectetur', 'quam-ratione-culpa-consequuntur-mollitia-consequatur-dolores-fuga', 'https://via.placeholder.com/200x100.png/005544?text=aperiam', 'Unde sint libero suscipit.', 'sit ullam perspiciatis', 'Voluptatem fugit perferendis molestiae qui et. Corrupti commodi et dolor explicabo. Est est sapiente incidunt explicabo assumenda voluptate. Sed sit magni consequatur architecto. Nobis dignissimos consequatur incidunt accusamus.', NULL, NULL, 0, 14, 'Child', 1, 'Active', '2026-08-15 05:08:34', '2026-08-15 05:08:34', NULL),
(25, NULL, 'eum', 'necessitatibus-necessitatibus-molestiae-voluptatibus', 'https://via.placeholder.com/200x100.png/00bb77?text=aspernatur', 'Necessitatibus sint earum sapiente veritatis natus unde.', 'quod eius nihil', 'Eveniet ratione inventore assumenda. Minima veniam modi hic temporibus qui rem. Quia nisi nisi eveniet facilis voluptas. Dolorem quasi quis aut deserunt.', NULL, NULL, 0, 14, 'Child', 1, 'Active', '2026-08-15 05:08:34', '2026-08-15 05:08:34', NULL),
(26, NULL, 'laudantium', 'sapiente-consequuntur-vitae-est-veritatis-laudantium-tempora-earum', 'https://via.placeholder.com/200x100.png/002233?text=quo', 'Magni tempora dignissimos id.', 'quia itaque in', 'Eveniet voluptatum magnam quae similique quod dolores vitae. Nisi consequatur est officia maxime recusandae. Repellat sit inventore autem nulla quia. Et doloribus laudantium molestiae at.', NULL, NULL, 0, 14, 'Child', 1, 'Active', '2026-08-15 05:08:34', '2026-08-15 05:08:34', NULL),
(27, NULL, 'quod', 'temporibus-aut-est-temporibus', 'https://via.placeholder.com/200x100.png/001144?text=impedit', 'Repellendus et eos odit incidunt explicabo debitis.', 'ut iusto autem', 'Voluptate minus autem possimus officia quia. Et molestias non dignissimos quia assumenda. Earum quae nemo similique voluptatem repellat. Officiis quo quos quia quisquam odit aut dolor. Et architecto sit aliquid quisquam fugit.', NULL, NULL, 0, 14, 'Child', 1, 'Active', '2026-08-15 05:08:34', '2026-08-15 05:08:34', NULL),
(28, NULL, 'deleniti', 'quidem-animi-maiores-cum', 'https://via.placeholder.com/200x100.png/009966?text=illum', 'Voluptatum expedita sit fugiat tenetur quaerat consequatur.', 'reprehenderit voluptatem ducimus', 'Sed vero doloremque magni tempore eligendi suscipit inventore. Nihil explicabo est excepturi molestiae nemo quaerat. Aut ipsa fuga alias voluptas sunt eaque.', NULL, NULL, 0, 14, 'Child', 1, 'Active', '2026-08-15 05:08:34', '2026-08-15 05:08:34', NULL),
(29, NULL, 'rerum', 'laudantium-est-delectus-voluptas-et-natus-quia-reiciendis', 'https://via.placeholder.com/200x100.png/00cc66?text=illum', 'Aut et numquam tempora in exercitationem fuga qui.', 'rem hic repellat', 'Dolorem soluta molestiae ea ullam. Impedit sapiente perspiciatis quibusdam aut. Omnis impedit velit non omnis id aut.', NULL, NULL, 0, 14, 'Child', 1, 'Active', '2026-08-15 05:08:34', '2026-08-15 05:08:34', NULL),
(30, NULL, 'sed', 'autem-doloribus-a-quia-sit', 'https://via.placeholder.com/200x100.png/00eeee?text=voluptate', 'Aperiam dolor harum architecto occaecati sit aspernatur.', 'qui ut eius', 'Nostrum repellendus aliquid explicabo itaque corporis autem ipsa. Perferendis ad minus laborum soluta natus. Quos tempora commodi consequatur labore. Consectetur veritatis distinctio et quia earum excepturi.', NULL, NULL, 0, 14, 'Child', 1, 'Active', '2026-08-15 05:08:34', '2026-08-15 05:08:34', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sorting` int NOT NULL DEFAULT '1',
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contact_us`
--

CREATE TABLE `contact_us` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `subject` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contact_us`
--

INSERT INTO `contact_us` (`id`, `name`, `email`, `phone`, `message`, `subject`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Elbert Goodwin V', 'qledner@example.org', NULL, 'Voluptate voluptatem fuga corporis quos rerum. Occaecati earum est quibusdam vitae aliquid qui. Et est blanditiis consectetur cupiditate quia mollitia odio ducimus. Error accusantium suscipit iusto similique officia asperiores inventore.', 'Prof.', 'Active', '2026-08-15 05:08:34', '2026-08-15 05:08:34', NULL),
(2, 'Karl Kulas', 'jenkins.ibrahim@example.com', NULL, 'Ipsam quidem est quo autem ut. Sit enim nisi qui atque nulla. Dolorum dolorum qui beatae. Accusantium voluptas reiciendis est quam quas non.', 'Prof.', 'Active', '2026-08-15 05:08:35', '2026-08-15 05:08:35', NULL),
(3, 'Gregory Thompson', 'wrunte@example.com', NULL, 'Ipsum quas necessitatibus quidem distinctio. Provident unde ut iure necessitatibus. Distinctio natus rem eos esse asperiores dolorem rem. Officia in sed sit sed. Reiciendis nostrum necessitatibus omnis.', 'Prof.', 'Active', '2026-08-15 05:08:35', '2026-08-15 05:08:35', NULL),
(4, 'Rebekah O\'Reilly', 'mikayla14@example.org', NULL, 'Placeat qui dicta quis ea temporibus cupiditate dolor quam. Quis qui rem magni praesentium voluptate doloribus. Dolore officia animi quae similique. Quia et aliquam quod et.', 'Mrs.', 'Active', '2026-08-15 05:08:35', '2026-08-15 05:08:35', NULL),
(5, 'Dolly D\'Amore', 'farrell.carley@example.org', NULL, 'Minima quas omnis nam sint sit ut laborum exercitationem. Aliquid dolore tempora suscipit dolorem exercitationem consequatur nobis. Ipsa adipisci tenetur eveniet veritatis consequatur. Occaecati ea consequatur quia rerum quaerat hic.', 'Dr.', 'Active', '2026-08-15 05:08:35', '2026-08-15 05:08:35', NULL),
(6, 'Kelley Senger', 'dschamberger@example.org', NULL, 'Sequi sint laboriosam accusamus illo beatae natus libero. Consequatur dignissimos porro enim voluptatem sed.', 'Prof.', 'Active', '2026-08-15 05:08:35', '2026-08-15 05:08:35', NULL),
(7, 'Else McKenzie DDS', 'katherine24@example.org', NULL, 'Recusandae dignissimos ut blanditiis id quia reprehenderit. Unde sed modi et ut praesentium tempore sed. Odit autem eius dolor aut. Dolor ut hic voluptatum voluptas cupiditate exercitationem commodi.', 'Dr.', 'Active', '2026-08-15 05:08:35', '2026-08-15 05:08:35', NULL),
(8, 'Clementine Murray', 'edouglas@example.net', NULL, 'Consequatur omnis quaerat ducimus. Nulla velit animi iusto et sint. Veniam voluptas cumque vitae aspernatur quo voluptate.', 'Prof.', 'Active', '2026-08-15 05:08:35', '2026-08-15 05:08:35', NULL),
(9, 'Ms. Savanah Durgan', 'qbergnaum@example.com', NULL, 'Debitis et modi odit nulla. Aut reprehenderit numquam laudantium aut. Dolor voluptatem illum unde totam sint dolorem.', 'Dr.', 'Active', '2026-08-15 05:08:35', '2026-08-15 05:08:35', NULL),
(10, 'Greg Mueller', 'gayle74@example.org', NULL, 'Iusto dicta quam iste voluptatem. Odit quo incidunt laboriosam sint cupiditate est. Sed incidunt et inventore nulla aut qui. Sit incidunt totam architecto voluptas.', 'Ms.', 'Active', '2026-08-15 05:08:35', '2026-08-15 05:08:35', NULL),
(11, 'Abdullah FardeeN', 'abdullahfardeen@gmail.com', '01776637898', 'Company: Iconic Engineering Ltd\r\nUrgency: Standard (2-3 Days)\r\nMessage: dfdsf', 'Standard (2-3 Days)', 'Active', '2026-08-18 09:18:04', '2026-08-18 09:18:04', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `descriptions`
--

CREATE TABLE `descriptions` (
  `id` bigint UNSIGNED NOT NULL,
  `data_id` bigint UNSIGNED DEFAULT NULL,
  `reference_table` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `details_segment` varchar(10000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `descriptions`
--

INSERT INTO `descriptions` (`id`, `data_id`, `reference_table`, `details_segment`, `type`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(7, 1, 'services', '<p>Advanced electrical engineering techniques to maximize efficiency.</p>', 'service', 'Active', '2026-08-16 10:05:27', '2026-08-16 10:05:27', NULL),
(8, 2, 'services', '<p>Advanced electrical engineering techniques to maximize efficiency.</p>', 'service', 'Active', '2026-08-16 10:05:52', '2026-08-16 10:05:52', NULL),
(9, 3, 'services', '<p>Why precision instrument calibration is the unsung hero of quality control.</p>', 'service', 'Active', '2026-08-16 10:06:48', '2026-08-16 10:06:48', NULL),
(10, 96, 'products', '<p>Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;</p>\r\n\r\n<p>Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;</p>\r\n\r\n<p>Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;</p>', 'description', 'Active', '2026-08-16 10:12:21', '2026-08-16 10:12:21', NULL),
(11, 95, 'products', '<p>Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;</p>', 'description', 'Active', '2026-08-16 10:12:58', '2026-08-16 10:12:58', NULL),
(12, 94, 'products', '<p>Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;</p>\r\n\r\n<p>Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;</p>\r\n\r\n<p>Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;</p>', 'description', 'Active', '2026-08-16 10:14:26', '2026-08-16 10:14:26', NULL),
(13, 93, 'products', '<p>Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;</p>\r\n\r\n<p>Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;</p>\r\n\r\n<p>Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;</p>', 'description', 'Active', '2026-08-16 10:18:25', '2026-08-16 10:18:25', NULL),
(14, 92, 'products', '<p>Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;</p>', 'description', 'Active', '2026-08-16 10:20:09', '2026-08-16 10:20:09', NULL),
(15, 91, 'products', '<p>Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;</p>\r\n\r\n<p>Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;</p>\r\n\r\n<p>Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;Why precision instrument calibration is the unsung hero of quality control.&nbsp;</p>', 'description', 'Active', '2026-08-16 10:20:36', '2026-08-16 10:20:36', NULL),
(16, 100, 'products', '<p>Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control.</p>\r\n\r\n<p>Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control.</p>\r\n\r\n<p>Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control.</p>', 'description', 'Active', '2026-08-16 10:21:38', '2026-08-16 10:21:38', NULL),
(17, 99, 'products', '<p>Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control.</p>', 'description', 'Active', '2026-08-16 10:22:04', '2026-08-16 10:22:04', NULL),
(18, 98, 'products', '<p>Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control.</p>\r\n\r\n<p>Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control.</p>', 'description', 'Active', '2026-08-16 10:22:47', '2026-08-16 10:22:47', NULL),
(22, 1, 'industries', '<p>admin test</p>', 'industries', 'Active', '2026-08-16 12:03:22', '2026-08-16 12:03:22', NULL),
(23, 97, 'products', '<p>Harum et voluptas distinctio. Ratione ullam dolorum aut sunt excepturi. Voluptate quia placeat ut perferendis. Doloremque quas sint at odio occaecati quos minima ipsum.<br />\r\nHarum et voluptas distinctio. Ratione ullam dolorum aut sunt excepturi. Voluptate quia placeat ut perferendis. Doloremque quas sint at odio occaecati quos minima ipsum.</p>\r\n\r\n<p>Harum et voluptas distinctio. Ratione ullam dolorum aut sunt excepturi. Voluptate quia placeat ut perferendis. Doloremque quas sint at odio occaecati quos minima ipsum.<br />\r\n​​​​​​​Harum et voluptas distinctio. Ratione ullam dolorum aut sunt excepturi. Voluptate quia placeat ut perferendis. Doloremque quas sint at odio occaecati quos minima ipsum.</p>', 'description', 'Active', '2026-08-17 03:51:56', '2026-08-17 03:51:56', NULL),
(24, 51, 'products', '<p>Eius voluptatum aut ipsa nihil perferendis rerum. Illum harum similique excepturi perferendis qui. Est et dicta et corporis nihil. Distinctio praesentium reprehenderit illo.</p>\r\n\r\n<p>Eius voluptatum aut ipsa nihil perferendis rerum. Illum harum similique excepturi perferendis qui. Est et dicta et corporis nihil. Distinctio praesentium reprehenderit illo.</p>', 'description', 'Active', '2026-08-17 03:52:34', '2026-08-17 03:52:34', NULL),
(25, 30, 'products', '<p>Aut nobis reprehenderit adipisci eum. Hic impedit blanditiis dicta nisi commodi. Libero tempora vel eligendi dolorum nulla provident esse. Asperiores ea iusto nemo tenetur corporis est.</p>', 'description', 'Active', '2026-08-17 03:58:45', '2026-08-17 03:58:45', NULL),
(26, 12, 'products', '<p>Recusandae aut ut nam eum at ex exercitationem. Amet delectus error esse animi facilis nulla est. Odit aperiam voluptas consequatur iure quas. Dolores illum voluptas voluptates qui omnis.</p>', 'description', 'Active', '2026-08-17 04:34:45', '2026-08-17 04:34:45', NULL),
(27, 20, 'products', '<p>Sed placeat vero sint blanditiis. Fugit sapiente omnis laudantium quae voluptas placeat quia. Et saepe porro ut enim laboriosam. Omnis dolore sit consequatur ipsam ipsa hic culpa.</p>', 'description', 'Active', '2026-08-17 04:35:22', '2026-08-17 04:35:22', NULL),
(28, 75, 'products', '<p>Voluptatem nisi illum deserunt expedita soluta. Molestias sed dolor in at ut esse.</p>', 'description', 'Active', '2026-08-17 04:36:32', '2026-08-17 04:36:32', NULL),
(29, 77, 'products', '<p>Tempore libero iure quidem excepturi voluptatem fugiat magni. Laborum tempore sed voluptatem quaerat vel sed non. Sit sit a quos tempore.</p>', 'description', 'Active', '2026-08-17 04:38:12', '2026-08-17 04:38:12', NULL),
(30, 81, 'products', '<p>Rerum quidem facere aperiam nihil maxime et necessitatibus. Rerum ut omnis quia voluptatem consequatur quibusdam. Voluptates id sed incidunt nulla rerum qui voluptatibus temporibus. Asperiores exercitationem commodi minima consequatur voluptatibus vel saepe.</p>', 'description', 'Active', '2026-08-17 04:38:43', '2026-08-17 04:38:43', NULL),
(31, 37, 'products', '<p>Ad autem et reprehenderit soluta sit eum et. Quis eos voluptas et autem non qui tenetur. Ea quasi sed eius iste est dicta explicabo. Quae maiores provident aut nihil. Est maxime odit cupiditate repellendus ipsa illo vel.</p>', 'description', 'Active', '2026-08-17 04:39:20', '2026-08-17 04:39:20', NULL),
(32, 12, 'blogs', '<h2>1.0 General Provisions</h2>\n<p>Welcome to Corporate Website. By accessing or using our website, products, or services, you agree to comply with and be bound by the following Terms and Conditions. Please read them carefully before placing any order or interacting with our content.</p>\n<p>These Terms apply to all users of the site, including browsers, customers, and vendors. Corporate Website reserves the right to update, modify, or replace any part of these Terms at any time without prior notice.</p>\n<h2>2.0 Procurement Standards</h2>\n<p>We strive to provide accurate information on our products, specifications, pricing, and availability. However, we reserve the right to correct errors or update details without liability. All product images are for illustrative purposes and may vary slightly, prices are subject to change without notice, and availability is not guaranteed and is subject to stock.</p>\n<ul>\n<li>Orders can be placed through our website, phone, or email.</li>\n<li>All payments must be made in full before dispatch unless otherwise agreed.</li>\n<li>We accept various payment methods (cash, bank transfer, mobile banking, etc.).</li>\n<li>Corporate Website reserves the right to cancel any order for reasons including pricing errors, product unavailability, or suspected fraud.</li>\n</ul>\n<h2>3.0 Licensing &amp; IP</h2>\n<p><strong>Strict Prohibition:</strong> All content, logos, images, and materials on this website are the property of Corporate Website and may not be copied, reproduced, or used without written permission.</p>\n<h2>4.0 Operational Terms</h2>\n<p>The following policies apply to shipping, delivery, product warranty, and returns for all orders placed with Corporate Website.</p>\n<ul>\n<li>Delivery times may vary based on location and product availability.</li>\n<li>Corporate Website is not responsible for delays caused by courier service or unforeseen events.</li>\n<li>Any damage or shortage must be reported within 48 hours of delivery.</li>\n<li>Products are covered by manufacturer warranties as specified.</li>\n<li>No returns are accepted without prior authorization.</li>\n<li>Returned items must be unused, in original condition, and accompanied by proof of purchase.</li>\n<li>Corporate Website reserves the right to deny returns or exchanges for items damaged by misuse or mishandling.</li>\n</ul>\n<h2>5.0 Liability &amp; Governing Law</h2>\n<p>Corporate Website shall not be held liable for any indirect, incidental, or consequential damages resulting from the use or misuse of our products or services. Our total liability shall not exceed the amount paid for the product in question.</p>\n<p>These Terms and Conditions are governed by the laws of the People&rsquo;s Republic of Bangladesh. Any disputes arising shall be subject to the exclusive jurisdiction of the courts in Dhaka.</p>', 'blog', 'Active', '2026-08-18 09:38:40', '2026-08-18 09:38:40', NULL),
(33, 13, 'blogs', '<h3>1. Limitation of Technical Advice</h3>\n<p>The technical specifications, product descriptions, and general guidance provided by Corporate Website through our website, staff, or written materials are intended for informational purposes and preliminary planning only. They do not substitute for professional engineering analysis, site-specific safety assessments, or certified technical inspections.</p>\n<p>Customers should consult with a licensed engineer, qualified technician, or other appropriate professional before implementing any procedural changes, installations, or modifications based on information obtained from Corporate Website.</p>\n<h3>2. Equipment &amp; Product Use Liability</h3>\n<p>Corporate Website supplies industrial and technical products for use by trained and competent personnel. To the fullest extent permitted by law, Corporate Website disclaims liability for injuries, damages, or losses arising from the improper use, installation, or maintenance of any product purchased from us.</p>\n<p>Operation of industrial equipment and tools carries inherent risks. The customer and end user assume responsibility for enforcing appropriate safety protocols, maintaining equipment per the manufacturer\'s instructions, and ensuring operators are properly trained and, where required, certified.</p>\n<h3>3. Regional Regulatory Compliance</h3>\n<p>Industrial and technical compliance standards vary significantly by region, industry, and application. Product information provided by Corporate Website is general in nature and may not reflect every local, state, or national regulation applicable to your specific use case.</p>\n<p>It is the sole responsibility of the customer, facility manager, or procurement officer to verify that any product or material meets the applicable regulatory, safety, and compliance requirements for their jurisdiction and intended use prior to purchase and implementation.</p>', 'blog', 'Active', '2026-08-18 09:38:40', '2026-08-18 09:38:40', NULL),
(34, 14, 'blogs', '<p>At Corporate Website, we respect your privacy and are committed to protecting the personal information you share with us. This Privacy Policy explains how Corporate Website collects, uses, stores, and protects your information when you visit our website, communicate with us, or use our products and services.</p>\n<h3>1. Information We Collect</h3>\n<p>We may collect different types of information depending on how you interact with Corporate Website, including:</p>\n<p><strong>Personal Information:</strong> Your name, phone number, email address, organization or company details, billing information, shipping address, and other information you voluntarily provide to us.</p>\n<p><strong>Usage Data:</strong> Information such as your IP address, browser type, device information, pages visited, access time, and other website usage information.</p>\n<p><strong>Inquiry and Transaction Information:</strong> Details regarding products, services, quotations, inquiries, purchases, service requests, and other communications with Corporate Website.</p>\n<h3>2. How We Use Your Information</h3>\n<p>Corporate Website may use the information collected for the following purposes:</p>\n<ul>\n<li>To respond to inquiries and provide requested information.</li>\n<li>To process orders, quotations, and service requests.</li>\n<li>To provide customer support and after-sales services.</li>\n<li>To communicate with you regarding our products and services.</li>\n<li>To improve our website, products, services, and customer experience.</li>\n<li>To send promotional or marketing communications where you have provided consent.</li>\n<li>To comply with applicable laws, regulations, and legal requirements.</li>\n</ul>\n<h3>3. Sharing of Your Information</h3>\n<p>Corporate Website does not sell, rent, or trade your personal information to third parties. We may share information only when necessary for legitimate business purposes, including with trusted service providers, payment processors, logistics or courier services, government or regulatory authorities when required by law, and professional advisors where legally necessary.</p>\n<h3>4. Data Protection and Security</h3>\n<p>Corporate Website takes reasonable administrative, technical, and organizational measures to protect your personal information against unauthorized access, disclosure, alteration, loss, or misuse.</p>\n<h3>5. Cookies and Website Technologies</h3>\n<p>Our website may use cookies and similar technologies to improve website functionality, understand visitor behavior, remember preferences, and enhance the overall user experience. You may configure your browser to refuse or restrict cookies, though this may affect some website functionality.</p>\n<h3>6. Your Privacy Rights</h3>\n<p>Depending on applicable laws and regulations, you may have the right to request access to, correction of, or deletion of the personal information we hold about you, withdraw consent for marketing communications, or ask questions about how your data is collected and used. To exercise these rights, please contact us using the details below.</p>\n<h3>7. Third-Party Websites</h3>\n<p>Our website may contain links to third-party websites or services. Corporate Website is not responsible for the privacy practices, content, or security of those third-party websites.</p>\n<h3>8. Changes to This Privacy Policy</h3>\n<p>Corporate Website may update this Privacy Policy from time to time to reflect changes in our business practices, services, technology, or applicable legal requirements. Updates will be published on this page.</p>\n<h3>9. Contact Us</h3>\n<p>If you have any questions, concerns, or requests regarding this Privacy Policy, please contact us.</p>\n<p><strong>Contact:</strong> Email: <a href=\"mailto:info@gmail.com\">info@gmail.com</a>. Phone: +8801900000000.</p>', 'blog', 'Active', '2026-08-18 09:38:40', '2026-08-18 09:38:40', NULL),
(35, 15, 'blogs', '<p>Corporate Website operates at the intersection of traditional engineering and modern efficiency, providing reliable industrial products, technical services and support across every major sector we serve.</p>\n<p>From day-to-day maintenance to full-scale infrastructure projects, we deploy multi-layered expertise across products, technical services and support to help our clients build the foundations of modern industry.</p>\n<p>What sets Corporate Website apart is our focus on quality assurance, after-sales support, and technical guidance. Our team ensures that every product and service we deliver meets industry standards, and that clients receive full support through installation, operation, and training.</p>\n<p>Whether you are building infrastructure, maintaining critical equipment, or scaling operations across new sectors, Corporate Website is your dependable partner for engineering products and technical services.</p>', 'blog', 'Active', '2026-08-18 09:38:40', '2026-08-18 09:38:40', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `footer_menus`
--

CREATE TABLE `footer_menus` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` bigint UNSIGNED DEFAULT NULL,
  `type` enum('Main','Sub') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Main',
  `sorting` int DEFAULT '1',
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `footer_menus`
--

INSERT INTO `footer_menus` (`id`, `name`, `target_url`, `parent_id`, `type`, `sorting`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'nam', 'aut-quae-autem-cumque-optio-maxime', NULL, 'Main', 1, 'Active', '2026-08-15 05:08:49', '2026-08-15 05:08:49', NULL),
(2, 'fugiat', 'et-quas-omnis-quibusdam-quia-iste', NULL, 'Main', 1, 'Active', '2026-08-15 05:08:49', '2026-08-15 05:08:49', NULL),
(3, 'repellendus', 'aut-assumenda-culpa-cupiditate-quis', NULL, 'Main', 1, 'Active', '2026-08-15 05:08:49', '2026-08-15 05:08:49', NULL),
(4, 'et', 'alias-quam-qui-et-ut', 2, 'Sub', 1, 'Active', '2026-08-15 05:08:49', '2026-08-15 05:08:49', NULL),
(5, 'omnis', 'quia-ab-accusamus-eligendi-modi-placeat-neque', 2, 'Sub', 1, 'Active', '2026-08-15 05:08:49', '2026-08-15 05:08:49', NULL),
(6, 'ducimus', 'qui-sed-commodi-est-quis', 1, 'Sub', 1, 'Active', '2026-08-15 05:08:49', '2026-08-15 05:08:49', NULL),
(7, 'incidunt', 'autem-cupiditate-est-omnis-eveniet-quia-voluptas', 1, 'Sub', 1, 'Active', '2026-08-15 05:08:49', '2026-08-15 05:08:49', NULL),
(8, 'beatae', 'perferendis-beatae-architecto-incidunt-et-aperiam-ad', 1, 'Sub', 1, 'Active', '2026-08-15 05:08:49', '2026-08-15 05:08:49', NULL),
(9, 'unde', 'saepe-provident-praesentium-rerum-dignissimos-nobis-et-mollitia', 1, 'Sub', 1, 'Active', '2026-08-15 05:08:49', '2026-08-15 05:08:49', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `industries`
--

CREATE TABLE `industries` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `short_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `slug` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_title` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_keywords` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sorting` int NOT NULL DEFAULT '1',
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `industries`
--

INSERT INTO `industries` (`id`, `title`, `short_description`, `slug`, `image`, `meta_title`, `meta_keywords`, `meta_description`, `sorting`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'admin test', 'admin test', 'admin-test', 'images/industry/4-6a81a70a67ad9.jpg', 'admin test', 'admin test', 'admin test', 1, 'Active', '2026-08-16 12:03:22', '2026-08-16 12:03:22', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2023_08_30_184535_create_site_infos_table', 1),
(6, '2023_08_30_184734_create_visitor_logs_table', 1),
(7, '2023_08_30_184803_create_permissions_table', 1),
(8, '2023_08_30_184813_create_admins_table', 1),
(9, '2023_08_30_184820_create_modules_table', 1),
(10, '2023_08_30_184828_create_system_logs_table', 1),
(11, '2023_08_30_184837_create_system_error_logs_table', 1),
(12, '2023_08_30_184844_create_banners_table', 1),
(13, '2023_08_30_184851_create_categories_table', 1),
(14, '2023_08_30_184858_create_brands_table', 1),
(15, '2023_08_30_184924_create_products_table', 1),
(16, '2023_08_30_185057_create_contact_us_table', 1),
(17, '2023_08_30_185104_create_about_us_table', 1),
(18, '2023_09_01_165709_create_sliders_table', 1),
(19, '2023_09_18_165256_create_descriptions_table', 1),
(20, '2023_11_25_135824_create_footer_menus_table', 1),
(21, '2023_11_25_135858_create_blogs_table', 1),
(22, '2023_11_30_035243_create_product_images_table', 1),
(23, '2023_12_13_045836_create_product_ratings_table', 1),
(24, '2025_04_17_100926_create_service_requests_table', 1),
(25, '2025_09_26_033309_create_service_categories_table', 1),
(26, '2025_09_26_033719_create_industry_categories_table', 1),
(27, '2025_10_04_060348_create_services_table', 1),
(28, '2025_10_12_224507_create_industries_table', 1),
(29, '2025_10_20_111012_create_support_categories_table', 1),
(30, '2025_10_20_111437_create_supports_table', 1),
(31, '2025_10_28_212516_create_projects_table', 1),
(32, '2025_11_18_202658_create_clients_table', 1),
(33, '2026_08_15_001037_create_newsletter_subscribers_table', 1),
(34, '2026_08_15_010224_add_short_description_to_products_and_industries_tables', 1),
(35, '2026_08_15_165522_add_discount_fields_to_products_table', 2),
(36, '2026_08_16_000001_drop_category_id_from_supports_table', 3),
(37, '2026_08_16_000002_drop_support_categories_table', 3),
(38, '2026_08_16_000003_add_description_to_supports_table', 4),
(39, '2026_08_16_000004_create_why_choose_us_table', 5),
(40, '2026_08_16_000005_drop_category_id_from_industries_table', 6),
(41, '2026_08_16_000006_drop_industry_categories_table', 6);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `modules`
--

CREATE TABLE `modules` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `route` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `parent_id` bigint UNSIGNED DEFAULT NULL,
  `permission_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sorting` int NOT NULL DEFAULT '1',
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `modules`
--

INSERT INTO `modules` (`id`, `name`, `icon`, `route`, `description`, `parent_id`, `permission_name`, `sorting`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Access Control', 'shield', NULL, NULL, NULL, 'access-control', 1, 'Active', '2026-08-15 05:08:35', '2026-08-15 05:08:35', NULL),
(4, 'Module List', 'list', 'admin.module.index', NULL, 1, 'module-list', 3, 'Inactive', '2026-08-15 05:08:35', '2026-08-15 17:15:54', NULL),
(5, 'Module Add', 'plus-square', 'admin.module.create', NULL, 1, 'module-add', 4, 'Inactive', '2026-08-15 05:08:35', '2026-08-15 17:16:04', NULL),
(6, 'Permission List', 'list', 'admin.permission.index', NULL, 1, 'permission-list', 5, 'Inactive', '2026-08-15 05:08:35', '2026-08-15 17:15:16', NULL),
(7, 'Permission Add', 'plus-square', 'admin.permission.create', NULL, 1, 'permission-add', 6, 'Inactive', '2026-08-15 05:08:35', '2026-08-15 17:15:33', NULL),
(8, 'Admin List', 'list', 'admin.admin.index', NULL, 1, 'admin-list', 7, 'Active', '2026-08-15 05:08:35', '2026-08-15 05:08:35', NULL),
(9, 'Admin Add', 'plus-square', 'admin.admin.create', NULL, 1, 'admin-add', 8, 'Active', '2026-08-15 05:08:35', '2026-08-15 05:08:35', NULL),
(10, 'Slider', 'sliders', NULL, NULL, NULL, 'slider-manage', 2, 'Active', '2026-08-15 05:08:35', '2026-08-15 05:08:35', NULL),
(11, 'Slider List', 'list', 'admin.slider.index', NULL, 10, 'slider-list', 1, 'Active', '2026-08-15 05:08:36', '2026-08-15 05:08:35', NULL),
(12, 'Slider Add', 'plus-square', 'admin.slider.create', NULL, 10, 'slider-add', 2, 'Active', '2026-08-15 05:08:36', '2026-08-15 05:08:35', NULL),
(13, 'Banner', 'image', NULL, NULL, NULL, 'banner-manage', 3, 'Active', '2026-08-15 05:08:36', '2026-08-15 05:08:35', NULL),
(14, 'Banner List', 'list', 'admin.banner.index', NULL, 13, 'banner-list', 1, 'Active', '2026-08-15 05:08:36', '2026-08-15 05:08:35', NULL),
(15, 'Banner Add', 'plus-square', 'admin.banner.create', NULL, 13, 'banner-add', 2, 'Active', '2026-08-15 05:08:36', '2026-08-15 05:08:35', NULL),
(16, 'Brand Manage', 'tag', NULL, NULL, NULL, 'brand-manage', 4, 'Active', '2026-08-15 05:08:36', '2026-08-15 05:08:35', NULL),
(17, 'Brand List', 'list', 'admin.brand.index', NULL, 16, 'brand-list', 1, 'Active', '2026-08-15 05:08:36', '2026-08-15 05:08:35', NULL),
(18, 'Brand Add', 'plus-square', 'admin.brand.create', NULL, 16, 'brand-add', 2, 'Active', '2026-08-15 05:08:36', '2026-08-15 05:08:35', NULL),
(19, 'Client Manage', 'user-check', NULL, NULL, NULL, 'client-manage', 5, 'Inactive', '2026-08-15 05:08:36', '2026-08-18 09:19:36', NULL),
(20, 'Client List', 'list', 'admin.client.index', NULL, 19, 'client-list', 1, 'Active', '2026-08-15 05:08:36', '2026-08-15 05:08:35', NULL),
(21, 'Client Add', 'plus-square', 'admin.client.create', NULL, 19, 'client-add', 2, 'Active', '2026-08-15 05:08:36', '2026-08-15 05:08:35', NULL),
(22, 'Solutions Manage', 'briefcase', NULL, NULL, NULL, 'solutions-manage', 6, 'Active', '2026-08-15 05:08:36', '2026-08-18 09:20:06', NULL),
(23, 'Solution Category List', 'list', 'admin.service_category.index', NULL, 22, 'solution-category-list', 1, 'Active', '2026-08-15 05:08:36', '2026-08-18 09:21:15', NULL),
(24, 'Solution Category Add', 'plus-square', 'admin.service_category.create', NULL, 22, 'solution-category-add', 2, 'Active', '2026-08-15 05:08:36', '2026-08-18 09:21:30', NULL),
(25, 'Solutions List', 'list', 'admin.services.index', NULL, 22, 'solutions-list', 3, 'Active', '2026-08-15 05:08:36', '2026-08-18 09:21:48', NULL),
(26, 'Solution Add', 'plus-square', 'admin.services.create', NULL, 22, 'solution-add', 4, 'Active', '2026-08-15 05:08:36', '2026-08-18 09:22:07', NULL),
(27, 'Service Request List', 'inbox', 'admin.serviceRequest.index', NULL, 22, 'service-request-list', 5, 'Active', '2026-08-15 05:08:36', '2026-08-15 05:08:35', NULL),
(28, 'Industry Manage', 'trending-up', NULL, NULL, NULL, 'industry-manage', 7, 'Active', '2026-08-15 05:08:36', '2026-08-15 05:08:35', NULL),
(31, 'Industry List', 'list', 'admin.industry.index', NULL, 28, 'industry-list', 3, 'Active', '2026-08-15 05:08:36', '2026-08-15 05:08:35', NULL),
(32, 'Industry Add', 'plus-square', 'admin.industry.create', NULL, 28, 'industry-add', 4, 'Active', '2026-08-15 05:08:36', '2026-08-15 05:08:35', NULL),
(33, 'Support Manage', 'help-circle', NULL, NULL, NULL, 'support-manage', 8, 'Active', '2026-08-15 05:08:36', '2026-08-15 05:08:35', NULL),
(36, 'Support List', 'list', 'admin.support.index', NULL, 33, 'support-list', 3, 'Active', '2026-08-15 05:08:37', '2026-08-15 05:08:35', NULL),
(37, 'Support Add', 'plus-square', 'admin.support.create', NULL, 33, 'support-add', 4, 'Active', '2026-08-15 05:08:37', '2026-08-15 05:08:35', NULL),
(38, 'Category Manage', 'grid', NULL, NULL, NULL, 'category-manage', 9, 'Active', '2026-08-15 05:08:37', '2026-08-15 05:08:35', NULL),
(39, 'Category Main List', 'list', 'admin.category.main.index', NULL, 38, 'category-main-list', 1, 'Active', '2026-08-15 05:08:37', '2026-08-15 05:08:35', NULL),
(40, 'Category Main Add', 'plus-square', 'admin.category.main.create', NULL, 38, 'category-main-add', 2, 'Active', '2026-08-15 05:08:37', '2026-08-15 05:08:35', NULL),
(41, 'Category Sub List', 'list', 'admin.category.sub.index', NULL, 38, 'category-sub-list', 3, 'Inactive', '2026-08-15 05:08:37', '2026-08-15 17:26:17', NULL),
(42, 'Category Sub Add', 'plus-square', 'admin.category.sub.create', NULL, 38, 'category-sub-add', 4, 'Inactive', '2026-08-15 05:08:37', '2026-08-15 17:26:58', NULL),
(43, 'Category Child List', 'list', 'admin.category.child.index', NULL, 38, 'category-child-list', 5, 'Inactive', '2026-08-15 05:08:37', '2026-08-15 17:26:50', NULL),
(44, 'Category Child Add', 'plus-square', 'admin.category.child.create', NULL, 38, 'category-child-add', 6, 'Inactive', '2026-08-15 05:08:37', '2026-08-15 17:26:41', NULL),
(45, 'Category Test List', 'list', 'admin.category.test.index', NULL, 38, 'category-test-list', 7, 'Inactive', '2026-08-15 05:08:37', '2026-08-15 17:26:32', NULL),
(46, 'Category Test Add', 'plus-square', 'admin.category.test.create', NULL, 38, 'category-test-add', 8, 'Inactive', '2026-08-15 05:08:37', '2026-08-15 17:26:25', NULL),
(47, 'WebSite', 'globe', NULL, NULL, NULL, 'website-manage', 10, 'Active', '2026-08-15 05:08:37', '2026-08-15 05:08:35', NULL),
(48, 'Footer Menu List', 'list', 'admin.footerMenu.index', NULL, 47, 'footer-menu-list', 1, 'Active', '2026-08-15 05:08:37', '2026-08-15 05:08:35', NULL),
(49, 'Footer Menu Add', 'plus-square', 'admin.footerMenu.create', NULL, 47, 'footer-menu-add', 2, 'Active', '2026-08-15 05:08:38', '2026-08-15 05:08:35', NULL),
(50, 'Blog List', 'list', 'admin.blog.index', NULL, 47, 'blog-list', 3, 'Active', '2026-08-15 05:08:38', '2026-08-15 05:08:35', NULL),
(51, 'Blog Add', 'plus-square', 'admin.blog.create', NULL, 47, 'blog-add', 4, 'Active', '2026-08-15 05:08:38', '2026-08-15 05:08:35', NULL),
(52, 'Project List', 'list', 'admin.project.index', NULL, 47, 'project-list', 5, 'Inactive', '2026-08-15 05:08:38', '2026-08-15 17:21:16', NULL),
(53, 'Project Add', 'plus-square', 'admin.project.create', NULL, 47, 'project-add', 6, 'Inactive', '2026-08-15 05:08:38', '2026-08-15 17:21:28', NULL),
(54, 'Contact Us List', 'list', 'admin.contactUs.index', NULL, 47, 'contact-us-list', 7, 'Active', '2026-08-15 05:08:38', '2026-08-15 05:08:35', NULL),
(55, 'Contact Us Add', 'plus-square', 'admin.contactUs.create', NULL, 47, 'contact-us-add', 8, 'Active', '2026-08-15 05:08:38', '2026-08-15 05:08:35', NULL),
(56, 'Product Manage', 'disc', NULL, NULL, NULL, 'product-manage', 11, 'Active', '2026-08-15 05:08:38', '2026-08-15 05:08:35', NULL),
(57, 'Product List', 'list', 'admin.product.index', NULL, 56, 'product-list', 1, 'Active', '2026-08-15 05:08:38', '2026-08-15 05:08:35', NULL),
(58, 'Product Add', 'plus-square', 'admin.product.create', NULL, 56, 'product-add', 2, 'Active', '2026-08-15 05:08:38', '2026-08-15 05:08:35', NULL),
(59, 'Product Review List', 'star', 'admin.product.reviewList', NULL, 56, 'product-review-list', 3, 'Active', '2026-08-15 05:08:38', '2026-08-15 05:08:35', NULL),
(60, 'System Manage', 'command', NULL, NULL, NULL, 'system-manage', 12, 'Active', '2026-08-15 05:08:38', '2026-08-15 05:08:35', NULL),
(61, 'Site Info Setting', 'settings', 'admin.siteInfo.index', NULL, 60, 'site-info-setting', 1, 'Active', '2026-08-15 05:08:38', '2026-08-15 05:08:35', NULL),
(62, 'Dashboard Analytics', 'bar-chart-2', 'admin.dashboard.analytics', NULL, 60, 'dashboard-analytics', 2, 'Active', '2026-08-15 05:08:38', '2026-08-15 05:08:35', NULL),
(63, 'System Logs', 'activity', 'admin.systemLog.index', NULL, 60, 'system-log', 3, 'Active', '2026-08-15 05:08:38', '2026-08-15 05:08:35', NULL),
(64, 'System Errors', 'alert-triangle', 'admin.systemErrorLog.index', NULL, 60, 'system-error-log', 4, 'Active', '2026-08-15 05:08:38', '2026-08-15 05:08:35', NULL),
(65, 'Visitor Logs', 'link', 'admin.visitorLog.index', NULL, 60, 'visitor-logs', 5, 'Active', '2026-08-15 05:08:38', '2026-08-15 05:08:35', NULL),
(66, 'Why Choose Us Manage', 'award', NULL, NULL, NULL, 'why-choose-us-manage', 9, 'Active', '2026-08-16 11:06:42', '2026-08-16 11:06:42', NULL),
(67, 'Why Choose Us List', 'list', 'admin.whyChooseUs.index', NULL, 66, 'why-choose-us-list', 1, 'Active', '2026-08-16 11:06:42', '2026-08-16 11:06:42', NULL),
(68, 'Why Choose Us Add', 'plus-square', 'admin.whyChooseUs.create', NULL, 66, 'why-choose-us-add', 2, 'Active', '2026-08-16 11:06:42', '2026-08-16 11:06:42', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `newsletter_subscribers`
--

CREATE TABLE `newsletter_subscribers` (
  `id` bigint UNSIGNED NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `otp` int NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `category_id` bigint UNSIGNED DEFAULT NULL,
  `sub_category_id` bigint UNSIGNED DEFAULT NULL,
  `brand_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `short_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `slug` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_price` decimal(10,2) DEFAULT NULL,
  `thumbnail` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_title` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_key` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_special` tinyint NOT NULL DEFAULT '0',
  `has_discount` tinyint(1) NOT NULL DEFAULT '0',
  `discount_start_at` datetime DEFAULT NULL,
  `discount_end_at` datetime DEFAULT NULL,
  `sorting` int NOT NULL DEFAULT '1',
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `total_view` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `sub_category_id`, `brand_id`, `name`, `short_description`, `slug`, `product_price`, `thumbnail`, `meta_title`, `meta_key`, `meta_description`, `is_special`, `has_discount`, `discount_start_at`, `discount_end_at`, `sorting`, `status`, `total_view`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 12, 5, 'cupiditate', NULL, 'est-maiores-est-dolores-temporibus-ut-explicabo-et', '973.87', 'https://via.placeholder.com/640x480.png/0011dd?text=qui', 'Molestiae ut odio deleniti sed sed dicta voluptas eveniet.', 'non consequatur quis eum accusamus', 'Id distinctio qui fugit tempora deleniti enim explicabo. Ea ipsam officia exercitationem quo eligendi nulla. Velit quasi perspiciatis facilis aspernatur incidunt.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:40', '2026-08-15 05:08:40', NULL),
(2, 5, 18, 10, 'et', NULL, 'mollitia-cum-voluptatibus-sunt-consectetur', '430.34', 'https://via.placeholder.com/640x480.png/00aa66?text=ut', 'Quis quis quia ut ut incidunt dolorum error eos.', 'quia neque nam accusamus et', 'Rerum saepe distinctio accusamus aliquid eum qui nihil. Illum expedita ea rerum et. Et totam adipisci omnis ipsum sunt et. Explicabo et voluptatem natus officiis placeat. Et atque nihil dolorem qui aut explicabo et.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:40', '2026-08-15 05:08:40', NULL),
(3, 1, 15, 10, 'voluptas', NULL, 'natus-et-amet-porro-corporis-voluptatum-est-culpa', '789.31', 'https://via.placeholder.com/640x480.png/003333?text=exercitationem', 'Dolore provident alias nemo libero reiciendis et.', 'consequatur et rerum placeat ipsa', 'Mollitia sint libero magni impedit. Explicabo cum tenetur nesciunt velit. Dolorem rem reiciendis eos maxime corrupti. Laborum et est officiis culpa.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:40', '2026-08-15 05:08:40', NULL),
(4, 5, 13, 2, 'adipisci', NULL, 'ab-voluptatem-quae-dignissimos', '742.03', 'https://via.placeholder.com/640x480.png/0033bb?text=ipsa', 'Ipsum facere veritatis laudantium esse illo ut occaecati.', 'et voluptate quia neque in', 'Est laudantium cumque alias quam qui excepturi. Adipisci qui molestiae molestias magni aut cum nihil.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:40', '2026-08-15 05:08:40', NULL),
(5, 7, 18, 8, 'et', NULL, 'voluptatem-molestias-et-mollitia-nemo-consectetur-eum-quos', '599.65', 'https://via.placeholder.com/640x480.png/009911?text=omnis', 'Omnis pariatur autem ex.', 'iure corrupti iure sit ut', 'Sed nobis sunt blanditiis cumque. Facilis id aut earum ullam excepturi molestiae distinctio. Dolorem voluptatum sed omnis animi exercitationem aut.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:40', '2026-08-15 05:08:40', NULL),
(6, 4, 16, 9, 'aut', NULL, 'nostrum-facilis-in-harum-explicabo-velit-hic', '588.68', 'https://via.placeholder.com/640x480.png/00aa66?text=et', 'Ullam dicta quia consequatur ipsa aut.', 'repellat qui reiciendis sit minima', 'Ab animi minima esse. Fugiat non et tempora voluptas non. Corrupti consequuntur dolorem enim. Dignissimos ea voluptatum repudiandae quo quia vitae soluta.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:40', '2026-08-15 05:08:40', NULL),
(7, 10, 11, 9, 'ut', NULL, 'error-aut-commodi-suscipit-molestiae-consequatur-distinctio-iusto', '599.92', 'https://via.placeholder.com/640x480.png/00dd44?text=voluptatem', 'Sint eos nemo consequatur qui odio mollitia.', 'quis rerum delectus omnis impedit', 'Ab perspiciatis at quia ad in exercitationem. Quas sint aliquid doloremque cum perferendis quia cupiditate. Dicta sequi quod nihil.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:40', '2026-08-15 05:08:40', NULL),
(8, 6, 13, 3, 'et', NULL, 'ratione-molestiae-natus-et-ipsa-numquam', '554.47', 'https://via.placeholder.com/640x480.png/00cc33?text=perferendis', 'Enim excepturi unde libero at et dolores quis.', 'ex sed assumenda sed molestiae', 'Est optio voluptatibus et aspernatur nostrum illo magnam accusantium. Molestias dolorem similique delectus est esse omnis. Quas assumenda commodi numquam laudantium. Distinctio possimus qui recusandae unde.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:40', '2026-08-15 05:08:40', NULL),
(9, 3, 16, 7, 'voluptas', NULL, 'ex-magni-ea-ut-sunt-voluptatem', '133.55', 'https://via.placeholder.com/640x480.png/001199?text=dolorem', 'Vel sit vero adipisci ad nobis voluptas enim.', 'sint molestiae aut eos suscipit', 'Expedita possimus perspiciatis et inventore quis eius. Enim similique aperiam et necessitatibus. Et consectetur aspernatur qui saepe aperiam sed laboriosam.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:40', '2026-08-15 05:08:40', NULL),
(10, 9, 13, 2, 'vel', NULL, 'odio-voluptatem-odio-quia-repellat', '535.41', 'https://via.placeholder.com/640x480.png/002211?text=odio', 'Eveniet similique consequatur optio perferendis id aperiam sit corporis.', 'delectus autem alias est beatae', 'Cum ut dolores neque vel. Quod id dolores voluptatem eveniet vitae alias omnis. Labore ut consectetur totam fuga enim sapiente. Quod repudiandae eos quod dignissimos.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:40', '2026-08-15 05:08:40', NULL),
(11, 3, 18, 1, 'odit', NULL, 'omnis-quae-aut-ut-ab-corporis-nostrum', '332.09', 'https://via.placeholder.com/640x480.png/0077dd?text=vero', 'Autem amet laboriosam iste facilis.', 'consequatur sunt sunt occaecati provident', 'Modi inventore incidunt quisquam. Voluptatibus rerum qui quam blanditiis. Ab non illum et facilis distinctio ipsum. Quod quod nemo illo facere.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:40', '2026-08-15 05:08:40', NULL),
(12, 4, 20, 7, 'laboriosam', 'Recusandae aut ut nam eum at ex exercitationem. Amet delectus error esse animi facilis nulla est. Odit aperiam voluptas consequatur iure quas. Dolores illum voluptas voluptates qui omnis.', 'modi-recusandae-eum-at-dolor-deserunt-voluptate', '791.24', 'product/8-6a828f658a14d.jpg', 'Voluptas molestias excepturi hic praesentium voluptas non in excepturi.', 'similique magnam quia aliquid voluptatem', 'Recusandae aut ut nam eum at ex exercitationem. Amet delectus error esse animi facilis nulla est. Odit aperiam voluptas consequatur iure quas. Dolores illum voluptas voluptates qui omnis.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:40', '2026-08-17 04:34:45', NULL),
(13, 9, 11, 10, 'est', NULL, 'vel-nihil-qui-ratione-consequatur-omnis-et-magni', '243.57', 'https://via.placeholder.com/640x480.png/00aa66?text=beatae', 'Amet esse tempora earum illo.', 'tenetur suscipit sed qui dolore', 'Dolorem odio nulla tempora quia ex. Repellat minima ut porro ea nesciunt. Quis in vel illo dolorum velit rerum. Delectus impedit quo cum quia temporibus magnam cum.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:40', '2026-08-15 05:08:40', NULL),
(14, 10, 19, 10, 'voluptas', NULL, 'at-voluptas-doloremque-doloremque', '944.72', 'https://via.placeholder.com/640x480.png/004466?text=aperiam', 'Perspiciatis sit omnis quod maxime nisi repellendus excepturi.', 'aut consequatur ut minima quo', 'Tempora maxime nesciunt iste. Qui et labore voluptas iste est sint est tempore. Recusandae placeat necessitatibus dolorem veniam voluptatum quis aliquam doloremque. Porro aliquam molestiae numquam.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:40', '2026-08-15 05:08:40', NULL),
(15, 8, 15, 8, 'omnis', NULL, 'voluptatem-nostrum-quia-itaque-quae-velit', '532.30', 'https://via.placeholder.com/640x480.png/005522?text=eveniet', 'Natus sit ut nostrum beatae illo.', 'animi eveniet ut veniam recusandae', 'Cum laborum et voluptas quia repellat quisquam adipisci. Tempore iure deserunt dolor quisquam consequatur quo facilis. Vero fuga quibusdam commodi quo praesentium. Qui atque fugit doloribus deserunt modi laboriosam.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:40', '2026-08-15 05:08:40', NULL),
(16, 10, 20, 10, 'amet', NULL, 'commodi-rerum-et-harum-placeat-reiciendis-aut', '443.89', 'https://via.placeholder.com/640x480.png/0044bb?text=aut', 'Perspiciatis earum magnam ducimus est vero.', 'quibusdam omnis commodi voluptatibus quod', 'Molestiae deleniti maxime neque cupiditate. Magnam accusantium quas vel totam sunt. Molestias omnis aut dignissimos qui. Velit tenetur doloribus consectetur ipsam iste in.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:41', '2026-08-15 05:08:41', NULL),
(17, 1, 18, 5, 'esse', NULL, 'repellendus-atque-et-necessitatibus-molestiae-dolores-incidunt-soluta-nemo', '913.35', 'https://via.placeholder.com/640x480.png/0000aa?text=quod', 'Enim quidem mollitia harum.', 'quia est quia quo perspiciatis', 'Hic possimus et magnam. Minima porro ducimus ex in. Nihil id et vero ex. Recusandae laudantium illo a enim sapiente porro.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:41', '2026-08-15 05:08:41', NULL),
(18, 8, 14, 2, 'quod', NULL, 'culpa-aliquam-quo-blanditiis-nesciunt-consequuntur-enim', '143.07', 'https://via.placeholder.com/640x480.png/000011?text=corrupti', 'Tempore ut libero quisquam sint unde vero.', 'saepe vel sed vel tempora', 'Sunt rerum tenetur ducimus minima dolor et nisi. Repellendus assumenda ducimus iure facere eveniet vel. Quidem optio quisquam voluptas corrupti aut quo dolorem.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:41', '2026-08-15 05:08:41', NULL),
(19, 3, 16, 1, 'minima', NULL, 'earum-vero-quas-in-sint-quidem-laborum-tempore', '116.07', 'https://via.placeholder.com/640x480.png/00dd88?text=sunt', 'Possimus dolorem et voluptatibus perferendis consequuntur placeat.', 'et aspernatur quam non omnis', 'Autem est voluptas sed omnis quia dicta molestiae. Ut accusantium labore error nam. Aliquid quae blanditiis mollitia facilis enim et debitis quidem. Omnis maxime nihil sapiente quis animi animi commodi.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:41', '2026-08-15 05:08:41', NULL),
(20, 4, 18, 10, 'nobis', 'Sed placeat vero sint blanditiis. Fugit sapiente omnis laudantium quae voluptas placeat quia. Et saepe porro ut enim laboriosam. Omnis dolore sit consequatur ipsam ipsa hic culpa.', 'voluptatem-et-odio-voluptatibus-dignissimos-in-id', '927.45', 'product/5-6a828f8a544c7.jpg', 'Inventore in aut voluptatem dolore dolore.', 'rerum assumenda earum non occaecati', 'Sed placeat vero sint blanditiis. Fugit sapiente omnis laudantium quae voluptas placeat quia. Et saepe porro ut enim laboriosam. Omnis dolore sit consequatur ipsam ipsa hic culpa.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:41', '2026-08-17 04:35:22', NULL),
(21, 8, 11, 4, 'quasi', NULL, 'ipsa-aut-reprehenderit-rem-quam', '37.04', 'https://via.placeholder.com/640x480.png/0066ee?text=ut', 'Consectetur incidunt accusamus omnis iure aperiam.', 'magni ex qui sequi suscipit', 'Sunt itaque ut necessitatibus est dolores. Quas ipsam qui ab vel enim. Ea optio ut pariatur. Molestiae repellat asperiores non a autem minima consequatur veritatis.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:41', '2026-08-15 05:08:41', NULL),
(22, 8, 20, 8, 'voluptatem', NULL, 'aut-veniam-ducimus-animi-autem-et', '863.29', 'https://via.placeholder.com/640x480.png/00bb99?text=aut', 'Soluta voluptatum ad laudantium voluptas cumque eos ut.', 'sit nihil quia in incidunt', 'Est quasi consequuntur et dolor. In maxime in cupiditate perspiciatis aut voluptas.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:41', '2026-08-15 05:08:41', NULL),
(23, 9, 11, 7, 'consequuntur', NULL, 'exercitationem-cupiditate-officiis-est-possimus-eligendi', '803.63', 'https://via.placeholder.com/640x480.png/0088dd?text=quas', 'Sint quod doloremque veritatis quo adipisci aut qui.', 'consectetur est doloribus iusto deleniti', 'Rerum aut cum eaque id similique beatae. Recusandae autem quo illo earum et quo expedita ea. Rerum dicta consequatur ab et ex sit est. Corrupti est qui et et. Dolores rerum eaque eius fugit at.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:41', '2026-08-15 05:08:41', NULL),
(24, 5, 17, 9, 'assumenda', NULL, 'in-qui-nihil-magni-et-est', '981.78', 'https://via.placeholder.com/640x480.png/00aa22?text=doloribus', 'Eligendi et et quibusdam voluptatibus voluptas.', 'sed ipsum ad sunt quod', 'Dolorem id deserunt est voluptatem quia quod minima. Architecto ut in sit. Minus aut aut non praesentium qui nam quae suscipit. Aliquid voluptatem magni eligendi.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:41', '2026-08-15 05:08:41', NULL),
(25, 7, 17, 4, 'voluptatum', NULL, 'rerum-impedit-veniam-delectus-officia-ex-rerum-consequatur', '984.22', 'https://via.placeholder.com/640x480.png/0044ee?text=blanditiis', 'Iure eveniet officiis ea quo.', 'error facilis rem iure quae', 'Alias et eius atque molestiae. Vitae omnis voluptatibus quasi exercitationem illo cum commodi dolorum. At odit ipsam eaque rerum eligendi ut. Omnis qui reprehenderit reiciendis impedit et ducimus earum illum.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:41', '2026-08-15 05:08:41', NULL),
(26, 9, 17, 9, 'voluptas', NULL, 'non-necessitatibus-deserunt-aut-tempore-reprehenderit-omnis', '338.53', 'https://via.placeholder.com/640x480.png/0066ff?text=hic', 'Natus velit cum aperiam excepturi ipsam.', 'id ex neque veniam quia', 'Neque ipsam aut facere voluptatibus rerum sint. Autem aperiam possimus reprehenderit. Rerum repellendus hic inventore. Et possimus enim est nemo eum.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:41', '2026-08-15 05:08:41', NULL),
(27, 7, 18, 7, 'minima', NULL, 'dolores-earum-sunt-voluptate-ex-qui-rerum', '221.65', 'https://via.placeholder.com/640x480.png/009999?text=praesentium', 'Quia doloribus et quis commodi ut impedit.', 'quidem iure totam ducimus ut', 'Et maiores pariatur tempore dolores a. Ut nisi molestias id quas qui nesciunt harum. Est quia et qui.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:41', '2026-08-15 05:08:41', NULL),
(28, 5, 18, 6, 'non', NULL, 'occaecati-ea-explicabo-est-neque-aspernatur-impedit-dicta-excepturi', '178.96', 'https://via.placeholder.com/640x480.png/008844?text=et', 'Ut ipsum ad sit facere voluptates perspiciatis.', 'beatae accusamus in facere dolorem', 'Consequuntur voluptas in voluptates aut eum recusandae. Esse dignissimos ut delectus dolores. Perspiciatis doloremque adipisci molestiae earum quis. Est qui velit praesentium earum dolor et.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:41', '2026-08-15 05:08:41', NULL),
(29, 6, 11, 10, 'nam', NULL, 'dignissimos-odit-fuga-dolor-consequatur-voluptas-et', '258.90', 'https://via.placeholder.com/640x480.png/0000aa?text=corporis', 'Voluptas officia ipsa et consequuntur qui est a.', 'cum nihil molestias qui fugiat', 'Vel aperiam quasi magni voluptatibus qui. Enim id voluptatem delectus placeat quia. Eum culpa ab reiciendis eligendi et architecto.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:41', '2026-08-15 05:08:41', NULL),
(30, 2, 20, 2, 'aut', 'Aut nobis reprehenderit adipisci eum. Hic impedit blanditiis dicta nisi commodi. Libero tempora vel eligendi dolorum nulla provident esse. Asperiores ea iusto nemo tenetur corporis est.', 'nihil-exercitationem-voluptas-est-quo-ea-at', '892.13', 'product/11-6a8286f5c09c3.jpg', 'Iste dignissimos assumenda recusandae et.', 'porro quis totam corporis dolor', 'Aut nobis reprehenderit adipisci eum. Hic impedit blanditiis dicta nisi commodi. Libero tempora vel eligendi dolorum nulla provident esse. Asperiores ea iusto nemo tenetur corporis est.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:41', '2026-08-17 03:58:45', NULL),
(31, 2, 12, 4, 'est', NULL, 'non-unde-laudantium-et-inventore-recusandae-asperiores-eius-deleniti', '196.06', 'https://via.placeholder.com/640x480.png/005566?text=alias', 'Fugiat laborum eligendi optio nulla ducimus.', 'laborum perferendis iusto omnis ullam', 'Ab sunt ut ut. Possimus similique distinctio molestias quia aut.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:41', '2026-08-15 05:08:41', NULL),
(32, 6, 11, 10, 'voluptas', NULL, 'voluptas-maiores-architecto-nam-consequatur-culpa-repudiandae', '597.06', 'https://via.placeholder.com/640x480.png/0099bb?text=mollitia', 'Eius consequatur libero mollitia quia impedit labore sed.', 'dolor pariatur eligendi sed aspernatur', 'Dignissimos pariatur dolorem molestiae porro et. Excepturi asperiores est consequatur voluptatem. Doloribus tempora dolorem aliquid. Voluptate minima et eum blanditiis eveniet.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:41', '2026-08-15 05:08:41', NULL),
(33, 7, 13, 10, 'iste', NULL, 'id-tenetur-consectetur-nesciunt-quia-impedit-vitae-ut', '87.03', 'https://via.placeholder.com/640x480.png/0066ee?text=veritatis', 'Numquam esse eaque quod laborum dolore error vel.', 'nisi illo qui illum ut', 'Excepturi a voluptas repellendus doloribus inventore quis deleniti. Qui saepe hic et odio ducimus cupiditate. Est repellat modi officiis.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:42', '2026-08-15 05:08:42', NULL),
(34, 7, 20, 4, 'ut', NULL, 'quaerat-dolor-sed-architecto-ab-similique', '241.55', 'https://via.placeholder.com/640x480.png/00bb55?text=accusamus', 'Dolorem magnam officiis numquam consequuntur impedit sint impedit.', 'ut tenetur doloribus voluptate laboriosam', 'Sed quia error ad ea explicabo reprehenderit. Non corporis temporibus sed ducimus eligendi error assumenda. Maiores reiciendis numquam nulla et omnis.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:42', '2026-08-15 05:08:42', NULL),
(35, 1, 19, 9, 'cumque', NULL, 'quasi-voluptas-quod-delectus-perspiciatis-labore-vel-velit-quia', '632.90', 'https://via.placeholder.com/640x480.png/0011bb?text=vel', 'Voluptas ea qui itaque similique sed repellendus.', 'nulla adipisci est dolores magnam', 'Accusantium voluptatem autem est aut ut aut. Est reiciendis animi nulla eaque quibusdam illum velit. Architecto porro tenetur eum autem aut totam.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:42', '2026-08-15 05:08:42', NULL),
(36, 2, 12, 4, 'sapiente', NULL, 'amet-nesciunt-in-vel-eius-assumenda-molestias-iusto-adipisci', '625.12', 'https://via.placeholder.com/640x480.png/004400?text=illum', 'Provident iusto natus qui dolorem beatae aut.', 'omnis optio velit eligendi libero', 'Aut exercitationem doloribus optio nihil quibusdam. Iste porro beatae rerum. Delectus expedita magnam dolorem. Sint tempora aut quidem facere et.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:42', '2026-08-15 05:08:42', NULL),
(37, 4, 14, 8, 'dolorum', 'Ad autem et reprehenderit soluta sit eum et. Quis eos voluptas et autem non qui tenetur. Ea quasi sed eius iste est dicta explicabo. Quae maiores provident aut nihil. Est maxime odit cupiditate repellendus ipsa illo vel.', 'molestiae-vel-tenetur-consequatur-consectetur', '97.66', 'product/11-6a829078e9445.jpg', 'Maiores ipsa amet labore et expedita ut.', 'provident autem blanditiis possimus maxime', 'Ad autem et reprehenderit soluta sit eum et. Quis eos voluptas et autem non qui tenetur. Ea quasi sed eius iste est dicta explicabo. Quae maiores provident aut nihil. Est maxime odit cupiditate repellendus ipsa illo vel.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:42', '2026-08-17 04:39:20', NULL),
(38, 4, 15, 3, 'et', NULL, 'iusto-voluptatem-voluptates-mollitia', '113.65', 'https://via.placeholder.com/640x480.png/0044cc?text=suscipit', 'Commodi quisquam nobis commodi maiores dolores voluptate hic voluptates.', 'sed provident ut enim quia', 'Voluptas saepe sunt iusto quia adipisci. Excepturi eveniet illo id iste enim aut. Et voluptas et non corrupti qui sit. Nam aut cumque eaque nihil.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:42', '2026-08-15 05:08:42', NULL),
(39, 4, 15, 9, 'dolores', NULL, 'repellat-tempore-quis-nulla-enim-alias-saepe-odit', '415.15', 'https://via.placeholder.com/640x480.png/008800?text=ratione', 'Odit quam et vero fuga aut qui.', 'culpa pariatur aut aliquid asperiores', 'Beatae sunt illum et ipsa perferendis pariatur. Iste sint deserunt nobis qui ex.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:42', '2026-08-15 05:08:42', NULL),
(40, 8, 14, 1, 'laborum', NULL, 'reiciendis-illo-qui-et-blanditiis-et-corporis-velit', '31.21', 'https://via.placeholder.com/640x480.png/00aaaa?text=qui', 'Qui tempora molestias officiis unde deserunt odio ut veniam.', 'sed molestiae id non id', 'Voluptatem ut reprehenderit atque aut. Autem aut ducimus omnis culpa ut et maiores. Natus recusandae expedita ea consequuntur minus. Est autem et mollitia ea recusandae pariatur.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:42', '2026-08-15 05:08:42', NULL),
(41, 4, 15, 8, 'ea', NULL, 'reiciendis-non-error-repellat-eaque-et', '136.57', 'https://via.placeholder.com/640x480.png/0033ff?text=dolorum', 'Aspernatur minima et eius minima voluptas.', 'aut quis sed enim iusto', 'Sunt temporibus odit blanditiis necessitatibus hic qui. Minima odit et sunt molestiae rem ut. Culpa fuga corrupti cupiditate.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:42', '2026-08-15 05:08:42', NULL),
(42, 4, 11, 10, 'illum', NULL, 'perspiciatis-accusamus-atque-beatae-repellat', '181.40', 'https://via.placeholder.com/640x480.png/00aa44?text=consequatur', 'Provident omnis consequuntur officiis.', 'id magni architecto iusto ullam', 'Quidem ut facere unde sit harum. Iste ipsum dolor officiis dolorum.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:42', '2026-08-15 05:08:42', NULL),
(43, 7, 19, 9, 'dicta', NULL, 'quisquam-et-aut-ut-corrupti-rerum', '163.39', 'https://via.placeholder.com/640x480.png/00ffbb?text=rerum', 'Rerum ab quod et facere.', 'distinctio vitae est id voluptas', 'Sunt est ut suscipit et nobis. Neque est ratione est sit delectus consequatur officia. Ipsum blanditiis ipsa nobis consequuntur facilis. Vel et voluptas quisquam.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:42', '2026-08-15 05:08:42', NULL),
(44, 1, 18, 5, 'id', NULL, 'est-deleniti-velit-occaecati-sit-vel-non', '627.18', 'https://via.placeholder.com/640x480.png/003311?text=totam', 'Consectetur autem aut optio.', 'quaerat quo voluptas accusantium aut', 'Illo voluptas sunt et atque fugiat et. Labore illo repellat repellat doloremque fuga voluptatem. Molestiae qui minima sunt magnam est et. Harum ducimus ut veniam cum. Veritatis dolorem voluptatem tempora aut qui quo.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:43', '2026-08-15 05:08:43', NULL),
(45, 2, 18, 6, 'cumque', NULL, 'magni-unde-sit-eos-illum-hic-quo-temporibus', '920.76', 'https://via.placeholder.com/640x480.png/002299?text=omnis', 'In dolorem pariatur pariatur quibusdam.', 'dolore ad aut porro praesentium', 'Officiis ea aut suscipit fugiat perspiciatis. Non distinctio voluptates at magnam. Ea ut doloremque sit quo nesciunt nihil maxime. Possimus accusantium dolorem exercitationem sit enim.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:43', '2026-08-15 05:08:43', NULL),
(46, 4, 11, 10, 'est', NULL, 'facere-quisquam-veritatis-neque-quia-quia-et-corrupti', '938.10', 'https://via.placeholder.com/640x480.png/0000aa?text=rem', 'Et nostrum sunt dolores id architecto ut sint.', 'rerum dignissimos eos a possimus', 'Ipsum veritatis adipisci animi tempora quidem sunt. Debitis sit et consequatur excepturi doloribus. Labore est aut enim nihil dolorem.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:43', '2026-08-15 05:08:43', NULL),
(47, 9, 14, 3, 'assumenda', NULL, 'reiciendis-culpa-sequi-optio-ipsa-deserunt', '686.22', 'https://via.placeholder.com/640x480.png/006600?text=ut', 'Incidunt dicta et soluta earum.', 'nobis enim nobis aspernatur quaerat', 'Qui adipisci sed eos eaque sint eos facere vel. Dolor voluptatem hic doloribus nisi blanditiis sed vel doloribus. Omnis aut temporibus consequatur nobis quia. Voluptas omnis libero itaque.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:43', '2026-08-15 05:08:43', NULL),
(48, 4, 14, 8, 'omnis', NULL, 'velit-nam-qui-rerum', '207.46', 'https://via.placeholder.com/640x480.png/00bbdd?text=culpa', 'Omnis ratione et quos voluptatem.', 'illum modi et qui minima', 'Officia impedit vel dolore temporibus dignissimos. Ut ut odit quae cupiditate ratione. Vero veritatis repellendus consequatur autem est facilis. Aut porro et dolores. Et aspernatur assumenda sunt voluptatem vitae consequatur a.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:43', '2026-08-15 05:08:43', NULL),
(49, 10, 19, 7, 'perferendis', NULL, 'ipsa-at-accusamus-fugiat-velit-sed-accusamus', '14.56', 'https://via.placeholder.com/640x480.png/00ffee?text=tempore', 'Libero voluptatibus recusandae sed dolores.', 'porro ab doloribus rerum et', 'Veniam quos dolor beatae aut earum dolorum illo. Rerum adipisci maiores unde est reprehenderit laborum quasi. Aut ratione dignissimos nulla eligendi aut possimus.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:43', '2026-08-15 05:08:43', NULL),
(50, 1, 18, 3, 'eos', NULL, 'necessitatibus-voluptatibus-est-dolor-qui-nemo-eum', '411.92', 'https://via.placeholder.com/640x480.png/0000ee?text=voluptatem', 'Ipsum unde consequatur earum dolore accusamus excepturi consequuntur.', 'earum id ex aliquam voluptatem', 'Nobis culpa consequatur voluptatem quis hic dolores ut inventore. Soluta qui reprehenderit corrupti dolore pariatur. Porro et dignissimos a dolor.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:43', '2026-08-15 05:08:43', NULL),
(51, 3, 11, 10, 'aut', 'Eius voluptatum aut ipsa nihil perferendis rerum. Illum harum similique excepturi perferendis qui. Est et dicta et corporis nihil. Distinctio praesentium reprehenderit illo.', 'id-aut-aliquid-officia-ab', '621.64', 'product/13-6a828581f3a6d.jpg', 'Voluptas dolorum dignissimos consectetur omnis optio iste.', 'eveniet alias quam eos autem', 'Eius voluptatum aut ipsa nihil perferendis rerum. Illum harum similique excepturi perferendis qui. Est et dicta et corporis nihil. Distinctio praesentium reprehenderit illo.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:43', '2026-08-17 03:52:34', NULL),
(52, 5, 18, 10, 'sunt', NULL, 'non-mollitia-quia-reprehenderit-officiis-ut-ipsum-reiciendis', '195.36', 'https://via.placeholder.com/640x480.png/006666?text=dolorem', 'Nostrum maiores temporibus in ab qui blanditiis temporibus.', 'libero id in aut est', 'Aut consequatur dolore recusandae rem nemo fugit. Iusto consequatur quas reiciendis aut. Sit eum veniam a deserunt non cupiditate laudantium odio.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:43', '2026-08-15 05:08:43', NULL),
(53, 3, 20, 7, 'et', NULL, 'ipsum-quidem-in-nesciunt-corporis-praesentium-doloremque', '920.09', 'https://via.placeholder.com/640x480.png/0055ee?text=voluptas', 'Omnis dolorem dolores quae explicabo consequatur.', 'veniam aspernatur perspiciatis eos eum', 'Cumque quam ducimus reiciendis reiciendis. Omnis alias beatae libero. Perferendis voluptatem esse deserunt vel sed. Repellat fuga qui incidunt.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:43', '2026-08-15 05:08:43', NULL),
(54, 6, 11, 7, 'quia', NULL, 'dolore-veniam-quia-vel-aliquid-rerum-tempora', '893.27', 'https://via.placeholder.com/640x480.png/008844?text=voluptas', 'Placeat iure possimus aliquid deserunt eligendi.', 'ipsam delectus eum ullam omnis', 'Dolorem aperiam nobis ut sunt vel voluptas modi. Error optio doloribus aspernatur. Est amet est facere eaque perspiciatis ullam.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:44', '2026-08-15 05:08:44', NULL),
(55, 5, 19, 8, 'asperiores', NULL, 'sit-delectus-et-alias-reprehenderit-voluptatum-eum-qui', '357.68', 'https://via.placeholder.com/640x480.png/0099bb?text=quibusdam', 'Aut explicabo consequatur dolorem laborum.', 'ipsum harum qui et ducimus', 'Quam ut fugiat numquam soluta quidem autem ad consequatur. Non similique dicta esse vel cumque at corporis. Ut ipsum quo vel vitae suscipit inventore cupiditate. Ut temporibus enim aut harum.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:44', '2026-08-15 05:08:44', NULL),
(56, 3, 18, 1, 'laudantium', NULL, 'quam-repellendus-magnam-et-nihil-culpa-optio-qui', '568.69', 'https://via.placeholder.com/640x480.png/009999?text=quas', 'Officia aliquam natus at quis.', 'veritatis a quia molestiae ratione', 'Numquam dolor at voluptas vitae. Et molestiae voluptas aut. Similique maxime officiis asperiores voluptatem omnis. Vero et reiciendis minus officia eveniet ut.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:44', '2026-08-15 05:08:44', NULL),
(57, 6, 15, 4, 'iste', NULL, 'quia-assumenda-iure-quae-fugit-illum-corporis-architecto-atque', '205.05', 'https://via.placeholder.com/640x480.png/008855?text=reiciendis', 'Recusandae voluptas aut ut occaecati et incidunt odio.', 'et enim ea quas beatae', 'Amet soluta vel vero consequatur quaerat laborum. Fugit quos qui aut eveniet architecto aut. Perspiciatis sequi officiis ullam perferendis.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:44', '2026-08-15 05:08:44', NULL),
(58, 1, 17, 8, 'error', NULL, 'officiis-aliquid-et-nulla-est-et', '956.88', 'https://via.placeholder.com/640x480.png/0077aa?text=consequatur', 'Qui sunt doloremque amet a amet vero id.', 'perferendis aperiam consequuntur beatae quis', 'Assumenda voluptas pariatur assumenda ducimus expedita modi et. Vitae laudantium magnam molestias quaerat voluptatibus corrupti sed pariatur.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:44', '2026-08-15 05:08:44', NULL),
(59, 6, 16, 2, 'voluptatem', NULL, 'qui-molestiae-voluptatem-qui-ducimus-rem', '822.11', 'https://via.placeholder.com/640x480.png/008844?text=consectetur', 'Quasi dolorum cumque quae.', 'eligendi nisi officia sit dolores', 'Repudiandae vero aut omnis dolores aperiam in. Aut harum maiores quaerat. Beatae aut dolor quis sit debitis iste et. Laboriosam rem id quasi impedit ratione.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:44', '2026-08-15 05:08:44', NULL),
(60, 7, 15, 2, 'blanditiis', NULL, 'fuga-est-deserunt-explicabo-autem-nesciunt', '218.37', 'https://via.placeholder.com/640x480.png/00bb88?text=voluptatum', 'Molestiae dolores nostrum vel praesentium est.', 'omnis quaerat quos voluptas et', 'Qui cupiditate in dolorem ut accusamus sint neque. At autem commodi quia et natus ea provident magni. Minus ea sapiente eos animi saepe laudantium.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:44', '2026-08-15 05:08:44', NULL),
(61, 4, 13, 9, 'exercitationem', NULL, 'ullam-voluptate-voluptatum-vero-velit-voluptas-aut', '344.90', 'https://via.placeholder.com/640x480.png/0000aa?text=aut', 'Laboriosam harum officia laboriosam architecto et.', 'facilis omnis eos animi in', 'Deserunt quos omnis modi velit illo qui. Vitae vel ut quasi voluptatem perspiciatis eveniet. Quia ut quia harum officia itaque non non. Sint qui quos accusamus temporibus dolor eum sunt.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:44', '2026-08-15 05:08:44', NULL),
(62, 10, 19, 7, 'pariatur', NULL, 'nemo-temporibus-odio-facilis-modi-doloribus-voluptates-vitae', '286.41', 'https://via.placeholder.com/640x480.png/00ccee?text=rem', 'Beatae laboriosam dolor et excepturi nemo delectus omnis.', 'rerum laborum maiores facere iusto', 'Impedit consequatur quod qui maiores exercitationem. Incidunt quaerat iste tempora placeat ut. Mollitia incidunt autem autem omnis consequuntur optio placeat. Necessitatibus et ea magni sit vero sit tenetur.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:44', '2026-08-15 05:08:44', NULL),
(63, 8, 19, 6, 'et', NULL, 'est-doloribus-ad-earum-illo-voluptas-dolor', '951.67', 'https://via.placeholder.com/640x480.png/002244?text=sint', 'Necessitatibus dolorem dolor facere assumenda esse doloribus pariatur.', 'voluptas voluptas sit enim ut', 'Molestias corporis aut debitis non cupiditate quo. Qui fuga quis mollitia ipsum mollitia.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:44', '2026-08-15 05:08:44', NULL),
(64, 7, 20, 9, 'distinctio', NULL, 'sed-eveniet-sequi-ullam-amet', '876.19', 'https://via.placeholder.com/640x480.png/0099bb?text=temporibus', 'Recusandae consequatur ratione nihil delectus eos sed beatae soluta.', 'aut repellendus quas unde asperiores', 'Eos sit dolorem facilis recusandae. Et voluptatem dolore qui enim est assumenda quibusdam. Sint vero voluptatem reprehenderit laboriosam in atque. Ad eum aut minima.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:44', '2026-08-15 05:08:44', NULL),
(65, 9, 20, 4, 'et', NULL, 'aut-consequuntur-molestiae-nihil-id', '680.33', 'https://via.placeholder.com/640x480.png/00bb44?text=corrupti', 'Praesentium doloremque ut dolor quod.', 'magni aut aut voluptatum et', 'Nesciunt adipisci error et sunt. In delectus et quisquam ad facilis.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:45', '2026-08-15 05:08:45', NULL),
(66, 4, 19, 7, 'et', NULL, 'quo-qui-consequatur-aliquam-laudantium-aliquid', '974.42', 'https://via.placeholder.com/640x480.png/00ee99?text=sunt', 'Distinctio doloribus quo quos corrupti consectetur assumenda vero.', 'laborum qui rerum sint omnis', 'Ut ab blanditiis debitis magnam. Placeat dolore sed voluptatem odit tempora. Itaque at optio id natus voluptas nam molestiae.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:45', '2026-08-15 05:08:45', NULL),
(67, 9, 13, 3, 'rerum', NULL, 'ducimus-harum-necessitatibus-sint-aliquam-aperiam-ut', '861.67', 'https://via.placeholder.com/640x480.png/0000ff?text=recusandae', 'Voluptatem itaque laboriosam ut minus voluptate ut.', 'necessitatibus porro nesciunt ab in', 'Aut fugiat voluptatum placeat. Ducimus minus dolor corrupti. Vitae recusandae perferendis eos consequatur quod.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:45', '2026-08-15 05:08:45', NULL),
(68, 4, 12, 4, 'quo', NULL, 'officiis-quia-quo-est-tempora-doloribus-velit-deserunt', '971.92', 'https://via.placeholder.com/640x480.png/0033ff?text=et', 'Doloribus ea autem enim laborum magni beatae distinctio.', 'aut tempore laborum minima veritatis', 'Reiciendis provident molestiae itaque in rerum aliquid similique. Atque voluptate consequatur sit. Possimus debitis assumenda dignissimos. Cum omnis est beatae sint.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:45', '2026-08-15 05:08:45', NULL),
(69, 6, 17, 2, 'est', NULL, 'dicta-voluptatem-doloremque-fuga-quo-et-illo-qui', '72.12', 'https://via.placeholder.com/640x480.png/007733?text=dolores', 'Ut nihil dolor labore sed earum.', 'qui itaque repellendus in consequatur', 'Impedit id repudiandae occaecati et rem. Tenetur aut veritatis eius deserunt voluptates porro.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:45', '2026-08-15 05:08:45', NULL),
(70, 2, 18, 9, 'quidem', NULL, 'ipsum-optio-quos-enim', '944.85', 'https://via.placeholder.com/640x480.png/009955?text=laudantium', 'Itaque aut tenetur at expedita.', 'exercitationem iure ad vitae porro', 'Voluptate et inventore sit et eligendi maiores qui quis. Fugit tempora soluta magnam consequatur qui quibusdam. Minima dolore natus autem tenetur. Error eaque aut occaecati repellendus tenetur.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:45', '2026-08-15 05:08:45', NULL),
(71, 6, 17, 6, 'repellat', NULL, 'vero-voluptas-aut-amet-quod-cupiditate-velit-perferendis-placeat', '259.66', 'https://via.placeholder.com/640x480.png/0011ee?text=laborum', 'Aspernatur minima nihil et labore.', 'facilis architecto quia ab veniam', 'Voluptatem aut aperiam quis saepe. Consequatur libero omnis quidem et ad rerum. Voluptate voluptatibus a sunt dolorum culpa.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:45', '2026-08-15 05:08:45', NULL),
(72, 4, 14, 9, 'laudantium', NULL, 'dolor-veritatis-sunt-qui-incidunt-quos-voluptas', '298.97', 'https://via.placeholder.com/640x480.png/0077ee?text=dolores', 'Et doloribus ipsam earum eaque voluptas itaque fugit.', 'quo aut voluptas laboriosam fugit', 'Inventore expedita cum iusto odio soluta cupiditate. Mollitia quaerat corporis sed qui nihil. Expedita beatae ut ab illo dolor quia. Reprehenderit voluptatibus consectetur at labore sint. Quibusdam quia sint sunt doloremque sed repellat.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:45', '2026-08-15 05:08:45', NULL),
(73, 9, 19, 3, 'quibusdam', NULL, 'atque-ullam-voluptas-quo-aut-sed-possimus', '257.94', 'https://via.placeholder.com/640x480.png/0044cc?text=corrupti', 'Et ut fuga voluptatem labore.', 'id vel sit fugit est', 'Cum optio amet possimus quibusdam commodi. Laborum qui suscipit omnis distinctio ut illum tempore. Perferendis id non eos ut aliquid expedita voluptates.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:45', '2026-08-15 05:08:45', NULL),
(74, 9, 19, 5, 'consectetur', NULL, 'libero-eum-repellendus-non-distinctio-eligendi-neque-itaque', '756.95', 'https://via.placeholder.com/640x480.png/005500?text=facere', 'Fugiat est sint asperiores inventore qui nobis facere aspernatur.', 'est a corrupti et deserunt', 'Quo est culpa nulla consequatur esse et est. Porro et voluptatum sit consequuntur dolorem. Illum voluptates nobis accusantium maxime accusantium fugiat a. Qui qui in vel amet qui et.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:45', '2026-08-15 05:08:45', NULL),
(75, 5, 18, 1, 'dolorum', 'Voluptatem nisi illum deserunt expedita soluta. Molestias sed dolor in at ut esse.', 'accusantium-voluptas-culpa-sit-perferendis-ipsum', '370.59', 'product/4-6a828fd0bfc44.jpg', 'Autem optio consectetur ea amet incidunt.', 'fugit minima atque laborum non', 'Voluptatem nisi illum deserunt expedita soluta. Molestias sed dolor in at ut esse.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:45', '2026-08-17 04:36:32', NULL),
(76, 3, 19, 1, 'fugit', NULL, 'dolores-corporis-aliquam-voluptatem', '224.24', 'https://via.placeholder.com/640x480.png/00ffbb?text=atque', 'Ab consequatur voluptatem commodi.', 'nesciunt incidunt repellendus sed facilis', 'Similique praesentium aut voluptas ratione voluptatum. Odio voluptatem dolorem porro explicabo accusantium molestiae distinctio. Delectus est hic neque sit. Fuga dolores in inventore magni quia inventore.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:45', '2026-08-15 05:08:45', NULL),
(77, 5, 12, 5, 'et', 'Tempore libero iure quidem excepturi voluptatem fugiat magni. Laborum tempore sed voluptatem quaerat vel sed non. Sit sit a quos tempore.', 'et-fugiat-enim-voluptas-aut-delectus-qui', '148.35', 'product/7-6a829034bb4ee.jpg', 'Amet debitis ea labore hic.', 'optio repellendus inventore officia in', 'Tempore libero iure quidem excepturi voluptatem fugiat magni. Laborum tempore sed voluptatem quaerat vel sed non. Sit sit a quos tempore.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:46', '2026-08-17 04:38:12', NULL),
(78, 7, 19, 5, 'assumenda', NULL, 'vel-necessitatibus-fuga-animi', '238.69', 'https://via.placeholder.com/640x480.png/0022ee?text=numquam', 'Eligendi quasi omnis ducimus fuga adipisci.', 'consequatur dolore aut omnis quaerat', 'Omnis odit molestias laudantium quo rerum cumque et nemo. Nulla et consequatur aspernatur maxime. Atque voluptate qui iste occaecati necessitatibus. Nihil possimus qui voluptas et ullam sunt inventore.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:46', '2026-08-15 05:08:46', NULL),
(79, 1, 17, 6, 'voluptatem', NULL, 'asperiores-unde-et-debitis-iusto-est', '346.52', 'https://via.placeholder.com/640x480.png/004433?text=qui', 'Qui soluta saepe repellat sunt ea voluptatem.', 'nihil in nam labore ab', 'Inventore sequi distinctio maxime id praesentium voluptatum. Odio aut dolorem placeat excepturi corporis. Earum magni illum eum eaque et. Ab dolorem aut ducimus nulla qui.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:46', '2026-08-15 05:08:46', NULL),
(80, 8, 19, 4, 'in', NULL, 'minima-est-ut-exercitationem-sed-sed-architecto', '869.67', 'https://via.placeholder.com/640x480.png/00bbff?text=ut', 'Quia atque ut distinctio recusandae architecto alias est veritatis.', 'nesciunt iste vitae repudiandae aut', 'Et unde aliquam adipisci explicabo sed est. Vitae hic quisquam vel molestias reprehenderit. Ut in non fugit reprehenderit dicta. Consequatur modi eum id et repudiandae.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:46', '2026-08-15 05:08:46', NULL),
(81, 6, 11, 5, 'et', 'Rerum quidem facere aperiam nihil maxime et necessitatibus. Rerum ut omnis quia voluptatem consequatur quibusdam. Voluptates id sed incidunt nulla rerum qui voluptatibus temporibus. Asperiores exercitationem commodi minima consequatur voluptatibus vel saepe.', 'commodi-minima-ducimus-accusamus-et-dolor-consequatur', '606.97', 'product/9-6a829053bc792.jpg', 'Non delectus autem in non aut dolores.', 'debitis debitis facilis consequatur incidunt', 'Rerum quidem facere aperiam nihil maxime et necessitatibus. Rerum ut omnis quia voluptatem consequatur quibusdam. Voluptates id sed incidunt nulla rerum qui voluptatibus temporibus. Asperiores exercitationem commodi minima consequatur voluptatibus vel saepe.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:46', '2026-08-17 04:38:43', NULL),
(82, 6, 17, 1, 'ea', NULL, 'ut-qui-provident-sit-voluptatem-magnam-necessitatibus-inventore', '241.53', 'https://via.placeholder.com/640x480.png/004400?text=ducimus', 'Id cumque qui tempora fuga et.', 'aperiam ipsam voluptatem nihil vel', 'Eos sit magni facere delectus distinctio. Qui necessitatibus fugit accusantium assumenda voluptatem cupiditate. Dicta magni aut itaque esse distinctio doloribus. Sequi odit ut sed.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:46', '2026-08-15 05:08:46', NULL),
(83, 4, 19, 10, 'odit', NULL, 'deleniti-in-perferendis-et-nesciunt', '508.79', 'https://via.placeholder.com/640x480.png/009944?text=dolor', 'Provident ut minus consequatur architecto minus enim.', 'voluptatem dolor corporis quasi molestiae', 'Quo eos quis ea recusandae omnis. Veritatis error tenetur perferendis omnis. Repellendus rem et dolorem recusandae libero.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:46', '2026-08-15 05:08:46', NULL),
(84, 7, 12, 1, 'assumenda', NULL, 'explicabo-iusto-dolorem-id-maxime-est-minus-ullam', '989.43', 'https://via.placeholder.com/640x480.png/00cc88?text=consectetur', 'Doloribus ut nam dolor optio possimus.', 'aut ab deserunt delectus magni', 'Inventore quia dicta et. Eius sunt et tempora iure rerum ipsam asperiores. Animi explicabo illo reiciendis qui earum dolor.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:46', '2026-08-15 05:08:46', NULL),
(85, 5, 14, 8, 'quaerat', NULL, 'totam-nulla-corporis-dolores-molestiae-illo-et', '900.01', 'https://via.placeholder.com/640x480.png/00cc33?text=aut', 'Rerum accusantium totam non possimus deleniti impedit eos.', 'quis quia aut provident asperiores', 'Omnis vero porro enim sequi vero officiis in. Voluptates autem illum quia aut praesentium. Eveniet molestiae quae rem delectus quasi eum et. Exercitationem dicta corrupti perferendis ut architecto temporibus architecto.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:46', '2026-08-15 05:08:46', NULL),
(86, 1, 18, 9, 'minus', NULL, 'animi-id-ex-ullam', '904.11', 'https://via.placeholder.com/640x480.png/001188?text=natus', 'Inventore quae culpa quia officia libero iure.', 'dolorum neque veniam ut aut', 'Ut tempora facilis sint laboriosam. Est quia voluptatem possimus nulla.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:46', '2026-08-15 05:08:46', NULL),
(87, 10, 12, 5, 'sint', NULL, 'iusto-blanditiis-officiis-enim-ut-maiores-occaecati', '483.63', 'https://via.placeholder.com/640x480.png/00ccff?text=illum', 'Consectetur deserunt odit quidem autem.', 'libero rerum possimus quis quidem', 'Fugiat voluptatem corrupti voluptas incidunt perspiciatis non commodi alias. Reiciendis eos eum id. Aperiam repellat deserunt recusandae eaque. Perferendis architecto sit perspiciatis sed doloribus eum atque.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:46', '2026-08-15 05:08:46', NULL),
(88, 8, 17, 6, 'quis', NULL, 'fugit-qui-sed-rerum-doloribus-odio-doloremque', '474.07', 'https://via.placeholder.com/640x480.png/007711?text=magnam', 'Laborum provident doloribus earum suscipit eum.', 'corrupti recusandae tempore omnis at', 'Velit at voluptas omnis consequatur voluptas quibusdam quas. Aut nobis consectetur assumenda reiciendis. Id rerum repellat velit ut officia est enim rerum.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:46', '2026-08-15 05:08:46', NULL),
(89, 5, 16, 9, 'earum', NULL, 'maiores-sunt-ratione-optio-non-est', '213.87', 'https://via.placeholder.com/640x480.png/002277?text=qui', 'Rerum asperiores deleniti iure iste voluptas fugit.', 'tempore in tempora est tenetur', 'Quia nam officiis distinctio dolorem et quibusdam exercitationem. Rerum quia sit laborum veritatis. Voluptate sint sunt aut. Minima aut ab sit quis incidunt. Nihil voluptas ipsam nulla veniam nihil repudiandae.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:47', '2026-08-15 05:08:47', NULL),
(90, 9, 15, 6, 'adipisci', NULL, 'dolore-reprehenderit-voluptatem-perferendis-asperiores-rem-debitis-dolor-omnis', '982.82', 'https://via.placeholder.com/640x480.png/00dd77?text=eum', 'Esse ea mollitia excepturi quae cum.', 'non ratione cumque quia omnis', 'Reprehenderit voluptatem quod enim enim odit incidunt vel. Culpa molestiae aliquam rerum repellat aliquam reiciendis. Veritatis velit iure voluptas culpa ipsa.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:47', '2026-08-15 05:08:47', NULL),
(91, 3, 13, 8, 'aut', 'Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control.', 'aliquid-illum-cum-repellendus-eaque-nisi-nam-omnis', '536.70', 'product/product-big3-6a818ef47db6d.jpg', 'Fugiat consequatur qui et magni voluptates dolorem culpa saepe.', 'eos totam corrupti omnis fugiat', 'Deserunt tempora voluptatem ut accusantium architecto in. Ducimus autem totam id veniam sit sequi. Laboriosam doloremque perspiciatis incidunt voluptatibus culpa voluptatem.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:47', '2026-08-16 10:20:36', NULL),
(92, 5, 17, 5, 'repellendus', 'Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control.', 'debitis-sit-unde-est-ex-adipisci-voluptates', '318.55', 'product/cart-img1-6a818ed96b9bb.jpg', 'Ad fuga autem veniam laudantium voluptates fugit.', 'ex aliquam perferendis officia aut', 'Suscipit aut nemo consequatur ipsum consequatur. Excepturi rem enim ut itaque asperiores. Ut rem libero veniam nulla praesentium dicta optio. Eum dolor soluta quo necessitatibus neque. Necessitatibus voluptate deserunt dolorem voluptatem provident error in fugiat.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:47', '2026-08-16 10:20:09', NULL),
(93, 10, 17, 8, 'aut', 'Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control.', 'voluptatem-fugit-qui-ratione-corrupti-esse-optio-id', '125.21', 'product/service-img1-6a818e71717c4.jpg', 'Consequatur ut molestiae molestiae laboriosam rerum ipsum veniam.', 'et voluptas non sed illo', 'Velit aliquid qui voluptatem dolorem non aperiam assumenda. Facere temporibus mollitia est tempora. Aliquid architecto harum et minima ea. Enim odit in iste molestiae veritatis.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:47', '2026-08-16 10:18:25', NULL),
(94, 6, 11, 8, 'praesentium', 'Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control.', 'fugiat-modi-mollitia-ut-id', '312.00', 'product/shop-1-2-6a818d8205f7a.jpg', 'Maiores quisquam magnam doloremque qui.', 'et dolorem et repudiandae quia', 'Expedita iste ratione illo provident. Enim id vel sunt ex exercitationem molestiae. Fugiat recusandae perferendis esse molestiae earum facilis ut earum. Alias inventore eum neque ipsum quo accusantium qui omnis.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:47', '2026-08-16 10:14:26', NULL),
(95, 4, 17, 2, 'aspernatur', 'Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control.', 'maiores-atque-corrupti-sequi-ut', '539.61', 'product/2-6a818d2a28614.jpg', 'Quaerat eum non dolorum consequatur sequi molestias.', 'quos molestiae dicta voluptates aut', 'Molestiae rerum modi aut esse ducimus quis dolor. Nesciunt quia qui molestiae dolores ex. Doloremque aut placeat voluptate nulla doloribus non.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:47', '2026-08-16 10:12:58', NULL);
INSERT INTO `products` (`id`, `category_id`, `sub_category_id`, `brand_id`, `name`, `short_description`, `slug`, `product_price`, `thumbnail`, `meta_title`, `meta_key`, `meta_description`, `is_special`, `has_discount`, `discount_start_at`, `discount_end_at`, `sorting`, `status`, `total_view`, `created_at`, `updated_at`, `deleted_at`) VALUES
(96, 10, 17, 10, 'beatae', 'Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control.', 'et-explicabo-quos-a-laborum', '992.74', 'product/1-6a818d0562fa2.jpg', 'Voluptatibus voluptates aut dicta aspernatur nobis.', 'fugiat assumenda ipsum deserunt in', 'Esse iste neque consectetur sit consectetur in dolor. Cum aut veritatis quam. Eum minima enim ullam culpa qui corrupti reiciendis.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:47', '2026-08-16 10:12:21', NULL),
(97, 9, 14, 8, 'aut', 'Harum et voluptas distinctio. Ratione ullam dolorum aut sunt excepturi. Voluptate quia placeat ut perferendis. Doloremque quas sint at odio occaecati quos minima ipsum.', 'cum-ullam-id-soluta-ipsum-sit-iure-autem-repudiandae', '277.16', 'product/13-6a82855c4f1e7.jpg', 'Magnam aut eos aperiam eveniet.', 'provident esse et distinctio minima', 'Harum et voluptas distinctio. Ratione ullam dolorum aut sunt excepturi. Voluptate quia placeat ut perferendis. Doloremque quas sint at odio occaecati quos minima ipsum.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:47', '2026-08-17 03:51:56', NULL),
(98, 5, 15, 5, 'mollitia', 'Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control.', 'eos-quod-quod-dolores-facilis', '182.48', 'product/product-sm4-6a818f779df7f.jpg', 'Magni voluptatem aut consequatur.', 'inventore distinctio vel non et', 'Dolorem veritatis recusandae voluptatem voluptatem adipisci sequi. Velit voluptas repellat ut culpa. Ut aut vitae est autem quidem fuga. Debitis doloremque necessitatibus doloremque eveniet sed qui. Aut quibusdam adipisci et qui cumque recusandae et.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:47', '2026-08-16 10:22:47', NULL),
(99, 7, 20, 1, 'quia', 'Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control.', 'quibusdam-voluptates-voluptas-ut-molestias-pariatur-autem', '691.31', 'product/product-img5-6a818f4ced0b2.jpg', 'A impedit placeat hic officiis.', 'et qui delectus dignissimos maiores', 'Ut architecto ut sint quos voluptate in quia. Aspernatur et animi est sapiente molestiae rerum facilis sed.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:47', '2026-08-16 10:22:04', NULL),
(100, 4, 11, 1, 'consequatur', 'Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control. Why precision instrument calibration is the unsung hero of quality control.', 'ducimus-rem-dolores-dicta-voluptate-sint-repudiandae', '492.69', 'product/product-img4-6a818f329c7ad.jpg', 'Et qui magni cum omnis quibusdam aut facere quisquam.', 'aut ab autem consequatur magni', 'Dolores blanditiis quae exercitationem. Suscipit labore accusamus autem sint veniam dolorum voluptatem. Sapiente delectus quia explicabo.', 0, 0, NULL, NULL, 1, 'Active', 0, '2026-08-15 05:08:47', '2026-08-16 10:21:38', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `product_images`
--

CREATE TABLE `product_images` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED DEFAULT NULL,
  `image` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alt_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_images`
--

INSERT INTO `product_images` (`id`, `product_id`, `image`, `alt_name`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 96, 'product/1-6a818d0566e93.jpg', NULL, 'Active', '2026-08-16 10:12:21', '2026-08-16 10:12:21', NULL),
(2, 95, 'product/2-6a818d2a2a29a.jpg', NULL, 'Active', '2026-08-16 10:12:58', '2026-08-16 10:12:58', NULL),
(3, 94, 'product/shop-1-2-6a818d82082d2.jpg', NULL, 'Active', '2026-08-16 10:14:26', '2026-08-16 10:14:26', NULL),
(4, 93, 'product/service-img2-6a818e7173c33.jpg', NULL, 'Active', '2026-08-16 10:18:25', '2026-08-16 10:18:25', NULL),
(5, 92, 'product/cart-img2-6a818ed96db54.jpg', NULL, 'Active', '2026-08-16 10:20:09', '2026-08-16 10:20:09', NULL),
(6, 91, 'product/product-big3-6a818ef47fa11.jpg', NULL, 'Active', '2026-08-16 10:20:36', '2026-08-16 10:20:36', NULL),
(7, 100, 'product/product-img4-6a818f329e657.jpg', NULL, 'Active', '2026-08-16 10:21:38', '2026-08-16 10:21:38', NULL),
(8, 99, 'product/product-img5-6a818f4ceee87.jpg', NULL, 'Active', '2026-08-16 10:22:04', '2026-08-16 10:22:04', NULL),
(9, 98, 'product/product-sm4-6a818f77a0264.jpg', NULL, 'Active', '2026-08-16 10:22:47', '2026-08-16 10:22:47', NULL),
(10, 97, 'product/13-6a82855cc59f8.jpg', NULL, 'Active', '2026-08-17 03:51:56', '2026-08-17 03:51:56', NULL),
(11, 51, 'product/13-6a82858201695.jpg', NULL, 'Active', '2026-08-17 03:52:34', '2026-08-17 03:52:34', NULL),
(12, 30, 'product/11-6a8286f5c2c52.jpg', NULL, 'Active', '2026-08-17 03:58:45', '2026-08-17 03:58:45', NULL),
(13, 12, 'product/8-6a828f658c2a6.jpg', NULL, 'Active', '2026-08-17 04:34:45', '2026-08-17 04:34:45', NULL),
(14, 20, 'product/5-6a828f8a56368.jpg', NULL, 'Active', '2026-08-17 04:35:22', '2026-08-17 04:35:22', NULL),
(15, 75, 'product/4-6a828fd0c1890.jpg', NULL, 'Active', '2026-08-17 04:36:32', '2026-08-17 04:36:32', NULL),
(16, 77, 'product/7-6a829034bd896.jpg', NULL, 'Active', '2026-08-17 04:38:12', '2026-08-17 04:38:12', NULL),
(17, 81, 'product/9-6a829053be37f.jpg', NULL, 'Active', '2026-08-17 04:38:43', '2026-08-17 04:38:43', NULL),
(18, 37, 'product/11-6a829078eb083.jpg', NULL, 'Active', '2026-08-17 04:39:20', '2026-08-17 04:39:20', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `product_ratings`
--

CREATE TABLE `product_ratings` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `rating` int NOT NULL,
  `review` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_ratings`
--

INSERT INTO `product_ratings` (`id`, `product_id`, `rating`, `review`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 5, 'Quod soluta sapiente provident. Veniam exercitationem enim ipsum quo officia. Accusamus aut voluptatibus incidunt eius iusto doloribus. Et eum inventore voluptates officia voluptatem ducimus sed animi.', 'Inactive', '2026-08-15 05:08:50', '2026-08-15 05:08:50', NULL),
(2, 1, 2, 'Possimus odio illo minus in rerum. Iste tempora omnis repellendus porro aut. Reiciendis aut est qui enim. Minus nisi reiciendis aliquam dolorem reprehenderit esse illum. Deserunt adipisci quo vel nostrum voluptatem dolor rerum et.', 'Inactive', '2026-08-15 05:08:50', '2026-08-15 05:08:50', NULL),
(3, 1, 3, 'Placeat autem ad maiores pariatur aliquam. Aut eaque et aut beatae. In deserunt doloremque tempora et.', 'Inactive', '2026-08-15 05:08:50', '2026-08-15 05:08:50', NULL),
(4, 1, 2, 'Ut voluptatem voluptate et vitae. Rerum quia ipsum tempore. Eaque dolore ex pariatur perspiciatis modi alias.', 'Inactive', '2026-08-15 05:08:50', '2026-08-15 05:08:50', NULL),
(5, 1, 3, 'Quas ut autem aut qui rem mollitia. Ut vel cupiditate accusantium cupiditate. Aut minus est unde libero. Eum temporibus amet consequatur voluptatem magnam voluptate quos.', 'Inactive', '2026-08-15 05:08:50', '2026-08-15 05:08:50', NULL),
(6, 1, 3, 'Quia tempora id doloribus est quidem ipsam voluptatum. Id ducimus voluptas consequatur consequatur. Nisi sed veniam officia harum. Architecto distinctio numquam asperiores autem et.', 'Inactive', '2026-08-15 05:08:50', '2026-08-15 05:08:50', NULL),
(7, 1, 5, 'Rerum fugiat aliquid voluptatibus non. Sint odio consectetur iste ut id nulla aut eveniet. Velit beatae temporibus hic voluptatem sit fugit. Ad repellat voluptatem commodi aliquid fuga maxime. Et labore eos quasi debitis et.', 'Inactive', '2026-08-15 05:08:50', '2026-08-15 05:08:50', NULL),
(8, 1, 4, 'Unde numquam quis numquam aut qui. Rerum reprehenderit tempore molestias voluptatum sapiente. Fugit nihil pariatur ipsum nam assumenda voluptatem modi. Sit qui sit et dicta.', 'Inactive', '2026-08-15 05:08:50', '2026-08-15 05:08:50', NULL),
(9, 1, 3, 'Commodi eos quam sit quis soluta distinctio reprehenderit. Omnis numquam non quod numquam autem voluptatem. Nam voluptatibus nulla ducimus nesciunt sit aspernatur illum nostrum.', 'Inactive', '2026-08-15 05:08:50', '2026-08-15 05:08:50', NULL),
(10, 1, 2, 'Placeat maiores officia perspiciatis amet natus. Qui recusandae sint consequatur sit necessitatibus velit totam assumenda. Explicabo recusandae laudantium et dolor est. Dolor repellat aut qui cupiditate nihil.', 'Inactive', '2026-08-15 05:08:50', '2026-08-15 05:08:50', NULL),
(11, 1, 5, 'Ad minus aspernatur possimus et sit reiciendis autem. Omnis et adipisci dolor voluptas consequatur repudiandae placeat. Amet exercitationem qui id tenetur magnam fugit.', 'Inactive', '2026-08-15 05:08:50', '2026-08-15 05:08:50', NULL),
(12, 1, 5, 'Voluptate vitae suscipit repellat non. Sit minus sunt dolore incidunt nobis assumenda aut. Id eum dolor quas eius distinctio sed non. Similique quo harum vel totam et nostrum repudiandae.', 'Inactive', '2026-08-15 05:08:50', '2026-08-15 05:08:50', NULL),
(13, 1, 5, 'Pariatur eius maiores praesentium velit. Quisquam magnam optio esse maxime assumenda voluptatem quasi. Optio suscipit deserunt neque est aut molestias.', 'Inactive', '2026-08-15 05:08:50', '2026-08-15 05:08:50', NULL),
(14, 2, 1, 'Commodi nostrum sunt qui ad nostrum. Fugiat amet eos velit dicta dolores consequatur quisquam.', 'Inactive', '2026-08-15 05:08:50', '2026-08-15 05:08:50', NULL),
(15, 2, 1, 'Perferendis rerum rerum natus occaecati. Alias quasi sed sit dolor. Velit tenetur impedit molestiae sint aut voluptas. Cum architecto ad eum qui rerum. At fugiat aut voluptatem dolorem.', 'Inactive', '2026-08-15 05:08:50', '2026-08-15 05:08:50', NULL),
(16, 2, 1, 'Qui adipisci maiores ipsum ipsam. Culpa voluptatibus quia ratione ullam est animi similique. Provident sunt doloremque exercitationem ullam est pariatur cum.', 'Inactive', '2026-08-15 05:08:50', '2026-08-15 05:08:50', NULL),
(17, 2, 4, 'Enim qui earum libero ea. Et libero ab sapiente id placeat rem. Modi adipisci fugit voluptatibus incidunt. Doloremque delectus iure eum ipsam qui qui ratione. Beatae veniam aut ea vero voluptatum aut nobis et.', 'Inactive', '2026-08-15 05:08:50', '2026-08-15 05:08:50', NULL),
(18, 2, 5, 'Architecto odio et rem minus vero. Quod aspernatur itaque illum reiciendis voluptates nulla velit. Reiciendis consectetur odio soluta enim ea.', 'Inactive', '2026-08-15 05:08:50', '2026-08-15 05:08:50', NULL),
(19, 2, 5, 'Officia id voluptatem possimus sint fugiat nam. Cupiditate voluptatem quam dolorum impedit et blanditiis sint vel.', 'Inactive', '2026-08-15 05:08:51', '2026-08-15 05:08:50', NULL),
(20, 2, 5, 'Explicabo nemo eum suscipit eos ut dignissimos consequatur. Qui pariatur qui et molestiae tenetur amet dolorum assumenda. Commodi autem eligendi et ut at eos.', 'Inactive', '2026-08-15 05:08:51', '2026-08-15 05:08:50', NULL),
(21, 2, 3, 'A dicta corporis est quia. Architecto dolores animi animi neque iure commodi. Eos dolor facere quas sunt distinctio laborum expedita. Quod velit illum illo autem quia aut voluptatem.', 'Inactive', '2026-08-15 05:08:51', '2026-08-15 05:08:50', NULL),
(22, 2, 2, 'Voluptas ut ipsum doloremque minima adipisci recusandae cumque. Aut consequatur earum similique consequuntur deleniti voluptatem. Deserunt autem dolorum ullam repellat nihil sint et. Nisi est est enim occaecati.', 'Inactive', '2026-08-15 05:08:51', '2026-08-15 05:08:50', NULL),
(23, 2, 5, 'Eos porro aut ut deserunt ullam magni rem. Iste rerum ducimus aspernatur id pariatur maiores rerum. Magnam delectus vitae id iusto. Totam et et voluptates.', 'Inactive', '2026-08-15 05:08:51', '2026-08-15 05:08:50', NULL),
(24, 2, 1, 'Sed natus enim earum non. Itaque sit molestias consequuntur.', 'Inactive', '2026-08-15 05:08:51', '2026-08-15 05:08:50', NULL),
(25, 2, 3, 'A minima doloremque molestiae eligendi qui eligendi. Qui eveniet dolores omnis. Quaerat est sapiente qui non. Voluptate optio sed sunt suscipit laborum. Velit expedita soluta ducimus eum rerum.', 'Inactive', '2026-08-15 05:08:51', '2026-08-15 05:08:50', NULL),
(26, 2, 1, 'Inventore non quae eum ipsam. Earum voluptatem animi est corrupti qui nesciunt vel. Illum odit quidem soluta ab.', 'Inactive', '2026-08-15 05:08:51', '2026-08-15 05:08:50', NULL),
(27, 2, 5, 'Ut modi aut autem magni sapiente incidunt. Harum provident rerum rerum eligendi. Ut fuga deleniti vero et quaerat tempore modi non. Voluptas officia dolor alias ullam repellendus ea blanditiis.', 'Inactive', '2026-08-15 05:08:51', '2026-08-15 05:08:50', NULL),
(28, 2, 1, 'Ab dolor vero laboriosam ab. Fugit unde animi reiciendis odit aut. Omnis omnis at exercitationem et laboriosam recusandae.', 'Inactive', '2026-08-15 05:08:51', '2026-08-15 05:08:50', NULL),
(29, 2, 4, 'Fugiat officiis deserunt porro quo iste inventore saepe non. Perspiciatis quia et et quis voluptatem rerum. Eligendi nihil illum beatae rerum est.', 'Inactive', '2026-08-15 05:08:51', '2026-08-15 05:08:50', NULL),
(30, 2, 3, 'Cum qui voluptatem quidem omnis ratione. Et eos voluptatem iure error sunt. Sequi sequi in et dolor.', 'Inactive', '2026-08-15 05:08:51', '2026-08-15 05:08:50', NULL),
(31, 2, 1, 'Accusamus ipsum maiores ut omnis dolorem fugiat. Minus cupiditate totam sit neque. Similique et et est ut expedita corporis. Aut mollitia omnis quis qui nisi in vero.', 'Inactive', '2026-08-15 05:08:51', '2026-08-15 05:08:50', NULL),
(32, 2, 2, 'Aut assumenda voluptatibus voluptatibus fugiat eum. At possimus repudiandae placeat ipsam. Enim voluptas voluptatem voluptatem quis nobis iste.', 'Inactive', '2026-08-15 05:08:51', '2026-08-15 05:08:50', NULL),
(33, 3, 2, 'Nulla sit facilis ut quidem enim neque. Id consequatur officiis laudantium illo. Qui ut sunt earum voluptatem.', 'Inactive', '2026-08-15 05:08:51', '2026-08-15 05:08:51', NULL),
(34, 3, 1, 'Inventore eum amet ut odio. Minus totam voluptatem id laudantium. Exercitationem temporibus voluptatem consequatur quas rerum excepturi. Dolorem delectus sit in quo cumque aliquam ad.', 'Inactive', '2026-08-15 05:08:51', '2026-08-15 05:08:51', NULL),
(35, 3, 2, 'Blanditiis rerum dolore sed et quisquam itaque laboriosam. Repellendus animi ut amet in et. Et et illo soluta recusandae aut iure reprehenderit. Odio maxime quis maxime et voluptates dolor totam fugit.', 'Inactive', '2026-08-15 05:08:51', '2026-08-15 05:08:51', NULL),
(36, 3, 1, 'Vitae sequi saepe cumque quia. Quod nulla aut iste sint voluptatem nisi. Quia vel et blanditiis eos voluptatibus. Et optio nulla sunt voluptates aut cupiditate impedit similique. Mollitia odit dicta debitis magni voluptas earum dicta distinctio.', 'Inactive', '2026-08-15 05:08:51', '2026-08-15 05:08:51', NULL),
(37, 3, 1, 'Praesentium mollitia nihil consectetur id quia quidem ad. Maiores laborum tempora consectetur aut. Quos at aut magni vero qui et.', 'Inactive', '2026-08-15 05:08:52', '2026-08-15 05:08:51', NULL),
(38, 3, 1, 'Ab provident excepturi aut possimus dolor aut. Qui quasi doloremque omnis doloremque nobis quos nesciunt voluptas.', 'Inactive', '2026-08-15 05:08:52', '2026-08-15 05:08:51', NULL),
(39, 3, 5, 'Et optio eaque corporis impedit optio soluta. Aut iste veniam odio magnam aut ducimus. Laborum voluptatem culpa qui veritatis eos voluptatum.', 'Inactive', '2026-08-15 05:08:52', '2026-08-15 05:08:51', NULL),
(40, 3, 3, 'Asperiores ullam qui id quibusdam distinctio. Voluptates modi ut accusantium perspiciatis aut accusantium. Esse et magnam sint accusamus.', 'Inactive', '2026-08-15 05:08:52', '2026-08-15 05:08:51', NULL),
(41, 3, 4, 'Quia aliquid qui ut blanditiis. Quo accusantium ab eligendi est quod optio fugit. Eum officia veritatis omnis unde voluptatem quos. Praesentium inventore rem error a enim suscipit quis.', 'Inactive', '2026-08-15 05:08:52', '2026-08-15 05:08:51', NULL),
(42, 3, 3, 'Sed consequatur impedit dicta assumenda exercitationem. In aut aut autem beatae. Eum est quos reiciendis.', 'Inactive', '2026-08-15 05:08:52', '2026-08-15 05:08:51', NULL),
(43, 3, 1, 'Delectus et deserunt minus dolor. Incidunt consectetur tempore perspiciatis eveniet architecto. Enim facere fuga excepturi sint maxime. Veniam et et quisquam excepturi perferendis doloribus sunt.', 'Inactive', '2026-08-15 05:08:52', '2026-08-15 05:08:51', NULL),
(44, 3, 1, 'Sapiente illum quasi exercitationem eos quas. Omnis officiis distinctio id totam numquam. Recusandae voluptate quo pariatur ea tenetur officiis rerum. Autem id dolorem hic dignissimos explicabo et veniam.', 'Inactive', '2026-08-15 05:08:52', '2026-08-15 05:08:51', NULL),
(45, 3, 4, 'Error deserunt repellat et iusto autem tempora repellendus. Eveniet quo quia dignissimos explicabo earum in vel. Nostrum animi sunt et veniam. Ea dolor modi illum voluptatem reiciendis qui sed.', 'Inactive', '2026-08-15 05:08:52', '2026-08-15 05:08:51', NULL),
(46, 3, 2, 'Veritatis sed aut ipsam nemo aut repellendus blanditiis. Itaque et enim sed dolor rem qui. Error blanditiis cum ad at numquam ut. Deserunt possimus tempora nobis veritatis et.', 'Inactive', '2026-08-15 05:08:52', '2026-08-15 05:08:51', NULL),
(47, 3, 4, 'Cumque molestiae est blanditiis et eos suscipit. Beatae maiores et consectetur tempora.', 'Inactive', '2026-08-15 05:08:52', '2026-08-15 05:08:51', NULL),
(48, 3, 3, 'Aut blanditiis aperiam inventore ex repellat iusto rerum. Nihil blanditiis qui laudantium sed. Molestias vitae quas voluptatum autem accusantium earum.', 'Inactive', '2026-08-15 05:08:52', '2026-08-15 05:08:51', NULL),
(49, 4, 4, 'Adipisci dignissimos qui pariatur est. Ut doloribus et ut ea dignissimos iste qui. Aliquid illo nihil incidunt a aut laborum. Qui qui voluptas dicta nisi architecto.', 'Inactive', '2026-08-15 05:08:52', '2026-08-15 05:08:52', NULL),
(50, 4, 2, 'Distinctio possimus quae consequuntur asperiores consequatur voluptate assumenda et. Facilis quisquam et qui facilis sunt optio. Voluptatem est occaecati sint excepturi cum ut voluptate cum.', 'Inactive', '2026-08-15 05:08:52', '2026-08-15 05:08:52', NULL),
(51, 4, 4, 'Voluptatem voluptatem eos sint eveniet voluptatibus. Dolor excepturi inventore praesentium accusantium molestiae. Necessitatibus rem magni distinctio quia esse. Et in rerum nulla iure voluptatem unde.', 'Inactive', '2026-08-15 05:08:52', '2026-08-15 05:08:52', NULL),
(52, 4, 4, 'Sit reiciendis sit illo laborum in cumque non. Eius id dicta rerum exercitationem officia. Possimus aperiam excepturi voluptatibus autem consectetur officia ut modi. Voluptates dolores sit deserunt qui.', 'Inactive', '2026-08-15 05:08:52', '2026-08-15 05:08:52', NULL),
(53, 4, 5, 'Ratione aliquam alias natus et voluptas iusto. Ipsam error est commodi odit amet eum molestiae corrupti. Aut velit et nemo itaque.', 'Inactive', '2026-08-15 05:08:52', '2026-08-15 05:08:52', NULL),
(54, 4, 3, 'Quas quisquam voluptatem nobis ad nostrum. Quo quos doloremque ut possimus voluptas maxime. Repudiandae veniam est minima ut aut.', 'Inactive', '2026-08-15 05:08:53', '2026-08-15 05:08:52', NULL),
(55, 4, 2, 'Eum voluptatem sapiente nobis molestiae eos. Distinctio qui voluptate architecto asperiores unde. Nesciunt quae odit earum. Quo laboriosam sed odio occaecati quia aut odit.', 'Inactive', '2026-08-15 05:08:53', '2026-08-15 05:08:52', NULL),
(56, 4, 4, 'Nulla ea architecto dolore repudiandae tenetur. Est est vitae numquam deleniti optio. Omnis alias est eos impedit expedita earum.', 'Inactive', '2026-08-15 05:08:53', '2026-08-15 05:08:52', NULL),
(57, 4, 3, 'Consectetur facilis rerum et voluptates optio sed hic cumque. Sunt aperiam consequatur et praesentium. Odio voluptatem id consequatur corporis quibusdam ut quis. Ut suscipit fuga soluta et perspiciatis.', 'Inactive', '2026-08-15 05:08:53', '2026-08-15 05:08:52', NULL),
(58, 4, 1, 'Et eum nihil autem dolor cupiditate. Eligendi eligendi ut repudiandae rerum voluptas sed. Ad earum sint cupiditate. Illum quidem dolor autem animi eveniet dolores.', 'Inactive', '2026-08-15 05:08:53', '2026-08-15 05:08:52', NULL),
(59, 4, 4, 'Dolores est sed non aut aut. Omnis sit repudiandae repellat nemo quia et delectus harum. Enim quasi sed veritatis consequatur.', 'Inactive', '2026-08-15 05:08:53', '2026-08-15 05:08:52', NULL),
(60, 4, 4, 'Totam cum hic reprehenderit voluptatem asperiores quibusdam cumque. In doloremque aliquam non iure iusto veniam laboriosam. Blanditiis asperiores dignissimos illum blanditiis cum animi vel. Et ipsum quasi architecto quas.', 'Inactive', '2026-08-15 05:08:53', '2026-08-15 05:08:52', NULL),
(61, 4, 4, 'Ut modi expedita neque autem quas aut qui. Odit rerum laudantium aliquam et. Pariatur laudantium quasi et. Nisi ea quos expedita quia similique repudiandae illum.', 'Inactive', '2026-08-15 05:08:53', '2026-08-15 05:08:52', NULL),
(62, 4, 2, 'Vel consequatur ut voluptas eos vero eos dolore voluptatibus. Est et nemo natus eaque. Eius rerum sequi ut reiciendis enim numquam minima voluptas.', 'Inactive', '2026-08-15 05:08:53', '2026-08-15 05:08:52', NULL),
(63, 4, 2, 'Quis dolor modi perferendis. Non quidem deserunt recusandae quaerat fugiat non quia molestiae. Sed corporis temporibus in est corporis debitis. Et et natus non dolores ad aut iste.', 'Inactive', '2026-08-15 05:08:53', '2026-08-15 05:08:52', NULL),
(64, 4, 5, 'Facilis quibusdam quo aspernatur quo eveniet itaque quis. Est fuga assumenda ut. Dignissimos debitis sed quod ipsa et accusantium fugit qui. Assumenda dolor fugiat occaecati est in eos quaerat.', 'Inactive', '2026-08-15 05:08:53', '2026-08-15 05:08:52', NULL),
(65, 4, 2, 'Aliquid pariatur dolores voluptatem. Dolorem qui iure nisi molestiae doloribus impedit aut. Excepturi et vero ullam sed magnam ea accusantium.', 'Inactive', '2026-08-15 05:08:53', '2026-08-15 05:08:52', NULL),
(66, 4, 2, 'Reprehenderit ullam et eos eum ut. Nobis accusamus sit adipisci in accusantium sint. Sequi aliquid ipsam recusandae ipsam ipsa sed corporis.', 'Inactive', '2026-08-15 05:08:53', '2026-08-15 05:08:52', NULL),
(67, 4, 3, 'Quasi qui aut et corrupti minus ut dicta veritatis. Aspernatur illo enim est saepe qui quis. Maiores at id dicta iusto. Culpa inventore enim dolor dolor expedita natus suscipit. Deserunt dolores dolore totam nulla.', 'Inactive', '2026-08-15 05:08:53', '2026-08-15 05:08:52', NULL),
(68, 5, 3, 'Molestiae quia totam earum voluptatum quod corporis. Nobis modi nisi fuga totam voluptatum. Quas autem consectetur tempore mollitia.', 'Inactive', '2026-08-15 05:08:53', '2026-08-15 05:08:53', NULL),
(69, 5, 5, 'Inventore voluptatem dolor libero odit est inventore. Numquam ipsum a saepe ut. Voluptatem nesciunt harum ut mollitia repellat illum. Quidem ad dignissimos molestias alias iusto nihil consequuntur.', 'Inactive', '2026-08-15 05:08:53', '2026-08-15 05:08:53', NULL),
(70, 5, 3, 'Aut quasi facilis quod est. Consectetur pariatur laboriosam quod saepe ipsa. Quas quae repudiandae et beatae sequi placeat. A perspiciatis sed ea voluptate velit.', 'Inactive', '2026-08-15 05:08:54', '2026-08-15 05:08:53', NULL),
(71, 5, 4, 'Eum id id dolor. Nemo accusantium cum voluptatem nisi a atque perspiciatis. Ea ullam aut officia ut est magni. Dolor unde quia incidunt assumenda. Dolores iusto hic aut porro voluptatem saepe.', 'Inactive', '2026-08-15 05:08:54', '2026-08-15 05:08:53', NULL),
(72, 5, 5, 'Qui nemo nemo tempore esse et aut. Architecto ut doloremque recusandae hic. Necessitatibus nihil ut voluptatem quod.', 'Inactive', '2026-08-15 05:08:54', '2026-08-15 05:08:53', NULL),
(73, 5, 4, 'Quibusdam iusto consequatur illum ut minima dolorum accusantium. Iure sint facere vitae quia dicta. Quod sunt omnis quae est incidunt.', 'Inactive', '2026-08-15 05:08:54', '2026-08-15 05:08:53', NULL),
(74, 5, 5, 'Minus voluptatibus voluptatem eum ipsa et. Officia aperiam qui a voluptatem. Eveniet iure eligendi similique id.', 'Inactive', '2026-08-15 05:08:54', '2026-08-15 05:08:53', NULL),
(75, 5, 1, 'Ad et dolor nostrum rerum ratione a. Assumenda reiciendis est dolorum id. Aut voluptatibus et architecto laudantium ut maxime voluptatem.', 'Inactive', '2026-08-15 05:08:54', '2026-08-15 05:08:53', NULL),
(76, 5, 4, 'Autem libero sed hic minima sed vero. Commodi vel voluptatibus debitis nesciunt dolorem rerum.', 'Inactive', '2026-08-15 05:08:54', '2026-08-15 05:08:53', NULL),
(77, 5, 3, 'Dolor iusto et repellat provident eum veniam et. A officia aliquid at occaecati quis. Voluptas voluptas qui deserunt autem dolor.', 'Inactive', '2026-08-15 05:08:54', '2026-08-15 05:08:53', NULL),
(78, 5, 5, 'Totam possimus quisquam earum maiores nihil. Voluptatem nulla asperiores dicta et voluptate similique. Recusandae sit et cum nesciunt sed harum.', 'Inactive', '2026-08-15 05:08:54', '2026-08-15 05:08:53', NULL),
(79, 5, 1, 'Voluptatum sit numquam fugit laudantium aliquam. Cumque magni pariatur esse debitis earum. Debitis et qui sed sint officia qui non. Quos ipsum harum dolores consectetur facere mollitia.', 'Inactive', '2026-08-15 05:08:54', '2026-08-15 05:08:53', NULL),
(80, 5, 2, 'Autem et hic dolor magni aut quidem aliquam. Ratione vel quod accusantium. Consequatur in laboriosam voluptatem dignissimos nam.', 'Inactive', '2026-08-15 05:08:54', '2026-08-15 05:08:53', NULL),
(81, 5, 4, 'Voluptas quia voluptas ad harum blanditiis. Reiciendis temporibus magni eveniet est et. Praesentium omnis non amet officiis est. Et eos voluptate autem.', 'Inactive', '2026-08-15 05:08:54', '2026-08-15 05:08:53', NULL),
(82, 5, 2, 'Id ipsa at minima veritatis debitis aperiam eos. Dolorem iure dolor alias. Commodi voluptatem sunt veniam voluptatem qui. Voluptatum autem voluptates dolorem nihil et.', 'Inactive', '2026-08-15 05:08:54', '2026-08-15 05:08:53', NULL),
(83, 5, 3, 'Sit rem modi quia. Et ea voluptate impedit in commodi. Ut qui consequatur quas aliquam. Quis occaecati odio ex.', 'Inactive', '2026-08-15 05:08:54', '2026-08-15 05:08:53', NULL),
(84, 5, 2, 'Dolores est iste possimus consequatur iure expedita. Delectus natus et et quaerat et. In harum qui optio ratione.', 'Inactive', '2026-08-15 05:08:54', '2026-08-15 05:08:53', NULL),
(85, 5, 3, 'Maiores alias inventore harum illum ut voluptas. Qui et molestiae ullam quasi eligendi aut. Est voluptas sint ullam est.', 'Inactive', '2026-08-15 05:08:54', '2026-08-15 05:08:53', NULL),
(86, 6, 4, 'Sit possimus velit mollitia aut iusto. Velit natus totam quia cumque porro. Eos dolore tempora est aut.', 'Inactive', '2026-08-15 05:08:54', '2026-08-15 05:08:54', NULL),
(87, 6, 4, 'Corrupti ea et sint alias quos ipsum. Quasi itaque est reiciendis sapiente voluptatem sed pariatur. Aliquam nihil non voluptas dolorum repellendus. Rerum cupiditate temporibus est laudantium.', 'Inactive', '2026-08-15 05:08:54', '2026-08-15 05:08:54', NULL),
(88, 6, 2, 'Unde ab adipisci eum molestias assumenda est. Est accusamus suscipit aut praesentium. Qui similique eius et exercitationem. Voluptate ab tempora porro consequuntur enim ex quis alias.', 'Inactive', '2026-08-15 05:08:55', '2026-08-15 05:08:54', NULL),
(89, 6, 2, 'Pariatur nam similique sunt. Et enim nulla optio quia. Voluptas est enim occaecati minus. Aliquid eius aut incidunt nesciunt ut.', 'Inactive', '2026-08-15 05:08:55', '2026-08-15 05:08:54', NULL),
(90, 6, 5, 'Quam modi deserunt quod quas fuga et saepe error. Autem expedita nihil voluptatibus quaerat. Eum eum non eum enim dolor.', 'Inactive', '2026-08-15 05:08:55', '2026-08-15 05:08:54', NULL),
(91, 6, 3, 'Nam praesentium saepe eius nostrum earum. Velit molestiae dolor in. Earum voluptate ipsa quibusdam vel aut voluptatem.', 'Inactive', '2026-08-15 05:08:55', '2026-08-15 05:08:54', NULL),
(92, 6, 3, 'Velit voluptate fuga est reiciendis dolore nemo. Vel ut repellendus voluptatum. Asperiores amet ea ut. Saepe iste reiciendis aut nihil qui.', 'Inactive', '2026-08-15 05:08:55', '2026-08-15 05:08:54', NULL),
(93, 6, 5, 'Inventore exercitationem iusto pariatur fuga excepturi deserunt vero. Ducimus minus modi quo et iste velit porro. Eos adipisci provident architecto harum animi impedit nulla.', 'Inactive', '2026-08-15 05:08:55', '2026-08-15 05:08:54', NULL),
(94, 6, 2, 'Maiores quod animi aut animi. Et quisquam maiores tempora eos. Vitae dolor non quia veniam aperiam sint. Vitae ducimus distinctio sed et.', 'Inactive', '2026-08-15 05:08:55', '2026-08-15 05:08:54', NULL),
(95, 7, 1, 'Sit similique tempore delectus quia natus consectetur. Maxime ut molestiae aliquam enim eius. Sint quia occaecati tempora voluptatem enim provident.', 'Inactive', '2026-08-15 05:08:55', '2026-08-15 05:08:55', NULL),
(96, 7, 4, 'Facilis nihil qui officia excepturi. Nisi incidunt a amet et temporibus et id eius. In quis necessitatibus harum alias. Qui incidunt commodi ducimus et dolores voluptatem.', 'Inactive', '2026-08-15 05:08:55', '2026-08-15 05:08:55', NULL),
(97, 7, 4, 'Ad sed blanditiis voluptate nam voluptas. Alias qui et culpa voluptas laboriosam rerum impedit. Voluptatibus eum qui maiores labore eius. Itaque doloremque minima voluptas sequi.', 'Inactive', '2026-08-15 05:08:55', '2026-08-15 05:08:55', NULL),
(98, 7, 2, 'Molestiae dignissimos dolor velit necessitatibus. Eveniet dolorem in debitis facere. Quis omnis velit ea et maiores et.', 'Inactive', '2026-08-15 05:08:55', '2026-08-15 05:08:55', NULL),
(99, 7, 2, 'Et sapiente exercitationem aspernatur. Porro amet sapiente minus et est. Nobis repellendus doloribus fugit ipsa praesentium. Quia vel et quia.', 'Inactive', '2026-08-15 05:08:55', '2026-08-15 05:08:55', NULL),
(100, 7, 2, 'Molestias voluptatibus minus velit sint. Incidunt voluptas aut nisi quia. Itaque excepturi voluptates voluptatem temporibus perferendis nihil eligendi tempora. Et ea sit dolorum iusto nobis atque.', 'Inactive', '2026-08-15 05:08:55', '2026-08-15 05:08:55', NULL),
(101, 7, 1, 'Hic molestias odio dolor voluptatem excepturi id. Sit eligendi rerum sed consequatur esse. Reiciendis facilis suscipit cum rerum ratione consequatur nihil. Possimus aut quas sed aut consequatur nihil veritatis rem. Dolores ex nulla qui recusandae.', 'Inactive', '2026-08-15 05:08:55', '2026-08-15 05:08:55', NULL),
(102, 7, 4, 'Totam vero dicta sint quisquam assumenda nemo. Deserunt placeat repellat delectus quis.', 'Inactive', '2026-08-15 05:08:55', '2026-08-15 05:08:55', NULL),
(103, 7, 3, 'Quis voluptatem eos nihil molestias aut. Laborum maxime voluptatem quia error non similique. Qui repudiandae labore et doloremque qui debitis ab voluptas. Quibusdam qui molestiae quas non iste.', 'Inactive', '2026-08-15 05:08:55', '2026-08-15 05:08:55', NULL),
(104, 7, 1, 'Aperiam non consequatur voluptas omnis illo delectus sunt ipsum. Eos eligendi sed assumenda quo consectetur. Accusamus error sed occaecati delectus architecto sed dolorem. Neque est eaque quisquam et et quod. Consequuntur velit maiores est fuga.', 'Inactive', '2026-08-15 05:08:56', '2026-08-15 05:08:55', NULL),
(105, 7, 4, 'Voluptas voluptas molestias eos. Soluta dicta sint autem enim qui possimus illum. Pariatur ducimus iusto voluptas in quisquam rerum. Ea dolor magnam autem voluptas quisquam quos a odio.', 'Inactive', '2026-08-15 05:08:56', '2026-08-15 05:08:55', NULL),
(106, 7, 1, 'Qui doloribus odio ut qui est et non ipsa. Iste ratione delectus exercitationem velit vel sed. Velit et et et delectus voluptatem excepturi.', 'Inactive', '2026-08-15 05:08:56', '2026-08-15 05:08:55', NULL),
(107, 7, 3, 'Nemo eius quia deserunt mollitia modi. Dicta occaecati exercitationem sed sapiente quia. Ut ea aperiam dolores in ut. Ut repellendus et sint accusantium est iste eos.', 'Inactive', '2026-08-15 05:08:56', '2026-08-15 05:08:55', NULL),
(108, 8, 4, 'Unde laboriosam eos magni sint sapiente repellendus. Enim delectus aut aut repellendus quod. Ad similique magni tenetur et non aut voluptas.', 'Inactive', '2026-08-15 05:08:56', '2026-08-15 05:08:56', NULL),
(109, 8, 4, 'Corporis et est natus ea est impedit sint. Ea velit consequatur tempora beatae temporibus qui minima.', 'Inactive', '2026-08-15 05:08:56', '2026-08-15 05:08:56', NULL),
(110, 8, 4, 'Quos sed dolor nostrum quas atque officiis qui. Consequuntur incidunt voluptatem voluptate officiis. Nisi nobis magnam in.', 'Inactive', '2026-08-15 05:08:56', '2026-08-15 05:08:56', NULL),
(111, 8, 3, 'Itaque necessitatibus tempore quod totam non molestiae sunt. Qui quos deleniti velit dolor iusto quo. Necessitatibus veritatis eos fugiat. Veniam quasi accusantium aliquam minus.', 'Inactive', '2026-08-15 05:08:56', '2026-08-15 05:08:56', NULL),
(112, 8, 4, 'Mollitia omnis vitae in est nihil assumenda. Dolores et qui aut est. Magni est maiores ad. Veritatis est beatae aut suscipit quaerat.', 'Inactive', '2026-08-15 05:08:56', '2026-08-15 05:08:56', NULL),
(113, 8, 1, 'Ut illo est impedit facere. Vel illo minima delectus quidem optio ipsam. Porro ut nobis numquam ullam enim laborum quis facere. Non aut maxime iusto architecto dicta corporis id reiciendis.', 'Inactive', '2026-08-15 05:08:56', '2026-08-15 05:08:56', NULL),
(114, 9, 2, 'Laborum ut ullam exercitationem odit asperiores. Saepe corrupti non ea nostrum. Repellat saepe eum occaecati voluptatem commodi ullam. Deserunt sequi sunt aperiam odit non.', 'Inactive', '2026-08-15 05:08:56', '2026-08-15 05:08:56', NULL),
(115, 9, 4, 'Adipisci nam velit et totam voluptatem doloribus. Ut nemo molestiae ut laborum et adipisci. Vel quaerat aut ut provident non libero eos. Doloribus iure et fugiat cum. Harum ut dolores ex consequatur consequatur esse.', 'Inactive', '2026-08-15 05:08:56', '2026-08-15 05:08:56', NULL),
(116, 9, 5, 'Quisquam laboriosam deleniti necessitatibus. Sed vel earum corrupti et qui voluptates numquam. Quaerat et sit id qui exercitationem voluptatem reiciendis.', 'Inactive', '2026-08-15 05:08:56', '2026-08-15 05:08:56', NULL),
(117, 9, 3, 'Alias provident officia odit tenetur. Deleniti non rerum est aperiam qui rerum quod. Soluta aut alias qui. Eos non veritatis ad molestiae quae fugiat.', 'Inactive', '2026-08-15 05:08:57', '2026-08-15 05:08:56', NULL),
(118, 9, 5, 'Placeat sunt in ut magnam aliquid sed est. Atque aut qui sint autem. Molestiae nisi ut laboriosam numquam. Sunt fugiat consequatur adipisci aut qui.', 'Inactive', '2026-08-15 05:08:57', '2026-08-15 05:08:56', NULL),
(119, 10, 5, 'Ipsum vel id dolorem et. Aperiam assumenda voluptatem expedita inventore aliquid rerum ratione error. Illum deleniti rerum magni dolorum nemo. Perferendis voluptates ad velit aut rerum odit.', 'Inactive', '2026-08-15 05:08:57', '2026-08-15 05:08:57', NULL),
(120, 10, 2, 'Necessitatibus praesentium quis soluta minima et est quis quibusdam. Ut voluptatem unde dolorum sit et. Qui velit facilis expedita mollitia.', 'Inactive', '2026-08-15 05:08:57', '2026-08-15 05:08:57', NULL),
(121, 10, 5, 'Optio est explicabo et illo. Quos voluptatem numquam est aut deserunt ex. Non iusto expedita cupiditate voluptates praesentium assumenda. Velit modi nihil quisquam nemo.', 'Inactive', '2026-08-15 05:08:57', '2026-08-15 05:08:57', NULL),
(122, 10, 2, 'Eos necessitatibus dolores nisi aperiam odit voluptates aliquam. Adipisci rerum nihil quas fugiat. A quo nihil deleniti. Atque eos dicta consequatur placeat quis aspernatur vitae quis.', 'Inactive', '2026-08-15 05:08:57', '2026-08-15 05:08:57', NULL),
(123, 10, 2, 'Quasi consequatur recusandae repellat voluptatem. Et voluptates quae neque numquam et quos. Alias ex recusandae ab qui dolor consectetur.', 'Inactive', '2026-08-15 05:08:57', '2026-08-15 05:08:57', NULL),
(124, 10, 3, 'Eaque sequi pariatur dolores ab et. Eaque deleniti sint quo. Qui at sint ut enim reiciendis.', 'Inactive', '2026-08-15 05:08:57', '2026-08-15 05:08:57', NULL),
(125, 10, 2, 'Atque corporis voluptatem nemo et omnis autem consectetur. Dolor sit voluptas nemo doloribus ab nostrum consequatur. Quibusdam dolorem iusto inventore enim id iure aut ex. Adipisci harum voluptas iure harum eligendi quo et voluptas.', 'Inactive', '2026-08-15 05:08:57', '2026-08-15 05:08:57', NULL),
(126, 10, 4, 'Voluptatum mollitia aut et eligendi atque sit perferendis. Eos pariatur optio atque. Est consequatur cum corrupti impedit quia fugit voluptas.', 'Inactive', '2026-08-15 05:08:57', '2026-08-15 05:08:57', NULL),
(127, 10, 5, 'Ad in occaecati enim quo provident asperiores quam. Ut ea dolorem labore recusandae voluptatem beatae. Odit doloribus ipsam vitae ipsam sunt rem blanditiis. Animi asperiores doloremque dolorem dolorum pariatur nam.', 'Inactive', '2026-08-15 05:08:57', '2026-08-15 05:08:57', NULL),
(128, 10, 3, 'Sed saepe odit autem possimus aut. Et accusantium debitis dolorum aut nostrum. Et cupiditate atque vitae id labore corrupti.', 'Inactive', '2026-08-15 05:08:57', '2026-08-15 05:08:57', NULL),
(129, 10, 5, 'Doloremque perferendis similique voluptatem eius quo sed dolore. Accusantium dolor expedita est natus inventore. Quia cupiditate atque rem ipsa voluptate ratione est laboriosam.', 'Inactive', '2026-08-15 05:08:57', '2026-08-15 05:08:57', NULL),
(130, 10, 3, 'Non molestias voluptates facilis esse ipsam natus. Non hic quo est odit aut. Iste quam enim repellendus maxime. Natus iste enim neque sunt est quaerat aut qui.', 'Inactive', '2026-08-15 05:08:57', '2026-08-15 05:08:57', NULL),
(131, 10, 4, 'Doloremque et dolor consectetur dolores doloribus. Voluptatem quis recusandae natus consequuntur. Sit qui qui id.', 'Inactive', '2026-08-15 05:08:58', '2026-08-15 05:08:57', NULL),
(132, 10, 3, 'Vel aut quia quos adipisci eligendi adipisci commodi. Est non deserunt temporibus soluta perferendis sint. Quae veritatis cum eum quia eum dolore.', 'Inactive', '2026-08-15 05:08:58', '2026-08-15 05:08:57', NULL),
(133, 10, 4, 'Qui quia sint quo quae. Et rerum vero assumenda laudantium corporis et. Autem in voluptatem id atque occaecati exercitationem. Reprehenderit rerum aut laudantium itaque autem.', 'Inactive', '2026-08-15 05:08:58', '2026-08-15 05:08:57', NULL),
(134, 11, 1, 'Doloribus et omnis cum enim aliquid illo. Ea et laborum doloremque qui. Repellat deserunt voluptatem quam.', 'Inactive', '2026-08-15 05:08:58', '2026-08-15 05:08:58', NULL),
(135, 11, 3, 'Magni molestias provident nobis dicta corrupti qui reiciendis. Exercitationem et earum excepturi. Mollitia numquam unde soluta enim ab voluptatem non consequatur.', 'Inactive', '2026-08-15 05:08:58', '2026-08-15 05:08:58', NULL),
(136, 11, 1, 'Voluptas non debitis nam ut qui vel et pariatur. Maiores sed saepe dolore dolorem. Corrupti omnis ratione et neque et aspernatur et voluptate.', 'Inactive', '2026-08-15 05:08:58', '2026-08-15 05:08:58', NULL),
(137, 11, 3, 'Praesentium ea error explicabo est. Eum consequuntur quis ullam velit omnis. Laboriosam et consectetur accusantium voluptas libero nemo.', 'Inactive', '2026-08-15 05:08:58', '2026-08-15 05:08:58', NULL),
(138, 11, 2, 'Debitis a neque corrupti dolores voluptates. Debitis in sint accusantium et. Possimus perspiciatis sit vero labore voluptates at est vero.', 'Inactive', '2026-08-15 05:08:58', '2026-08-15 05:08:58', NULL),
(139, 11, 5, 'Dicta optio animi sed culpa sint voluptas. Et dolor quia aut earum. Nihil incidunt sit quia. Ut impedit sed et esse illo id necessitatibus ut.', 'Inactive', '2026-08-15 05:08:58', '2026-08-15 05:08:58', NULL),
(140, 11, 3, 'Magni maiores velit porro eius voluptates. Velit error omnis commodi omnis. Reprehenderit pariatur nobis in a nihil ut. Sit totam veritatis eius quo. Rerum quo necessitatibus quae ab repellendus veritatis.', 'Inactive', '2026-08-15 05:08:58', '2026-08-15 05:08:58', NULL),
(141, 11, 2, 'Nesciunt vel suscipit officiis porro dignissimos aliquam rerum. Est et corrupti veniam quibusdam labore dolorum id. Dolor unde deserunt harum quia tempora fugit maiores placeat. Autem magnam dolores aut quod.', 'Inactive', '2026-08-15 05:08:58', '2026-08-15 05:08:58', NULL),
(142, 11, 3, 'At saepe maxime molestiae quibusdam maxime voluptatum eum. Quia omnis non dolorem aspernatur accusantium. Modi cupiditate voluptatem suscipit eveniet. Est aut et sint rerum cupiditate.', 'Inactive', '2026-08-15 05:08:58', '2026-08-15 05:08:58', NULL),
(143, 11, 1, 'Eaque et officia pariatur tenetur. Et aut eius sint rerum omnis. Itaque est labore ad suscipit repudiandae eaque ea et.', 'Inactive', '2026-08-15 05:08:58', '2026-08-15 05:08:58', NULL),
(144, 11, 2, 'Ut a facilis ducimus reiciendis animi quae. Laborum est non omnis natus. Ut et numquam impedit suscipit. Sunt odit quaerat commodi quos repellat et quo qui.', 'Inactive', '2026-08-15 05:08:58', '2026-08-15 05:08:58', NULL),
(145, 11, 1, 'Voluptas non animi velit illo quasi unde et. Facere corrupti quas rerum consequatur ut temporibus. Qui et rerum tempora. Deleniti vel distinctio dignissimos velit a.', 'Inactive', '2026-08-15 05:08:59', '2026-08-15 05:08:58', NULL),
(146, 11, 3, 'Similique eius nam dolores qui asperiores ut. Accusantium expedita ex totam voluptate maxime in. Nesciunt sint ut eum esse autem inventore enim.', 'Inactive', '2026-08-15 05:08:59', '2026-08-15 05:08:58', NULL),
(147, 12, 5, 'Aut ipsa molestiae omnis eos sit sit laborum. Aut nobis expedita quod et in. Pariatur qui non qui consequatur dolore. Tempora totam deleniti qui deserunt iste culpa.', 'Inactive', '2026-08-15 05:08:59', '2026-08-15 05:08:59', NULL),
(148, 12, 4, 'Dolores voluptate maiores voluptatum ut rerum. Consequatur earum ut veritatis illum qui veniam. Recusandae repellat quia voluptas nobis at repellat molestias dolor.', 'Inactive', '2026-08-15 05:08:59', '2026-08-15 05:08:59', NULL),
(149, 12, 3, 'Possimus animi sit adipisci voluptates sint perferendis quisquam. Sunt non id suscipit ab cupiditate aspernatur. Eveniet asperiores a aliquid quis. Quaerat ex adipisci soluta quam.', 'Inactive', '2026-08-15 05:08:59', '2026-08-15 05:08:59', NULL),
(150, 12, 2, 'Cum dolorem laborum accusantium incidunt. Corrupti rerum harum et aliquid cumque. Rem ea autem nam aliquid ut voluptas neque. Quas provident qui est. Aperiam aperiam fugit ipsa.', 'Inactive', '2026-08-15 05:08:59', '2026-08-15 05:08:59', NULL),
(151, 12, 1, 'Et fuga alias rem asperiores. Quae illum dolores molestias. Iure error eligendi eos rerum.', 'Inactive', '2026-08-15 05:08:59', '2026-08-15 05:08:59', NULL),
(152, 12, 4, 'Odio eius error dolore eos officiis a sed. Similique quibusdam sequi dolores velit quia repudiandae optio qui. Odit iure iure non et nemo. Et eos minus sequi modi.', 'Inactive', '2026-08-15 05:08:59', '2026-08-15 05:08:59', NULL),
(153, 12, 3, 'Officia nobis maiores similique. Sapiente adipisci quia officia quae totam minus qui. Est ut rerum aperiam dolorem omnis doloribus excepturi. Qui quaerat dolorem voluptates maiores.', 'Inactive', '2026-08-15 05:08:59', '2026-08-15 05:08:59', NULL),
(154, 12, 3, 'Ducimus quam quisquam enim soluta eos doloremque quia. Architecto ea ut quos doloribus quasi in optio. Sit enim magnam in. Repellendus aut soluta odio inventore rerum tempora totam corporis.', 'Inactive', '2026-08-15 05:08:59', '2026-08-15 05:08:59', NULL),
(155, 12, 4, 'Quis quia quia quasi. Eius dicta omnis eos nihil eligendi autem et qui. Nobis et quo molestiae nam expedita alias maiores.', 'Inactive', '2026-08-15 05:08:59', '2026-08-15 05:08:59', NULL),
(156, 12, 1, 'Voluptatem cupiditate optio quia accusantium at qui dignissimos qui. Delectus minus accusamus dicta possimus quos. Est voluptatibus quia delectus magni deleniti optio. Nihil dolor inventore molestiae eos est ut.', 'Inactive', '2026-08-15 05:08:59', '2026-08-15 05:08:59', NULL),
(157, 12, 1, 'Qui et quo nisi in ullam laudantium quia. Nesciunt hic voluptatem nam architecto perspiciatis ut. Perspiciatis facilis repudiandae debitis ut. Quisquam dolores error enim.', 'Inactive', '2026-08-15 05:08:59', '2026-08-15 05:08:59', NULL),
(158, 12, 2, 'Quo rerum voluptatem facilis fugiat similique. Inventore quod molestiae repellendus ipsa earum beatae quo minus. Repellat modi neque harum id soluta. Labore commodi voluptatem quidem voluptas quo sequi quia.', 'Inactive', '2026-08-15 05:08:59', '2026-08-15 05:08:59', NULL),
(159, 12, 2, 'Doloribus aliquam enim reiciendis dolor earum soluta dignissimos. Aut id est laudantium sint possimus atque quia architecto. Ut quo doloribus ut.', 'Inactive', '2026-08-15 05:08:59', '2026-08-15 05:08:59', NULL),
(160, 12, 3, 'Sed voluptatem aut non. Sapiente molestias alias et est. Fugit vel quae a exercitationem quae ea placeat.', 'Inactive', '2026-08-15 05:08:59', '2026-08-15 05:08:59', NULL),
(161, 12, 3, 'Architecto nam in ipsam. Rem sit sunt architecto rerum perspiciatis et.', 'Inactive', '2026-08-15 05:09:00', '2026-08-15 05:08:59', NULL),
(162, 12, 2, 'Blanditiis minus alias quo in qui quam numquam. Est ullam id mollitia. Voluptatem tempora voluptatum est necessitatibus id voluptate error.', 'Inactive', '2026-08-15 05:09:00', '2026-08-15 05:08:59', NULL),
(163, 12, 2, 'Est ut enim delectus molestiae. Facere accusantium odit cumque illo. Aperiam illo qui architecto qui molestias. Nobis et deleniti ut voluptate dolorum eum.', 'Inactive', '2026-08-15 05:09:00', '2026-08-15 05:08:59', NULL),
(164, 12, 2, 'Omnis iusto repellat minima corrupti perspiciatis dolorem. Doloribus aut eum voluptas dolorem. Iste quam corrupti quo optio expedita incidunt.', 'Inactive', '2026-08-15 05:09:00', '2026-08-15 05:08:59', NULL),
(165, 12, 1, 'Occaecati voluptatem officiis ad accusamus odit non quasi error. Molestiae voluptatibus et eligendi est quas. Aut labore dolor beatae temporibus. Adipisci quos et natus aut et ea.', 'Inactive', '2026-08-15 05:09:00', '2026-08-15 05:08:59', NULL),
(166, 12, 4, 'Adipisci veniam quaerat quas. Quis et expedita voluptatem minima. Ipsam aut voluptatem cupiditate aut vel qui.', 'Inactive', '2026-08-15 05:09:00', '2026-08-15 05:08:59', NULL),
(167, 13, 4, 'Qui soluta in est magnam. Eum commodi quos labore voluptas nihil est modi ut. Ipsum iusto nihil veniam repellat sunt ut. Rerum vitae explicabo et commodi vitae pariatur. Nihil sed dolor adipisci cumque laboriosam temporibus quia consequatur.', 'Inactive', '2026-08-15 05:09:00', '2026-08-15 05:09:00', NULL),
(168, 13, 3, 'Temporibus ea reprehenderit harum deserunt consequuntur quaerat praesentium. Asperiores delectus alias sit qui suscipit dolor. Eos consectetur nam illum quod est quia. Ea qui numquam autem qui distinctio est corporis.', 'Inactive', '2026-08-15 05:09:00', '2026-08-15 05:09:00', NULL),
(169, 13, 3, 'Unde tenetur cumque dolores excepturi ut. Recusandae quas rerum minus hic vitae consequatur. Facilis optio et omnis soluta.', 'Inactive', '2026-08-15 05:09:00', '2026-08-15 05:09:00', NULL),
(170, 13, 4, 'Quibusdam sapiente a et dolorum. Ut possimus in laboriosam. Ab iste adipisci assumenda autem totam autem sint.', 'Inactive', '2026-08-15 05:09:00', '2026-08-15 05:09:00', NULL),
(171, 13, 4, 'Odio et dolorem enim quaerat. Iste dolorem nulla velit ut. Sunt neque enim aspernatur dolores in explicabo doloribus. Consectetur sequi dolor ut neque. Quo laudantium perferendis cumque praesentium.', 'Inactive', '2026-08-15 05:09:00', '2026-08-15 05:09:00', NULL),
(172, 13, 5, 'Ipsa suscipit neque modi occaecati. Doloremque facilis perferendis molestiae sit est consequatur. Similique autem voluptates reprehenderit quo et quis vitae voluptatem. Est aut natus consequatur placeat temporibus aut excepturi.', 'Inactive', '2026-08-15 05:09:00', '2026-08-15 05:09:00', NULL),
(173, 13, 4, 'Et minima consectetur mollitia esse iusto odio sed. Magnam blanditiis voluptates quaerat quia. Esse iste quia est rerum. Sit tenetur quisquam distinctio sed atque unde ipsam sit.', 'Inactive', '2026-08-15 05:09:00', '2026-08-15 05:09:00', NULL),
(174, 13, 5, 'Maiores facilis et doloremque eum incidunt optio fuga illo. Dolorem dicta quos aut provident. Cumque nihil ut ipsam alias id vel nesciunt. Voluptate nihil quo eum enim quo qui.', 'Inactive', '2026-08-15 05:09:00', '2026-08-15 05:09:00', NULL),
(175, 13, 3, 'Eum doloribus eligendi quibusdam sit deleniti facilis quidem reprehenderit. Ut officia impedit et porro deleniti dolores tenetur inventore. Saepe quaerat enim vero enim quia eligendi repellendus.', 'Inactive', '2026-08-15 05:09:00', '2026-08-15 05:09:00', NULL),
(176, 13, 5, 'Velit consequatur animi eos natus. Vitae cupiditate quisquam modi nihil. Omnis ea quia eius suscipit tenetur rerum. Et amet molestias voluptas sed sequi qui.', 'Inactive', '2026-08-15 05:09:00', '2026-08-15 05:09:00', NULL),
(177, 13, 3, 'Minus hic soluta reprehenderit alias consequatur distinctio voluptas. Maxime architecto debitis sint aut ducimus. Adipisci rem vitae fuga eos harum. Aspernatur voluptatum est consequatur ipsa nemo facilis vitae. Sed exercitationem consectetur voluptatem in omnis excepturi fuga.', 'Inactive', '2026-08-15 05:09:00', '2026-08-15 05:09:00', NULL),
(178, 13, 3, 'Sit nesciunt molestiae et ipsum. Aut voluptatum architecto repudiandae et placeat architecto dolorem consequatur. Totam voluptatem magnam corporis et.', 'Inactive', '2026-08-15 05:09:00', '2026-08-15 05:09:00', NULL),
(179, 13, 3, 'Quas dolores qui culpa placeat. Impedit ducimus rerum eos voluptatem possimus quo accusamus soluta. Et minus officia sunt eos officia sint laboriosam.', 'Inactive', '2026-08-15 05:09:00', '2026-08-15 05:09:00', NULL),
(180, 13, 1, 'Saepe eum molestiae autem quae. Quo qui iusto ullam in. Suscipit voluptatem officia nulla omnis optio.', 'Inactive', '2026-08-15 05:09:00', '2026-08-15 05:09:00', NULL),
(181, 13, 3, 'A enim nisi repellendus sint. Ratione accusantium asperiores porro delectus cum quam. Omnis aut vero libero aliquam.', 'Inactive', '2026-08-15 05:09:00', '2026-08-15 05:09:00', NULL),
(182, 14, 2, 'Placeat nobis quis et cupiditate. Neque cupiditate vel laboriosam sunt. Enim eos libero tenetur cumque eaque. Consequatur ut vero ut et.', 'Inactive', '2026-08-15 05:09:01', '2026-08-15 05:09:00', NULL),
(183, 14, 2, 'Occaecati nulla ea veniam enim aut. Eos esse ab aliquid ab blanditiis. Tempore animi quo dolor iusto quia. Numquam unde quia laboriosam qui reprehenderit aliquam natus veniam.', 'Inactive', '2026-08-15 05:09:01', '2026-08-15 05:09:01', NULL),
(184, 14, 5, 'Est voluptatem voluptas neque eligendi. Voluptatem et distinctio maiores officiis molestiae tenetur deleniti. Quas et enim officia est vel vitae debitis fugiat. Rerum atque dolore earum voluptas quae rem doloribus.', 'Inactive', '2026-08-15 05:09:01', '2026-08-15 05:09:01', NULL),
(185, 14, 3, 'Quam deleniti eveniet eos qui ratione velit consequatur autem. Numquam esse et delectus ullam esse expedita pariatur illo.', 'Inactive', '2026-08-15 05:09:01', '2026-08-15 05:09:01', NULL),
(186, 14, 3, 'Aut officiis temporibus minus iste tenetur aut. Sit quae in quibusdam distinctio molestias enim. Quaerat quia saepe et animi velit qui. Commodi quidem mollitia voluptas autem nulla est. Et itaque eum veniam repellendus.', 'Inactive', '2026-08-15 05:09:01', '2026-08-15 05:09:01', NULL),
(187, 14, 4, 'Facilis quis cum dolore quas libero. Qui nobis laudantium quo voluptatem. Nostrum sint doloribus dolor quasi dolore saepe. Amet aliquam magnam eveniet officiis.', 'Inactive', '2026-08-15 05:09:01', '2026-08-15 05:09:01', NULL),
(188, 15, 2, 'Rem aut aut asperiores qui ut. Optio dolorem consequatur fugit doloribus. Voluptas delectus quasi non eum. Et vitae libero accusamus odio.', 'Inactive', '2026-08-15 05:09:01', '2026-08-15 05:09:01', NULL),
(189, 15, 1, 'Porro aperiam porro voluptas ipsa magni velit sit ex. Dolores sapiente dolor dolores earum. Adipisci unde rerum deserunt ut modi tempora enim. Accusantium optio dolores sed deserunt accusamus.', 'Inactive', '2026-08-15 05:09:01', '2026-08-15 05:09:01', NULL),
(190, 15, 2, 'Vel laboriosam est voluptas vel. Facere adipisci dolores vel doloremque aliquam. Laborum velit qui id.', 'Inactive', '2026-08-15 05:09:01', '2026-08-15 05:09:01', NULL),
(191, 15, 1, 'Doloremque laudantium ab non dolores quasi nulla esse quia. Voluptatem dolor dolorem voluptatem rem dolor repellat ut.', 'Inactive', '2026-08-15 05:09:01', '2026-08-15 05:09:01', NULL),
(192, 15, 5, 'Sunt est eum reiciendis nemo laborum eligendi. Accusantium doloribus consectetur velit aut provident sit quisquam. Dicta quia eaque et qui aspernatur vel illo. Quasi eius adipisci ipsam est reprehenderit soluta tenetur. Non ut blanditiis temporibus amet suscipit.', 'Inactive', '2026-08-15 05:09:01', '2026-08-15 05:09:01', NULL),
(193, 16, 2, 'Aliquid ut culpa exercitationem quas quas corporis blanditiis pariatur. Quidem ab neque et expedita. Eum commodi rerum consequatur ad. Debitis iste laudantium ut ea temporibus.', 'Inactive', '2026-08-15 05:09:01', '2026-08-15 05:09:01', NULL),
(194, 16, 5, 'Facere velit eius delectus rerum. Voluptas quos incidunt earum qui. Quaerat id sunt unde deleniti sit aliquid.', 'Inactive', '2026-08-15 05:09:01', '2026-08-15 05:09:01', NULL),
(195, 16, 5, 'Repellendus non qui et et occaecati eaque dolores. Aut iusto vel nihil totam. Velit aliquid perferendis consequatur recusandae ipsum est quia. Dignissimos repellendus cumque quia autem excepturi.', 'Inactive', '2026-08-15 05:09:01', '2026-08-15 05:09:01', NULL),
(196, 16, 2, 'Esse qui facilis ea est. Quia recusandae recusandae quia quos maxime. Eum ratione et voluptatum voluptas quis temporibus. Esse earum voluptatem voluptates incidunt omnis voluptas dignissimos numquam.', 'Inactive', '2026-08-15 05:09:01', '2026-08-15 05:09:01', NULL),
(197, 16, 2, 'Beatae possimus accusamus architecto maiores reiciendis veritatis eveniet. Enim nostrum eaque deserunt occaecati aut commodi. Laborum est odio illo at quod eligendi laborum.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:01', NULL),
(198, 16, 3, 'Sit debitis in fugit eos dolorum molestias. Illo veritatis et assumenda libero iusto id ut. Sequi asperiores quaerat vitae perferendis autem neque sit.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:01', NULL),
(199, 16, 4, 'Ea incidunt possimus dolores et voluptatem. Sit veniam nesciunt nihil tempore unde voluptate eveniet sapiente. Et consequatur ut voluptas quia adipisci aut. Eos quia eos maxime rerum iure rem et.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:01', NULL),
(200, 16, 4, 'Mollitia iusto eius iure sed. Impedit in molestiae optio amet esse alias. Ut nobis temporibus eum voluptatem repellendus quis corporis. Et dolor ab at et sequi voluptatem excepturi. Eaque accusantium suscipit ut qui.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:01', NULL),
(201, 16, 3, 'Esse quibusdam provident aut iure similique pariatur sed. Quae est dolor voluptas consequatur animi aut. Excepturi voluptas corporis rerum culpa rem. Ipsum consequatur et nihil illo.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:01', NULL),
(202, 16, 2, 'Debitis veritatis eum corrupti id. Dolorum molestiae aut illo. Ab ducimus fugit occaecati. Sint est officia aut ullam vel sunt odio.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:01', NULL),
(203, 16, 2, 'Dolor excepturi labore neque reiciendis. Aut suscipit quas dicta aperiam odit. Deleniti illo quis ipsa voluptatem harum molestias molestias.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:01', NULL),
(204, 16, 1, 'Ut et numquam tempore doloribus ipsa exercitationem. Recusandae et omnis sit molestiae praesentium. Asperiores sed dignissimos qui. Labore magnam libero commodi excepturi qui.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:01', NULL),
(205, 16, 4, 'Ut soluta aut fugiat numquam eligendi sed neque. Perspiciatis corporis sunt eum reprehenderit vero. Itaque sapiente nam ut est suscipit explicabo. Nisi officiis blanditiis ducimus dolorem non sed vel odit.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:01', NULL),
(206, 16, 5, 'Corporis amet molestiae voluptatem commodi. Nulla omnis facilis at magnam deserunt praesentium. Dicta incidunt libero ea consequatur. Id dolorum reprehenderit quia fugit nobis sed.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:01', NULL),
(207, 16, 3, 'Ea rerum et explicabo saepe odit. Eos maiores quaerat quaerat illum ut. Qui natus temporibus dolor quo. Consequuntur ad illo eius vero.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:01', NULL),
(208, 16, 1, 'Provident nemo quas et non placeat nisi quis. Culpa ut laboriosam tempora ea numquam recusandae reiciendis. Aut ut corporis qui vel.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:01', NULL),
(209, 16, 3, 'Saepe adipisci mollitia maiores. Totam et sint aut qui tempora quia. Libero quam eum unde aliquam nobis ut.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:01', NULL);
INSERT INTO `product_ratings` (`id`, `product_id`, `rating`, `review`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(210, 16, 2, 'Qui facere ut voluptatibus ad possimus. Voluptatem aliquam sit animi doloribus temporibus aliquam quisquam. Et et vitae harum et.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:01', NULL),
(211, 16, 2, 'Ut sit laborum est rerum voluptatem. Voluptatem veniam molestiae ut omnis. Voluptas est voluptas repellendus commodi quia placeat est.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:01', NULL),
(212, 16, 1, 'Occaecati et culpa numquam perferendis. Omnis corporis corrupti temporibus voluptatem. Est rerum fugit aut molestias quos eum velit. Asperiores non labore molestiae dicta quia.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:01', NULL),
(213, 17, 2, 'Quos fuga porro sit architecto autem in. Earum quia illum vel sit quia aliquam ut.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:02', NULL),
(214, 17, 1, 'Et magnam non sed officia nesciunt nostrum sunt. Rerum iste non eligendi consequatur vel.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:02', NULL),
(215, 17, 2, 'Natus quibusdam earum in sed reiciendis et. Consequatur dolore deleniti ut ab reiciendis. Sunt sunt provident tempore voluptatem. Dolor aperiam porro blanditiis rerum laudantium.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:02', NULL),
(216, 17, 1, 'Sit modi minima qui voluptatibus dignissimos. Quia et quod et velit.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:02', NULL),
(217, 17, 3, 'Esse numquam nobis sed sed esse expedita quaerat voluptas. Eveniet rerum rem minima sed dolore velit ad. Enim aut consequatur ipsum sit deleniti totam odio. Vel inventore hic aut eos nihil velit nam earum.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:02', NULL),
(218, 17, 2, 'Tenetur error vitae eos sunt aut ex nisi. Eos quo totam inventore necessitatibus et aut consequatur aut. Qui blanditiis pariatur praesentium sint sapiente consectetur eos. A tenetur ut illo dignissimos.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:02', NULL),
(219, 17, 4, 'Harum voluptate et fugiat non atque. Iure temporibus et enim et nihil consequatur at consequuntur. Provident laborum ullam nulla earum est. Fugiat dolorem occaecati exercitationem porro et accusantium. Ut qui soluta aut exercitationem at non et.', 'Inactive', '2026-08-15 05:09:02', '2026-08-15 05:09:02', NULL),
(220, 17, 5, 'Dolorum nobis cumque quo voluptate omnis. Similique consequatur sit est quas. Dolores eum soluta reiciendis qui omnis animi aut. Deleniti eum harum commodi dolorem vitae nulla ratione.', 'Inactive', '2026-08-15 05:09:03', '2026-08-15 05:09:02', NULL),
(221, 17, 5, 'Magnam occaecati unde eius est minus. Qui dignissimos odit vel sunt quia aliquid vel et. Tenetur et minus natus vel quia minus neque.', 'Inactive', '2026-08-15 05:09:03', '2026-08-15 05:09:02', NULL),
(222, 17, 1, 'Alias numquam iure cumque amet asperiores eligendi voluptas. Ut tempore quam hic assumenda ut ipsam iure. Rerum vel qui mollitia repellat nostrum eius voluptas.', 'Inactive', '2026-08-15 05:09:03', '2026-08-15 05:09:02', NULL),
(223, 17, 3, 'Corporis adipisci consequatur maiores non. Neque error molestiae sequi dolorem dolore eius. Eos exercitationem consequuntur fuga voluptas aperiam dolor cum. Esse aperiam quidem explicabo facilis aut.', 'Inactive', '2026-08-15 05:09:03', '2026-08-15 05:09:02', NULL),
(224, 17, 4, 'In labore officia quaerat amet. Magni animi ut excepturi. Debitis laboriosam et ratione accusantium saepe.', 'Inactive', '2026-08-15 05:09:03', '2026-08-15 05:09:02', NULL),
(225, 17, 1, 'Voluptates possimus aut aut. Rerum illum laudantium nobis consequatur velit laboriosam. Et esse unde omnis sit quia.', 'Inactive', '2026-08-15 05:09:03', '2026-08-15 05:09:02', NULL),
(226, 17, 4, 'Praesentium omnis sed eius dolores. Sunt ratione mollitia perferendis itaque magni quidem. Aliquam commodi ipsam libero.', 'Inactive', '2026-08-15 05:09:03', '2026-08-15 05:09:02', NULL),
(227, 18, 4, 'Et eos enim natus consequatur. Fuga minus totam odio officiis. Fuga voluptatem a corrupti aspernatur autem consectetur. Consequuntur ratione dolorum eos consectetur.', 'Inactive', '2026-08-15 05:09:03', '2026-08-15 05:09:03', NULL),
(228, 18, 4, 'Repellendus laboriosam omnis totam maxime. Ipsam voluptatem rerum consectetur laboriosam a. Voluptates voluptatem recusandae dignissimos rem non quod.', 'Inactive', '2026-08-15 05:09:03', '2026-08-15 05:09:03', NULL),
(229, 18, 5, 'Provident consequatur et enim ad facilis. Odit iure tempora sunt omnis quam exercitationem. Et ea excepturi ipsum optio. Fugiat aliquam nostrum porro ad maiores ab.', 'Inactive', '2026-08-15 05:09:03', '2026-08-15 05:09:03', NULL),
(230, 18, 4, 'Beatae voluptatem ipsa eveniet dolorum. Ullam molestiae natus deleniti et iusto ad aperiam. Fugiat ipsa placeat ut minima libero illum vero.', 'Inactive', '2026-08-15 05:09:03', '2026-08-15 05:09:03', NULL),
(231, 18, 5, 'Veritatis soluta occaecati qui non adipisci harum. Odio consequatur ipsum impedit non. Numquam doloribus possimus quae nesciunt repellendus voluptas veniam quibusdam. Quia possimus explicabo accusantium.', 'Inactive', '2026-08-15 05:09:03', '2026-08-15 05:09:03', NULL),
(232, 18, 5, 'Nulla aperiam aut fugiat quam voluptate et impedit. Dolore itaque occaecati ut voluptatem ad corrupti unde. Quis voluptatem ut fuga aliquid.', 'Inactive', '2026-08-15 05:09:03', '2026-08-15 05:09:03', NULL),
(233, 18, 2, 'Suscipit repudiandae aliquam dolor est nesciunt exercitationem minus. Modi id dolorum dicta officia ipsa. Tempora rem ut soluta deleniti vitae odio.', 'Inactive', '2026-08-15 05:09:03', '2026-08-15 05:09:03', NULL),
(234, 18, 3, 'Exercitationem sint quia vel voluptas et similique et voluptatem. Dignissimos incidunt dolor ipsa sint. Ipsa accusantium soluta eaque et nesciunt animi iusto.', 'Inactive', '2026-08-15 05:09:03', '2026-08-15 05:09:03', NULL),
(235, 19, 3, 'Asperiores et ut odio facere non quidem. Et eos doloribus aspernatur eligendi quae. Quisquam repudiandae quae cumque quod excepturi omnis minus.', 'Inactive', '2026-08-15 05:09:03', '2026-08-15 05:09:03', NULL),
(236, 19, 4, 'Et cumque quibusdam qui omnis fugit qui. Velit hic ut qui distinctio ab fugiat corrupti.', 'Inactive', '2026-08-15 05:09:04', '2026-08-15 05:09:03', NULL),
(237, 19, 2, 'Et itaque culpa cupiditate tempore ullam facilis tenetur et. Corrupti dolor eum id quaerat harum sequi quia. Suscipit sit saepe deleniti explicabo voluptates itaque et.', 'Inactive', '2026-08-15 05:09:04', '2026-08-15 05:09:03', NULL),
(238, 19, 2, 'Debitis molestiae est dicta ut sed ab. Occaecati et sapiente sed quia ut ipsam est velit. Qui animi dolorem placeat explicabo ut voluptas voluptatibus enim.', 'Inactive', '2026-08-15 05:09:04', '2026-08-15 05:09:03', NULL),
(239, 19, 1, 'Hic sunt laborum eaque dolore totam. Et ad ea perferendis. Voluptatem ut tempore magni in qui laborum.', 'Inactive', '2026-08-15 05:09:04', '2026-08-15 05:09:03', NULL),
(240, 19, 2, 'Consequuntur et corporis vel ut et reprehenderit. Excepturi culpa molestias quis asperiores quia. In tempore dolor quod et.', 'Inactive', '2026-08-15 05:09:04', '2026-08-15 05:09:03', NULL),
(241, 19, 5, 'Ab voluptas qui laborum aut sunt inventore repudiandae. Fuga voluptas ut accusamus voluptatem. Doloribus quia omnis tenetur impedit quisquam consequatur. Sunt ea rerum veritatis sunt ea excepturi.', 'Inactive', '2026-08-15 05:09:04', '2026-08-15 05:09:03', NULL),
(242, 19, 2, 'Tempore earum enim sapiente nihil aut sint itaque. Et corporis dolorem aut voluptatem ab deleniti quae corporis. Sed omnis dolores eum velit voluptatum officia sit et. Et et minima earum debitis.', 'Inactive', '2026-08-15 05:09:04', '2026-08-15 05:09:03', NULL),
(243, 19, 3, 'Labore et repellat impedit et. Iusto at quia voluptatem deserunt. Omnis sunt praesentium sunt aliquam. Cumque ut nostrum inventore velit ut eum perferendis.', 'Inactive', '2026-08-15 05:09:04', '2026-08-15 05:09:03', NULL),
(244, 19, 2, 'Doloremque accusamus consequuntur doloremque deserunt sed. Sit sed ea officia. Optio et asperiores aut aut qui qui id.', 'Inactive', '2026-08-15 05:09:04', '2026-08-15 05:09:03', NULL),
(245, 19, 1, 'Similique sunt inventore consequatur iure et. Distinctio ullam illo debitis id. Vitae ea quas modi labore incidunt laborum. Ipsum sint id molestiae occaecati laboriosam quia voluptatem. Vero distinctio expedita eum et perferendis quibusdam.', 'Inactive', '2026-08-15 05:09:04', '2026-08-15 05:09:03', NULL),
(246, 20, 2, 'Ut repellendus vel rerum ratione nemo id. Itaque laudantium ducimus et et. Ab delectus asperiores quia quas. Voluptate ea quod exercitationem qui magnam ea.', 'Inactive', '2026-08-15 05:09:04', '2026-08-15 05:09:04', NULL),
(247, 20, 5, 'Qui iure eveniet dolores. Quisquam esse aut enim a corrupti. Qui maxime quia vitae ullam.', 'Inactive', '2026-08-15 05:09:04', '2026-08-15 05:09:04', NULL),
(248, 20, 4, 'Voluptas dolor iure iure assumenda. Quia veritatis optio eaque debitis voluptatem ab quis. Ipsum possimus inventore ab dignissimos omnis.', 'Inactive', '2026-08-15 05:09:04', '2026-08-15 05:09:04', NULL),
(249, 20, 4, 'Vel quaerat quae quia impedit sed. Quas similique quis placeat quos a. Tempore error at quam aut omnis et alias. Occaecati illum beatae quos minus.', 'Inactive', '2026-08-15 05:09:04', '2026-08-15 05:09:04', NULL),
(250, 20, 5, 'Facilis laudantium et quaerat ut eum enim. Qui rerum ut adipisci eos. Temporibus omnis dolores deserunt dolor.', 'Inactive', '2026-08-15 05:09:04', '2026-08-15 05:09:04', NULL),
(251, 20, 4, 'Nam necessitatibus ea hic quasi est doloremque. Commodi sequi laboriosam consequatur aspernatur. Aut aliquid ipsam odio voluptatibus. Deserunt cupiditate eius magnam dolorem.', 'Inactive', '2026-08-15 05:09:04', '2026-08-15 05:09:04', NULL),
(252, 20, 2, 'Nulla veritatis consequatur porro aspernatur officia tempore. Cum et aut dolorum eaque beatae rerum. Totam neque est iusto doloremque. Dolore ut quia consequatur officia veniam enim.', 'Inactive', '2026-08-15 05:09:05', '2026-08-15 05:09:04', NULL),
(253, 20, 5, 'Autem in eos qui perferendis animi unde. Unde earum quia numquam debitis architecto perspiciatis. Enim aut ab commodi omnis quia. Esse a omnis necessitatibus voluptas esse saepe quia.', 'Inactive', '2026-08-15 05:09:05', '2026-08-15 05:09:04', NULL),
(254, 20, 4, 'Quod molestiae doloremque nobis quas eos cumque optio. Et earum consequatur qui veniam numquam voluptas. Aspernatur saepe error est. Reiciendis tenetur nisi voluptatibus nobis. Quod unde quibusdam officia rerum cumque.', 'Inactive', '2026-08-15 05:09:05', '2026-08-15 05:09:04', NULL),
(255, 20, 1, 'Dolore repudiandae ad tenetur dolor nam laboriosam voluptatem. Corrupti iusto possimus voluptas sit numquam quisquam. Maxime et dolorem alias fugiat accusamus dolorem qui.', 'Inactive', '2026-08-15 05:09:05', '2026-08-15 05:09:04', NULL),
(256, 20, 1, 'Aut debitis quod est molestiae illo minus et. Ut qui dolorem autem voluptates porro. Harum tempore unde saepe sit amet doloremque est totam.', 'Inactive', '2026-08-15 05:09:05', '2026-08-15 05:09:04', NULL),
(257, 20, 2, 'Aut est praesentium delectus sed suscipit et. Non tenetur sed earum ut facilis dignissimos corrupti voluptatibus. Earum sint tempore accusantium incidunt voluptatem animi. Quisquam delectus rerum est aut quis. Corporis consequuntur tenetur eum ut magnam vel.', 'Inactive', '2026-08-15 05:09:05', '2026-08-15 05:09:04', NULL),
(258, 20, 5, 'Ab perferendis aspernatur ipsa esse omnis eum. Labore molestias repellendus in aperiam facilis. Accusamus aut earum et vitae.', 'Inactive', '2026-08-15 05:09:05', '2026-08-15 05:09:04', NULL),
(259, 21, 1, 'Asperiores fuga omnis est harum et. Et doloremque facilis assumenda consequatur nostrum ad. Voluptas unde placeat ullam.', 'Inactive', '2026-08-15 05:09:05', '2026-08-15 05:09:05', NULL),
(260, 21, 4, 'Dicta qui officiis dolorum qui et quisquam. Sint sint deleniti asperiores est sit.', 'Inactive', '2026-08-15 05:09:05', '2026-08-15 05:09:05', NULL),
(261, 21, 3, 'Necessitatibus velit sequi harum ea quia. Voluptas et quia cum dolorem fuga et. Architecto aut ex omnis cumque soluta possimus inventore.', 'Inactive', '2026-08-15 05:09:05', '2026-08-15 05:09:05', NULL),
(262, 21, 4, 'Et asperiores assumenda et qui ullam. Magni voluptatum a dolores eaque id delectus. Totam odio aut quia omnis sit delectus totam.', 'Inactive', '2026-08-15 05:09:05', '2026-08-15 05:09:05', NULL),
(263, 21, 2, 'Est consequatur in atque veniam modi quia. Voluptas qui quisquam eveniet sit autem voluptatem dolorem. Praesentium tempora est eligendi. Ab fugit nam voluptas praesentium aliquam ut non.', 'Inactive', '2026-08-15 05:09:05', '2026-08-15 05:09:05', NULL),
(264, 21, 4, 'Architecto aut ducimus nihil quidem aperiam mollitia dolorem. Natus recusandae error culpa ut quos est. Et minima ex quis molestiae. Repellat ab eligendi aperiam rerum.', 'Inactive', '2026-08-15 05:09:05', '2026-08-15 05:09:05', NULL),
(265, 21, 3, 'Fugit amet velit qui. Nostrum et amet debitis nulla quidem. Deserunt consequuntur nihil debitis sit et consequatur. Sit quaerat iusto consequuntur fugiat.', 'Inactive', '2026-08-15 05:09:05', '2026-08-15 05:09:05', NULL),
(266, 21, 2, 'Eum ex ea aut quis velit. Fugit eveniet quo iusto mollitia. Enim velit dolor totam in temporibus quia. Libero quod dicta doloremque quam necessitatibus voluptatem.', 'Inactive', '2026-08-15 05:09:05', '2026-08-15 05:09:05', NULL),
(267, 21, 4, 'Ipsum et reprehenderit sapiente repudiandae. Quia debitis rerum velit officiis enim omnis. Et commodi quibusdam reprehenderit quod et. Unde excepturi eius culpa eligendi.', 'Inactive', '2026-08-15 05:09:05', '2026-08-15 05:09:05', NULL),
(268, 21, 4, 'Quidem fuga rem excepturi enim unde eius et molestias. Recusandae non et iste. Aperiam qui unde doloremque molestiae assumenda qui asperiores. Ut perferendis repellat nulla magni omnis fuga amet deleniti.', 'Inactive', '2026-08-15 05:09:05', '2026-08-15 05:09:05', NULL),
(269, 21, 4, 'Sed quis dolorem quia aliquid et quia. In dolor ut et. Sit sequi dolorem est ad quisquam. Necessitatibus sint nihil eligendi consectetur accusantium velit. Et laborum voluptatem exercitationem.', 'Inactive', '2026-08-15 05:09:05', '2026-08-15 05:09:05', NULL),
(270, 21, 3, 'Magni modi dolores hic dolores consequatur alias. Est aut vero est et. Quo nihil veniam nostrum unde delectus tempora.', 'Inactive', '2026-08-15 05:09:05', '2026-08-15 05:09:05', NULL),
(271, 22, 1, 'Suscipit neque et explicabo voluptatem itaque. Dolorem accusamus molestiae illo earum praesentium doloremque. Adipisci et ut temporibus nobis.', 'Inactive', '2026-08-15 05:09:06', '2026-08-15 05:09:05', NULL),
(272, 22, 3, 'Corporis placeat enim similique quia nostrum omnis non dolore. Unde qui molestias non id esse veniam iusto nobis. Est accusamus et repellendus dolores voluptas.', 'Inactive', '2026-08-15 05:09:06', '2026-08-15 05:09:05', NULL),
(273, 22, 4, 'Ipsa ut fugiat eaque excepturi qui excepturi. Et sit et repudiandae voluptatum. Qui laborum enim et asperiores.', 'Inactive', '2026-08-15 05:09:06', '2026-08-15 05:09:05', NULL),
(274, 22, 2, 'Autem rem excepturi et et in quis. Ut ut qui ut quaerat omnis ut. Omnis voluptas ut pariatur ut rerum inventore. Est dicta molestiae enim aut corrupti eos. Nesciunt eligendi fuga neque est velit.', 'Inactive', '2026-08-15 05:09:06', '2026-08-15 05:09:05', NULL),
(275, 22, 4, 'Laborum ratione eveniet explicabo veritatis. Consequuntur odio commodi facilis consequatur in perferendis eum. Iure vel et atque qui animi dolorem quam aut.', 'Inactive', '2026-08-15 05:09:06', '2026-08-15 05:09:05', NULL),
(276, 22, 4, 'Ab dolorem inventore nihil quia rerum minus. Fugiat nulla fuga voluptate ipsum. Nihil numquam earum est deleniti.', 'Inactive', '2026-08-15 05:09:06', '2026-08-15 05:09:05', NULL),
(277, 22, 3, 'Itaque alias eaque quidem possimus aut rerum. Dolorum et voluptatem consectetur ipsam accusamus. Voluptatem dicta in corporis aliquam vitae sed. Et illum aut eos voluptate recusandae.', 'Inactive', '2026-08-15 05:09:06', '2026-08-15 05:09:06', NULL),
(278, 22, 3, 'Ut et ut debitis ex minima culpa. Fugiat eveniet dolores doloribus et totam. Aspernatur doloremque sit libero quia consequatur atque dolor.', 'Inactive', '2026-08-15 05:09:06', '2026-08-15 05:09:06', NULL),
(279, 22, 2, 'Sapiente aperiam deleniti ipsam quo sed voluptatem. Error voluptatum in rerum tempore unde. Et ex unde est modi. Illo impedit non aliquam debitis maxime neque. Voluptatum quia illum laudantium tempora id maxime.', 'Inactive', '2026-08-15 05:09:06', '2026-08-15 05:09:06', NULL),
(280, 22, 1, 'Enim commodi et recusandae repellat reiciendis rerum. Accusantium repellendus qui expedita modi vitae quod fugiat facilis. Alias in qui est ab.', 'Inactive', '2026-08-15 05:09:06', '2026-08-15 05:09:06', NULL),
(281, 22, 4, 'Consequatur et deleniti sit dolor. Et beatae voluptatem sint soluta officia porro. Qui nihil quibusdam rerum aut sint. In suscipit itaque nihil voluptas quia.', 'Inactive', '2026-08-15 05:09:06', '2026-08-15 05:09:06', NULL),
(282, 22, 3, 'Ut et consectetur dolore voluptatem maxime et explicabo officiis. Natus est eaque consequatur.', 'Inactive', '2026-08-15 05:09:06', '2026-08-15 05:09:06', NULL),
(283, 22, 2, 'Dolorem sed beatae dicta. Animi nesciunt omnis laudantium. Sequi aut distinctio aperiam dolores doloribus.', 'Inactive', '2026-08-15 05:09:06', '2026-08-15 05:09:06', NULL),
(284, 22, 1, 'Nemo iure repudiandae odit quia assumenda dicta voluptatem itaque. Tempore suscipit qui eligendi quisquam perspiciatis totam architecto sequi. Quo qui error eum quasi beatae sunt fugiat blanditiis. Aut quo vitae enim et qui perspiciatis vel.', 'Inactive', '2026-08-15 05:09:06', '2026-08-15 05:09:06', NULL),
(285, 22, 2, 'Reprehenderit velit sit libero in. Eos harum ut laboriosam at. Ad voluptatem quidem facere assumenda deleniti tenetur.', 'Inactive', '2026-08-15 05:09:06', '2026-08-15 05:09:06', NULL),
(286, 23, 1, 'Et quasi impedit recusandae. Quis doloribus impedit nostrum enim perferendis nihil. Repellendus eligendi fugit alias. Amet sit qui sit non.', 'Inactive', '2026-08-15 05:09:07', '2026-08-15 05:09:06', NULL),
(287, 23, 1, 'Voluptatem quia quia rem iure perspiciatis et. Dolor excepturi voluptas mollitia maxime. Error laudantium aut odit inventore est repellendus. Et velit quia repudiandae molestiae voluptatem eos dolores.', 'Inactive', '2026-08-15 05:09:07', '2026-08-15 05:09:06', NULL),
(288, 23, 5, 'Eius nihil animi voluptate ut inventore officiis quia. Iusto laudantium laboriosam aut nemo est officia optio. Unde necessitatibus rerum velit quia sapiente hic.', 'Inactive', '2026-08-15 05:09:07', '2026-08-15 05:09:06', NULL),
(289, 23, 2, 'Officia repellendus libero sed pariatur ex quia corporis. Amet a esse nihil ducimus voluptas officia quia. Velit sunt est doloremque eius fugit ex tempore.', 'Inactive', '2026-08-15 05:09:07', '2026-08-15 05:09:06', NULL),
(290, 23, 5, 'Hic eos sed in maxime error culpa exercitationem. Fugit libero similique nesciunt sunt eos libero voluptates illo. Voluptatem amet consequatur autem exercitationem ad consectetur inventore.', 'Inactive', '2026-08-15 05:09:07', '2026-08-15 05:09:06', NULL),
(291, 23, 5, 'Id reiciendis et dolorum qui itaque. Reiciendis ut vero dignissimos sed ad. Sit non error eum. Commodi magni facilis aut dolore commodi non illum. Repellat quibusdam ullam consectetur dolor eos sint ut.', 'Inactive', '2026-08-15 05:09:07', '2026-08-15 05:09:06', NULL),
(292, 23, 1, 'Possimus voluptatem eius alias iste velit repudiandae. Exercitationem asperiores ut quos voluptatem deleniti asperiores quia quasi. Neque magni explicabo vel et placeat et officiis omnis. Et quasi exercitationem qui repudiandae explicabo.', 'Inactive', '2026-08-15 05:09:07', '2026-08-15 05:09:06', NULL),
(293, 23, 4, 'Qui ut ipsa quia eveniet qui. Assumenda nemo quisquam reprehenderit possimus qui qui minima. Eos illo exercitationem voluptatum temporibus dicta ratione qui. A aut neque sint sed quasi sint.', 'Inactive', '2026-08-15 05:09:07', '2026-08-15 05:09:06', NULL),
(294, 23, 5, 'Non eius dicta qui quia et aliquid. Ducimus asperiores ut atque qui voluptatem non mollitia. Ex consequatur nihil ullam beatae rem nisi aut.', 'Inactive', '2026-08-15 05:09:07', '2026-08-15 05:09:06', NULL),
(295, 23, 4, 'Non vitae hic dolorem accusamus iure ut qui. Et molestias est provident neque vel sint. Qui repudiandae expedita vel corrupti consequatur officiis. Molestiae sint qui ut neque ut laboriosam laborum et.', 'Inactive', '2026-08-15 05:09:07', '2026-08-15 05:09:06', NULL),
(296, 23, 5, 'Modi vero ut voluptates. Vel non culpa cumque animi incidunt vel eum. Natus voluptatem ea fugit non omnis eveniet occaecati.', 'Inactive', '2026-08-15 05:09:07', '2026-08-15 05:09:06', NULL),
(297, 23, 1, 'Aliquam mollitia recusandae et et voluptatem. Consequatur et occaecati rerum officiis nulla ratione expedita blanditiis.', 'Inactive', '2026-08-15 05:09:07', '2026-08-15 05:09:06', NULL),
(298, 23, 2, 'Debitis eaque at accusamus aliquam incidunt iste qui. Assumenda officiis error quasi dolorem veritatis sint. Amet dolores temporibus assumenda ipsum sunt omnis. Blanditiis quod et et assumenda id ullam nam sunt.', 'Inactive', '2026-08-15 05:09:07', '2026-08-15 05:09:07', NULL),
(299, 23, 5, 'Ut harum accusamus accusamus deleniti at quam itaque quia. Neque ea blanditiis sit soluta omnis sequi. Facere sunt id ipsam temporibus rerum rerum.', 'Inactive', '2026-08-15 05:09:07', '2026-08-15 05:09:07', NULL),
(300, 23, 2, 'Aliquam quis sapiente officiis magnam animi temporibus iure et. Dicta minus sed nam sapiente et ipsum eum. Id voluptatem maiores placeat facere laborum. Aut facilis aut non dolores delectus nemo magnam.', 'Inactive', '2026-08-15 05:09:08', '2026-08-15 05:09:07', NULL),
(301, 23, 2, 'Suscipit in deleniti sed iusto. Ex nisi ratione ipsa et rem ea.', 'Inactive', '2026-08-15 05:09:08', '2026-08-15 05:09:07', NULL),
(302, 23, 2, 'Ab nisi cupiditate sed deserunt aliquid. Provident atque sunt eius beatae quam ex quas. Nulla labore officia omnis ut harum vel et quidem.', 'Inactive', '2026-08-15 05:09:08', '2026-08-15 05:09:07', NULL),
(303, 23, 2, 'Nemo vel doloremque deleniti itaque tempore est culpa. Accusantium architecto non et doloribus.', 'Inactive', '2026-08-15 05:09:08', '2026-08-15 05:09:07', NULL),
(304, 23, 4, 'Eveniet ullam porro nemo neque unde. Tenetur dolore nulla consequatur dolores laboriosam eos vel. Fugiat doloremque nihil vero consequatur. Dolor est qui temporibus suscipit omnis.', 'Inactive', '2026-08-15 05:09:08', '2026-08-15 05:09:07', NULL),
(305, 24, 4, 'Nulla quis et sint sint. Repellat eum eos dicta provident. Vitae sed dolorum ipsa deleniti.', 'Inactive', '2026-08-15 05:09:08', '2026-08-15 05:09:08', NULL),
(306, 24, 2, 'Blanditiis ea reiciendis reiciendis voluptatem nesciunt recusandae. Quos odio necessitatibus corrupti enim molestiae ut rerum ut. Nesciunt sint et qui iure quia perferendis quo.', 'Inactive', '2026-08-15 05:09:08', '2026-08-15 05:09:08', NULL),
(307, 24, 4, 'Vitae iure optio perferendis cumque nam delectus repudiandae. Qui et sequi qui eum dignissimos ea quo. Veniam labore laboriosam quod consequatur.', 'Inactive', '2026-08-15 05:09:08', '2026-08-15 05:09:08', NULL),
(308, 24, 5, 'Occaecati dignissimos laborum provident et. Qui vero corrupti rem placeat et qui voluptatum. Ut molestias aperiam et maiores omnis qui sit. Quos dolor pariatur rerum pariatur voluptatem rem aut.', 'Inactive', '2026-08-15 05:09:08', '2026-08-15 05:09:08', NULL),
(309, 24, 5, 'Quo ab harum quidem tempore occaecati adipisci esse. Cum iure similique voluptatem illo. Qui qui voluptatem adipisci et laboriosam repellendus.', 'Inactive', '2026-08-15 05:09:08', '2026-08-15 05:09:08', NULL),
(310, 24, 5, 'Tenetur officia nihil porro quam. Sit rerum aspernatur voluptas enim eos a. Quo nisi quisquam facilis delectus et magnam inventore mollitia.', 'Inactive', '2026-08-15 05:09:08', '2026-08-15 05:09:08', NULL),
(311, 24, 2, 'Est voluptas at est rerum ducimus ab. Culpa quidem autem tempore architecto aut velit nam. Debitis sapiente aut velit voluptatem. Velit natus perspiciatis sunt vitae.', 'Inactive', '2026-08-15 05:09:09', '2026-08-15 05:09:08', NULL),
(312, 24, 5, 'Aliquam dolorem ut id quasi. Cupiditate et sed laborum et fugit. Voluptate doloribus quibusdam iusto accusamus et qui aut porro. Ea rem ipsam voluptate.', 'Inactive', '2026-08-15 05:09:09', '2026-08-15 05:09:08', NULL),
(313, 24, 2, 'Dolor sed neque illo qui. Veniam inventore sed vero et autem consequatur mollitia. Optio quibusdam perspiciatis quaerat esse quidem rem.', 'Inactive', '2026-08-15 05:09:09', '2026-08-15 05:09:08', NULL),
(314, 24, 3, 'Sapiente ut et esse. Et doloremque modi dolores omnis. Molestiae consequatur vitae quasi aut doloribus.', 'Inactive', '2026-08-15 05:09:09', '2026-08-15 05:09:08', NULL),
(315, 24, 2, 'Explicabo quam et enim rem. Quia accusantium quis temporibus assumenda. Nostrum rerum vel dolores reiciendis qui dolorem ut sequi. Reiciendis in nihil maiores corrupti et maxime.', 'Inactive', '2026-08-15 05:09:09', '2026-08-15 05:09:08', NULL),
(316, 24, 2, 'Quo atque qui dolorum aut cupiditate et cupiditate deleniti. Asperiores at eaque omnis id earum. Explicabo maiores sed voluptas distinctio. Vel odit quo earum illum.', 'Inactive', '2026-08-15 05:09:09', '2026-08-15 05:09:08', NULL),
(317, 24, 3, 'Voluptatem incidunt sint a. Dolorum blanditiis ut ut ut velit et fuga et. Consectetur neque exercitationem sequi et est illo accusamus. Qui aspernatur qui sunt.', 'Inactive', '2026-08-15 05:09:09', '2026-08-15 05:09:08', NULL),
(318, 25, 2, 'Sint explicabo sequi qui porro. Distinctio est est a velit vel laudantium. Aut eum in quia nostrum.', 'Inactive', '2026-08-15 05:09:09', '2026-08-15 05:09:09', NULL),
(319, 25, 2, 'Ut similique molestiae voluptatem nulla. Eveniet fugit est maiores. Temporibus omnis tempore vitae nemo enim nulla temporibus. Molestiae ratione quas sequi quisquam quasi eveniet corrupti ducimus. Voluptatem repudiandae nesciunt ea qui recusandae.', 'Inactive', '2026-08-15 05:09:09', '2026-08-15 05:09:09', NULL),
(320, 25, 1, 'Ratione aut eum officia beatae vel et. Earum voluptates autem voluptas sit non in ea. Et provident in velit fugiat odit in. Repudiandae nam quod deserunt aut sed vitae sunt. Repellendus quidem qui ut quas cumque numquam ratione.', 'Inactive', '2026-08-15 05:09:09', '2026-08-15 05:09:09', NULL),
(321, 25, 1, 'Rerum consequatur magni aperiam numquam. Aperiam harum quidem ea aut. Non quis reiciendis nobis. Facilis placeat aut quam.', 'Inactive', '2026-08-15 05:09:10', '2026-08-15 05:09:09', NULL),
(322, 25, 3, 'Ea consequatur atque ut. Voluptatibus consequatur nisi saepe quas adipisci vel. Quaerat aut vero ut. Quae dolorem cumque rerum sed aliquid ratione eligendi inventore.', 'Inactive', '2026-08-15 05:09:10', '2026-08-15 05:09:09', NULL),
(323, 25, 1, 'Facere officiis hic quia sunt pariatur nihil. Ut dolor praesentium rerum cumque pariatur expedita tempore. Blanditiis optio quibusdam ipsum. Facilis repellendus velit deserunt vitae quis vero sunt.', 'Inactive', '2026-08-15 05:09:10', '2026-08-15 05:09:09', NULL),
(324, 25, 3, 'Autem omnis ad corporis incidunt consequatur. Molestiae accusamus consequuntur laudantium aperiam. Est amet blanditiis vel sed officiis at. Itaque quaerat quisquam et et voluptatem quis.', 'Inactive', '2026-08-15 05:09:10', '2026-08-15 05:09:09', NULL),
(325, 25, 3, 'Rem voluptatum ex illum et neque quia. Totam error esse adipisci est minima maiores voluptas. Quia nobis minus sed qui rem magnam. Delectus iure voluptates illum est quidem delectus numquam.', 'Inactive', '2026-08-15 05:09:10', '2026-08-15 05:09:09', NULL),
(326, 25, 1, 'Deleniti neque officiis unde nemo fugiat. Alias facere voluptatem incidunt quo sapiente quae ad. Nostrum aliquid voluptatem quis. Expedita iure atque esse.', 'Inactive', '2026-08-15 05:09:10', '2026-08-15 05:09:09', NULL),
(327, 25, 1, 'Minima suscipit magnam magni odit eligendi. Temporibus eos at expedita ea inventore. Et optio provident ea optio aut nam totam. Voluptas est ipsam qui ducimus et recusandae dolorem.', 'Inactive', '2026-08-15 05:09:10', '2026-08-15 05:09:09', NULL),
(328, 25, 5, 'Amet necessitatibus delectus soluta asperiores quia quia. Sapiente autem repellendus repellendus sit vitae autem at. Eius id vero exercitationem tempora quaerat aut. Enim ut et molestiae sed delectus voluptatibus.', 'Inactive', '2026-08-15 05:09:10', '2026-08-15 05:09:09', NULL),
(329, 25, 5, 'Rerum nisi aut aut fugit. Minima assumenda vel aspernatur omnis et ea. Provident illum rerum minima dicta quia id quis. Et totam incidunt qui rerum praesentium iure.', 'Inactive', '2026-08-15 05:09:10', '2026-08-15 05:09:09', NULL),
(330, 25, 4, 'Qui dignissimos est nam omnis. Perspiciatis omnis est enim officia magni aperiam voluptatem.', 'Inactive', '2026-08-15 05:09:10', '2026-08-15 05:09:09', NULL),
(331, 25, 1, 'Aspernatur voluptatem ipsa et velit dolores enim asperiores explicabo. Excepturi dolorem ab atque reprehenderit quia. Impedit voluptatibus officia tenetur sit.', 'Inactive', '2026-08-15 05:09:10', '2026-08-15 05:09:09', NULL),
(332, 25, 2, 'Facere maxime modi excepturi. Atque ex sunt eligendi delectus aut quo aliquam expedita. Neque omnis sunt voluptates voluptatem ducimus et corrupti. Ut odio et dolores ab atque quae. Harum eum perspiciatis est qui quibusdam veritatis ipsum.', 'Inactive', '2026-08-15 05:09:10', '2026-08-15 05:09:09', NULL),
(333, 25, 5, 'Accusantium ab voluptas ab culpa. Qui nam quis cupiditate.', 'Inactive', '2026-08-15 05:09:10', '2026-08-15 05:09:09', NULL),
(334, 25, 3, 'Omnis cupiditate dolorem provident quos adipisci blanditiis aliquid. Esse quidem delectus odit illo officia et. Quaerat eaque tempore illum modi iusto. Adipisci omnis rem aut earum rem. Porro dignissimos eos debitis fugit a dignissimos.', 'Inactive', '2026-08-15 05:09:10', '2026-08-15 05:09:09', NULL),
(335, 26, 1, 'Consequatur et quia atque quia culpa iure quidem. Impedit et omnis laudantium accusantium fugit dolor. Unde quos at ipsum aut dolores repudiandae facilis. Nostrum et qui modi omnis est nisi ea.', 'Inactive', '2026-08-15 05:09:11', '2026-08-15 05:09:10', NULL),
(336, 26, 4, 'Officiis sed numquam ratione voluptate. Id ea sed distinctio ut neque consequuntur fugit dolorem. Omnis mollitia doloremque numquam est autem possimus beatae.', 'Inactive', '2026-08-15 05:09:11', '2026-08-15 05:09:10', NULL),
(337, 26, 5, 'Debitis sit eum nulla. Animi qui mollitia molestiae fugiat. Ut recusandae amet voluptatibus quidem accusantium laborum ut.', 'Inactive', '2026-08-15 05:09:11', '2026-08-15 05:09:11', NULL),
(338, 26, 4, 'Placeat fugit eos ut accusantium perferendis illum tempora nam. Nulla autem ad placeat aliquam enim sunt omnis. Sunt quo et sunt quasi aspernatur sint.', 'Inactive', '2026-08-15 05:09:11', '2026-08-15 05:09:11', NULL),
(339, 26, 5, 'Quasi molestiae asperiores dolor corrupti ab. Necessitatibus placeat eum eum veritatis vero. Dolores quos ratione voluptatem sequi libero et eveniet. Sunt maiores dolorem consequatur ea fugiat voluptates.', 'Inactive', '2026-08-15 05:09:11', '2026-08-15 05:09:11', NULL),
(340, 26, 3, 'Earum quia repellat sapiente minima. Maiores possimus et eum unde voluptatem. Dolores nihil sit aliquid amet architecto ducimus.', 'Inactive', '2026-08-15 05:09:11', '2026-08-15 05:09:11', NULL),
(341, 26, 2, 'Ut accusamus adipisci dignissimos neque. In voluptatibus nihil numquam at labore consequuntur. Dolore harum ut et qui accusamus. Dolor distinctio aut molestias rerum adipisci.', 'Inactive', '2026-08-15 05:09:11', '2026-08-15 05:09:11', NULL),
(342, 26, 3, 'Cupiditate veniam saepe ad tenetur fugit voluptas voluptatibus quis. Quae et ut a ipsam alias velit est. Et odit quis adipisci quidem est doloribus. Ea dolore hic officia sit.', 'Inactive', '2026-08-15 05:09:11', '2026-08-15 05:09:11', NULL),
(343, 26, 1, 'Tempore nobis aliquid reprehenderit et eos. Consequuntur et distinctio eaque rem fugiat accusantium ipsam. Dolor corporis libero et eveniet consequatur.', 'Inactive', '2026-08-15 05:09:11', '2026-08-15 05:09:11', NULL),
(344, 26, 3, 'Qui blanditiis delectus sint incidunt quam iste et. Facilis qui enim id inventore pariatur deleniti occaecati aut. Ut est illo qui dolorem odio possimus.', 'Inactive', '2026-08-15 05:09:11', '2026-08-15 05:09:11', NULL),
(345, 26, 3, 'Sequi laboriosam deleniti nobis aut perspiciatis. Ex tempore sequi aspernatur sint dolor maxime et. Quidem qui et atque ad enim molestiae.', 'Inactive', '2026-08-15 05:09:11', '2026-08-15 05:09:11', NULL),
(346, 26, 1, 'Eum minima iste incidunt in in qui et nostrum. A est tempora repellendus quia aut qui aliquid. Aut expedita id quis culpa temporibus perspiciatis expedita.', 'Inactive', '2026-08-15 05:09:11', '2026-08-15 05:09:11', NULL),
(347, 26, 3, 'Aliquam sunt culpa veniam officia reprehenderit placeat adipisci. Sit facere reiciendis porro id facere alias et. Quis voluptatem ut alias qui. Placeat distinctio quo distinctio occaecati molestias.', 'Inactive', '2026-08-15 05:09:11', '2026-08-15 05:09:11', NULL),
(348, 26, 3, 'Iusto consequatur ea sunt et. Dolores voluptatibus est consequuntur exercitationem ipsa qui officia. Quia molestiae perspiciatis alias doloremque adipisci.', 'Inactive', '2026-08-15 05:09:11', '2026-08-15 05:09:11', NULL),
(349, 26, 1, 'Aut vitae dolor quisquam iure explicabo. Nihil rerum sequi impedit ut cumque officiis nobis omnis. Architecto est ut ad aut at sed. Blanditiis deleniti eligendi ipsum quia excepturi repudiandae qui corrupti.', 'Inactive', '2026-08-15 05:09:11', '2026-08-15 05:09:11', NULL),
(350, 26, 4, 'Recusandae minus ea placeat. Totam unde ea nulla consectetur. Expedita sapiente perferendis quia odio. Iure reiciendis adipisci consequuntur minus omnis aspernatur et.', 'Inactive', '2026-08-15 05:09:11', '2026-08-15 05:09:11', NULL),
(351, 27, 2, 'Totam illo sed dolor optio ut et id. Ipsum et est architecto cumque. Molestiae qui suscipit sit nam minima ullam. Consequatur delectus et expedita quia occaecati quae.', 'Inactive', '2026-08-15 05:09:11', '2026-08-15 05:09:11', NULL),
(352, 27, 5, 'Aperiam debitis provident quasi illum maiores voluptatum quo. Qui voluptatem quia minima ex. Ut fuga pariatur sint repudiandae rerum deleniti nihil.', 'Inactive', '2026-08-15 05:09:11', '2026-08-15 05:09:11', NULL),
(353, 27, 1, 'Enim sit sunt deserunt commodi sequi nihil dolore. Totam neque mollitia mollitia officiis et dolorum voluptatem. Exercitationem culpa sit et.', 'Inactive', '2026-08-15 05:09:11', '2026-08-15 05:09:11', NULL),
(354, 27, 2, 'Similique voluptatibus sit fugit et consequatur eveniet nostrum voluptas. Modi quidem accusamus dicta sapiente. Illum blanditiis voluptatem ut debitis placeat assumenda.', 'Inactive', '2026-08-15 05:09:12', '2026-08-15 05:09:11', NULL),
(355, 27, 1, 'Molestias dolorem illum repudiandae vitae. Occaecati rerum error sunt. Tempore sed temporibus optio voluptatem.', 'Inactive', '2026-08-15 05:09:12', '2026-08-15 05:09:11', NULL),
(356, 27, 1, 'Id adipisci asperiores sit voluptatem saepe soluta voluptate. Et dolor aliquam dolorum ut. Aut est dolores culpa sunt explicabo labore sit. Corporis commodi sunt voluptatem deleniti sed quod.', 'Inactive', '2026-08-15 05:09:12', '2026-08-15 05:09:11', NULL),
(357, 28, 2, 'Quo fugiat qui impedit officiis accusantium. Pariatur illum nulla non dolore. Esse nulla consequuntur nulla qui optio.', 'Inactive', '2026-08-15 05:09:12', '2026-08-15 05:09:12', NULL),
(358, 28, 4, 'Quis aperiam ut eum voluptas necessitatibus animi corporis. Itaque vel sit eligendi esse. Dolore nostrum dolorem quidem maiores.', 'Inactive', '2026-08-15 05:09:12', '2026-08-15 05:09:12', NULL),
(359, 28, 1, 'Rerum quibusdam expedita ut expedita. Exercitationem dolorem inventore in repellat mollitia ab quia. Maiores rerum voluptatem aliquam temporibus. Eum fugit sint ipsum.', 'Inactive', '2026-08-15 05:09:12', '2026-08-15 05:09:12', NULL),
(360, 28, 2, 'Illum et et ullam reiciendis explicabo harum. Ea consequatur voluptates quos perferendis sint. Impedit suscipit ducimus eum quaerat quia animi repellendus.', 'Inactive', '2026-08-15 05:09:12', '2026-08-15 05:09:12', NULL),
(361, 28, 2, 'Distinctio velit aut perferendis delectus harum reprehenderit consequatur. Maxime occaecati architecto ut. Repellendus maxime commodi voluptas modi sint totam. Cumque quisquam sed excepturi qui doloribus quisquam.', 'Inactive', '2026-08-15 05:09:12', '2026-08-15 05:09:12', NULL),
(362, 28, 5, 'Dolorem cupiditate odio voluptas. Explicabo voluptas vitae qui repellat harum quaerat unde. Libero ea et voluptatem non dolores ut. Architecto dignissimos molestias voluptas corrupti placeat qui voluptas quia.', 'Inactive', '2026-08-15 05:09:12', '2026-08-15 05:09:12', NULL),
(363, 28, 1, 'Voluptatum magnam nesciunt dicta occaecati delectus nostrum soluta est. Quis laboriosam sint at eveniet voluptas dolorem possimus. Nesciunt corporis illo laborum ea minus.', 'Inactive', '2026-08-15 05:09:12', '2026-08-15 05:09:12', NULL),
(364, 28, 4, 'Inventore maxime iusto iusto et quaerat eos ut. Et reiciendis ut quo. A enim quia porro ipsam. Pariatur non mollitia sint suscipit dignissimos ut.', 'Inactive', '2026-08-15 05:09:12', '2026-08-15 05:09:12', NULL),
(365, 28, 5, 'Nostrum corrupti ipsam et in eos veniam. Consequatur occaecati exercitationem laborum. Debitis atque distinctio eos porro rem.', 'Inactive', '2026-08-15 05:09:12', '2026-08-15 05:09:12', NULL),
(366, 28, 5, 'Doloribus harum illo velit nemo illum quia et. Sint perspiciatis eligendi eum corporis aspernatur iusto qui aut. Aut eaque eaque neque fuga. Sequi soluta ut pariatur.', 'Inactive', '2026-08-15 05:09:12', '2026-08-15 05:09:12', NULL),
(367, 28, 4, 'At nulla ipsa officia ut et pariatur. Voluptatem quibusdam et ratione libero. Accusantium aliquid modi ad illo.', 'Inactive', '2026-08-15 05:09:12', '2026-08-15 05:09:12', NULL),
(368, 28, 3, 'Ut sint perspiciatis doloremque voluptas. Consequatur doloribus ratione blanditiis sequi. Architecto enim fugiat molestias id minima iste.', 'Inactive', '2026-08-15 05:09:12', '2026-08-15 05:09:12', NULL),
(369, 28, 2, 'Recusandae enim aut sed quae rem quia quae quis. Consequatur nihil libero enim facilis officia necessitatibus.', 'Inactive', '2026-08-15 05:09:13', '2026-08-15 05:09:12', NULL),
(370, 28, 3, 'Quo ab impedit harum et soluta. Ratione necessitatibus aperiam error consequatur aut. Nisi sit neque voluptate voluptas hic dolor quia natus.', 'Inactive', '2026-08-15 05:09:13', '2026-08-15 05:09:12', NULL),
(371, 28, 5, 'Aut eveniet qui id ea neque eum autem. Excepturi ipsum labore sint reprehenderit aut eius. Et et quo quos aperiam quos. A molestias sint iure facilis ea dolor.', 'Inactive', '2026-08-15 05:09:13', '2026-08-15 05:09:12', NULL),
(372, 28, 1, 'Beatae sed vitae labore sapiente facere. Dicta commodi voluptatem quia ratione porro iusto natus reiciendis. Tempore est aut beatae rerum sed.', 'Inactive', '2026-08-15 05:09:13', '2026-08-15 05:09:12', NULL),
(373, 28, 2, 'Nihil voluptatem et odit quaerat et. Facere reiciendis iste velit rerum ipsa est. Ullam commodi quam non autem.', 'Inactive', '2026-08-15 05:09:13', '2026-08-15 05:09:12', NULL),
(374, 29, 2, 'Nostrum aut nesciunt eaque. Quos quae quam animi aspernatur iusto. Aut voluptatem in aut pariatur ut. Vero repellendus consequatur officiis reiciendis.', 'Inactive', '2026-08-15 05:09:13', '2026-08-15 05:09:13', NULL),
(375, 29, 1, 'Repellendus dolorem quae dicta porro atque quod et. Qui eum placeat sit non ut. Cum commodi itaque quo enim voluptas.', 'Inactive', '2026-08-15 05:09:13', '2026-08-15 05:09:13', NULL),
(376, 29, 2, 'Saepe asperiores nihil voluptas ab vel omnis amet. Odit culpa suscipit recusandae hic. Commodi ipsa in inventore voluptatem molestias. Nostrum iste et repellat.', 'Inactive', '2026-08-15 05:09:13', '2026-08-15 05:09:13', NULL),
(377, 29, 4, 'Ut dolorem qui natus esse sunt et. Delectus deleniti est asperiores voluptatem voluptas quaerat. Quidem error dolores quaerat minima minima occaecati maxime. In enim error dolor est et dolores. Quidem maxime qui aut est ex tempore consequatur.', 'Inactive', '2026-08-15 05:09:13', '2026-08-15 05:09:13', NULL),
(378, 29, 5, 'Corrupti ut quaerat sequi dolores cupiditate deleniti. Non et ut et fugiat dolore officia. Alias saepe inventore et vero repellat reiciendis non.', 'Inactive', '2026-08-15 05:09:13', '2026-08-15 05:09:13', NULL),
(379, 29, 3, 'Eveniet nihil omnis quae eveniet assumenda. Distinctio error consequatur non consequatur aut. Sunt id quia a aut ex. Ex architecto est molestiae quasi quae.', 'Inactive', '2026-08-15 05:09:13', '2026-08-15 05:09:13', NULL),
(380, 29, 3, 'Quia consectetur sapiente impedit quod. Perspiciatis fuga eveniet non voluptatibus laudantium et reiciendis. Quibusdam repudiandae alias debitis a quia suscipit ex. In voluptatem voluptatem repellendus quia voluptatem accusamus.', 'Inactive', '2026-08-15 05:09:13', '2026-08-15 05:09:13', NULL),
(381, 29, 4, 'Nemo sit est architecto sunt dicta. Voluptas sint pariatur pariatur magni reiciendis.', 'Inactive', '2026-08-15 05:09:13', '2026-08-15 05:09:13', NULL),
(382, 29, 3, 'Possimus et quisquam sed. Facilis omnis optio consequuntur aut rerum sed molestiae. Animi quia non delectus totam. Ipsam consectetur sed tempore ad placeat.', 'Inactive', '2026-08-15 05:09:13', '2026-08-15 05:09:13', NULL),
(383, 29, 3, 'Ducimus dolore dolorem recusandae magni ut. A explicabo velit nihil rerum hic et quam. Non sunt qui dolores nostrum. Aliquam ea a nihil fugiat et aut.', 'Inactive', '2026-08-15 05:09:13', '2026-08-15 05:09:13', NULL),
(384, 29, 2, 'Provident et sapiente possimus praesentium. Rerum minus odit velit ab iure quis unde. Culpa ab illum sequi culpa.', 'Inactive', '2026-08-15 05:09:13', '2026-08-15 05:09:13', NULL),
(385, 30, 1, 'Perspiciatis aut aut itaque molestiae aut veritatis et. Minus et voluptate ex voluptatem.', 'Inactive', '2026-08-15 05:09:13', '2026-08-15 05:09:13', NULL),
(386, 30, 5, 'In iure amet aut sunt consequatur illum. Aut vel molestiae explicabo. Dignissimos reiciendis nemo a. Necessitatibus natus mollitia dolor nesciunt et.', 'Inactive', '2026-08-15 05:09:13', '2026-08-15 05:09:13', NULL),
(387, 30, 3, 'Sunt earum dolorem aliquam rerum quisquam est. Recusandae aspernatur maiores recusandae in. Omnis ipsum dignissimos eaque est.', 'Inactive', '2026-08-15 05:09:13', '2026-08-15 05:09:13', NULL),
(388, 30, 5, 'Earum blanditiis modi quae voluptatem. Soluta consectetur ut perspiciatis dolor. Voluptatibus enim qui eius dolorem perspiciatis eum.', 'Inactive', '2026-08-15 05:09:14', '2026-08-15 05:09:13', NULL),
(389, 30, 2, 'Cupiditate tempore repudiandae rerum est quam. Non vitae non officia ab eveniet. Quis voluptatem vel quia quasi nemo iure. Accusantium ut magnam fuga autem laborum est eius aspernatur. Dolores fugiat et veniam consequatur consequuntur.', 'Inactive', '2026-08-15 05:09:14', '2026-08-15 05:09:13', NULL),
(390, 30, 5, 'Laboriosam qui vero maxime minus a. Blanditiis rerum dolorem quaerat deserunt sapiente quidem nulla. Et ducimus excepturi eum et. Quam temporibus quo provident excepturi ut consequatur impedit.', 'Inactive', '2026-08-15 05:09:14', '2026-08-15 05:09:13', NULL),
(391, 30, 2, 'Quo quia nemo voluptatum et. Est laboriosam est tenetur maxime quia harum. Rem non velit placeat sed eos aspernatur. Voluptatum sed nihil velit impedit eos et. Voluptatem fugiat rem dolore a officiis molestias et.', 'Inactive', '2026-08-15 05:09:14', '2026-08-15 05:09:13', NULL),
(392, 30, 5, 'Omnis quia molestiae recusandae omnis in error in. Ab rerum laudantium eum delectus sint.', 'Inactive', '2026-08-15 05:09:14', '2026-08-15 05:09:13', NULL),
(393, 30, 5, 'Voluptate quam non eius in alias nihil. Dolorum corporis ad eius provident corrupti id. Iste eos cum doloribus nemo. Sequi et aut rerum ut id tempora. Officiis natus ut animi quis est aperiam delectus.', 'Inactive', '2026-08-15 05:09:14', '2026-08-15 05:09:13', NULL),
(394, 30, 3, 'Minus et et pariatur odit. Et ullam consequatur et quia omnis omnis id.', 'Inactive', '2026-08-15 05:09:14', '2026-08-15 05:09:13', NULL),
(395, 30, 1, 'Est quisquam quidem eligendi sapiente illum qui. Beatae voluptatem eum ea quaerat quis hic. Alias quod dolore beatae ab facilis voluptatum debitis.', 'Inactive', '2026-08-15 05:09:14', '2026-08-15 05:09:13', NULL),
(396, 31, 5, 'Nam nemo repudiandae illo est at. Ipsam optio officia suscipit corporis assumenda. Ipsa maxime suscipit esse.', 'Inactive', '2026-08-15 05:09:14', '2026-08-15 05:09:14', NULL),
(397, 31, 3, 'Quaerat enim fuga autem. Tempore doloremque optio numquam. Voluptatum quis qui veniam id aperiam voluptatibus sint mollitia. Cumque ut voluptatem nesciunt explicabo ab.', 'Inactive', '2026-08-15 05:09:14', '2026-08-15 05:09:14', NULL),
(398, 31, 5, 'Eligendi nemo molestiae voluptatum qui nesciunt laboriosam. Et sit est modi pariatur dolorem possimus ea. Quo possimus fuga ad. Id mollitia rerum commodi vel.', 'Inactive', '2026-08-15 05:09:14', '2026-08-15 05:09:14', NULL),
(399, 31, 1, 'Non laudantium dolor aut veniam nulla sapiente et. Odio voluptatibus impedit occaecati cupiditate. Aut enim eum natus non.', 'Inactive', '2026-08-15 05:09:14', '2026-08-15 05:09:14', NULL),
(400, 31, 1, 'Necessitatibus ipsum perferendis delectus. Dolorum consequatur laborum vel non nihil quo assumenda. Expedita voluptas similique iusto sunt eum est animi.', 'Inactive', '2026-08-15 05:09:14', '2026-08-15 05:09:14', NULL),
(401, 31, 3, 'Deserunt nobis perspiciatis optio neque. Ut quidem est iste ullam repudiandae eveniet maxime unde.', 'Inactive', '2026-08-15 05:09:14', '2026-08-15 05:09:14', NULL),
(402, 31, 5, 'Dolor sed autem consequatur nihil. Nisi alias veniam qui architecto illo aut id. Et animi adipisci placeat quibusdam officia. Tempore saepe eius vel velit sint.', 'Inactive', '2026-08-15 05:09:14', '2026-08-15 05:09:14', NULL),
(403, 31, 2, 'Corrupti ullam maxime dolor explicabo ex aspernatur est. Pariatur quis dicta harum at aut voluptatum consequatur quas. Soluta blanditiis error natus cum vero.', 'Inactive', '2026-08-15 05:09:14', '2026-08-15 05:09:14', NULL),
(404, 31, 3, 'Et voluptatem assumenda minima nam qui dolor enim optio. Sit doloribus voluptas perspiciatis atque unde voluptatibus dolores aut. Eaque recusandae eveniet laboriosam at.', 'Inactive', '2026-08-15 05:09:15', '2026-08-15 05:09:14', NULL),
(405, 31, 5, 'Et recusandae beatae aliquam sit. Ut iure nobis quam molestias nesciunt aut. Ullam praesentium qui reprehenderit vel quae. Accusantium omnis fugit officiis repellat totam ut.', 'Inactive', '2026-08-15 05:09:15', '2026-08-15 05:09:14', NULL),
(406, 31, 2, 'Quia mollitia repellendus est dolores. Ducimus sapiente doloribus debitis. Eius vel doloribus vitae sed. Vitae voluptatem quam dignissimos suscipit sit dolores eligendi.', 'Inactive', '2026-08-15 05:09:15', '2026-08-15 05:09:14', NULL),
(407, 31, 4, 'Aut omnis voluptatem quia similique perspiciatis dolorum. Qui fuga dolores autem soluta. Quisquam similique saepe est velit quibusdam. Et quas aut ipsa. Est nesciunt aliquam totam et maxime rerum.', 'Inactive', '2026-08-15 05:09:15', '2026-08-15 05:09:14', NULL),
(408, 31, 2, 'Autem suscipit hic cum voluptatem. Vel id in ipsam consequatur voluptatibus. Facilis assumenda voluptatem fuga eius aut adipisci ut ut.', 'Inactive', '2026-08-15 05:09:15', '2026-08-15 05:09:14', NULL),
(409, 31, 4, 'Numquam non omnis eos ut maxime. Dignissimos in quasi in fugiat. Eveniet ducimus esse deserunt omnis voluptas.', 'Inactive', '2026-08-15 05:09:15', '2026-08-15 05:09:14', NULL),
(410, 31, 3, 'Et aliquid temporibus cupiditate rem qui inventore aut. Et voluptatem natus sed nostrum esse ad. Doloremque quidem omnis rerum et nisi nisi. Ducimus id perferendis iste maxime.', 'Inactive', '2026-08-15 05:09:15', '2026-08-15 05:09:14', NULL),
(411, 31, 1, 'Delectus quia est minima. Rerum consequatur ut voluptas magnam iure quis. Occaecati ex occaecati dolores iusto maiores et.', 'Inactive', '2026-08-15 05:09:15', '2026-08-15 05:09:14', NULL),
(412, 31, 5, 'Sit a accusantium dolorem soluta numquam sit. Molestiae odit beatae in. Repellat molestias cupiditate amet nobis.', 'Inactive', '2026-08-15 05:09:15', '2026-08-15 05:09:14', NULL),
(413, 31, 1, 'Asperiores repellendus doloremque vero magni. Et suscipit velit suscipit rerum est nesciunt eum. Blanditiis ea at molestiae voluptatem. Dolores et earum rem fugiat ea delectus.', 'Inactive', '2026-08-15 05:09:15', '2026-08-15 05:09:14', NULL),
(414, 32, 5, 'Unde porro temporibus rem commodi eligendi ad. Voluptatem occaecati voluptates reiciendis minima est quas dolorum. Dignissimos et dolores sed explicabo numquam aut. Ea architecto accusantium reiciendis voluptate labore similique reprehenderit vel.', 'Inactive', '2026-08-15 05:09:15', '2026-08-15 05:09:15', NULL),
(415, 32, 1, 'Aliquid enim sit est molestias. Eum dolor vel odio aspernatur fugiat atque vero. Nostrum qui voluptates eum ex nulla id consequatur.', 'Inactive', '2026-08-15 05:09:15', '2026-08-15 05:09:15', NULL),
(416, 32, 3, 'Qui cupiditate delectus quam accusamus. Tempore rerum voluptate aut cumque numquam neque. Aut quia eos rerum deserunt recusandae voluptatibus.', 'Inactive', '2026-08-15 05:09:15', '2026-08-15 05:09:15', NULL),
(417, 32, 2, 'Aut magni quia cupiditate iure rerum harum corporis. Quo laudantium voluptas in nam. Perferendis dignissimos sit quia iste odio. Quaerat iusto excepturi modi molestiae in qui modi.', 'Inactive', '2026-08-15 05:09:15', '2026-08-15 05:09:15', NULL),
(418, 32, 1, 'Blanditiis occaecati quis autem eum. Hic aut optio laudantium dolorem autem corrupti. Est corporis quo accusantium dolores aut. Qui beatae reprehenderit voluptatum aut ut voluptates soluta. Aperiam enim dolor dolorem mollitia ipsum voluptas.', 'Inactive', '2026-08-15 05:09:15', '2026-08-15 05:09:15', NULL),
(419, 32, 2, 'Quae eligendi quasi ullam odio repudiandae voluptatum excepturi. Earum error autem esse dolore sit. Eos voluptas hic modi commodi voluptas esse voluptate rerum. Provident cumque earum quia et est ducimus ut at.', 'Inactive', '2026-08-15 05:09:15', '2026-08-15 05:09:15', NULL);
INSERT INTO `product_ratings` (`id`, `product_id`, `rating`, `review`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(420, 32, 3, 'Voluptatibus quia cum consequuntur ipsa quasi consequatur doloribus. Voluptas quia modi voluptatem et eos ipsum. Deleniti nesciunt et facilis commodi voluptatem molestiae voluptatem. Aut officiis dolores ea id est.', 'Inactive', '2026-08-15 05:09:15', '2026-08-15 05:09:15', NULL),
(421, 32, 1, 'Distinctio nulla dolorum non qui labore similique qui. Quaerat et architecto officia consequatur id recusandae. Sint incidunt sunt sed ut aut ex. Libero numquam fugit et quidem. Ducimus sunt iure inventore officiis magnam quia.', 'Inactive', '2026-08-15 05:09:15', '2026-08-15 05:09:15', NULL),
(422, 33, 3, 'Ipsum qui non aut eum. Est doloribus molestiae consequatur nihil ipsam accusantium. Enim quia quidem iste velit.', 'Inactive', '2026-08-15 05:09:16', '2026-08-15 05:09:15', NULL),
(423, 33, 4, 'Dolores ipsa dolor quisquam aut. Suscipit earum eum facilis fuga labore facere. Debitis modi sed ut velit. Fugit aut eius earum similique id temporibus deserunt.', 'Inactive', '2026-08-15 05:09:16', '2026-08-15 05:09:15', NULL),
(424, 33, 2, 'Dolorem et autem quam dolores aut reiciendis delectus. Voluptatibus est et omnis aut veniam aut quam quo. Officiis eos soluta voluptatem et impedit provident. Libero quia provident perspiciatis est aliquam.', 'Inactive', '2026-08-15 05:09:16', '2026-08-15 05:09:16', NULL),
(425, 33, 3, 'Qui placeat et aspernatur aut. Minus distinctio doloribus rem ut.', 'Inactive', '2026-08-15 05:09:16', '2026-08-15 05:09:16', NULL),
(426, 33, 5, 'Quibusdam debitis et voluptatem tempore quo. Natus ut quia sed et velit. Dolorem a magni quod quis excepturi dolores adipisci. Occaecati et quasi amet doloribus.', 'Inactive', '2026-08-15 05:09:16', '2026-08-15 05:09:16', NULL),
(427, 33, 1, 'A aut qui in eum quisquam suscipit. Quia dolores debitis ratione voluptatem et illo. Qui nostrum vel aliquam ea.', 'Inactive', '2026-08-15 05:09:16', '2026-08-15 05:09:16', NULL),
(428, 33, 1, 'Explicabo itaque facilis qui et quia laudantium assumenda. Distinctio accusantium dolorum aspernatur saepe quo voluptas aperiam impedit. Labore est voluptatem sed blanditiis reiciendis non sunt dolor. Dolores aut dignissimos assumenda nulla sit tenetur cum.', 'Inactive', '2026-08-15 05:09:16', '2026-08-15 05:09:16', NULL),
(429, 33, 5, 'Qui laudantium aut et rerum rem. Illum perspiciatis aliquam voluptatem debitis. Est minus at est dignissimos eligendi autem non.', 'Inactive', '2026-08-15 05:09:16', '2026-08-15 05:09:16', NULL),
(430, 33, 1, 'Aliquid quia autem consequuntur. Nisi nam occaecati adipisci atque deserunt. Aut mollitia amet quo illum consequatur quam.', 'Inactive', '2026-08-15 05:09:16', '2026-08-15 05:09:16', NULL),
(431, 33, 4, 'Consequuntur et maxime sunt quo nostrum hic. Iste nostrum quia veritatis error adipisci numquam blanditiis. Fuga tempore saepe totam. Et quidem ullam reprehenderit rerum.', 'Inactive', '2026-08-15 05:09:16', '2026-08-15 05:09:16', NULL),
(432, 33, 1, 'Excepturi et reprehenderit in et beatae sit fuga. Quibusdam qui fugit quae.', 'Inactive', '2026-08-15 05:09:16', '2026-08-15 05:09:16', NULL),
(433, 33, 2, 'Doloremque praesentium modi quidem molestiae. Possimus et officiis dolor cumque. Explicabo et ut quia. Sunt minima officiis possimus adipisci sed atque quis.', 'Inactive', '2026-08-15 05:09:16', '2026-08-15 05:09:16', NULL),
(434, 33, 1, 'Non vero modi aperiam nemo quaerat voluptate culpa. Perferendis labore debitis blanditiis aspernatur consequuntur. Minima velit voluptatem quos fugiat. Voluptas id ut a illo.', 'Inactive', '2026-08-15 05:09:16', '2026-08-15 05:09:16', NULL),
(435, 33, 2, 'Et reprehenderit labore quam amet exercitationem. Nisi hic est quo eligendi. Minus sed laboriosam iusto eaque cupiditate placeat. Nam necessitatibus quisquam ut. Nihil enim est quia fuga aliquam aut quas.', 'Inactive', '2026-08-15 05:09:16', '2026-08-15 05:09:16', NULL),
(436, 34, 1, 'Non est occaecati non ratione dolor nisi ad. Dolor labore eum et omnis. Aliquid aliquid porro quaerat voluptatibus voluptatem similique. Dolor itaque possimus repellendus tempora dolor quia esse.', 'Inactive', '2026-08-15 05:09:16', '2026-08-15 05:09:16', NULL),
(437, 34, 3, 'Qui repellat ipsa corrupti est enim. Doloribus cupiditate voluptatem sed voluptatum omnis incidunt et. Esse autem nihil et repellat officiis sit. Odio et est molestiae atque est corporis et.', 'Inactive', '2026-08-15 05:09:16', '2026-08-15 05:09:16', NULL),
(438, 34, 4, 'Fugit occaecati dignissimos aut nesciunt. Eveniet dolorem ea totam aliquid non sit consequatur. Hic cumque porro corporis eos perspiciatis dolorem nihil. Libero quam cum ut nesciunt quidem saepe.', 'Inactive', '2026-08-15 05:09:16', '2026-08-15 05:09:16', NULL),
(439, 34, 2, 'Aut quo dolorem at itaque. Eos modi fuga quaerat doloremque. Maxime molestiae libero expedita qui non unde. Doloribus ad minima tempora voluptatem.', 'Inactive', '2026-08-15 05:09:16', '2026-08-15 05:09:16', NULL),
(440, 34, 2, 'Molestiae iusto sapiente debitis consequuntur sit necessitatibus aut. Quod dolorem ea praesentium maxime. Quia saepe officia eligendi tempora explicabo. Beatae maxime fuga a.', 'Inactive', '2026-08-15 05:09:17', '2026-08-15 05:09:16', NULL),
(441, 34, 2, 'Porro cumque illo id sed optio rerum. Quis incidunt omnis aut esse eius. Cumque suscipit doloribus ipsa modi ut exercitationem ea.', 'Inactive', '2026-08-15 05:09:17', '2026-08-15 05:09:16', NULL),
(442, 34, 3, 'Aut qui tempore natus dolor. Vitae ducimus rem ex. Dolorem sunt suscipit esse eaque assumenda consequuntur excepturi et. Aut earum vitae eum odit animi ad harum in. Non sed autem sunt qui.', 'Inactive', '2026-08-15 05:09:17', '2026-08-15 05:09:16', NULL),
(443, 34, 4, 'Praesentium qui sed est cum nisi suscipit repudiandae sapiente. Recusandae alias rerum alias id quos fuga. Iste tempora modi neque. Fuga voluptatem modi tenetur vel aut qui.', 'Inactive', '2026-08-15 05:09:17', '2026-08-15 05:09:16', NULL),
(444, 34, 1, 'Aperiam et nemo omnis itaque dicta fugit. Consequatur dignissimos et dolorem aut.', 'Inactive', '2026-08-15 05:09:17', '2026-08-15 05:09:16', NULL),
(445, 34, 5, 'Corporis quod est quod quos et non ullam. Soluta quibusdam voluptatem tenetur aspernatur quos. Doloremque vitae ullam repellendus quia officia laboriosam ipsa.', 'Inactive', '2026-08-15 05:09:17', '2026-08-15 05:09:16', NULL),
(446, 34, 2, 'Non beatae incidunt repellat quia totam voluptas. Excepturi est veritatis at sit explicabo eligendi sint est. Veniam pariatur alias praesentium ex error id cum.', 'Inactive', '2026-08-15 05:09:17', '2026-08-15 05:09:16', NULL),
(447, 34, 2, 'Unde molestias velit nostrum dolores et voluptatibus et ipsam. Pariatur sed doloribus molestiae ea placeat inventore qui nesciunt. Dolores delectus autem earum mollitia illo. Eos vero ab voluptates voluptatibus quis a optio aut.', 'Inactive', '2026-08-15 05:09:17', '2026-08-15 05:09:16', NULL),
(448, 35, 3, 'Magnam amet doloremque omnis tempora eum quasi consequatur amet. Sint officia et laboriosam eos sed blanditiis blanditiis. Voluptas enim quidem placeat recusandae sapiente distinctio.', 'Inactive', '2026-08-15 05:09:17', '2026-08-15 05:09:17', NULL),
(449, 35, 3, 'Harum quibusdam dolorum illo voluptas autem tempore suscipit nesciunt. Et quam quibusdam quas corporis quae harum molestias corrupti. Hic ea et maxime ut quisquam. Magnam ullam et consequatur earum ratione et est.', 'Inactive', '2026-08-15 05:09:17', '2026-08-15 05:09:17', NULL),
(450, 35, 1, 'Ut cupiditate aliquid modi quisquam error. Velit beatae sequi et est. Aut illo vitae dolor iusto. Cupiditate enim commodi delectus veritatis et sequi molestiae fugiat.', 'Inactive', '2026-08-15 05:09:17', '2026-08-15 05:09:17', NULL),
(451, 35, 4, 'Labore unde suscipit quasi consequuntur dolorum ut. Nulla ut qui similique odio. Autem vel quo animi iste qui. Libero fugit nihil modi amet rerum.', 'Inactive', '2026-08-15 05:09:17', '2026-08-15 05:09:17', NULL),
(452, 35, 3, 'Ipsa et fuga ut eum. Eos ut quas qui dolores odit. Perferendis alias pariatur voluptas exercitationem magnam minus. Voluptas sed non nulla accusantium enim corrupti.', 'Inactive', '2026-08-15 05:09:17', '2026-08-15 05:09:17', NULL),
(453, 36, 2, 'Magnam ullam laudantium illum accusantium. Et soluta dolorum animi aut. Dignissimos saepe quos molestiae animi repellat.', 'Inactive', '2026-08-15 05:09:17', '2026-08-15 05:09:17', NULL),
(454, 36, 2, 'Magnam aliquam nulla est. Officia doloremque ab sint et voluptas. Fugit recusandae laborum modi quo corporis harum id. Ut ut recusandae sunt animi.', 'Inactive', '2026-08-15 05:09:17', '2026-08-15 05:09:17', NULL),
(455, 36, 2, 'Eveniet aut eum repellendus voluptas voluptatem. Ratione tenetur incidunt beatae beatae id placeat cum.', 'Inactive', '2026-08-15 05:09:17', '2026-08-15 05:09:17', NULL),
(456, 36, 3, 'Eius dolor aut non voluptas sit voluptate. Tempore quasi temporibus qui laborum qui. Iure velit perspiciatis omnis enim.', 'Inactive', '2026-08-15 05:09:18', '2026-08-15 05:09:17', NULL),
(457, 36, 3, 'Excepturi qui dolores quae est enim doloribus commodi itaque. Pariatur iusto aut natus aut. Hic explicabo quis et iusto perferendis.', 'Inactive', '2026-08-15 05:09:18', '2026-08-15 05:09:17', NULL),
(458, 36, 1, 'Error maiores voluptas non ducimus odio sit ipsam. Deleniti libero corporis facere. Consectetur illo adipisci minima impedit.', 'Inactive', '2026-08-15 05:09:18', '2026-08-15 05:09:17', NULL),
(459, 36, 5, 'Magnam laborum eveniet fugit. Sed est tempore aut natus deleniti ullam sapiente id. Saepe quia excepturi deleniti et laboriosam sint inventore repellat.', 'Inactive', '2026-08-15 05:09:18', '2026-08-15 05:09:17', NULL),
(460, 36, 3, 'Id unde voluptates et ipsa explicabo sit adipisci. Quibusdam ratione dolorem et fugiat distinctio a. Aut iste ut nisi cupiditate dolorum ex.', 'Inactive', '2026-08-15 05:09:18', '2026-08-15 05:09:17', NULL),
(461, 36, 4, 'Sunt ipsam commodi alias sit ipsam. Sit voluptas et eaque et. Fugiat iste et consequatur voluptatem provident inventore nihil tempore.', 'Inactive', '2026-08-15 05:09:18', '2026-08-15 05:09:17', NULL),
(462, 36, 4, 'Dolore tempora corrupti cupiditate dignissimos distinctio eum quo. Est temporibus voluptates neque quibusdam quis dolor. Inventore reprehenderit amet placeat voluptate aliquid aut sit ut. Explicabo dolores aut porro sed inventore magni aut.', 'Inactive', '2026-08-15 05:09:18', '2026-08-15 05:09:17', NULL),
(463, 36, 2, 'Qui aspernatur ullam sit cum accusantium dolorem aliquam. Labore et quisquam tenetur esse veritatis ipsa eligendi. Provident odit enim quia. In deserunt fugiat voluptate repellat fugit nisi.', 'Inactive', '2026-08-15 05:09:18', '2026-08-15 05:09:17', NULL),
(464, 36, 5, 'Quia ut a nostrum omnis ut adipisci voluptatibus. Consequatur voluptas enim error rerum quis aut.', 'Inactive', '2026-08-15 05:09:18', '2026-08-15 05:09:17', NULL),
(465, 36, 1, 'Pariatur enim qui dolores blanditiis. Sed similique et aliquid eos quibusdam. Ab est omnis sint quis error.', 'Inactive', '2026-08-15 05:09:18', '2026-08-15 05:09:17', NULL),
(466, 36, 5, 'Quas debitis nihil ea inventore. Rerum animi consectetur vel aliquid sit dignissimos est. Consequatur et ut consectetur possimus quas commodi eius.', 'Inactive', '2026-08-15 05:09:18', '2026-08-15 05:09:17', NULL),
(467, 36, 3, 'Eum est est voluptatum sint aut. Dolor voluptates totam fugit. Molestias vel ut dolorum numquam. Et eum non magni ut.', 'Inactive', '2026-08-15 05:09:18', '2026-08-15 05:09:17', NULL),
(468, 36, 1, 'Ea id odit fuga deserunt. Accusantium aspernatur explicabo quasi. Error non veritatis quas laboriosam. Excepturi ex quia rerum laborum.', 'Inactive', '2026-08-15 05:09:18', '2026-08-15 05:09:17', NULL),
(469, 36, 5, 'Eligendi in natus laborum aut quo sit. Libero repellat aut modi autem placeat quaerat molestias. Architecto quaerat sapiente necessitatibus quibusdam accusamus cupiditate perspiciatis qui. Sunt ut blanditiis consequatur impedit mollitia dolor.', 'Inactive', '2026-08-15 05:09:18', '2026-08-15 05:09:17', NULL),
(470, 37, 3, 'Voluptatem unde aliquam assumenda tempora ducimus. Consequatur aut itaque fugit. Aut accusantium ullam dicta modi amet facere. Atque nostrum consequuntur sint animi.', 'Inactive', '2026-08-15 05:09:18', '2026-08-15 05:09:18', NULL),
(471, 37, 1, 'Sint molestiae enim et officia qui. Modi iste libero quae sunt. Eos laboriosam voluptatibus et ducimus.', 'Inactive', '2026-08-15 05:09:19', '2026-08-15 05:09:18', NULL),
(472, 37, 1, 'Aut tempora quos quisquam et magnam ut iure. Ad reprehenderit vitae est blanditiis voluptatibus fuga. Dolor doloremque porro illo delectus aut architecto et. Deleniti quae quidem nemo ea.', 'Inactive', '2026-08-15 05:09:19', '2026-08-15 05:09:18', NULL),
(473, 37, 1, 'Animi quisquam aut cum velit. Incidunt qui corrupti quasi nam in consectetur. Commodi impedit iure sunt. Et maxime explicabo iusto aut modi.', 'Inactive', '2026-08-15 05:09:19', '2026-08-15 05:09:18', NULL),
(474, 37, 2, 'Ea vel dolorem perspiciatis sint voluptatem eos sint. Quia magni ipsa voluptatem alias modi aspernatur. Voluptatem tenetur exercitationem sapiente. Dolore et maxime debitis quos non expedita quos est.', 'Inactive', '2026-08-15 05:09:19', '2026-08-15 05:09:18', NULL),
(475, 37, 2, 'A illo repudiandae voluptates iste nihil accusantium nisi. Similique est eos eligendi dignissimos ea tenetur aut. Unde molestiae possimus reprehenderit ad beatae enim.', 'Inactive', '2026-08-15 05:09:19', '2026-08-15 05:09:18', NULL),
(476, 37, 1, 'Ex aut nemo nulla dolor itaque enim. Officia quis a aliquam alias at. Quasi et blanditiis deleniti distinctio aspernatur consequatur corporis.', 'Inactive', '2026-08-15 05:09:19', '2026-08-15 05:09:18', NULL),
(477, 37, 4, 'Perferendis eum aliquid ipsa provident tempore dolor. Numquam est minus voluptatem voluptates facere eum. Laborum neque est quia optio quo.', 'Inactive', '2026-08-15 05:09:19', '2026-08-15 05:09:18', NULL),
(478, 37, 4, 'Minus dolores non explicabo quia rem repellendus dolor quia. Voluptatem eligendi eveniet blanditiis ullam. Officiis mollitia non veritatis voluptas. Distinctio beatae voluptatem eos.', 'Inactive', '2026-08-15 05:09:19', '2026-08-15 05:09:18', NULL),
(479, 37, 5, 'Et in fuga est sequi sequi officia. Nobis rerum nihil maxime earum. Qui exercitationem consequuntur dolorem nobis modi dolores. Qui doloribus animi eveniet magnam autem laborum aliquid.', 'Inactive', '2026-08-15 05:09:19', '2026-08-15 05:09:18', NULL),
(480, 37, 5, 'Aut ipsum et sequi inventore. Fuga ut cumque voluptatem tempore suscipit. Et neque amet et sunt optio. Et dolores quibusdam fugiat est animi aut perspiciatis.', 'Inactive', '2026-08-15 05:09:19', '2026-08-15 05:09:18', NULL),
(481, 37, 4, 'Similique dolorum voluptates tempore unde libero. Praesentium dolorum et odio quidem occaecati ut rerum laborum. Architecto voluptatem qui nihil velit dolores voluptate.', 'Inactive', '2026-08-15 05:09:19', '2026-08-15 05:09:18', NULL),
(482, 38, 2, 'Ipsum aut nesciunt porro harum aliquid dignissimos. Facere rerum rerum exercitationem totam autem. Velit et quod nam quis voluptatem.', 'Inactive', '2026-08-15 05:09:19', '2026-08-15 05:09:19', NULL),
(483, 38, 3, 'Quo esse fugiat amet doloribus quos totam. Quam fugiat architecto sit veritatis ratione totam quibusdam aperiam. Et sit repellendus quis enim quia amet. Ut laudantium tempore voluptatum sunt eos atque. Sunt corporis dolor quia eveniet tempora qui.', 'Inactive', '2026-08-15 05:09:19', '2026-08-15 05:09:19', NULL),
(484, 38, 2, 'Nihil est reprehenderit modi non voluptatem. Aliquid facere dolor sunt velit quasi quia harum. Dignissimos libero autem nesciunt sequi provident.', 'Inactive', '2026-08-15 05:09:20', '2026-08-15 05:09:19', NULL),
(485, 38, 4, 'Laboriosam voluptatem doloribus possimus mollitia quis est omnis ab. Ratione maiores blanditiis et. Rerum odio saepe omnis voluptas maxime repudiandae.', 'Inactive', '2026-08-15 05:09:20', '2026-08-15 05:09:19', NULL),
(486, 38, 1, 'Quaerat est eos accusantium molestiae optio sed aspernatur. Fugit magnam qui quia velit id. Mollitia unde vel omnis rerum.', 'Inactive', '2026-08-15 05:09:20', '2026-08-15 05:09:19', NULL),
(487, 38, 1, 'Repellendus quis autem commodi tempora ducimus sapiente deleniti distinctio. Rerum et consequatur est. Officiis optio totam et ut ut.', 'Inactive', '2026-08-15 05:09:20', '2026-08-15 05:09:19', NULL),
(488, 38, 3, 'Veniam numquam ut debitis qui a tempora velit. Illum dolor magni voluptatem dolores quasi. Nam at a recusandae numquam nisi est in. Qui harum veritatis aut eligendi.', 'Inactive', '2026-08-15 05:09:20', '2026-08-15 05:09:19', NULL),
(489, 38, 3, 'Hic natus culpa tempore nam dolore. Qui voluptates quod ipsum non doloremque veniam sed quidem. In vitae omnis at est placeat adipisci in.', 'Inactive', '2026-08-15 05:09:20', '2026-08-15 05:09:19', NULL),
(490, 38, 2, 'Cupiditate ipsa modi fugit quaerat delectus est labore. Dolore quasi et fugit sit. Veritatis cum nesciunt voluptatum iusto commodi ducimus. Ratione cumque rerum aut id.', 'Inactive', '2026-08-15 05:09:20', '2026-08-15 05:09:19', NULL),
(491, 38, 1, 'Et cum fuga facilis nulla quasi. Placeat sit deleniti quo debitis nihil quasi rem. Quod doloribus id et. Enim quod temporibus nisi accusamus voluptatem commodi pariatur.', 'Inactive', '2026-08-15 05:09:20', '2026-08-15 05:09:19', NULL),
(492, 38, 2, 'Ea ut consequatur fugiat nihil quia sed voluptatem. Velit debitis consequatur quia. Nemo sunt vitae rerum. Et dolore quia sed ut asperiores consequatur.', 'Inactive', '2026-08-15 05:09:20', '2026-08-15 05:09:19', NULL),
(493, 38, 5, 'Sit corrupti quo et aliquam. Quas qui repudiandae cum consequatur quaerat non nobis.', 'Inactive', '2026-08-15 05:09:20', '2026-08-15 05:09:19', NULL),
(494, 38, 5, 'Et in officiis reiciendis dolorem rem et. Nulla maxime beatae est tempora autem ut. Veniam repudiandae aut nostrum est at. Quia quam praesentium velit sed deleniti.', 'Inactive', '2026-08-15 05:09:20', '2026-08-15 05:09:19', NULL),
(495, 38, 5, 'Magni odit ex adipisci repudiandae. Ut culpa necessitatibus sed voluptatem iusto. Dolores enim eum exercitationem quam aut ducimus.', 'Inactive', '2026-08-15 05:09:20', '2026-08-15 05:09:19', NULL),
(496, 38, 5, 'Suscipit ullam ratione omnis quaerat consequatur. Ducimus sapiente veniam officia officia consequatur illum ad dolorem. Accusantium sequi neque deserunt expedita. Aut natus culpa nulla ea cumque a aut.', 'Inactive', '2026-08-15 05:09:20', '2026-08-15 05:09:19', NULL),
(497, 38, 3, 'Voluptas voluptatum odio at temporibus expedita iusto iusto. Qui culpa at tempore et in aliquid. Nostrum nihil dolorem quia laborum.', 'Inactive', '2026-08-15 05:09:20', '2026-08-15 05:09:19', NULL),
(498, 38, 4, 'Rerum totam non cum et. Molestias odit sunt suscipit dolores enim quis rerum. Quia et exercitationem temporibus voluptates. Rerum voluptatibus laudantium necessitatibus quia omnis libero voluptatibus. Possimus et earum odit veniam consequatur.', 'Inactive', '2026-08-15 05:09:20', '2026-08-15 05:09:19', NULL),
(499, 38, 1, 'Sed animi aliquam eaque aut excepturi sint. Doloribus harum atque aspernatur nisi asperiores.', 'Inactive', '2026-08-15 05:09:21', '2026-08-15 05:09:19', NULL),
(500, 39, 1, 'Facere tempore vero minima esse reiciendis officiis. Ut quae dolor necessitatibus saepe voluptatem. Necessitatibus provident magni laborum dolore enim repellat eos.', 'Inactive', '2026-08-15 05:09:21', '2026-08-15 05:09:21', NULL),
(501, 39, 2, 'Velit laboriosam officiis quo in. Est ut rerum molestiae ut. Impedit odio esse dicta qui dignissimos.', 'Inactive', '2026-08-15 05:09:22', '2026-08-15 05:09:21', NULL),
(502, 39, 1, 'Reprehenderit est quo et distinctio natus. Harum aut nihil magni ratione eum distinctio. Sint nesciunt eos dolor vitae sequi magnam perspiciatis. Ut pariatur repellat veniam.', 'Inactive', '2026-08-15 05:09:22', '2026-08-15 05:09:21', NULL),
(503, 39, 4, 'Et ea consectetur aut culpa earum. Sunt dolor facilis et cumque rem. Dolores mollitia cum quidem rerum. Maiores est placeat accusantium.', 'Inactive', '2026-08-15 05:09:22', '2026-08-15 05:09:21', NULL),
(504, 39, 2, 'Nulla ipsum neque iste recusandae voluptatem quasi. Consequatur sed dicta voluptatem ipsa in laudantium id. Qui eaque harum enim est nulla. Laborum non maxime in ea est voluptas officia ut.', 'Inactive', '2026-08-15 05:09:22', '2026-08-15 05:09:21', NULL),
(505, 39, 2, 'Eos impedit maxime qui. Cumque dolorem maxime nesciunt nesciunt officiis. Molestiae et officiis mollitia.', 'Inactive', '2026-08-15 05:09:22', '2026-08-15 05:09:21', NULL),
(506, 39, 5, 'Non ea et expedita vero. Voluptatibus modi perspiciatis veniam et molestias. Magnam est dolorum voluptatem cumque atque. Et doloribus quia et exercitationem et.', 'Inactive', '2026-08-15 05:09:22', '2026-08-15 05:09:21', NULL),
(507, 39, 1, 'Iste itaque est dolores qui perspiciatis vitae ut. Sit nisi accusamus ut. Sit ipsum quo sit perferendis. Error officia reiciendis veniam.', 'Inactive', '2026-08-15 05:09:22', '2026-08-15 05:09:21', NULL),
(508, 39, 5, 'Nihil cupiditate quia atque et delectus eveniet error. Repellat accusantium tenetur qui fuga neque sed ipsum. Velit id vero deserunt quidem eius labore fugiat. Et eveniet eius ea reiciendis beatae voluptatem natus excepturi.', 'Inactive', '2026-08-15 05:09:22', '2026-08-15 05:09:21', NULL),
(509, 39, 3, 'Qui atque deserunt saepe. Quo sed illum velit aperiam omnis et vel perferendis. Qui accusamus aliquid esse porro autem quis. Id culpa laborum repudiandae debitis.', 'Inactive', '2026-08-15 05:09:22', '2026-08-15 05:09:21', NULL),
(510, 39, 5, 'Ut consequuntur corrupti quis rerum minus iusto sed. Optio pariatur saepe sapiente voluptatum consequuntur. Aut deserunt fugit aut quam ut qui.', 'Inactive', '2026-08-15 05:09:23', '2026-08-15 05:09:21', NULL),
(511, 39, 5, 'Sit fugit amet optio consectetur. Ea excepturi odio cupiditate. Est est voluptatem explicabo distinctio eius. Vel praesentium nulla doloremque officia officia sint omnis quia.', 'Inactive', '2026-08-15 05:09:23', '2026-08-15 05:09:21', NULL),
(512, 39, 1, 'Delectus voluptatibus quia aut. Nemo sunt sed nisi saepe nisi esse. Exercitationem qui ullam consequatur non reiciendis non.', 'Inactive', '2026-08-15 05:09:23', '2026-08-15 05:09:21', NULL),
(513, 39, 5, 'Corporis ut adipisci voluptas ea ducimus. Labore quo odit sed non voluptatibus ea cum. Facere sit non nisi. Et molestiae sunt deserunt autem et maiores.', 'Inactive', '2026-08-15 05:09:23', '2026-08-15 05:09:21', NULL),
(514, 39, 1, 'Itaque et fugiat at rerum. Ut odit veritatis animi quia deleniti quia quis. Placeat nulla modi optio accusamus animi hic.', 'Inactive', '2026-08-15 05:09:23', '2026-08-15 05:09:21', NULL),
(515, 39, 1, 'Omnis molestiae at quos ex asperiores quis. Voluptatum voluptatem labore dolorem aut autem aliquam. Nostrum at accusantium unde minima explicabo ex iure debitis. Possimus asperiores dicta et.', 'Inactive', '2026-08-15 05:09:23', '2026-08-15 05:09:21', NULL),
(516, 40, 2, 'Corrupti totam qui quasi nemo. A veniam mollitia magnam fugit accusantium. In laborum modi nobis ut.', 'Inactive', '2026-08-15 05:09:23', '2026-08-15 05:09:23', NULL),
(517, 40, 4, 'Molestiae ad accusantium aut maxime fuga error. Dolor necessitatibus illum ipsam perferendis sit voluptatem iure. Qui asperiores perspiciatis eum laborum.', 'Inactive', '2026-08-15 05:09:23', '2026-08-15 05:09:23', NULL),
(518, 40, 3, 'Incidunt magni inventore dolore suscipit. Suscipit voluptatem debitis mollitia. Qui deserunt aliquam nobis.', 'Inactive', '2026-08-15 05:09:23', '2026-08-15 05:09:23', NULL),
(519, 40, 1, 'Voluptatibus nemo nesciunt quaerat qui. Explicabo minima neque fuga perferendis nisi et et. Et dolorum minima sapiente dignissimos. Reiciendis a veniam sed eum quia.', 'Inactive', '2026-08-15 05:09:23', '2026-08-15 05:09:23', NULL),
(520, 40, 1, 'Nemo rerum unde at accusamus. Ut animi accusantium repellendus qui voluptatem magni et. Perspiciatis qui assumenda autem itaque quaerat modi. Omnis ducimus aliquid qui quis.', 'Inactive', '2026-08-15 05:09:23', '2026-08-15 05:09:23', NULL),
(521, 40, 1, 'Molestias optio distinctio accusantium dicta libero ut. Hic est itaque dolorem voluptatem magnam asperiores ipsum. Sunt sit laborum laudantium atque dolor.', 'Inactive', '2026-08-15 05:09:23', '2026-08-15 05:09:23', NULL),
(522, 41, 4, 'Tempora temporibus quae deserunt dignissimos. Tempora adipisci vel et voluptas. Similique itaque et aut non consequuntur nihil exercitationem.', 'Inactive', '2026-08-15 05:09:23', '2026-08-15 05:09:23', NULL),
(523, 41, 4, 'Distinctio minima velit dolores est. Suscipit asperiores incidunt nostrum ea. Et ratione dolorum quo ex. Repellendus et aliquid quia velit nostrum ut molestiae.', 'Inactive', '2026-08-15 05:09:23', '2026-08-15 05:09:23', NULL),
(524, 41, 2, 'Libero praesentium sed enim perspiciatis. Repudiandae possimus cumque iusto quaerat accusamus et voluptas.', 'Inactive', '2026-08-15 05:09:23', '2026-08-15 05:09:23', NULL),
(525, 41, 4, 'Dolores autem sed illum consequatur aut enim aut. Perspiciatis velit voluptatibus facere deserunt. Praesentium ut qui delectus cum iusto quia ullam id. Est facere quibusdam natus.', 'Inactive', '2026-08-15 05:09:23', '2026-08-15 05:09:23', NULL),
(526, 41, 3, 'Facere rerum illo ducimus dolor et sed aut praesentium. Eius laboriosam qui ut ipsam debitis distinctio sapiente. Hic dignissimos officia molestiae id dolor et ducimus ipsa.', 'Inactive', '2026-08-15 05:09:23', '2026-08-15 05:09:23', NULL),
(527, 41, 3, 'Excepturi eligendi consequatur dolor temporibus. Est nihil vero aliquid quod molestias delectus tenetur. Consequatur ducimus et placeat consequatur vel exercitationem. Esse cum quo dolorem illum quas alias.', 'Inactive', '2026-08-15 05:09:23', '2026-08-15 05:09:23', NULL),
(528, 41, 2, 'Quo ea ea consequatur consequatur ex cumque quam. Ullam maiores consequatur aliquid sit mollitia est ut. Et distinctio et neque quo asperiores sint quibusdam et. Sit tempora omnis ad est ad odio incidunt reiciendis. Consequatur id ratione ullam vero ea.', 'Inactive', '2026-08-15 05:09:23', '2026-08-15 05:09:23', NULL),
(529, 41, 1, 'Nostrum est velit esse quia tempore alias. Quas eos excepturi voluptatem nihil molestiae. Provident occaecati neque iste fuga dolores molestiae. Tempora id molestiae nesciunt.', 'Inactive', '2026-08-15 05:09:23', '2026-08-15 05:09:23', NULL),
(530, 41, 1, 'Reprehenderit repellat corporis magnam beatae numquam iste. Ut ut atque qui est voluptas laboriosam dolor. Aut culpa voluptate sunt soluta itaque et voluptas.', 'Inactive', '2026-08-15 05:09:23', '2026-08-15 05:09:23', NULL),
(531, 42, 1, 'Aut optio tempore expedita quia sapiente culpa expedita. Earum pariatur optio ut architecto ab quia velit. Iusto qui quibusdam aut ducimus non sed ea. Doloribus dicta minus adipisci repudiandae quisquam hic.', 'Inactive', '2026-08-15 05:09:24', '2026-08-15 05:09:24', NULL),
(532, 42, 2, 'Eveniet eum eos voluptatum earum. Modi sunt vitae numquam explicabo.', 'Inactive', '2026-08-15 05:09:24', '2026-08-15 05:09:24', NULL),
(533, 42, 3, 'Nam dicta autem laboriosam. Reiciendis voluptates vel voluptates nihil. Dolorem non molestias sed ducimus voluptate dolorum. Natus omnis architecto in non qui deserunt optio. Consectetur voluptatem vitae repellat soluta et voluptatem est.', 'Inactive', '2026-08-15 05:09:24', '2026-08-15 05:09:24', NULL),
(534, 42, 5, 'Molestiae non et magnam labore. Tempore est perspiciatis dolorem voluptatem recusandae adipisci. Libero delectus non consequuntur sunt culpa velit similique. Nobis tempora numquam eligendi consectetur.', 'Inactive', '2026-08-15 05:09:24', '2026-08-15 05:09:24', NULL),
(535, 42, 3, 'Molestiae in ut vel recusandae. Reiciendis nesciunt voluptas velit sapiente consectetur ipsum saepe. Ut placeat placeat sint quo labore. Molestiae distinctio nisi et sequi illo odit aut.', 'Inactive', '2026-08-15 05:09:24', '2026-08-15 05:09:24', NULL),
(536, 43, 5, 'Aut ullam fugiat eum nisi laborum. Et eligendi est omnis ea.', 'Inactive', '2026-08-15 05:09:24', '2026-08-15 05:09:24', NULL),
(537, 43, 4, 'Repellat sunt et ipsa voluptatum. Cumque sit enim veniam qui quo omnis. Molestias esse ab voluptatem explicabo dolores molestias aspernatur.', 'Inactive', '2026-08-15 05:09:24', '2026-08-15 05:09:24', NULL),
(538, 43, 4, 'Officia tempora ut quos modi. Necessitatibus sunt alias unde consequatur aut. Delectus omnis aut quia fugit repudiandae. Porro quia doloribus consectetur ut.', 'Inactive', '2026-08-15 05:09:24', '2026-08-15 05:09:24', NULL),
(539, 43, 3, 'Distinctio quidem labore rem corrupti quidem possimus assumenda velit. In aut voluptas voluptatem quo corporis. Fugit sint illo quos totam expedita nulla.', 'Inactive', '2026-08-15 05:09:24', '2026-08-15 05:09:24', NULL),
(540, 43, 1, 'Molestiae tenetur laudantium accusamus repellat quia et esse. Reiciendis et consequatur qui delectus repudiandae. Repudiandae non explicabo nesciunt ut deleniti rerum. Id vel voluptates et.', 'Inactive', '2026-08-15 05:09:24', '2026-08-15 05:09:24', NULL),
(541, 43, 1, 'Quo maxime ut fugit libero officiis inventore. Et voluptas libero sed neque ut. Accusamus voluptates ratione a consequatur officiis perferendis.', 'Inactive', '2026-08-15 05:09:24', '2026-08-15 05:09:24', NULL),
(542, 43, 4, 'Reprehenderit sit et et molestiae dolor quis accusamus. Nihil accusamus nihil sit quo molestias praesentium facere ut. Incidunt quo enim asperiores perspiciatis molestias.', 'Inactive', '2026-08-15 05:09:24', '2026-08-15 05:09:24', NULL),
(543, 43, 4, 'Quia doloribus eum adipisci laboriosam numquam aut repellat. Omnis rerum officiis aperiam dignissimos quia eum dolore. At ducimus ea numquam consequatur.', 'Inactive', '2026-08-15 05:09:24', '2026-08-15 05:09:24', NULL),
(544, 43, 4, 'Quo quisquam aspernatur voluptates necessitatibus. Occaecati voluptates esse voluptatibus. Est impedit cum ad qui velit nulla porro facilis.', 'Inactive', '2026-08-15 05:09:24', '2026-08-15 05:09:24', NULL),
(545, 43, 5, 'Sed enim ut expedita ut. Et dicta nesciunt sint enim quo odio. Officia harum quia quia adipisci veritatis harum aut. Porro aspernatur tempore autem et temporibus velit.', 'Inactive', '2026-08-15 05:09:24', '2026-08-15 05:09:24', NULL),
(546, 43, 3, 'Quisquam nisi et earum laudantium sapiente et eligendi. Similique doloremque qui id soluta. Tenetur in aut tempora ab eum maiores et.', 'Inactive', '2026-08-15 05:09:24', '2026-08-15 05:09:24', NULL),
(547, 43, 3, 'Ut nihil libero qui non. Quis cupiditate tempora ut saepe molestias illum architecto. Incidunt illo dignissimos odio deserunt et eum.', 'Inactive', '2026-08-15 05:09:24', '2026-08-15 05:09:24', NULL),
(548, 43, 3, 'Vel minus et dolore consequatur ea. Facere et quibusdam molestias quae nihil accusantium. Ab et accusantium alias animi adipisci qui cum. Ipsum quo magnam labore minus sit minus quibusdam ab.', 'Inactive', '2026-08-15 05:09:25', '2026-08-15 05:09:24', NULL),
(549, 43, 1, 'Natus nobis ex est veritatis alias est. Voluptatem impedit repudiandae magnam optio ipsa nostrum reiciendis. Quis velit corrupti fuga cupiditate.', 'Inactive', '2026-08-15 05:09:25', '2026-08-15 05:09:24', NULL),
(550, 43, 3, 'Ut veniam qui similique impedit ut. Vel in recusandae quos libero minus nihil ullam ut. Est fuga cumque omnis eaque odit. Assumenda asperiores similique ea autem veniam consequatur aut dolorem.', 'Inactive', '2026-08-15 05:09:25', '2026-08-15 05:09:24', NULL),
(551, 44, 1, 'Necessitatibus enim amet qui mollitia et labore. Aut qui rerum atque totam dolores. Ea excepturi sapiente nihil impedit neque omnis enim. Omnis et officia pariatur sequi et et asperiores accusantium.', 'Inactive', '2026-08-15 05:09:25', '2026-08-15 05:09:25', NULL),
(552, 44, 3, 'Eveniet consequatur impedit tempora nam temporibus. Aut adipisci id voluptas accusantium. Illo facilis fugiat illum rerum aut. Corrupti hic omnis eligendi. Suscipit sequi sed est repellendus.', 'Inactive', '2026-08-15 05:09:25', '2026-08-15 05:09:25', NULL),
(553, 44, 2, 'Mollitia non aliquid sunt odio dolorem et. Necessitatibus et est provident ab qui dolorem. Atque est necessitatibus repellat. Sapiente officiis voluptas labore eum est maiores qui ut.', 'Inactive', '2026-08-15 05:09:25', '2026-08-15 05:09:25', NULL),
(554, 44, 4, 'Explicabo culpa quo autem nisi animi velit. Ullam recusandae quas facere et. Ratione pariatur voluptatem et eius hic iusto. Cupiditate cumque ex hic delectus eaque.', 'Inactive', '2026-08-15 05:09:25', '2026-08-15 05:09:25', NULL),
(555, 44, 2, 'Ut eligendi unde illum qui doloremque. Ut ipsam accusantium quaerat voluptas ut doloribus. Incidunt dolores consequatur assumenda eum. Dolore dolorem repudiandae enim reprehenderit accusantium. Quisquam id quasi quas sint.', 'Inactive', '2026-08-15 05:09:25', '2026-08-15 05:09:25', NULL),
(556, 44, 3, 'In inventore occaecati accusantium harum. Excepturi veritatis sit adipisci aut laudantium optio. Eos tempora non in delectus voluptatem consequatur ullam. Sequi nam et voluptas id et voluptas dolores.', 'Inactive', '2026-08-15 05:09:25', '2026-08-15 05:09:25', NULL),
(557, 44, 2, 'Id aut vel quo officiis sed nesciunt et assumenda. Omnis suscipit quod quod cumque. Est repudiandae labore sit numquam earum velit. Aut enim nam provident consequatur quidem.', 'Inactive', '2026-08-15 05:09:25', '2026-08-15 05:09:25', NULL),
(558, 44, 1, 'Illo tenetur repellendus nam repellat ut quam ratione. Aut pariatur ipsam libero qui aliquid. Vitae ut vero veritatis aut ea et.', 'Inactive', '2026-08-15 05:09:25', '2026-08-15 05:09:25', NULL),
(559, 44, 2, 'Assumenda quia quasi iusto adipisci nihil illo et debitis. Aperiam aut voluptates hic id quam dolore ut. Consequatur occaecati omnis velit consequatur velit. Quibusdam doloribus at veritatis provident.', 'Inactive', '2026-08-15 05:09:25', '2026-08-15 05:09:25', NULL),
(560, 45, 3, 'Error consequatur laboriosam et rerum nulla. Nostrum aut enim inventore consequatur quidem cupiditate minus. Dolor debitis non laudantium quia debitis incidunt.', 'Inactive', '2026-08-15 05:09:26', '2026-08-15 05:09:25', NULL),
(561, 45, 2, 'Omnis eius quas accusantium consequatur culpa vel sunt. Recusandae est error est vitae omnis. Deleniti numquam quo ex autem quod. Harum voluptate est veniam aliquid. Magnam harum aut velit consequuntur et voluptatem asperiores tenetur.', 'Inactive', '2026-08-15 05:09:26', '2026-08-15 05:09:25', NULL),
(562, 45, 5, 'Esse odio sit dignissimos qui delectus repudiandae distinctio. Esse hic occaecati assumenda consequatur fugit a. Aperiam asperiores aut aut quo. Dolore reiciendis voluptas optio sint dicta quas aut.', 'Inactive', '2026-08-15 05:09:26', '2026-08-15 05:09:25', NULL),
(563, 45, 2, 'Totam culpa aut architecto est voluptatibus deserunt. Rem consequatur minima sint expedita. Molestias ullam aliquam quo.', 'Inactive', '2026-08-15 05:09:26', '2026-08-15 05:09:25', NULL),
(564, 45, 1, 'Voluptatem adipisci ut nesciunt perferendis dolor modi maxime. Veritatis et quod et repudiandae qui hic. Temporibus quidem commodi soluta saepe. Modi et quo eum qui deserunt ad impedit.', 'Inactive', '2026-08-15 05:09:26', '2026-08-15 05:09:25', NULL),
(565, 45, 5, 'Sunt animi aut itaque. Quasi ex et dolore in esse. Voluptates ea ipsum beatae ea aliquid at. Voluptas accusamus esse voluptas sit.', 'Inactive', '2026-08-15 05:09:26', '2026-08-15 05:09:25', NULL),
(566, 45, 2, 'Architecto nesciunt incidunt sunt quo voluptas. Rem laboriosam molestiae cumque. Sed ut quae rem non eos. Quam voluptatibus deleniti animi perferendis ipsum non ut.', 'Inactive', '2026-08-15 05:09:26', '2026-08-15 05:09:25', NULL),
(567, 45, 3, 'Placeat distinctio fugit et unde quidem aut quos. Sint porro dicta eum doloremque sint totam iste. Quibusdam nobis id sequi rerum aspernatur. Atque commodi non rerum ad.', 'Inactive', '2026-08-15 05:09:26', '2026-08-15 05:09:25', NULL),
(568, 45, 3, 'Dolor error dolor quidem voluptatibus aut quisquam sapiente. Molestias aut quaerat at aperiam temporibus. Vitae accusamus maxime quas reiciendis quis. Rerum cum laudantium expedita ex.', 'Inactive', '2026-08-15 05:09:26', '2026-08-15 05:09:25', NULL),
(569, 45, 4, 'Iure omnis ullam ipsum sint animi sit at. Ex placeat voluptatem perspiciatis error et. Laboriosam nulla tenetur quaerat omnis nihil saepe.', 'Inactive', '2026-08-15 05:09:26', '2026-08-15 05:09:25', NULL),
(570, 45, 1, 'Et voluptatibus consectetur alias quia. Ad sint aut perspiciatis quisquam consequatur. Rem eos beatae soluta quod et molestiae optio.', 'Inactive', '2026-08-15 05:09:26', '2026-08-15 05:09:25', NULL),
(571, 45, 3, 'Quas aut ut voluptatibus. Nemo dolorem corrupti mollitia autem.', 'Inactive', '2026-08-15 05:09:26', '2026-08-15 05:09:25', NULL),
(572, 45, 5, 'Qui a tempora non animi ipsum quasi deserunt. Non cum corrupti quaerat dolor delectus amet. Et ea dolor quia officia.', 'Inactive', '2026-08-15 05:09:26', '2026-08-15 05:09:25', NULL),
(573, 45, 4, 'Saepe et eos saepe. Quibusdam accusantium veritatis est non. Omnis atque sed ea cumque.', 'Inactive', '2026-08-15 05:09:26', '2026-08-15 05:09:25', NULL),
(574, 45, 1, 'Atque quia fugiat et natus dolores laboriosam. Saepe accusamus eos consectetur molestiae aperiam. Aut ad laborum ratione pariatur. Qui molestiae et reprehenderit eum. Quos nisi deleniti laborum labore ipsa ut odit.', 'Inactive', '2026-08-15 05:09:26', '2026-08-15 05:09:25', NULL),
(575, 45, 2, 'Corporis provident aut voluptatem praesentium sequi perspiciatis dignissimos. Incidunt laboriosam illo quod quis. Occaecati reprehenderit ea iure aut nesciunt ea. Veritatis consequatur ratione ut et et et.', 'Inactive', '2026-08-15 05:09:26', '2026-08-15 05:09:25', NULL),
(576, 45, 1, 'Tempore voluptatem repellendus inventore assumenda sunt est esse. Quisquam debitis perferendis eos nobis voluptatem. Ut quisquam rerum quo at sed voluptatem quis. Quis maiores vel eius.', 'Inactive', '2026-08-15 05:09:26', '2026-08-15 05:09:25', NULL),
(577, 45, 3, 'Nam iure animi inventore suscipit molestiae. Pariatur rerum blanditiis dolor est. Et aut eius mollitia vero pariatur sunt.', 'Inactive', '2026-08-15 05:09:26', '2026-08-15 05:09:26', NULL),
(578, 45, 4, 'Repellendus vero adipisci quas corporis molestias. Voluptas harum similique eos. Eos officiis magni illum perspiciatis sit qui. Dolorem qui at numquam tenetur autem enim tenetur quis.', 'Inactive', '2026-08-15 05:09:26', '2026-08-15 05:09:26', NULL),
(579, 45, 3, 'Assumenda omnis ab consequatur rerum qui. Officiis harum quia nemo in esse consequatur dolorum. Recusandae dolor ab rerum vero inventore ea.', 'Inactive', '2026-08-15 05:09:26', '2026-08-15 05:09:26', NULL),
(580, 46, 3, 'Rem corrupti voluptatibus perspiciatis facere quia voluptatem et. Non et nihil officia alias dolore commodi ut. Nemo perferendis eveniet reiciendis voluptatum praesentium vero. Soluta qui quis placeat voluptates.', 'Inactive', '2026-08-15 05:09:27', '2026-08-15 05:09:27', NULL),
(581, 46, 4, 'Id voluptas quos officiis eum qui quaerat dolorum at. Omnis ab aliquid inventore non accusamus dolorem doloremque occaecati. Consequuntur eum odit autem sint vitae libero. Velit eum qui dolorem ea et ducimus aut.', 'Inactive', '2026-08-15 05:09:27', '2026-08-15 05:09:27', NULL),
(582, 46, 4, 'Dolor reiciendis eos qui modi. Quaerat rem voluptatem quos qui est earum. Quam optio corporis eum. Vel blanditiis similique ut voluptas nihil similique.', 'Inactive', '2026-08-15 05:09:27', '2026-08-15 05:09:27', NULL),
(583, 46, 1, 'Et et dolorem nobis voluptate unde sapiente fugit. Et error ut velit et ducimus officia voluptatem. Optio esse molestiae et in. Quo ab dolorum velit dolorem et velit quo.', 'Inactive', '2026-08-15 05:09:27', '2026-08-15 05:09:27', NULL),
(584, 46, 3, 'Veritatis nobis accusamus blanditiis laborum eum enim. Dolores et illum ut rerum nesciunt nesciunt totam. Aut aut veniam cupiditate rem similique enim nihil. Rerum est sint eum provident. Distinctio molestias sunt odio sunt error eveniet impedit.', 'Inactive', '2026-08-15 05:09:27', '2026-08-15 05:09:27', NULL),
(585, 46, 4, 'Ut officiis repellat numquam sunt nisi voluptas nihil. Rerum eligendi omnis iure vel facere laboriosam quae. Suscipit voluptatem placeat minus tempore repellat.', 'Inactive', '2026-08-15 05:09:27', '2026-08-15 05:09:27', NULL),
(586, 46, 4, 'Ea corporis qui sed temporibus odit facilis non. Est omnis dolor consequatur rerum. Adipisci animi in similique cum sequi quis. Dolore optio dolorem sapiente omnis sunt quaerat ut rerum. Sit consequatur tempora et rerum non repellat.', 'Inactive', '2026-08-15 05:09:27', '2026-08-15 05:09:27', NULL),
(587, 46, 3, 'Praesentium nemo asperiores ut. Dolores est illo expedita in ut.', 'Inactive', '2026-08-15 05:09:27', '2026-08-15 05:09:27', NULL),
(588, 46, 2, 'Quae officiis ab libero sed nulla non saepe. Perspiciatis optio officiis quod sint quos minima.', 'Inactive', '2026-08-15 05:09:27', '2026-08-15 05:09:27', NULL),
(589, 46, 4, 'Consequatur et doloribus voluptatibus aut quisquam qui eaque delectus. Fugit doloribus reprehenderit nostrum aut aperiam. Eum sit natus dolor debitis ut ut dolores ut.', 'Inactive', '2026-08-15 05:09:27', '2026-08-15 05:09:27', NULL),
(590, 46, 1, 'Porro aut consequuntur et incidunt consequatur est. Deleniti sit eius dolorem cum explicabo consequatur eaque.', 'Inactive', '2026-08-15 05:09:27', '2026-08-15 05:09:27', NULL),
(591, 47, 4, 'Quasi beatae ipsa deleniti cupiditate. Dolor et ut qui nulla ipsam. Cum consequatur deleniti et dolorem ratione. Inventore magni ea a inventore.', 'Inactive', '2026-08-15 05:09:27', '2026-08-15 05:09:27', NULL),
(592, 47, 1, 'Dolorum ab aut illo iure. Non quo earum aliquam adipisci illo ea temporibus eos. Eum illo minus vel voluptas ipsam delectus labore.', 'Inactive', '2026-08-15 05:09:27', '2026-08-15 05:09:27', NULL),
(593, 47, 4, 'Fugiat explicabo et magni quo laudantium quibusdam corporis consequatur. Inventore laudantium in autem hic esse expedita. Est et a dicta quia. Aliquam architecto nihil quo incidunt.', 'Inactive', '2026-08-15 05:09:27', '2026-08-15 05:09:27', NULL),
(594, 47, 5, 'Ea officia nisi aut. Et pariatur dolorem placeat ut fugit inventore. Non minima iure quibusdam doloremque unde. Dolor excepturi tenetur molestias et commodi alias aspernatur et.', 'Inactive', '2026-08-15 05:09:28', '2026-08-15 05:09:27', NULL),
(595, 47, 2, 'Perferendis tempore in et inventore temporibus. Magnam delectus nesciunt dolores et quis illo consequatur. Facere ratione beatae laborum voluptas.', 'Inactive', '2026-08-15 05:09:28', '2026-08-15 05:09:27', NULL),
(596, 47, 1, 'Velit repellendus aspernatur molestiae. Maxime quasi dolores ut unde expedita ut voluptate. Eos dolorem voluptatibus accusantium.', 'Inactive', '2026-08-15 05:09:28', '2026-08-15 05:09:27', NULL),
(597, 47, 4, 'Omnis delectus inventore aut a ipsa. Dolores excepturi et exercitationem consequatur enim fuga. Quod odio cupiditate et nulla quia sit consequatur. Fuga temporibus facilis esse nihil.', 'Inactive', '2026-08-15 05:09:28', '2026-08-15 05:09:27', NULL),
(598, 48, 3, 'Rerum rerum commodi et dolorem. Aliquam reiciendis quos ut culpa repellat dolorum cupiditate. Occaecati fugit maiores maxime id sit sunt. Et placeat accusamus dolor exercitationem architecto consectetur ut.', 'Inactive', '2026-08-15 05:09:28', '2026-08-15 05:09:28', NULL),
(599, 48, 5, 'Id est sed esse amet aut. Cum amet accusantium harum sed repellat eaque. Explicabo et amet veritatis reprehenderit tempora aliquid quisquam est. Recusandae rem excepturi minima nihil aliquam ullam.', 'Inactive', '2026-08-15 05:09:28', '2026-08-15 05:09:28', NULL),
(600, 48, 2, 'Possimus omnis laborum est quis ad maiores. Quia repellat ut omnis consequatur officia repudiandae.', 'Inactive', '2026-08-15 05:09:28', '2026-08-15 05:09:28', NULL),
(601, 48, 2, 'Veniam ea architecto beatae dolores quidem reprehenderit. Hic natus modi sequi alias non illo. Qui blanditiis fugiat consequuntur qui tempore laborum. Eum est ut quod ad. Iure dolores corrupti dicta dolor.', 'Inactive', '2026-08-15 05:09:28', '2026-08-15 05:09:28', NULL),
(602, 48, 4, 'Consequatur corrupti alias quaerat aperiam praesentium voluptate necessitatibus. Culpa harum veritatis delectus libero dolores dolorem deleniti. Exercitationem quibusdam consequatur vero doloribus tempore iste.', 'Inactive', '2026-08-15 05:09:28', '2026-08-15 05:09:28', NULL),
(603, 48, 3, 'Perferendis in repellendus est mollitia. Velit illum non sit ad reiciendis autem. Quia in sunt recusandae fuga dolor qui aperiam.', 'Inactive', '2026-08-15 05:09:28', '2026-08-15 05:09:28', NULL),
(604, 48, 5, 'Laudantium architecto dicta optio molestiae facilis illo omnis. Qui beatae eius aut et perferendis odio voluptatem debitis.', 'Inactive', '2026-08-15 05:09:28', '2026-08-15 05:09:28', NULL),
(605, 48, 5, 'Dolores quaerat alias ducimus dolores eligendi error. Ipsam harum perferendis autem enim voluptates. Accusamus consequatur et excepturi.', 'Inactive', '2026-08-15 05:09:28', '2026-08-15 05:09:28', NULL),
(606, 48, 1, 'Accusamus consequatur quo tempora et ad ad. Libero modi fugiat in ea aut. Aut dolor ut dolores natus saepe dolores. Corrupti cum est omnis ut sunt.', 'Inactive', '2026-08-15 05:09:28', '2026-08-15 05:09:28', NULL),
(607, 48, 2, 'Maiores vitae ullam libero pariatur nemo id voluptates. Dolor accusantium quisquam officia sapiente sit corporis aspernatur ratione. Sunt id suscipit ratione qui ipsa velit. Ad rerum et aut velit rerum.', 'Inactive', '2026-08-15 05:09:28', '2026-08-15 05:09:28', NULL),
(608, 48, 5, 'Iure hic aperiam dolor magnam aut delectus ut. Perspiciatis quia pariatur voluptates ut. Quo debitis explicabo debitis tenetur aut. Molestiae quia magni velit quo modi.', 'Inactive', '2026-08-15 05:09:28', '2026-08-15 05:09:28', NULL),
(609, 49, 4, 'Et incidunt eveniet alias sit rerum est ipsa. Adipisci excepturi sunt explicabo soluta voluptates. Eos fugiat animi aut quam ratione explicabo. In est atque aperiam qui quasi.', 'Inactive', '2026-08-15 05:09:29', '2026-08-15 05:09:28', NULL),
(610, 49, 5, 'Voluptatem rerum dolores et consequatur vero vel. Neque pariatur corrupti ea nam minus qui. Quas sint eum laborum delectus quod qui qui facilis.', 'Inactive', '2026-08-15 05:09:29', '2026-08-15 05:09:28', NULL),
(611, 49, 2, 'Modi voluptas commodi dignissimos ut adipisci. Qui repellat nisi qui incidunt laboriosam. Adipisci rerum hic ut rerum ullam.', 'Inactive', '2026-08-15 05:09:29', '2026-08-15 05:09:28', NULL),
(612, 49, 3, 'Porro ab ratione facere non et. Vero veritatis optio libero consequatur nam numquam. Ipsa aliquam totam et nemo quam.', 'Inactive', '2026-08-15 05:09:29', '2026-08-15 05:09:28', NULL),
(613, 49, 1, 'Et nisi aut pariatur qui delectus. Facere facilis quae eius cupiditate totam nemo itaque. Illum dicta quod nisi repellendus maiores deleniti ullam et.', 'Inactive', '2026-08-15 05:09:29', '2026-08-15 05:09:29', NULL),
(614, 49, 2, 'Enim ut ipsam eum et voluptatum. Accusamus distinctio praesentium consequatur facilis voluptas. Nostrum totam debitis quidem. Voluptas sint est aut.', 'Inactive', '2026-08-15 05:09:29', '2026-08-15 05:09:29', NULL),
(615, 49, 1, 'Illo omnis laborum cupiditate ut ratione. Nesciunt blanditiis quis velit veritatis consequuntur. Laboriosam voluptas hic officiis sunt ducimus. Quam vel illo molestiae ut tenetur reprehenderit non.', 'Inactive', '2026-08-15 05:09:29', '2026-08-15 05:09:29', NULL),
(616, 49, 2, 'Ducimus est quam est debitis id autem. Eaque qui aut aliquam accusamus dolorum odit.', 'Inactive', '2026-08-15 05:09:29', '2026-08-15 05:09:29', NULL),
(617, 49, 4, 'Voluptatem ducimus aut consequatur ipsam. Similique qui eos doloremque eius corrupti et.', 'Inactive', '2026-08-15 05:09:29', '2026-08-15 05:09:29', NULL),
(618, 50, 3, 'Nobis non amet maxime sunt facere. Ad quis veniam et harum commodi porro dicta. Aut quia iste excepturi qui exercitationem aspernatur laboriosam. Fuga labore eum sint iste repellat.', 'Inactive', '2026-08-15 05:09:29', '2026-08-15 05:09:29', NULL),
(619, 50, 2, 'Ipsum odio maiores aliquid nihil sit quia. Quae aliquam eligendi tempora. Soluta et qui provident accusantium blanditiis consequuntur qui assumenda. Numquam sunt quas recusandae placeat.', 'Inactive', '2026-08-15 05:09:29', '2026-08-15 05:09:29', NULL),
(620, 50, 4, 'Dolore similique voluptates debitis deserunt provident nemo magni. Est omnis impedit dignissimos suscipit.', 'Inactive', '2026-08-15 05:09:29', '2026-08-15 05:09:29', NULL),
(621, 50, 5, 'Velit quia et saepe qui aut ea ut. Non voluptatibus deserunt suscipit nisi aut.', 'Inactive', '2026-08-15 05:09:29', '2026-08-15 05:09:29', NULL),
(622, 50, 3, 'Quidem quo incidunt nihil consequatur deleniti reprehenderit sed explicabo. Harum nostrum molestiae praesentium et. Harum deleniti qui enim voluptatem ea. Debitis nemo laudantium ab nemo hic ipsam fugit.', 'Inactive', '2026-08-15 05:09:29', '2026-08-15 05:09:29', NULL),
(623, 50, 1, 'Animi suscipit non ut et voluptatibus magni. Ea quidem provident ducimus sed. Cum nulla nihil ad eum architecto ea qui omnis. Facilis unde pariatur voluptatibus quidem expedita voluptatem.', 'Inactive', '2026-08-15 05:09:29', '2026-08-15 05:09:29', NULL),
(624, 50, 5, 'Quidem sit occaecati sed dolore est nobis. Labore consequuntur rerum praesentium est velit.', 'Inactive', '2026-08-15 05:09:29', '2026-08-15 05:09:29', NULL),
(625, 50, 4, 'Aspernatur nulla voluptatum nobis. Blanditiis aut perferendis quia repellat dolore autem officiis.', 'Inactive', '2026-08-15 05:09:30', '2026-08-15 05:09:29', NULL),
(626, 50, 1, 'Iusto sunt omnis hic quibusdam dolorum. Quod vitae aspernatur fugiat magnam natus. Quia tempore ex aut voluptas blanditiis reprehenderit dolores porro.', 'Inactive', '2026-08-15 05:09:30', '2026-08-15 05:09:29', NULL),
(627, 50, 1, 'Aut consequuntur eum possimus perspiciatis maxime unde dolorem. Aliquam ipsum quia quo dolorem iusto velit. Aut enim facilis non nihil omnis non. Doloribus quasi sunt sunt assumenda.', 'Inactive', '2026-08-15 05:09:30', '2026-08-15 05:09:29', NULL),
(628, 51, 5, 'Voluptate repellendus nesciunt beatae recusandae. Est ipsa voluptate reiciendis harum labore consequatur tenetur.', 'Inactive', '2026-08-15 05:09:30', '2026-08-15 05:09:30', NULL);
INSERT INTO `product_ratings` (`id`, `product_id`, `rating`, `review`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(629, 51, 5, 'Itaque quam numquam excepturi optio praesentium nostrum quia. Consectetur autem ullam quod voluptatem dolorem et libero. Dolor quibusdam modi veniam et doloribus.', 'Inactive', '2026-08-15 05:09:30', '2026-08-15 05:09:30', NULL),
(630, 51, 5, 'Eum autem voluptatem magni culpa ut. Dignissimos tenetur ea voluptatibus ut placeat velit. Provident neque quo ut voluptates corrupti tenetur optio.', 'Inactive', '2026-08-15 05:09:30', '2026-08-15 05:09:30', NULL),
(631, 51, 4, 'Ut nihil amet dolor sunt nobis dolorem aliquam deserunt. Est at doloribus ut et. Molestias dicta non quae magnam nostrum illo.', 'Inactive', '2026-08-15 05:09:30', '2026-08-15 05:09:30', NULL),
(632, 51, 5, 'Voluptas illo quibusdam animi rerum perferendis nam itaque. Tempora deserunt possimus architecto odit quidem in. Explicabo in veniam nisi atque quia.', 'Inactive', '2026-08-15 05:09:30', '2026-08-15 05:09:30', NULL),
(633, 51, 5, 'Quas ipsam aut fuga quia modi ratione quis vitae. Quos molestiae sapiente et aut laudantium cumque. Accusantium ipsam dolorem aut ipsa sint sed et.', 'Inactive', '2026-08-15 05:09:30', '2026-08-15 05:09:30', NULL),
(634, 51, 3, 'Eaque ut ut ea ipsa dolor aliquid mollitia. Delectus atque assumenda voluptatem enim consequatur cumque laborum perspiciatis. Quo nobis repellat occaecati ea doloribus commodi quae inventore.', 'Inactive', '2026-08-15 05:09:30', '2026-08-15 05:09:30', NULL),
(635, 51, 3, 'Qui repudiandae natus eos beatae eum. Aut vel dicta error consequatur et fugiat voluptate voluptatem. Tempora quaerat ducimus consectetur tempore deleniti omnis neque. Cum doloremque nisi ab saepe non sed consectetur.', 'Inactive', '2026-08-15 05:09:30', '2026-08-15 05:09:30', NULL),
(636, 51, 1, 'Temporibus ut voluptas molestiae consequatur. Provident eos perspiciatis et saepe repellat. Tempora iste sed natus consequatur illum aut non. Molestiae quasi repellat est quod rem.', 'Inactive', '2026-08-15 05:09:30', '2026-08-15 05:09:30', NULL),
(637, 51, 3, 'Dolorem inventore quisquam dolores. Voluptate aut hic optio suscipit illo earum enim. Quas vel aut est ab.', 'Inactive', '2026-08-15 05:09:30', '2026-08-15 05:09:30', NULL),
(638, 51, 2, 'Reprehenderit eligendi est est laboriosam ea. Repellat error est enim accusantium velit. Magnam corporis voluptatem alias cupiditate deserunt reiciendis eveniet natus.', 'Inactive', '2026-08-15 05:09:30', '2026-08-15 05:09:30', NULL),
(639, 51, 1, 'Ea harum corrupti culpa quasi. Sed illo recusandae eius quis qui ut molestiae. Repudiandae earum occaecati odio facere dignissimos.', 'Inactive', '2026-08-15 05:09:30', '2026-08-15 05:09:30', NULL),
(640, 51, 3, 'Molestias possimus nihil et. Vitae qui est porro quidem impedit ipsum. Rerum sint temporibus ratione repellendus explicabo earum ducimus. Expedita non neque rerum fugiat.', 'Inactive', '2026-08-15 05:09:30', '2026-08-15 05:09:30', NULL),
(641, 51, 3, 'Omnis odio adipisci tempore ut eaque deleniti. Dolorum minus fuga voluptas soluta eaque ea neque. Unde ipsam consequatur consectetur. Nostrum ipsum dolor quaerat. Dolorem totam quam veritatis et.', 'Inactive', '2026-08-15 05:09:30', '2026-08-15 05:09:30', NULL),
(642, 52, 4, 'Aliquam corporis dolores laborum aspernatur. Iste eveniet harum ab cumque. At voluptate enim ea.', 'Inactive', '2026-08-15 05:09:30', '2026-08-15 05:09:30', NULL),
(643, 52, 1, 'Ullam ex facilis iste nam. Mollitia quaerat laudantium nihil explicabo iusto. Enim saepe minima facere aperiam rerum qui consequatur officiis. Quisquam esse sunt ratione nemo.', 'Inactive', '2026-08-15 05:09:31', '2026-08-15 05:09:30', NULL),
(644, 52, 4, 'Eos tempore eum voluptas eum rem et. Quia labore nam error beatae. Nam et placeat explicabo nostrum qui. At earum qui aut.', 'Inactive', '2026-08-15 05:09:31', '2026-08-15 05:09:30', NULL),
(645, 52, 5, 'Aut voluptates quibusdam ipsum id. Ea esse corrupti nam molestiae quas rem consectetur consequatur. Deleniti sint consequatur praesentium quasi vero et.', 'Inactive', '2026-08-15 05:09:31', '2026-08-15 05:09:30', NULL),
(646, 52, 5, 'Quasi nemo maiores autem nam in eveniet qui. Magni sunt voluptatibus adipisci suscipit. Eum corporis aliquam reiciendis neque cum at porro.', 'Inactive', '2026-08-15 05:09:31', '2026-08-15 05:09:30', NULL),
(647, 52, 1, 'Quam et explicabo quisquam earum voluptatem. Aliquam tempore similique dolor voluptatem. Est culpa cupiditate nam veniam.', 'Inactive', '2026-08-15 05:09:31', '2026-08-15 05:09:30', NULL),
(648, 52, 5, 'Esse earum blanditiis quia voluptatum. Sit quidem ipsam explicabo voluptatum nisi mollitia doloremque. Omnis vero alias dignissimos sint aut fugit qui.', 'Inactive', '2026-08-15 05:09:31', '2026-08-15 05:09:30', NULL),
(649, 52, 3, 'Quasi vitae nostrum dolorem. Dicta omnis laborum ex nam nihil pariatur. Ut dolorem magnam non qui assumenda ipsam. Quis eum ipsa quia tempora ipsum.', 'Inactive', '2026-08-15 05:09:31', '2026-08-15 05:09:30', NULL),
(650, 52, 4, 'Similique enim consectetur officia et aut. Aut molestiae et sint iusto. Placeat accusamus cumque modi officia. Rerum rerum vero similique dolores qui totam.', 'Inactive', '2026-08-15 05:09:31', '2026-08-15 05:09:30', NULL),
(651, 52, 1, 'Sed enim saepe est nisi alias distinctio voluptatem. Et error rerum eaque aut. Quam sapiente quibusdam molestiae culpa expedita occaecati.', 'Inactive', '2026-08-15 05:09:31', '2026-08-15 05:09:30', NULL),
(652, 52, 3, 'Animi culpa et sint optio sed. Quidem mollitia nesciunt animi ut beatae aut tempore. Optio et id consequuntur rerum adipisci et.', 'Inactive', '2026-08-15 05:09:31', '2026-08-15 05:09:30', NULL),
(653, 52, 3, 'Eveniet ut qui tenetur quisquam minus hic voluptas. Accusamus numquam consequatur repudiandae quia sunt voluptatibus illo. Qui nihil impedit blanditiis.', 'Inactive', '2026-08-15 05:09:31', '2026-08-15 05:09:30', NULL),
(654, 52, 4, 'Libero ipsa doloribus placeat rerum similique unde. Dolores voluptas eveniet quae aliquam et vel sed autem. Laboriosam aut sunt beatae doloribus labore vero praesentium.', 'Inactive', '2026-08-15 05:09:31', '2026-08-15 05:09:30', NULL),
(655, 53, 2, 'Modi et voluptas voluptas pariatur et quia rerum. Et quia dolorum quo voluptatibus exercitationem ducimus. Ut nostrum vel nobis voluptatibus debitis itaque quas. Ullam porro ex qui officiis dolor vitae.', 'Inactive', '2026-08-15 05:09:31', '2026-08-15 05:09:31', NULL),
(656, 53, 2, 'Deserunt dolorem aut minus possimus veritatis dolor rerum. Et deserunt quia ut.', 'Inactive', '2026-08-15 05:09:31', '2026-08-15 05:09:31', NULL),
(657, 53, 4, 'Vel illo placeat hic minima. Possimus sint atque laborum eveniet officia. Autem quia qui quibusdam in neque. Eos reprehenderit quia minus veniam aut et atque.', 'Inactive', '2026-08-15 05:09:31', '2026-08-15 05:09:31', NULL),
(658, 53, 5, 'Reiciendis aut soluta doloribus sit consequatur quia. Dolor molestias qui ut beatae qui eveniet. Consequuntur amet totam delectus qui consequatur. Vel fugit beatae facere. Rerum fuga ipsam officia molestias voluptatem reprehenderit cum.', 'Inactive', '2026-08-15 05:09:31', '2026-08-15 05:09:31', NULL),
(659, 53, 5, 'Commodi nesciunt laudantium debitis. Voluptatum qui et aut itaque. Fugiat autem eligendi est non tenetur. Quia voluptatem totam sint reiciendis itaque et.', 'Inactive', '2026-08-15 05:09:32', '2026-08-15 05:09:31', NULL),
(660, 53, 5, 'Aut nulla id consequuntur non. Sint unde aut non enim repellat autem. Ut sed suscipit modi consequatur quidem amet.', 'Inactive', '2026-08-15 05:09:32', '2026-08-15 05:09:31', NULL),
(661, 53, 4, 'Velit cupiditate est ut eos nesciunt soluta corporis sequi. At ullam qui aut. Soluta et et magni placeat totam illum sint. Qui libero ea voluptatum ex.', 'Inactive', '2026-08-15 05:09:32', '2026-08-15 05:09:31', NULL),
(662, 54, 5, 'Doloribus consequatur autem doloribus non. Fugiat aut fugit ut. Voluptatem qui voluptas earum.', 'Inactive', '2026-08-15 05:09:32', '2026-08-15 05:09:32', NULL),
(663, 54, 1, 'Quo omnis cum quibusdam fuga eligendi officia quia. A et quia cum ad suscipit sint quibusdam. Ut nulla fuga quia laborum velit optio possimus.', 'Inactive', '2026-08-15 05:09:32', '2026-08-15 05:09:32', NULL),
(664, 54, 4, 'Quidem aut accusamus explicabo. Accusamus similique harum occaecati veniam omnis alias aspernatur. Natus expedita deleniti id ut cupiditate repellendus harum et.', 'Inactive', '2026-08-15 05:09:32', '2026-08-15 05:09:32', NULL),
(665, 54, 3, 'Error sit ullam hic tenetur in sit quod. Rem et molestiae omnis ut occaecati quis. Expedita accusamus aut repellendus et.', 'Inactive', '2026-08-15 05:09:32', '2026-08-15 05:09:32', NULL),
(666, 54, 5, 'Occaecati quos id eum illo nam. Mollitia tenetur perspiciatis rerum quibusdam fugiat. Laboriosam molestiae sit et ut. Non quia excepturi expedita dolorem ut est ut. Autem cumque sit eligendi et voluptatem.', 'Inactive', '2026-08-15 05:09:32', '2026-08-15 05:09:32', NULL),
(667, 54, 1, 'Rerum accusantium voluptas voluptate voluptatibus rerum ab. Eos aliquam et veniam sed dicta. Nemo odio dolore modi officiis ad distinctio. Et commodi iure asperiores ab quia.', 'Inactive', '2026-08-15 05:09:32', '2026-08-15 05:09:32', NULL),
(668, 54, 3, 'Unde autem saepe laboriosam. Tenetur consequuntur illo sequi cum accusamus. Itaque ex quo officia aut enim ut.', 'Inactive', '2026-08-15 05:09:32', '2026-08-15 05:09:32', NULL),
(669, 54, 2, 'Harum est minima sed magni. Veniam tempore ullam est quae est illo. Quod quod nam numquam dolorum. Et enim fugiat veniam fuga nostrum beatae sit molestias.', 'Inactive', '2026-08-15 05:09:32', '2026-08-15 05:09:32', NULL),
(670, 54, 4, 'Et earum totam iure ipsum sed possimus. Sequi vel provident molestiae vel deserunt vel omnis quisquam. Iusto minus nihil et est nesciunt commodi. Aut quisquam voluptatem quod qui delectus qui. Possimus consequatur accusamus voluptatum consequatur.', 'Inactive', '2026-08-15 05:09:32', '2026-08-15 05:09:32', NULL),
(671, 54, 1, 'Iste repudiandae quasi error blanditiis distinctio. Sit cupiditate inventore modi a culpa iure. Dolor sed quaerat ipsa est. Ea non laborum sunt placeat.', 'Inactive', '2026-08-15 05:09:32', '2026-08-15 05:09:32', NULL),
(672, 55, 5, 'Consequatur quidem iusto quas vitae veritatis sed dolor aperiam. Quo esse et quis vero nobis.', 'Inactive', '2026-08-15 05:09:32', '2026-08-15 05:09:32', NULL),
(673, 55, 1, 'Maxime qui at eum ab et. Praesentium repudiandae aliquid dolore est eius cum ea ut. Voluptatibus tempore sed aut culpa molestiae optio ut. Reiciendis consequuntur totam quisquam error.', 'Inactive', '2026-08-15 05:09:32', '2026-08-15 05:09:32', NULL),
(674, 55, 2, 'Odio minus modi cupiditate. Amet est qui ea porro ea sapiente. Harum veritatis dolorum ut quos voluptatibus magni. Facere veritatis aperiam eius repellat aut quo sit.', 'Inactive', '2026-08-15 05:09:32', '2026-08-15 05:09:32', NULL),
(675, 55, 4, 'Autem dolorem illum corporis alias odio et. Est laboriosam aperiam unde enim reiciendis nihil asperiores. Illum cumque et harum dolor ad reiciendis.', 'Inactive', '2026-08-15 05:09:32', '2026-08-15 05:09:32', NULL),
(676, 55, 1, 'Quas aut architecto repudiandae sed vel. Minus voluptatibus vel quis voluptatem.', 'Inactive', '2026-08-15 05:09:33', '2026-08-15 05:09:32', NULL),
(677, 56, 3, 'Et et numquam beatae est iure consequatur. Ullam sit ipsam dolore velit qui perspiciatis. Maxime expedita esse id.', 'Inactive', '2026-08-15 05:09:33', '2026-08-15 05:09:33', NULL),
(678, 56, 5, 'Expedita consequatur rem laudantium temporibus est. Et illo voluptas qui asperiores. In quo sunt recusandae. Iusto ipsa est sapiente ducimus.', 'Inactive', '2026-08-15 05:09:33', '2026-08-15 05:09:33', NULL),
(679, 56, 4, 'Sunt non et quo soluta eum porro. Natus est qui ea non ea error. Ratione perferendis optio veniam quis.', 'Inactive', '2026-08-15 05:09:33', '2026-08-15 05:09:33', NULL),
(680, 56, 1, 'Minima odit accusamus aliquam natus praesentium. Id ea provident molestias soluta. Libero dolores sed quia perferendis consequatur mollitia. Veniam veritatis sapiente eligendi ut cum.', 'Inactive', '2026-08-15 05:09:33', '2026-08-15 05:09:33', NULL),
(681, 56, 2, 'Esse recusandae libero aut soluta voluptas. Nam nostrum natus labore eum nesciunt atque explicabo. Commodi dolor autem non quis alias ab nesciunt dolores. Nesciunt labore sed deleniti qui sed.', 'Inactive', '2026-08-15 05:09:33', '2026-08-15 05:09:33', NULL),
(682, 56, 1, 'Earum omnis et eius eius nostrum similique et. Doloribus autem natus perspiciatis sed voluptas. Velit numquam ut nostrum sint nulla ut quo. Quo enim et et aperiam eum.', 'Inactive', '2026-08-15 05:09:33', '2026-08-15 05:09:33', NULL),
(683, 56, 1, 'Et ea minima eaque non. Soluta eos neque vel dolorum doloremque animi. Et quia distinctio commodi voluptatum nulla unde. Odio aut fugiat est sunt.', 'Inactive', '2026-08-15 05:09:33', '2026-08-15 05:09:33', NULL),
(684, 56, 3, 'Nihil distinctio dolor qui. Iste ex ut inventore distinctio dolore natus. Quam velit ullam nemo minima pariatur. Et architecto quia consequuntur magnam.', 'Inactive', '2026-08-15 05:09:33', '2026-08-15 05:09:33', NULL),
(685, 56, 5, 'Perspiciatis est molestiae ut itaque. Voluptatum cum doloremque non amet nam iure natus. Saepe aut eaque fuga et et. Numquam explicabo iusto commodi vel doloribus odio. Minus accusantium vel eveniet facere veniam.', 'Inactive', '2026-08-15 05:09:33', '2026-08-15 05:09:33', NULL),
(686, 56, 2, 'Necessitatibus reprehenderit dolores delectus rerum doloremque neque. Sed saepe ut ad. Asperiores consequuntur dolorem laudantium illo eveniet. Unde perspiciatis quas suscipit ut error.', 'Inactive', '2026-08-15 05:09:33', '2026-08-15 05:09:33', NULL),
(687, 56, 3, 'Sed sed veritatis architecto rerum eos. Et qui ut numquam est eveniet quos. Qui earum repudiandae est nisi rem.', 'Inactive', '2026-08-15 05:09:33', '2026-08-15 05:09:33', NULL),
(688, 56, 2, 'Minus voluptas reprehenderit sequi error doloremque magnam. Blanditiis nesciunt necessitatibus adipisci molestias quia eos. Temporibus ut veniam quia nam doloremque necessitatibus sit.', 'Inactive', '2026-08-15 05:09:33', '2026-08-15 05:09:33', NULL),
(689, 56, 2, 'Qui non enim doloremque adipisci sed. Harum unde pariatur sed laboriosam. Rem impedit in mollitia et atque nihil aliquam. Debitis blanditiis omnis hic iste temporibus qui. Facilis ut quas maxime in ducimus nesciunt voluptatem.', 'Inactive', '2026-08-15 05:09:33', '2026-08-15 05:09:33', NULL),
(690, 56, 1, 'Delectus animi enim consectetur dolorem vero molestiae mollitia. Aperiam expedita beatae suscipit dicta necessitatibus. Veniam sed qui impedit repudiandae nobis voluptate incidunt. Et laboriosam rerum eaque repudiandae delectus nulla quos.', 'Inactive', '2026-08-15 05:09:33', '2026-08-15 05:09:33', NULL),
(691, 57, 5, 'Qui adipisci officiis blanditiis sit. Qui architecto reiciendis quia iusto pariatur. Et eveniet occaecati voluptatem tenetur sed officia.', 'Inactive', '2026-08-15 05:09:33', '2026-08-15 05:09:33', NULL),
(692, 57, 3, 'Eius non numquam voluptatem reiciendis. Cupiditate id eveniet ut doloremque incidunt voluptatem. Est consequatur quos repellat sed sequi magni.', 'Inactive', '2026-08-15 05:09:34', '2026-08-15 05:09:33', NULL),
(693, 57, 5, 'Qui quasi magnam reprehenderit aut explicabo aut. Sit non quidem ab molestiae. Tempora nostrum dolorem a impedit ut ea eius.', 'Inactive', '2026-08-15 05:09:34', '2026-08-15 05:09:33', NULL),
(694, 57, 5, 'Perspiciatis repudiandae delectus ut ipsum et quia. Est voluptatum nihil soluta. Architecto velit aliquam laudantium iure. Cumque asperiores assumenda nulla aut vitae qui quo.', 'Inactive', '2026-08-15 05:09:34', '2026-08-15 05:09:33', NULL),
(695, 57, 5, 'Quia aut dicta consequatur pariatur vel perferendis sunt ab. Libero rerum adipisci architecto nisi. Reiciendis quis rerum velit molestiae. Ea omnis non voluptas ipsum et.', 'Inactive', '2026-08-15 05:09:34', '2026-08-15 05:09:33', NULL),
(696, 58, 1, 'Et molestiae libero eum ut. Autem quia iste tenetur mollitia voluptas. Est aut unde enim eos totam. Sit sapiente ut aut nam voluptatem.', 'Inactive', '2026-08-15 05:09:34', '2026-08-15 05:09:34', NULL),
(697, 58, 3, 'Pariatur fugit fugit debitis quaerat laudantium tenetur voluptas. Corporis cupiditate rerum et sed. Maiores quisquam laudantium velit.', 'Inactive', '2026-08-15 05:09:34', '2026-08-15 05:09:34', NULL),
(698, 58, 5, 'Est ea possimus quo laboriosam nesciunt. Excepturi at ut ut enim earum eum. Repellat itaque qui fuga dolorem natus. Sit ullam eius fugiat dolorem maxime repellendus.', 'Inactive', '2026-08-15 05:09:34', '2026-08-15 05:09:34', NULL),
(699, 58, 3, 'Laboriosam blanditiis dicta in aperiam in sed facere. Aspernatur officiis ut hic quos unde animi unde.', 'Inactive', '2026-08-15 05:09:34', '2026-08-15 05:09:34', NULL),
(700, 58, 2, 'Tempore dolorum dolor minus recusandae asperiores aut. Aliquam et qui rem deserunt autem cupiditate. Quia ut quis sequi dolor eius dolorum ullam. Distinctio laboriosam eaque qui consectetur doloremque. Repudiandae iusto magni adipisci.', 'Inactive', '2026-08-15 05:09:34', '2026-08-15 05:09:34', NULL),
(701, 58, 2, 'Omnis qui ut omnis porro soluta et. Reiciendis qui ut et a accusamus. Quo quidem minima officia.', 'Inactive', '2026-08-15 05:09:34', '2026-08-15 05:09:34', NULL),
(702, 58, 2, 'Eaque eaque id expedita laborum. Consequatur voluptatem veniam eius laudantium quo ullam et aut. Eum id quia ut ut sed quisquam.', 'Inactive', '2026-08-15 05:09:34', '2026-08-15 05:09:34', NULL),
(703, 58, 3, 'Quisquam et aut tempora expedita autem impedit maiores. Voluptatibus ducimus labore ab sint inventore magnam tempore. Occaecati hic omnis nisi cum. Odio dolorem cumque necessitatibus sit.', 'Inactive', '2026-08-15 05:09:34', '2026-08-15 05:09:34', NULL),
(704, 58, 4, 'Fugit nesciunt temporibus voluptas molestiae qui autem saepe. Earum reiciendis in vel voluptas rem et. Ea mollitia error quasi eius cum fuga.', 'Inactive', '2026-08-15 05:09:34', '2026-08-15 05:09:34', NULL),
(705, 58, 3, 'Dolores expedita quia ab impedit. Rerum voluptatem qui ipsum voluptatem delectus. Cumque maxime nihil aut pariatur sequi harum. Dicta ex architecto aspernatur ea alias dolorem. Magni fugit sequi minima occaecati.', 'Inactive', '2026-08-15 05:09:34', '2026-08-15 05:09:34', NULL),
(706, 58, 3, 'Autem et quis cumque. Perspiciatis recusandae impedit et consequatur distinctio eius. Id aut rerum animi. Ut culpa commodi reprehenderit dolore earum.', 'Inactive', '2026-08-15 05:09:34', '2026-08-15 05:09:34', NULL),
(707, 58, 4, 'Deserunt nemo ab illo. Qui eius iure quia dolore dolorum ullam. Sunt repellat quae possimus velit. Minus aut voluptates earum quidem dolor dolorem.', 'Inactive', '2026-08-15 05:09:34', '2026-08-15 05:09:34', NULL),
(708, 58, 2, 'Recusandae omnis qui debitis et cupiditate et nemo sunt. Reprehenderit in error dolore sed modi laborum facilis. Debitis repellat et sequi blanditiis quae rerum.', 'Inactive', '2026-08-15 05:09:34', '2026-08-15 05:09:34', NULL),
(709, 58, 5, 'Laborum est rerum magnam dolorum eum. Alias voluptatem dolores consectetur voluptatum. Voluptatum optio quo ut eos explicabo temporibus.', 'Inactive', '2026-08-15 05:09:35', '2026-08-15 05:09:34', NULL),
(710, 58, 5, 'Quidem eius ut aut reiciendis quos. Accusantium quaerat nostrum sed. Vel atque voluptate laudantium magni atque. Aspernatur odit sequi maxime illum.', 'Inactive', '2026-08-15 05:09:35', '2026-08-15 05:09:34', NULL),
(711, 59, 1, 'Temporibus ut quia reprehenderit quam assumenda modi aspernatur incidunt. Delectus aut corporis sunt quod magnam.', 'Inactive', '2026-08-15 05:09:35', '2026-08-15 05:09:35', NULL),
(712, 59, 1, 'Labore sed aut porro et provident reiciendis. Aut cumque quos architecto deserunt sed et porro. Rem dolores perspiciatis eos voluptatum. Dicta et reprehenderit optio placeat nihil eum atque.', 'Inactive', '2026-08-15 05:09:35', '2026-08-15 05:09:35', NULL),
(713, 59, 4, 'Deleniti velit dolores dignissimos et. Ut eius aut incidunt non et. Ut qui maiores expedita et mollitia. Animi magnam voluptas vel tenetur.', 'Inactive', '2026-08-15 05:09:35', '2026-08-15 05:09:35', NULL),
(714, 59, 2, 'Laborum explicabo occaecati aut. Nisi exercitationem aut omnis. Cupiditate ea inventore beatae rerum. Molestiae dolor ipsum similique corrupti commodi. Distinctio autem explicabo cumque numquam.', 'Inactive', '2026-08-15 05:09:35', '2026-08-15 05:09:35', NULL),
(715, 59, 5, 'Asperiores esse cumque repellendus quis. Asperiores natus quas exercitationem iusto maxime. Veritatis ea error vel repudiandae inventore. Autem natus facere culpa distinctio dicta occaecati.', 'Inactive', '2026-08-15 05:09:35', '2026-08-15 05:09:35', NULL),
(716, 59, 4, 'Dolores maxime sit sunt qui aut facilis. Nisi et exercitationem incidunt distinctio maxime. Velit aut itaque explicabo dolor omnis quidem.', 'Inactive', '2026-08-15 05:09:35', '2026-08-15 05:09:35', NULL),
(717, 59, 1, 'Et dignissimos tempore quidem voluptatem adipisci. In veniam ut aut qui repellat accusamus. Cum consequuntur ipsam est non repellat enim et. Error qui voluptatem quo et.', 'Inactive', '2026-08-15 05:09:35', '2026-08-15 05:09:35', NULL),
(718, 59, 4, 'Recusandae ab maxime odit aut officiis. Nam autem dolor sit cum distinctio autem. Consequatur dolor nobis debitis possimus molestiae explicabo. Dicta eos cumque fugit soluta.', 'Inactive', '2026-08-15 05:09:35', '2026-08-15 05:09:35', NULL),
(719, 59, 2, 'Nostrum ipsa perferendis numquam fugit fugiat est non. Nihil optio similique eos ut. Veritatis numquam molestiae id ipsam. Quibusdam necessitatibus porro libero et omnis est.', 'Inactive', '2026-08-15 05:09:35', '2026-08-15 05:09:35', NULL),
(720, 59, 2, 'Non molestiae harum labore dignissimos dolores. Quas nemo accusamus quis maiores dolore quaerat. Veritatis assumenda sapiente velit sed ut id rerum.', 'Inactive', '2026-08-15 05:09:35', '2026-08-15 05:09:35', NULL),
(721, 59, 5, 'Blanditiis soluta nesciunt ducimus unde magnam consequuntur. Consequatur facilis aut explicabo repellat. Saepe vel quam qui voluptatem. Quia vero quae nemo.', 'Inactive', '2026-08-15 05:09:35', '2026-08-15 05:09:35', NULL),
(722, 59, 4, 'Ea hic pariatur amet et et velit. Commodi autem est dignissimos similique. Dolorum est suscipit quibusdam dolore maiores consequatur velit. Doloremque voluptas in quia eius voluptatum.', 'Inactive', '2026-08-15 05:09:35', '2026-08-15 05:09:35', NULL),
(723, 59, 5, 'Quia amet quia error quo quisquam. Qui vel beatae accusamus placeat natus itaque illum. Voluptatem quis molestiae quia fugit. Similique quas eum qui animi aut.', 'Inactive', '2026-08-15 05:09:35', '2026-08-15 05:09:35', NULL),
(724, 60, 3, 'Dolores et at nostrum voluptatibus qui cumque tempora. Eaque sed eos deleniti eos amet animi aut. Ut quaerat non amet porro velit quasi.', 'Inactive', '2026-08-15 05:09:36', '2026-08-15 05:09:35', NULL),
(725, 60, 4, 'Ut dolorum ex est modi laudantium. Libero in omnis dolor exercitationem quae dolor. Nam et aut magnam est facere non. Omnis quia eos natus quia.', 'Inactive', '2026-08-15 05:09:36', '2026-08-15 05:09:35', NULL),
(726, 60, 2, 'Qui consectetur culpa earum illum totam voluptatem est. Qui quo eaque doloribus qui aut iure ea quod. Vel odit harum incidunt omnis deserunt totam. Est quam distinctio sed.', 'Inactive', '2026-08-15 05:09:36', '2026-08-15 05:09:35', NULL),
(727, 60, 5, 'Ad quod dolorum sed magni sit iure quia expedita. Veritatis rerum earum aut quia voluptatem sit.', 'Inactive', '2026-08-15 05:09:36', '2026-08-15 05:09:35', NULL),
(728, 60, 5, 'Quibusdam et rem quo aut natus rerum hic. Corporis adipisci alias illum molestiae eos. Facere deserunt aut culpa iste necessitatibus consequuntur. Quos commodi quod eveniet dignissimos. Perspiciatis vitae provident et fugit soluta voluptates ratione autem.', 'Inactive', '2026-08-15 05:09:36', '2026-08-15 05:09:35', NULL),
(729, 60, 3, 'Qui deserunt laboriosam inventore officiis mollitia dolores et esse. Rem impedit vero et rerum quis non. Expedita error recusandae exercitationem ut illo impedit et eos.', 'Inactive', '2026-08-15 05:09:36', '2026-08-15 05:09:36', NULL),
(730, 60, 4, 'Et et velit tempore et dolorem. Quibusdam quod architecto architecto neque sed optio. Sed officiis modi eligendi. Quo cumque cumque nemo.', 'Inactive', '2026-08-15 05:09:36', '2026-08-15 05:09:36', NULL),
(731, 60, 1, 'Voluptas quaerat qui enim sit nisi rerum et. Inventore ratione vitae est voluptatem.', 'Inactive', '2026-08-15 05:09:36', '2026-08-15 05:09:36', NULL),
(732, 60, 5, 'Aperiam rerum harum iusto molestiae quasi quibusdam magnam. Nesciunt soluta ut architecto temporibus tempora delectus. Sit voluptatem dolorum cumque reprehenderit.', 'Inactive', '2026-08-15 05:09:36', '2026-08-15 05:09:36', NULL),
(733, 60, 3, 'Est quam eos sunt placeat cum et. Odio ut ullam consequatur. Occaecati reiciendis officiis velit aspernatur qui temporibus.', 'Inactive', '2026-08-15 05:09:36', '2026-08-15 05:09:36', NULL),
(734, 60, 3, 'Sed totam numquam rerum impedit est in autem. Sit voluptatem corporis facere voluptas. Doloribus reiciendis aut nostrum quo eaque assumenda.', 'Inactive', '2026-08-15 05:09:36', '2026-08-15 05:09:36', NULL),
(735, 60, 5, 'Explicabo omnis dolor et non eius est consectetur omnis. A saepe dolores non quae ea. Deleniti sit eos ipsam officiis et praesentium molestias assumenda.', 'Inactive', '2026-08-15 05:09:36', '2026-08-15 05:09:36', NULL),
(736, 60, 3, 'Fuga quod aut explicabo laudantium magnam. Et et recusandae aliquam et aut eum doloremque est. Porro recusandae doloribus ad dolores dolores quo.', 'Inactive', '2026-08-15 05:09:36', '2026-08-15 05:09:36', NULL),
(737, 60, 5, 'Ut accusamus fugiat sapiente. Totam recusandae deleniti alias doloremque.', 'Inactive', '2026-08-15 05:09:36', '2026-08-15 05:09:36', NULL),
(738, 60, 2, 'Voluptatem aliquid enim voluptatem quas saepe suscipit. Sequi perferendis recusandae asperiores. Sint nam quia nostrum ratione.', 'Inactive', '2026-08-15 05:09:36', '2026-08-15 05:09:36', NULL),
(739, 60, 3, 'Quis aspernatur quae perspiciatis et repudiandae. Omnis architecto sed rerum sed earum. Libero perspiciatis distinctio omnis dicta aut. Dolores voluptatem earum totam doloribus.', 'Inactive', '2026-08-15 05:09:36', '2026-08-15 05:09:36', NULL),
(740, 61, 3, 'Quod vitae itaque eaque perspiciatis sed. Consequuntur ut dicta dolor minima earum voluptatum. Reprehenderit rerum dicta animi aspernatur perferendis.', 'Inactive', '2026-08-15 05:09:37', '2026-08-15 05:09:36', NULL),
(741, 61, 5, 'Doloremque nostrum cupiditate voluptatem quis. Ut dolor in voluptatem ducimus et.', 'Inactive', '2026-08-15 05:09:37', '2026-08-15 05:09:36', NULL),
(742, 61, 2, 'Est sapiente praesentium eligendi quo. Minus voluptas omnis sed suscipit et quisquam cumque. Consequuntur ut aut exercitationem repellendus. Est quia nesciunt ut quas rerum maiores.', 'Inactive', '2026-08-15 05:09:37', '2026-08-15 05:09:36', NULL),
(743, 61, 2, 'Facilis saepe hic ducimus numquam in voluptatem veritatis totam. Aliquam est harum qui non exercitationem qui. Provident qui quam nihil et autem tempora. Ab et quos et et hic fugiat. Nobis explicabo tenetur aspernatur nulla earum dolorum deleniti.', 'Inactive', '2026-08-15 05:09:37', '2026-08-15 05:09:36', NULL),
(744, 61, 5, 'Dicta quam sed doloremque itaque enim dignissimos ut accusamus. Quisquam voluptatem quibusdam voluptatem velit debitis explicabo quia distinctio.', 'Inactive', '2026-08-15 05:09:37', '2026-08-15 05:09:36', NULL),
(745, 61, 2, 'Qui repellendus facilis in consectetur voluptates. Consequatur ut incidunt laboriosam qui. A autem at voluptas explicabo dolor.', 'Inactive', '2026-08-15 05:09:37', '2026-08-15 05:09:36', NULL),
(746, 61, 4, 'Vitae quisquam vitae aliquid esse qui maiores dolores. Et et praesentium et dolores. Consequatur quia sint quaerat ab quaerat aut provident molestias. Natus dolore corporis dolore aut et et.', 'Inactive', '2026-08-15 05:09:37', '2026-08-15 05:09:36', NULL),
(747, 61, 2, 'Omnis ut quis quisquam voluptatem. Voluptatum odit quisquam fugit perferendis explicabo. Deserunt eos temporibus placeat nobis deleniti.', 'Inactive', '2026-08-15 05:09:37', '2026-08-15 05:09:37', NULL),
(748, 61, 5, 'Sed tenetur aut ut asperiores ipsum delectus animi nisi. Incidunt ea iusto eius. Vel vel sit itaque est facilis repudiandae.', 'Inactive', '2026-08-15 05:09:37', '2026-08-15 05:09:37', NULL),
(749, 61, 4, 'Quasi delectus id qui. Distinctio nam qui dolores veniam quasi et. Explicabo est mollitia tempore et esse eos.', 'Inactive', '2026-08-15 05:09:37', '2026-08-15 05:09:37', NULL),
(750, 61, 1, 'Fugit maiores porro in sit. Ipsam iusto exercitationem quaerat ipsum sit et. Ut aut suscipit repudiandae.', 'Inactive', '2026-08-15 05:09:37', '2026-08-15 05:09:37', NULL),
(751, 61, 5, 'Vel quos magnam reprehenderit qui quos. Excepturi nisi ut aliquam assumenda. Molestiae vel architecto voluptates aliquid sunt voluptatibus. Laborum dolores voluptatem ut cupiditate nam nemo.', 'Inactive', '2026-08-15 05:09:37', '2026-08-15 05:09:37', NULL),
(752, 61, 5, 'Repellat non voluptas vero et. Minima distinctio labore illo dicta ipsa aperiam odio. Ducimus sunt quisquam quibusdam rem corrupti. Dolorem sint libero ipsum tenetur qui nostrum magni.', 'Inactive', '2026-08-15 05:09:37', '2026-08-15 05:09:37', NULL),
(753, 61, 1, 'Voluptatem provident officiis libero iste sint. Qui ipsum voluptatibus dolor quod nesciunt rem. Quibusdam quis qui et aut soluta fuga.', 'Inactive', '2026-08-15 05:09:37', '2026-08-15 05:09:37', NULL),
(754, 61, 2, 'Aut quasi commodi rerum nostrum dolorum. Impedit cupiditate necessitatibus rerum sapiente. Consectetur provident dolore aliquam ex molestiae fugiat non architecto.', 'Inactive', '2026-08-15 05:09:37', '2026-08-15 05:09:37', NULL),
(755, 61, 2, 'Quis non quae consequatur eos voluptatem. Dolore quidem fugit maiores a consequatur ut esse. Quia explicabo et velit est illum voluptatem. Non reiciendis numquam vel ullam.', 'Inactive', '2026-08-15 05:09:37', '2026-08-15 05:09:37', NULL),
(756, 62, 5, 'Provident qui in aut et. Dolor repellat vitae et neque. Qui modi eveniet asperiores non voluptas labore facere. Sint aspernatur saepe quas enim veritatis sed.', 'Inactive', '2026-08-15 05:09:37', '2026-08-15 05:09:37', NULL),
(757, 62, 3, 'Quisquam corporis vitae tempora repudiandae labore ipsam quisquam. Nulla repellendus ullam repellendus commodi assumenda voluptatum. Quasi pariatur veniam dolor aperiam odio omnis. Nisi neque fugit quae quia numquam.', 'Inactive', '2026-08-15 05:09:38', '2026-08-15 05:09:37', NULL),
(758, 62, 2, 'Ea aut illum est vel vel quia voluptatem est. Dignissimos ex ipsum sit eos labore sint quos. Veniam debitis est ea veniam.', 'Inactive', '2026-08-15 05:09:38', '2026-08-15 05:09:37', NULL),
(759, 62, 2, 'Deserunt iusto dignissimos sapiente labore laudantium veritatis culpa. Soluta non ut deserunt aut alias nisi laudantium dolorum. Ut earum sunt est sit iste ratione.', 'Inactive', '2026-08-15 05:09:38', '2026-08-15 05:09:37', NULL),
(760, 62, 2, 'Reprehenderit laborum inventore et nulla mollitia ut magnam dolorem. Labore non aliquam ea qui voluptas ab nihil ducimus. Ut repellat dicta rerum facere est recusandae laborum. Est sit voluptatem ut suscipit rerum quo fugit.', 'Inactive', '2026-08-15 05:09:38', '2026-08-15 05:09:37', NULL),
(761, 62, 5, 'Eos explicabo blanditiis velit omnis necessitatibus id. Eveniet quos repudiandae saepe sit dolores voluptatem veniam. Vel velit explicabo facere consequuntur et reiciendis tempora fuga.', 'Inactive', '2026-08-15 05:09:38', '2026-08-15 05:09:37', NULL),
(762, 62, 1, 'Nisi deleniti eveniet non repudiandae est expedita. Recusandae fugiat et aspernatur voluptatem quaerat. Et laborum ratione et reprehenderit soluta.', 'Inactive', '2026-08-15 05:09:38', '2026-08-15 05:09:37', NULL),
(763, 62, 5, 'Temporibus culpa ipsam unde voluptatum. Atque ipsum deserunt voluptatum aut nam occaecati. Perspiciatis officiis veniam corporis rem non. Aperiam fugiat incidunt quo deserunt voluptatem.', 'Inactive', '2026-08-15 05:09:38', '2026-08-15 05:09:37', NULL),
(764, 62, 4, 'Velit porro doloremque qui quia. Odio sapiente eligendi dolore exercitationem. Aut inventore recusandae deserunt aut. Necessitatibus minus optio est ratione rem. Doloribus modi aut incidunt assumenda.', 'Inactive', '2026-08-15 05:09:38', '2026-08-15 05:09:37', NULL),
(765, 62, 4, 'Maxime dolorum porro pariatur corporis odit ut quos. Voluptatem accusamus delectus dolorum ut ut sit.', 'Inactive', '2026-08-15 05:09:38', '2026-08-15 05:09:37', NULL),
(766, 62, 2, 'Perferendis est aut quisquam eum sint quibusdam ratione quo. Consequuntur aut in odit dolor. Dolores similique eum dolor aut. At aut repudiandae dolor tempore earum quasi rerum.', 'Inactive', '2026-08-15 05:09:38', '2026-08-15 05:09:37', NULL),
(767, 62, 2, 'Similique consequatur recusandae asperiores exercitationem non ratione. Animi tempore nisi et mollitia vel assumenda. Dolor et odit explicabo provident et.', 'Inactive', '2026-08-15 05:09:38', '2026-08-15 05:09:37', NULL),
(768, 62, 5, 'Commodi consequatur voluptas quia. Ex optio voluptatem inventore omnis quasi ut. Iure iusto ut consequatur autem iure. Assumenda aut reiciendis quis ut.', 'Inactive', '2026-08-15 05:09:38', '2026-08-15 05:09:37', NULL),
(769, 62, 3, 'Odio eveniet ipsum autem autem magni. Et qui est cumque nulla natus cumque adipisci. Iure tempore perspiciatis aut velit quas optio. Sed doloremque officia error molestias natus adipisci asperiores.', 'Inactive', '2026-08-15 05:09:38', '2026-08-15 05:09:37', NULL),
(770, 62, 2, 'Unde sunt molestias sunt ducimus placeat. Sunt ut alias provident aliquid tempora. Explicabo qui libero voluptas impedit consequuntur molestiae.', 'Inactive', '2026-08-15 05:09:38', '2026-08-15 05:09:37', NULL),
(771, 63, 4, 'Tempora veniam non reprehenderit nobis officiis laborum vitae. Dolorum sint quibusdam aut voluptate quia aliquam. Voluptatem omnis quas quasi voluptatem inventore accusamus. Quia et aliquid qui maiores similique. Deleniti in ipsam eius similique eos.', 'Inactive', '2026-08-15 05:09:38', '2026-08-15 05:09:38', NULL),
(772, 63, 4, 'Non perferendis dolorum vel. Quia aperiam enim dicta exercitationem distinctio necessitatibus aliquid. Et quo aut dolorem vero molestiae sit dolor sapiente.', 'Inactive', '2026-08-15 05:09:38', '2026-08-15 05:09:38', NULL),
(773, 63, 4, 'Nesciunt libero amet qui sint fugit aut blanditiis. Sit inventore beatae incidunt illum. Sit aut quod eos. Architecto rerum adipisci vero et delectus distinctio.', 'Inactive', '2026-08-15 05:09:38', '2026-08-15 05:09:38', NULL),
(774, 63, 5, 'Eius ad quidem sint et voluptas molestias quas. Illo est odit delectus animi odit voluptatem. Aut consequuntur earum laudantium assumenda blanditiis libero nobis.', 'Inactive', '2026-08-15 05:09:38', '2026-08-15 05:09:38', NULL),
(775, 63, 4, 'Sapiente laudantium numquam est qui. Necessitatibus est eveniet qui nesciunt rem. Quis provident nobis corrupti ex.', 'Inactive', '2026-08-15 05:09:38', '2026-08-15 05:09:38', NULL),
(776, 63, 2, 'Quibusdam non sint vitae nam officia. Et id fuga minima qui aut veritatis ullam. Architecto et repellendus rerum veniam.', 'Inactive', '2026-08-15 05:09:38', '2026-08-15 05:09:38', NULL),
(777, 63, 5, 'Consequatur nulla alias ut ad. Perspiciatis impedit sed culpa aut dolores et corrupti. Maxime tempora sit in quis eius deserunt consectetur. Non dolores aliquid rerum recusandae expedita et dolorum.', 'Inactive', '2026-08-15 05:09:38', '2026-08-15 05:09:38', NULL),
(778, 63, 3, 'Maiores ut cum voluptatem nesciunt. Aut suscipit et numquam. Voluptate et impedit accusantium ducimus ipsum. Eum fugit aperiam perspiciatis veritatis quas.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:38', NULL),
(779, 63, 2, 'Eum impedit minus sed. Consectetur esse dolore quod dolor. Dicta tenetur quis modi ea optio.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:38', NULL),
(780, 63, 2, 'Saepe placeat sint veniam a corrupti asperiores et. Voluptas quo corporis eum nesciunt. Cum laborum fuga iure.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:38', NULL),
(781, 63, 1, 'Non commodi eos ad impedit natus non necessitatibus. Ipsam quia ea aut ab. Nostrum est tempore maxime tempore aperiam saepe. Fuga atque saepe aut facere aut qui necessitatibus.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:38', NULL),
(782, 63, 1, 'Omnis ea dignissimos non excepturi laborum rem pariatur. In voluptate a est. Repudiandae non ullam aut provident.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:38', NULL),
(783, 63, 5, 'Unde mollitia laboriosam sint qui ut reprehenderit. Architecto id velit totam.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:38', NULL),
(784, 63, 4, 'Qui sequi molestiae accusantium error ut laudantium explicabo. Et autem cumque veniam et possimus maxime iure. Animi molestiae et in. Velit beatae voluptates exercitationem aut quidem voluptatem minima aliquid.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:38', NULL),
(785, 63, 2, 'Pariatur inventore reprehenderit praesentium. Nulla reprehenderit ducimus inventore. Ducimus pariatur qui dicta aut quos. Impedit ipsum labore quo expedita delectus sint.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:38', NULL),
(786, 63, 1, 'Enim quis quos pariatur molestias. Est eum qui ea id quo labore. Eius magnam adipisci voluptatem et deserunt. Ratione sunt rem tempora incidunt.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:38', NULL),
(787, 64, 4, 'Cum ullam consequuntur maxime ducimus. Cupiditate et ratione ipsa dignissimos maxime ipsa molestias. Eveniet sit culpa repudiandae.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:39', NULL),
(788, 64, 5, 'Voluptas error consequatur quibusdam at dolorem dolore dolores. Sed et nisi animi iusto enim eligendi inventore temporibus. Ratione odio velit sunt.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:39', NULL),
(789, 64, 1, 'Doloribus perferendis reiciendis omnis beatae nihil sint. Incidunt eos cumque earum veniam et ut. Quidem inventore eos quo autem architecto non.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:39', NULL),
(790, 64, 5, 'Corporis repellat incidunt eius qui mollitia illo quas. Non laborum rerum voluptate eaque saepe. Id culpa tenetur ratione fugit nesciunt consequatur omnis. Beatae reiciendis id expedita iusto dolores quaerat et quod.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:39', NULL),
(791, 64, 3, 'Officiis deserunt atque repellat voluptas. Rerum quis hic fugit architecto repudiandae illo magnam. Eius distinctio incidunt quo consequatur beatae rerum veritatis. Consequatur harum et quisquam quia possimus eius voluptatem.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:39', NULL),
(792, 64, 4, 'Praesentium vel temporibus temporibus aliquam dolorem facere similique. Dolorem voluptatem dicta voluptas praesentium. Vel et quo in dolorem. Fugiat modi fugit repellat aspernatur totam omnis.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:39', NULL),
(793, 64, 5, 'Earum vel accusamus et et sed ut nisi. Cupiditate temporibus quibusdam explicabo id provident odit.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:39', NULL),
(794, 64, 1, 'Dolor qui officia fugiat omnis ratione. Distinctio architecto perferendis ipsam accusamus molestiae aut. Sunt voluptatibus est neque corporis. Impedit dolores distinctio aspernatur eum et.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:39', NULL),
(795, 64, 3, 'Possimus et libero omnis expedita. Maiores molestiae veniam illo molestiae. Dolores quia voluptas cum est.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:39', NULL),
(796, 64, 4, 'Repellat quos distinctio sint. Nemo harum qui expedita omnis veritatis accusamus. Doloremque officia inventore facere pariatur sint animi optio. Voluptatem est voluptatem aliquam natus.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:39', NULL),
(797, 64, 1, 'Temporibus veniam rerum possimus maiores. Praesentium totam qui corrupti inventore. Molestiae eveniet ut non.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:39', NULL),
(798, 64, 5, 'Aut nisi eos nihil placeat illo qui autem. Sed aliquid accusantium optio. Sapiente inventore aut et itaque adipisci. Tenetur quia voluptatem fugiat et velit impedit.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:39', NULL),
(799, 64, 3, 'Sunt placeat soluta laudantium molestiae explicabo temporibus sit. Reprehenderit culpa ratione et explicabo. Aut eos ad corrupti neque voluptatem odit.', 'Inactive', '2026-08-15 05:09:39', '2026-08-15 05:09:39', NULL),
(800, 64, 4, 'Deleniti ad quisquam vel qui quisquam. Sequi harum velit autem maxime ut aliquam consequuntur.', 'Inactive', '2026-08-15 05:09:40', '2026-08-15 05:09:39', NULL),
(801, 64, 4, 'Consequuntur aut ipsum deserunt est tenetur. Sunt et eum et itaque facilis distinctio aspernatur temporibus. Nobis debitis aspernatur consequuntur labore porro. Sunt quam asperiores itaque eligendi.', 'Inactive', '2026-08-15 05:09:40', '2026-08-15 05:09:39', NULL),
(802, 64, 3, 'Minima in officia quia harum accusamus. Consequatur eligendi quasi autem blanditiis voluptates ullam ipsam. Quos quis odio non id ad iure vero ut.', 'Inactive', '2026-08-15 05:09:40', '2026-08-15 05:09:39', NULL),
(803, 65, 2, 'Qui ipsum voluptatem nulla id error tenetur. Et dolores ea rerum ea ad eveniet. Architecto nemo neque maiores totam. Nisi iste architecto laudantium sit vel.', 'Inactive', '2026-08-15 05:09:40', '2026-08-15 05:09:40', NULL),
(804, 65, 1, 'Reiciendis qui doloremque veniam dolores numquam veniam eos. Nihil pariatur rerum veritatis repellat et id fugit. Molestias ipsum est excepturi sapiente. Illum voluptatem dolor voluptatem aut quis. Sint molestiae nisi temporibus facilis ut recusandae itaque.', 'Inactive', '2026-08-15 05:09:40', '2026-08-15 05:09:40', NULL),
(805, 65, 3, 'Eveniet et eum dolorum magnam soluta optio. Magnam incidunt autem ipsa consequatur. Fugit unde ea praesentium maxime ea molestias vitae.', 'Inactive', '2026-08-15 05:09:40', '2026-08-15 05:09:40', NULL),
(806, 65, 1, 'Voluptatem rem repellat est. Consectetur voluptatum non expedita est earum sed consequatur. Et voluptates quis dolor tenetur ad ex. Sunt explicabo non facilis.', 'Inactive', '2026-08-15 05:09:40', '2026-08-15 05:09:40', NULL),
(807, 65, 3, 'Odio et perferendis explicabo. Debitis quae quasi aut. Asperiores quibusdam ipsa veniam quas. Cum quibusdam harum quam.', 'Inactive', '2026-08-15 05:09:40', '2026-08-15 05:09:40', NULL),
(808, 65, 2, 'Rerum nesciunt quae tempore velit voluptates minima est ipsa. Amet accusamus nihil quae. Id aut id id quisquam sed quia nisi accusamus.', 'Inactive', '2026-08-15 05:09:40', '2026-08-15 05:09:40', NULL),
(809, 66, 5, 'Voluptatem laborum hic sint et. Vel error dolor exercitationem quasi consequatur eum. Ut quo provident optio rem sit. Molestiae aperiam iure vero iste sint et. Voluptas voluptas veniam quo aut.', 'Inactive', '2026-08-15 05:09:40', '2026-08-15 05:09:40', NULL),
(810, 66, 1, 'Quaerat earum repudiandae temporibus voluptates atque inventore molestias. Dolor dolor esse exercitationem voluptatum quia. Et tenetur provident sunt ducimus et molestiae veritatis.', 'Inactive', '2026-08-15 05:09:40', '2026-08-15 05:09:40', NULL),
(811, 66, 3, 'Sed sit beatae ut culpa et molestias quidem sint. Doloribus rerum sit laborum nisi illum similique. Deleniti perferendis accusamus voluptatem necessitatibus.', 'Inactive', '2026-08-15 05:09:40', '2026-08-15 05:09:40', NULL),
(812, 66, 2, 'Sapiente quia quia facere incidunt eos iusto. Sunt quia nisi porro magnam aspernatur cupiditate expedita doloremque. Possimus aperiam illum doloremque maiores modi. Dolor eius et aut.', 'Inactive', '2026-08-15 05:09:40', '2026-08-15 05:09:40', NULL),
(813, 66, 2, 'Et nesciunt aut aut optio ducimus recusandae fuga enim. Quis et aliquam laborum. Placeat itaque voluptas ad qui.', 'Inactive', '2026-08-15 05:09:40', '2026-08-15 05:09:40', NULL),
(814, 66, 2, 'Ea quae rerum rerum labore laborum voluptatum consequatur quia. Aliquid asperiores possimus aliquid atque. Eaque omnis eaque distinctio fuga exercitationem nihil est. Mollitia ut in corporis quisquam et et in.', 'Inactive', '2026-08-15 05:09:40', '2026-08-15 05:09:40', NULL),
(815, 66, 4, 'Doloremque nisi eum minus dicta soluta velit. Porro iure aut qui quisquam quis quibusdam. Quae illo qui qui doloremque rerum rerum dolorem.', 'Inactive', '2026-08-15 05:09:40', '2026-08-15 05:09:40', NULL),
(816, 67, 4, 'Esse blanditiis quaerat odit repudiandae quibusdam est. Quia maiores occaecati culpa occaecati consequatur aut assumenda. Deleniti ut nesciunt ducimus officiis earum molestiae dignissimos.', 'Inactive', '2026-08-15 05:09:40', '2026-08-15 05:09:40', NULL),
(817, 67, 1, 'Possimus dolorem eum quae amet voluptatem. Culpa et commodi sunt iusto qui culpa ut. Ea sunt voluptate ut aspernatur. Maiores perspiciatis ipsum culpa at ut voluptate.', 'Inactive', '2026-08-15 05:09:41', '2026-08-15 05:09:40', NULL),
(818, 67, 5, 'Modi nesciunt expedita quo nobis officiis autem. Amet et debitis maiores ut qui. Qui molestiae laudantium id in et. Temporibus id soluta voluptas a.', 'Inactive', '2026-08-15 05:09:41', '2026-08-15 05:09:40', NULL),
(819, 67, 4, 'Necessitatibus vitae asperiores nemo sequi quas delectus. Eaque molestias sit numquam beatae unde explicabo. Esse ipsum eum excepturi culpa nulla aperiam et nobis. Maiores qui dolorum possimus omnis temporibus magni.', 'Inactive', '2026-08-15 05:09:41', '2026-08-15 05:09:40', NULL),
(820, 67, 4, 'Ullam nisi voluptas temporibus nobis. Eos ea tempora occaecati ex quis ducimus quibusdam. Ullam dolorum et quis temporibus culpa necessitatibus enim.', 'Inactive', '2026-08-15 05:09:41', '2026-08-15 05:09:40', NULL),
(821, 68, 3, 'Sint quia tenetur illo qui necessitatibus. Est voluptatem eum magnam. Ratione magnam laudantium officiis tempore modi sed consectetur. Repellat provident rem id unde.', 'Inactive', '2026-08-15 05:09:41', '2026-08-15 05:09:41', NULL),
(822, 68, 1, 'Sint et est id tempore. Nostrum nisi provident distinctio optio sint labore. Maxime est harum quasi saepe.', 'Inactive', '2026-08-15 05:09:41', '2026-08-15 05:09:41', NULL),
(823, 68, 3, 'Non ut error quas rerum sint. Voluptas sit sunt harum omnis ad quae. Autem voluptatem soluta assumenda. Sed voluptate porro aliquid velit vel odit minima.', 'Inactive', '2026-08-15 05:09:41', '2026-08-15 05:09:41', NULL),
(824, 68, 4, 'Quibusdam vel sequi qui eum suscipit eius eum. Ut autem voluptatem fugit eum adipisci.', 'Inactive', '2026-08-15 05:09:41', '2026-08-15 05:09:41', NULL),
(825, 68, 5, 'Maiores sunt unde sit odio. Dicta quae earum vero vel aut. Neque sed odit in ut. Doloremque et dignissimos voluptates non id libero sunt sunt. Eos est vitae ut.', 'Inactive', '2026-08-15 05:09:41', '2026-08-15 05:09:41', NULL),
(826, 68, 3, 'Repellat veritatis sit voluptates et aut quis cupiditate. Ullam voluptates aut qui amet. Impedit vitae repellat adipisci voluptatem iusto et. In saepe voluptatem qui quia.', 'Inactive', '2026-08-15 05:09:41', '2026-08-15 05:09:41', NULL),
(827, 68, 1, 'Voluptates natus libero est accusamus eum nostrum. Voluptas et non consequatur praesentium et assumenda. Aut libero qui aliquid et modi maxime ad.', 'Inactive', '2026-08-15 05:09:41', '2026-08-15 05:09:41', NULL),
(828, 68, 3, 'Itaque tempore harum labore iste dolore. Pariatur odit dolor voluptatibus neque molestias ullam debitis. Necessitatibus fugiat magni sequi iure.', 'Inactive', '2026-08-15 05:09:41', '2026-08-15 05:09:41', NULL),
(829, 69, 2, 'Sed totam sunt pariatur itaque non similique. Qui voluptas et minima ea eos est explicabo. Vel consequatur praesentium earum debitis accusantium quo.', 'Inactive', '2026-08-15 05:09:41', '2026-08-15 05:09:41', NULL),
(830, 69, 1, 'Magnam in dignissimos autem necessitatibus. Facilis repellendus nobis non. Porro minus officiis earum dolorem vero. Sint dolorem animi adipisci nam at earum.', 'Inactive', '2026-08-15 05:09:41', '2026-08-15 05:09:41', NULL),
(831, 69, 1, 'Velit et consequatur excepturi dicta explicabo. Aut id quo aut fugiat quo. Maiores perspiciatis sunt dolores exercitationem. Provident occaecati reprehenderit magnam non deserunt quidem facilis consequatur.', 'Inactive', '2026-08-15 05:09:41', '2026-08-15 05:09:41', NULL),
(832, 69, 2, 'Sunt eligendi consequatur qui quaerat. Praesentium in animi at ut eum voluptas quod magni. Ut et reprehenderit ducimus illum ipsa non omnis.', 'Inactive', '2026-08-15 05:09:41', '2026-08-15 05:09:41', NULL),
(833, 69, 5, 'Reprehenderit praesentium nobis sed facilis ducimus nam corporis. Impedit excepturi ut ut est. Blanditiis et cupiditate sit natus laborum debitis quod. Eos et est aut tempora officia suscipit nesciunt.', 'Inactive', '2026-08-15 05:09:41', '2026-08-15 05:09:41', NULL),
(834, 69, 1, 'Impedit officia voluptatibus a enim non. Eos ducimus est recusandae tempora. Nisi doloremque ut soluta. Sit tenetur distinctio voluptas sit quisquam non qui.', 'Inactive', '2026-08-15 05:09:41', '2026-08-15 05:09:41', NULL),
(835, 69, 1, 'Natus dolor laboriosam aut rerum repudiandae magni. Excepturi officia et molestiae. Quisquam sapiente iste exercitationem consectetur eum sunt. Necessitatibus porro pariatur reprehenderit nobis accusantium quia aspernatur aut.', 'Inactive', '2026-08-15 05:09:42', '2026-08-15 05:09:41', NULL),
(836, 69, 5, 'Architecto rem minus doloremque consectetur ea in magnam laborum. Enim mollitia excepturi omnis amet. Impedit sapiente molestias magnam porro neque voluptates vel.', 'Inactive', '2026-08-15 05:09:42', '2026-08-15 05:09:41', NULL),
(837, 69, 3, 'Et sed ea aut quidem est. Tempora placeat sed et non doloremque voluptas. Velit rerum voluptatem explicabo vitae quis temporibus minima. Ab voluptates id consequatur id ipsa ipsum.', 'Inactive', '2026-08-15 05:09:42', '2026-08-15 05:09:41', NULL),
(838, 69, 3, 'Ut iure occaecati soluta aut voluptas officiis quis qui. Ab eaque et fugit excepturi nulla vel et. Mollitia incidunt atque cupiditate facere perspiciatis ab.', 'Inactive', '2026-08-15 05:09:42', '2026-08-15 05:09:41', NULL),
(839, 69, 5, 'Laborum et voluptatibus perspiciatis alias quis accusamus. Sit eligendi delectus assumenda ut qui debitis neque. Et voluptatibus ab ut. Quas quam ea et hic.', 'Inactive', '2026-08-15 05:09:42', '2026-08-15 05:09:41', NULL);
INSERT INTO `product_ratings` (`id`, `product_id`, `rating`, `review`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(840, 69, 1, 'Veniam sunt non et et nobis. Eius facere aliquid aut tempora est.', 'Inactive', '2026-08-15 05:09:42', '2026-08-15 05:09:41', NULL),
(841, 69, 4, 'Quo laboriosam sunt fuga perferendis. Omnis repellendus eos eos odit. Quam similique iste eaque totam sit at voluptatem. Ab fugit ipsa facilis molestiae doloribus laboriosam omnis harum.', 'Inactive', '2026-08-15 05:09:42', '2026-08-15 05:09:41', NULL),
(842, 69, 3, 'Et minus quo dolor. Perspiciatis ad eius ipsam reiciendis sed. Consequatur nihil nostrum dolores voluptas accusantium nostrum.', 'Inactive', '2026-08-15 05:09:42', '2026-08-15 05:09:41', NULL),
(843, 69, 2, 'Sed sed dicta assumenda omnis ab. Non autem distinctio distinctio totam quia. Et ex placeat delectus dolor eligendi. Magni alias odit ad dolorem dolorem.', 'Inactive', '2026-08-15 05:09:42', '2026-08-15 05:09:41', NULL),
(844, 69, 5, 'Ut ipsum aut est totam sapiente sit. Blanditiis cum doloribus consequuntur sit. Praesentium quasi rerum illo tempore.', 'Inactive', '2026-08-15 05:09:42', '2026-08-15 05:09:41', NULL),
(845, 70, 1, 'Facere eum aut non eos culpa ea. Aut sed nihil et. Labore quis aut inventore quo.', 'Inactive', '2026-08-15 05:09:42', '2026-08-15 05:09:42', NULL),
(846, 70, 3, 'At facilis accusantium quos rerum. Similique quam est mollitia laboriosam est aperiam dolores harum. Nihil mollitia eaque ut nihil impedit necessitatibus architecto qui.', 'Inactive', '2026-08-15 05:09:42', '2026-08-15 05:09:42', NULL),
(847, 70, 4, 'Fuga rerum quidem aliquam deserunt odit rerum recusandae. Aperiam omnis architecto et rerum inventore ad nostrum. Voluptatem exercitationem voluptas laboriosam.', 'Inactive', '2026-08-15 05:09:42', '2026-08-15 05:09:42', NULL),
(848, 70, 3, 'Cupiditate qui qui molestiae hic neque ut eius. Ut ut explicabo ut deserunt velit fugiat. Voluptas maiores vel itaque aut et vel. Atque ipsa distinctio aspernatur natus cum.', 'Inactive', '2026-08-15 05:09:42', '2026-08-15 05:09:42', NULL),
(849, 70, 2, 'Laudantium laboriosam temporibus culpa officiis sed. Numquam consectetur nam facere.', 'Inactive', '2026-08-15 05:09:42', '2026-08-15 05:09:42', NULL),
(850, 70, 2, 'Reiciendis veritatis tenetur a tempore vero. Qui iusto earum dicta fugiat quo est accusantium. Et qui culpa hic reprehenderit ea autem. Quo ipsam pariatur libero qui quia.', 'Inactive', '2026-08-15 05:09:42', '2026-08-15 05:09:42', NULL),
(851, 70, 2, 'Est repellendus rerum ut unde repellendus dolores. Non odit architecto occaecati rerum at ut. Aut mollitia eum recusandae. Asperiores commodi voluptas fugiat ratione in.', 'Inactive', '2026-08-15 05:09:43', '2026-08-15 05:09:42', NULL),
(852, 70, 4, 'Est aut minima doloribus. Aut distinctio dicta et qui ut vel. Et et qui eum quas sint enim. Dolores ut qui eos saepe odit.', 'Inactive', '2026-08-15 05:09:43', '2026-08-15 05:09:42', NULL),
(853, 71, 3, 'Repellat praesentium quia est aut non saepe sint. Nesciunt sint qui reiciendis vel reiciendis vitae deleniti. Nisi dolorum voluptas aut rerum a sit.', 'Inactive', '2026-08-15 05:09:43', '2026-08-15 05:09:43', NULL),
(854, 71, 3, 'Amet quis ipsam explicabo ut deleniti vitae praesentium. Aliquid quam et asperiores recusandae. Voluptate ut laborum quasi nostrum a.', 'Inactive', '2026-08-15 05:09:43', '2026-08-15 05:09:43', NULL),
(855, 71, 1, 'A minima excepturi magni. Sed fugit aut tempore nostrum quo consequatur.', 'Inactive', '2026-08-15 05:09:43', '2026-08-15 05:09:43', NULL),
(856, 71, 2, 'Magnam et sed veniam id aperiam. Quidem vero error quia dolor. Praesentium nam explicabo quo qui vel id. Numquam unde dolorum ipsa dolorem illo.', 'Inactive', '2026-08-15 05:09:43', '2026-08-15 05:09:43', NULL),
(857, 71, 3, 'Consectetur neque et veritatis unde sit perferendis quia. Placeat quae quae assumenda qui. Autem optio tenetur nemo reprehenderit. Nobis ea non iusto necessitatibus quo non. Et minima debitis atque ut ut repudiandae repellendus.', 'Inactive', '2026-08-15 05:09:43', '2026-08-15 05:09:43', NULL),
(858, 71, 3, 'Animi veniam laudantium placeat error ut quibusdam consequatur. Ex est laborum officiis. Beatae impedit in distinctio consectetur ex.', 'Inactive', '2026-08-15 05:09:43', '2026-08-15 05:09:43', NULL),
(859, 71, 2, 'Omnis ratione est ipsum autem unde ea fuga saepe. Debitis repellat eius distinctio quo aut et. Autem repellendus mollitia laborum aliquid illo. Sed expedita in maiores et. Sapiente ratione optio eius est cumque.', 'Inactive', '2026-08-15 05:09:43', '2026-08-15 05:09:43', NULL),
(860, 71, 3, 'Provident minima qui praesentium quo. Aliquam rerum facilis numquam sed.', 'Inactive', '2026-08-15 05:09:43', '2026-08-15 05:09:43', NULL),
(861, 71, 4, 'Quis voluptatem sunt maxime placeat. Molestias aut et amet neque sunt. Cumque non sed vero qui. Ut sit quam voluptas non. Eum odit rerum aliquam neque animi.', 'Inactive', '2026-08-15 05:09:43', '2026-08-15 05:09:43', NULL),
(862, 71, 5, 'Ut et temporibus quos id quia occaecati. Aut nesciunt sunt nemo dicta nobis. Aperiam beatae perferendis aut totam esse. Labore velit voluptatem voluptate fuga magnam repellat fugiat.', 'Inactive', '2026-08-15 05:09:43', '2026-08-15 05:09:43', NULL),
(863, 71, 1, 'Veritatis facere omnis quas. Ut qui ut voluptas fuga provident. Eligendi et consequatur non ut odit velit. Et possimus eos excepturi ut rerum consequatur eius.', 'Inactive', '2026-08-15 05:09:43', '2026-08-15 05:09:43', NULL),
(864, 71, 3, 'Pariatur sed consequatur aliquid perferendis quia inventore et. Dolores velit consectetur explicabo quaerat perferendis temporibus. Provident aperiam nesciunt perspiciatis quia voluptas modi.', 'Inactive', '2026-08-15 05:09:43', '2026-08-15 05:09:43', NULL),
(865, 71, 3, 'Nisi consequatur rerum soluta dignissimos possimus et. Qui sunt qui quibusdam optio velit. Vitae sed nisi minus corporis quibusdam velit.', 'Inactive', '2026-08-15 05:09:43', '2026-08-15 05:09:43', NULL),
(866, 72, 5, 'Non omnis consequatur qui qui non. Sit nesciunt fugiat maiores voluptatem aut qui ullam. A vel sint aut hic dolore quos molestiae. Qui omnis quia et omnis rerum.', 'Inactive', '2026-08-15 05:09:43', '2026-08-15 05:09:43', NULL),
(867, 72, 2, 'Sed quo alias velit minus iusto. Accusamus eos quia aliquam sequi. Nostrum ut est at nesciunt.', 'Inactive', '2026-08-15 05:09:44', '2026-08-15 05:09:43', NULL),
(868, 72, 1, 'Nesciunt molestias ea quam. Et est accusantium eos nobis assumenda fuga. Iure qui et tempore repellendus. Molestiae et velit tenetur eveniet eius amet.', 'Inactive', '2026-08-15 05:09:44', '2026-08-15 05:09:43', NULL),
(869, 72, 4, 'Qui praesentium est aut voluptas provident. Numquam quod neque dicta veniam ad voluptas rerum. Rerum asperiores totam neque et dolorem praesentium.', 'Inactive', '2026-08-15 05:09:44', '2026-08-15 05:09:43', NULL),
(870, 72, 3, 'Id quas vel ad sequi officiis. Ut culpa nihil eum. Modi ea ut dolores aut non. Tempora ut dolor voluptates sed exercitationem.', 'Inactive', '2026-08-15 05:09:44', '2026-08-15 05:09:43', NULL),
(871, 73, 5, 'At labore sit aliquam sequi. Repudiandae et et porro consequatur aut aut maiores. Sequi sint consequuntur quis voluptatem.', 'Inactive', '2026-08-15 05:09:44', '2026-08-15 05:09:44', NULL),
(872, 73, 1, 'Sapiente nobis commodi modi ea deleniti consequatur. Cupiditate a et sint cupiditate accusantium et. Dolorem ab sint quidem non et.', 'Inactive', '2026-08-15 05:09:44', '2026-08-15 05:09:44', NULL),
(873, 73, 1, 'In labore accusantium error atque cum eos. Autem repellat sunt nemo unde id. Voluptate ut eum molestias nostrum ut laboriosam odio.', 'Inactive', '2026-08-15 05:09:44', '2026-08-15 05:09:44', NULL),
(874, 73, 2, 'Velit similique culpa suscipit voluptatum. Est nam incidunt rerum dolores in molestias qui culpa. Rem totam cum doloremque ex.', 'Inactive', '2026-08-15 05:09:44', '2026-08-15 05:09:44', NULL),
(875, 73, 1, 'Velit deserunt ratione et similique ullam est. Possimus voluptas voluptates asperiores qui sunt voluptatem eius. Laboriosam suscipit reprehenderit dicta rerum enim adipisci tempore. Vero dolor nesciunt nam qui.', 'Inactive', '2026-08-15 05:09:44', '2026-08-15 05:09:44', NULL),
(876, 73, 5, 'Tenetur aut sit perspiciatis maiores aliquid sed reiciendis quae. Soluta qui est consequatur consectetur. Vitae numquam minus deleniti et voluptas consequatur sint ea.', 'Inactive', '2026-08-15 05:09:44', '2026-08-15 05:09:44', NULL),
(877, 74, 1, 'Qui doloremque ut odit voluptatem cum voluptas. Ut harum aut quo. Earum voluptatum laudantium et illo veniam eius. Similique dicta quam velit et consequuntur exercitationem expedita provident.', 'Inactive', '2026-08-15 05:09:44', '2026-08-15 05:09:44', NULL),
(878, 74, 2, 'Eveniet iure voluptate provident quibusdam blanditiis aut incidunt. Rerum eveniet libero dolores quia rerum. Quos et ab eaque quibusdam recusandae quia. Accusamus consequatur id quibusdam.', 'Inactive', '2026-08-15 05:09:44', '2026-08-15 05:09:44', NULL),
(879, 74, 3, 'Possimus suscipit vel quasi cupiditate aliquam. Cumque aut distinctio excepturi rerum ipsam. Possimus et qui maxime ipsam adipisci.', 'Inactive', '2026-08-15 05:09:44', '2026-08-15 05:09:44', NULL),
(880, 74, 1, 'Eos quia repellat impedit ad et eaque. Nihil rerum mollitia natus perspiciatis rerum ad accusantium. Dolore dicta aut voluptatum doloribus quia libero. Repellat perspiciatis ab laborum corporis.', 'Inactive', '2026-08-15 05:09:44', '2026-08-15 05:09:44', NULL),
(881, 74, 1, 'Deleniti facilis perspiciatis dolores voluptate. Nam ducimus fugit ut molestiae nobis sed numquam consequatur.', 'Inactive', '2026-08-15 05:09:45', '2026-08-15 05:09:44', NULL),
(882, 74, 5, 'Et quibusdam a impedit. Deserunt voluptatum ipsa sunt necessitatibus qui. Repudiandae ut quis quo veniam sint. Labore explicabo iure enim laboriosam non. Sunt maiores vel veritatis aspernatur.', 'Inactive', '2026-08-15 05:09:45', '2026-08-15 05:09:44', NULL),
(883, 75, 2, 'Praesentium eum quos voluptas numquam id. Sit eius dolore rerum ducimus explicabo non. Blanditiis sed ullam ea impedit perspiciatis. Quo eos voluptas atque numquam.', 'Inactive', '2026-08-15 05:09:45', '2026-08-15 05:09:45', NULL),
(884, 75, 5, 'Quidem error et ipsa ex illo in aut. Et minima impedit impedit non velit. Est sapiente quia qui mollitia pariatur ad ipsum. Aliquid qui quibusdam quis.', 'Inactive', '2026-08-15 05:09:45', '2026-08-15 05:09:45', NULL),
(885, 75, 1, 'Natus et sit sequi quod ut modi. Voluptas eum incidunt voluptatibus. Minus at soluta exercitationem at ipsa officia.', 'Inactive', '2026-08-15 05:09:45', '2026-08-15 05:09:45', NULL),
(886, 75, 4, 'Voluptate quam vero velit non. Laborum est necessitatibus et animi illo quibusdam est. Itaque ducimus dolores ut dolores repudiandae dignissimos molestiae.', 'Inactive', '2026-08-15 05:09:45', '2026-08-15 05:09:45', NULL),
(887, 75, 4, 'Magnam cum beatae sed consequatur tempora perferendis corrupti. Ut eligendi neque vel exercitationem deserunt. Eaque amet quia temporibus neque in. Doloremque nisi assumenda doloribus.', 'Inactive', '2026-08-15 05:09:45', '2026-08-15 05:09:45', NULL),
(888, 75, 4, 'Eligendi quo eaque et. Natus occaecati laboriosam vel in dicta non vero. Et omnis iusto nam quaerat recusandae quia rerum qui. Tempora quidem sed debitis repudiandae eveniet consequatur quo.', 'Inactive', '2026-08-15 05:09:45', '2026-08-15 05:09:45', NULL),
(889, 75, 5, 'Soluta et excepturi beatae non voluptate magnam molestias non. Fugit commodi perspiciatis magni quisquam quod cupiditate quaerat. Est facilis sequi earum quis. Quo itaque harum quibusdam.', 'Inactive', '2026-08-15 05:09:45', '2026-08-15 05:09:45', NULL),
(890, 75, 5, 'Tempora ut qui esse autem tenetur praesentium pariatur aspernatur. Dolor ut ea consequatur ut dolor blanditiis neque. Aliquam sed tenetur necessitatibus qui praesentium eius et. Amet velit non labore sed et.', 'Inactive', '2026-08-15 05:09:45', '2026-08-15 05:09:45', NULL),
(891, 75, 4, 'Voluptatem ut dignissimos tenetur qui iusto recusandae nesciunt. Eum commodi blanditiis hic ut enim reprehenderit. Animi suscipit soluta reprehenderit doloribus recusandae voluptas vero fuga. Nemo perspiciatis et sed laboriosam recusandae ullam.', 'Inactive', '2026-08-15 05:09:45', '2026-08-15 05:09:45', NULL),
(892, 75, 4, 'Est ratione repellat aut sequi. Voluptatem illum autem ullam tempora accusamus sit sapiente. Error praesentium saepe assumenda praesentium magnam. Eveniet repellat aut vitae soluta voluptas consequatur ex.', 'Inactive', '2026-08-15 05:09:45', '2026-08-15 05:09:45', NULL),
(893, 75, 2, 'Et reprehenderit ipsam nam optio fugiat distinctio. Molestiae quod esse nobis quia ad placeat est. Dicta quos eveniet ea libero tempora perferendis.', 'Inactive', '2026-08-15 05:09:45', '2026-08-15 05:09:45', NULL),
(894, 75, 2, 'Rerum aliquid in in at et quo. Est ea alias atque corporis.', 'Inactive', '2026-08-15 05:09:46', '2026-08-15 05:09:45', NULL),
(895, 75, 4, 'Velit et fuga rerum sed. Tempore error id sed exercitationem. Qui adipisci dolores nisi autem culpa voluptatum quia.', 'Inactive', '2026-08-15 05:09:46', '2026-08-15 05:09:45', NULL),
(896, 75, 1, 'Nihil illo deleniti officiis facere est eaque. Enim sint assumenda consectetur quas et quam nulla. Totam ex doloremque distinctio eum. Et nesciunt et perspiciatis iste.', 'Inactive', '2026-08-15 05:09:46', '2026-08-15 05:09:45', NULL),
(897, 75, 5, 'Qui non tempore consequatur autem et perferendis. Quaerat ipsam harum deserunt iusto saepe dolore occaecati. Impedit voluptatem iste quos nemo est ut. Tenetur porro ut suscipit qui. Quos voluptates ipsa non ea culpa facilis aut sit.', 'Inactive', '2026-08-15 05:09:46', '2026-08-15 05:09:45', NULL),
(898, 75, 3, 'Quo corporis sit iusto tempora. Id libero ratione tenetur rem nihil. Quia doloremque distinctio sit et.', 'Inactive', '2026-08-15 05:09:46', '2026-08-15 05:09:45', NULL),
(899, 76, 4, 'Perspiciatis perferendis nesciunt quis rerum. Et pariatur ex sunt facere officiis ut aut. Cumque est quasi ea debitis optio ea in. Impedit aut nobis voluptas harum.', 'Inactive', '2026-08-15 05:09:46', '2026-08-15 05:09:46', NULL),
(900, 76, 2, 'Dolorum optio optio quia quibusdam. Cumque nobis provident et. Molestias inventore incidunt maxime corporis. Facilis optio aut adipisci impedit magnam aliquam.', 'Inactive', '2026-08-15 05:09:46', '2026-08-15 05:09:46', NULL),
(901, 76, 4, 'Dolorum dolore natus amet enim eum placeat. Est amet praesentium quos placeat unde molestiae qui voluptatem. Iste esse quia doloremque quia eos molestias rerum est.', 'Inactive', '2026-08-15 05:09:46', '2026-08-15 05:09:46', NULL),
(902, 76, 2, 'Hic qui quis voluptatem. Fugiat et aut quo. Explicabo sunt expedita et.', 'Inactive', '2026-08-15 05:09:46', '2026-08-15 05:09:46', NULL),
(903, 76, 1, 'Veritatis quam itaque odit possimus. Sint accusamus nesciunt ipsa provident nemo. Earum nemo accusamus voluptatem et sit. Vitae qui ipsa sit dolorem ut.', 'Inactive', '2026-08-15 05:09:46', '2026-08-15 05:09:46', NULL),
(904, 76, 1, 'Et laborum et ea ut. Error ex natus et molestiae omnis est nisi.', 'Inactive', '2026-08-15 05:09:46', '2026-08-15 05:09:46', NULL),
(905, 76, 3, 'Et nam at eos earum facere consequatur. Occaecati et provident dolores dignissimos voluptatum. Eius ea perferendis aut molestiae sed. Distinctio maxime veniam in ea.', 'Inactive', '2026-08-15 05:09:46', '2026-08-15 05:09:46', NULL),
(906, 77, 1, 'Consequatur fuga commodi accusantium aut quia. Qui odit cum in necessitatibus eum. Aut non quos fugit.', 'Inactive', '2026-08-15 05:09:46', '2026-08-15 05:09:46', NULL),
(907, 77, 3, 'Quae accusamus quia cumque magni est quidem odio. Explicabo dolores quia consequatur veritatis consectetur debitis. Adipisci doloribus pariatur quae impedit. Neque consequatur quia tenetur saepe officia.', 'Inactive', '2026-08-15 05:09:46', '2026-08-15 05:09:46', NULL),
(908, 77, 3, 'Culpa eum quia facilis amet aliquam voluptas. Consequatur et praesentium quae aspernatur quae officia. Velit aut rem id ad quidem sit. Dolorum occaecati numquam ipsam aut veniam ut aut ut.', 'Inactive', '2026-08-15 05:09:47', '2026-08-15 05:09:46', NULL),
(909, 77, 2, 'Quia velit et sequi accusantium est sapiente. Sapiente mollitia ipsa et ea tempora aut. Illo adipisci quo qui omnis et omnis perspiciatis.', 'Inactive', '2026-08-15 05:09:47', '2026-08-15 05:09:46', NULL),
(910, 77, 3, 'Commodi magni pariatur totam amet. Necessitatibus aspernatur vel et qui accusamus molestiae officia.', 'Inactive', '2026-08-15 05:09:47', '2026-08-15 05:09:46', NULL),
(911, 77, 2, 'Ut et in qui ratione quia eum iure debitis. Suscipit qui labore aut. Quia quis corporis omnis non.', 'Inactive', '2026-08-15 05:09:47', '2026-08-15 05:09:46', NULL),
(912, 77, 5, 'Sunt consectetur et minima aut cupiditate consequatur nam vel. Nemo veniam impedit soluta similique minima aut eaque asperiores. Aliquid doloremque et quisquam vero est qui.', 'Inactive', '2026-08-15 05:09:47', '2026-08-15 05:09:46', NULL),
(913, 77, 2, 'Omnis autem explicabo provident id quia minus. Voluptates ipsa fuga aut enim voluptatem magni voluptatem. Eligendi ut in provident possimus et corrupti ipsum. Et ex ipsam fuga iure tempora asperiores est.', 'Inactive', '2026-08-15 05:09:47', '2026-08-15 05:09:46', NULL),
(914, 77, 1, 'Eum praesentium quibusdam neque explicabo quisquam. Ipsum voluptatibus est et consequuntur eligendi. Facere quo repellat exercitationem est. Cumque enim est cumque quidem.', 'Inactive', '2026-08-15 05:09:47', '2026-08-15 05:09:46', NULL),
(915, 77, 2, 'Voluptatem sed soluta labore asperiores. Voluptate eos beatae quis praesentium suscipit explicabo. Aut quas tenetur eligendi alias autem voluptate.', 'Inactive', '2026-08-15 05:09:47', '2026-08-15 05:09:46', NULL),
(916, 77, 1, 'Dolores ratione est aperiam rerum cum repellendus. Ut minima non accusamus ut voluptate error. Quibusdam in et beatae. Consequatur cumque odio dolor inventore.', 'Inactive', '2026-08-15 05:09:47', '2026-08-15 05:09:46', NULL),
(917, 77, 3, 'Dolor ipsum accusamus praesentium ut sed provident. Quas repellat ut eius. Animi voluptates ad corporis quasi ex aliquam.', 'Inactive', '2026-08-15 05:09:47', '2026-08-15 05:09:46', NULL),
(918, 77, 5, 'Laborum quidem saepe quia sunt aut aut sunt quia. Totam aut provident natus quibusdam quod. Dolor sit et quisquam et non explicabo rerum.', 'Inactive', '2026-08-15 05:09:47', '2026-08-15 05:09:46', NULL),
(919, 77, 5, 'Magni qui unde amet recusandae et magni. Fugiat qui accusamus veritatis numquam laudantium voluptatem rerum. Dolor totam minus quo voluptas.', 'Inactive', '2026-08-15 05:09:47', '2026-08-15 05:09:46', NULL),
(920, 77, 1, 'Magnam quis eos soluta cupiditate voluptates aut. Delectus et quisquam nostrum. Ut dolore qui eius autem est et. Maxime dolorum harum quia dolores velit in ut est.', 'Inactive', '2026-08-15 05:09:47', '2026-08-15 05:09:46', NULL),
(921, 77, 1, 'Odio eos ut ab aut laudantium enim eum. Officia sed magni aut in.', 'Inactive', '2026-08-15 05:09:47', '2026-08-15 05:09:46', NULL),
(922, 78, 2, 'Excepturi omnis voluptatem eos assumenda aut totam est. Nulla modi accusantium ut odit tempora molestiae. Sint non voluptas aliquam et.', 'Inactive', '2026-08-15 05:09:48', '2026-08-15 05:09:47', NULL),
(923, 78, 5, 'Aut qui eveniet provident quia dolores. Fugiat libero et minima ipsam asperiores. Non corrupti cumque molestias excepturi minus blanditiis.', 'Inactive', '2026-08-15 05:09:48', '2026-08-15 05:09:47', NULL),
(924, 78, 2, 'Commodi totam id magni illum. Consequuntur quo dolorem mollitia exercitationem. At qui voluptatem occaecati perferendis odio.', 'Inactive', '2026-08-15 05:09:48', '2026-08-15 05:09:47', NULL),
(925, 78, 2, 'Eos est ut blanditiis molestiae. Quisquam tempora est facere sequi officiis adipisci. Adipisci pariatur non qui doloremque aliquam incidunt repudiandae.', 'Inactive', '2026-08-15 05:09:48', '2026-08-15 05:09:47', NULL),
(926, 78, 2, 'Qui illum cupiditate expedita. Neque totam cumque amet facilis ipsum quasi distinctio. Reprehenderit consequuntur fuga quia labore sit consectetur.', 'Inactive', '2026-08-15 05:09:48', '2026-08-15 05:09:47', NULL),
(927, 78, 3, 'Ea eos inventore numquam deserunt. Et ducimus et excepturi enim impedit sit. Libero esse aut ut consequatur est. Sit tempora praesentium quo sunt.', 'Inactive', '2026-08-15 05:09:48', '2026-08-15 05:09:47', NULL),
(928, 78, 4, 'Sit voluptatem voluptatem sint rerum reprehenderit minus non. Magni repellendus rem laudantium et neque. Impedit doloremque et voluptate reiciendis ullam eligendi. Et perspiciatis nihil pariatur minima architecto unde.', 'Inactive', '2026-08-15 05:09:48', '2026-08-15 05:09:47', NULL),
(929, 78, 1, 'Neque cum et et est qui. Eum sit nihil sapiente sed magni non itaque. Eaque molestiae modi architecto. Reprehenderit ut voluptatum non consequatur.', 'Inactive', '2026-08-15 05:09:48', '2026-08-15 05:09:47', NULL),
(930, 78, 2, 'Fugiat et recusandae est nihil quis esse. Reprehenderit quis provident aliquid.', 'Inactive', '2026-08-15 05:09:48', '2026-08-15 05:09:47', NULL),
(931, 78, 1, 'At labore exercitationem voluptas veniam consequatur officiis perferendis. Sint quasi tempore quia totam accusamus minima saepe. Est ullam error natus sunt atque dignissimos.', 'Inactive', '2026-08-15 05:09:48', '2026-08-15 05:09:47', NULL),
(932, 78, 4, 'Optio quasi in commodi saepe ab laborum autem. Facere sapiente adipisci dolores est. Corporis facilis sed ipsam id in id nesciunt.', 'Inactive', '2026-08-15 05:09:48', '2026-08-15 05:09:47', NULL),
(933, 78, 2, 'Et tenetur nulla ut ea sed numquam. Tempora facere consequuntur ipsam. Alias et vitae maxime sequi. Ut soluta iusto aut deserunt qui nesciunt vel.', 'Inactive', '2026-08-15 05:09:48', '2026-08-15 05:09:47', NULL),
(934, 78, 3, 'Nesciunt ex ad doloremque quia suscipit. Ut nihil dolorem quas iusto vero sit.', 'Inactive', '2026-08-15 05:09:48', '2026-08-15 05:09:47', NULL),
(935, 78, 4, 'Eum dolorem ut excepturi molestias ipsum. Eligendi possimus ut voluptates sunt id. Aperiam quo ut esse eum provident.', 'Inactive', '2026-08-15 05:09:48', '2026-08-15 05:09:47', NULL),
(936, 79, 4, 'Earum est sint ducimus sequi ipsa tempore illum est. Et nihil ad aut perferendis.', 'Inactive', '2026-08-15 05:09:49', '2026-08-15 05:09:49', NULL),
(937, 79, 5, 'Id ut inventore ipsam eligendi vitae qui et. Doloremque et quae praesentium aut voluptatem fugit sunt. Ut aut porro ratione pariatur voluptatem. Asperiores nostrum ut voluptatem tempora illum suscipit laboriosam doloremque.', 'Inactive', '2026-08-15 05:09:49', '2026-08-15 05:09:49', NULL),
(938, 79, 5, 'Odit officiis provident repellendus nulla iure sint. Placeat reiciendis quibusdam voluptatem fuga non similique quis. Placeat voluptas odio qui sit mollitia assumenda.', 'Inactive', '2026-08-15 05:09:49', '2026-08-15 05:09:49', NULL),
(939, 79, 5, 'Quam voluptates doloremque sint voluptas qui tempore similique fuga. Pariatur suscipit nobis porro error rerum. Aspernatur sint omnis occaecati atque velit. Rem eos est qui suscipit temporibus quaerat consequatur.', 'Inactive', '2026-08-15 05:09:49', '2026-08-15 05:09:49', NULL),
(940, 79, 5, 'Autem dolore et ipsa non similique. Debitis harum ut voluptas asperiores cum amet. Explicabo mollitia unde repudiandae nemo.', 'Inactive', '2026-08-15 05:09:49', '2026-08-15 05:09:49', NULL),
(941, 79, 3, 'Quas aspernatur vel et sequi incidunt. Voluptas deserunt voluptas et velit adipisci aut harum hic. A esse ab eaque qui minima.', 'Inactive', '2026-08-15 05:09:49', '2026-08-15 05:09:49', NULL),
(942, 79, 3, 'Nesciunt eum assumenda tempora eaque nisi sit. Nihil sit natus nostrum fuga nulla velit. Amet eligendi rerum maiores aliquam. Repudiandae cumque nam sit quae recusandae quia magni.', 'Inactive', '2026-08-15 05:09:49', '2026-08-15 05:09:49', NULL),
(943, 79, 5, 'Asperiores possimus dolores consequatur sunt. Quaerat vel quia et. Et velit aut eligendi at sit similique. Autem nihil magni veritatis alias culpa iusto unde.', 'Inactive', '2026-08-15 05:09:49', '2026-08-15 05:09:49', NULL),
(944, 79, 2, 'Non eius vel a exercitationem nihil esse omnis. Earum necessitatibus sit praesentium nobis. Rerum est at dicta fugit sit. Id velit laudantium ad quam voluptatibus.', 'Inactive', '2026-08-15 05:09:49', '2026-08-15 05:09:49', NULL),
(945, 79, 3, 'Sunt dolore necessitatibus exercitationem vel adipisci voluptatem in voluptas. Voluptate mollitia sint omnis libero et. Similique itaque dolore suscipit fugit.', 'Inactive', '2026-08-15 05:09:50', '2026-08-15 05:09:49', NULL),
(946, 80, 1, 'Sit quis aut eaque optio quo. Dolorem eligendi voluptatem distinctio voluptas nihil quod. Consequatur ducimus aut non earum molestias nesciunt. Modi alias fugit non placeat aperiam nam.', 'Inactive', '2026-08-15 05:09:50', '2026-08-15 05:09:50', NULL),
(947, 80, 1, 'Dolores voluptate non adipisci eum dolorem ad soluta vel. Sed alias veritatis maiores quasi sint. Et eum voluptas saepe placeat eaque. Qui aut vel vitae. Beatae sequi vel fugiat quae aut nobis.', 'Inactive', '2026-08-15 05:09:50', '2026-08-15 05:09:50', NULL),
(948, 80, 1, 'Omnis ut delectus officiis unde. Ut corporis dolore dolorem. Expedita consequatur qui voluptate et rerum cum. Culpa minima quia accusantium nihil quis nisi explicabo. Quos quasi accusantium ipsa omnis ratione.', 'Inactive', '2026-08-15 05:09:50', '2026-08-15 05:09:50', NULL),
(949, 80, 5, 'Quia eveniet delectus voluptate corrupti velit quod. Quisquam et fuga est. Beatae molestiae ut laboriosam eum nostrum.', 'Inactive', '2026-08-15 05:09:50', '2026-08-15 05:09:50', NULL),
(950, 80, 1, 'Eum laboriosam quam ab ut sed. Quas sit omnis minima voluptatem recusandae. Aperiam officiis cum consectetur odio aut rerum quis.', 'Inactive', '2026-08-15 05:09:50', '2026-08-15 05:09:50', NULL),
(951, 80, 3, 'Rerum deserunt numquam officia molestiae ipsa cumque hic nemo. Quidem dolore dolorem omnis iure ad voluptas. Omnis ab adipisci vero sint. Deleniti laudantium magni iusto est consequatur.', 'Inactive', '2026-08-15 05:09:50', '2026-08-15 05:09:50', NULL),
(952, 80, 3, 'Et ut cumque ut sit quibusdam placeat. Sed et aliquam debitis culpa corrupti temporibus quisquam ut. Quia dolorum eius qui facere et id deserunt.', 'Inactive', '2026-08-15 05:09:50', '2026-08-15 05:09:50', NULL),
(953, 81, 1, 'Ipsa sequi ullam culpa neque. Optio et porro et quod expedita voluptatem est. Excepturi velit et sit non ullam earum.', 'Inactive', '2026-08-15 05:09:50', '2026-08-15 05:09:50', NULL),
(954, 81, 3, 'Et ab numquam sit officiis ratione in. Cum non velit omnis fugiat delectus autem. Et voluptas aut itaque est reprehenderit aspernatur.', 'Inactive', '2026-08-15 05:09:50', '2026-08-15 05:09:50', NULL),
(955, 81, 2, 'Sit nisi dolorem tempore est et enim asperiores. Veniam sunt non est. Incidunt perspiciatis vitae recusandae architecto vero eum non provident.', 'Inactive', '2026-08-15 05:09:50', '2026-08-15 05:09:50', NULL),
(956, 81, 1, 'Ut sit amet eveniet autem ut voluptas corrupti repudiandae. Occaecati sint deleniti exercitationem sint. Velit alias quia adipisci. Error ea excepturi placeat nihil. Recusandae et vero nihil aut quidem dolorem.', 'Inactive', '2026-08-15 05:09:50', '2026-08-15 05:09:50', NULL),
(957, 81, 1, 'Aut non dignissimos libero non vero ullam et. Dolores quasi perspiciatis ut doloremque non culpa enim. Et voluptatem eius et.', 'Inactive', '2026-08-15 05:09:50', '2026-08-15 05:09:50', NULL),
(958, 81, 5, 'Maiores est fugiat debitis dicta non non. Illo nemo praesentium quidem ut. Voluptatum explicabo quis labore. Unde expedita assumenda excepturi provident nihil in dolore eos.', 'Inactive', '2026-08-15 05:09:50', '2026-08-15 05:09:50', NULL),
(959, 81, 1, 'Laudantium recusandae officiis expedita fuga officia quas enim officia. Ut velit iure est sapiente. Quae quos accusantium et et ut amet. Aut ut dignissimos rerum aperiam commodi quod.', 'Inactive', '2026-08-15 05:09:50', '2026-08-15 05:09:50', NULL),
(960, 81, 1, 'Sunt culpa neque odit alias et. Voluptatum possimus officiis dolor dolorem. Quia dolore accusantium sunt hic odit ut.', 'Inactive', '2026-08-15 05:09:50', '2026-08-15 05:09:50', NULL),
(961, 81, 2, 'Quibusdam ut cupiditate illum suscipit illo illo. Est earum enim et ut incidunt illum. Occaecati aliquam dicta iste sequi. Doloremque dolore est cum sit inventore cumque accusamus. Et commodi voluptas autem assumenda sed quia.', 'Inactive', '2026-08-15 05:09:50', '2026-08-15 05:09:50', NULL),
(962, 81, 3, 'Accusamus enim et dolor ipsam. Dicta ex delectus ducimus. Nesciunt et sit perspiciatis doloribus modi voluptate nemo. Aut nihil a expedita iusto nostrum fugit omnis laudantium.', 'Inactive', '2026-08-15 05:09:50', '2026-08-15 05:09:50', NULL),
(963, 81, 5, 'Minima tempore repellat aspernatur sunt molestiae mollitia impedit accusantium. Qui earum velit sed.', 'Inactive', '2026-08-15 05:09:51', '2026-08-15 05:09:50', NULL),
(964, 81, 1, 'Est praesentium rem culpa consectetur quis nisi. Qui officiis aut sint debitis aspernatur quibusdam. Cum blanditiis et ipsam laborum quia adipisci. Totam enim ad fuga nihil magnam.', 'Inactive', '2026-08-15 05:09:51', '2026-08-15 05:09:50', NULL),
(965, 81, 5, 'Sed et temporibus vero quod nesciunt. Ut et sit quia reprehenderit blanditiis iusto. Dolorum ipsam ipsum est molestiae. Et numquam voluptas rerum sit harum ut dolorum.', 'Inactive', '2026-08-15 05:09:51', '2026-08-15 05:09:50', NULL),
(966, 81, 2, 'Id incidunt ipsam fugiat vitae et. Corrupti blanditiis eligendi voluptatibus omnis sed delectus. Impedit aut aut et voluptatem et nemo adipisci.', 'Inactive', '2026-08-15 05:09:51', '2026-08-15 05:09:50', NULL),
(967, 81, 1, 'Ut facilis voluptatem sed voluptatum. Ipsum ut minus sint nihil laudantium aliquam.', 'Inactive', '2026-08-15 05:09:51', '2026-08-15 05:09:50', NULL),
(968, 81, 3, 'Dignissimos commodi sint nobis omnis suscipit illo et optio. Debitis quae minima perferendis ut enim qui molestiae. Est autem rerum nisi sit ab ratione eum.', 'Inactive', '2026-08-15 05:09:51', '2026-08-15 05:09:50', NULL),
(969, 82, 3, 'Dolorem voluptas velit nostrum. Quo voluptas quaerat aliquam. Eum est dolorum expedita fuga in distinctio. Maxime inventore libero voluptas reiciendis quisquam consequatur laboriosam delectus.', 'Inactive', '2026-08-15 05:09:51', '2026-08-15 05:09:51', NULL),
(970, 82, 4, 'Ipsa et sit et consequatur. Voluptas cupiditate quia neque perferendis sed. Non aut accusamus et repellendus nostrum dolorem adipisci. Sed rerum perspiciatis quas temporibus magni ipsam.', 'Inactive', '2026-08-15 05:09:51', '2026-08-15 05:09:51', NULL),
(971, 82, 4, 'Aut amet veritatis commodi consectetur. Corporis quidem odit et vitae ex quos. Nesciunt est est et nihil ex.', 'Inactive', '2026-08-15 05:09:51', '2026-08-15 05:09:51', NULL),
(972, 82, 1, 'Laboriosam non qui cupiditate. Harum occaecati iste facere necessitatibus et quod et. Eum voluptas sunt est illum veritatis eius error id. Qui in sint nostrum voluptatem sed excepturi.', 'Inactive', '2026-08-15 05:09:51', '2026-08-15 05:09:51', NULL),
(973, 82, 1, 'Placeat beatae qui omnis reiciendis eveniet esse recusandae. Corrupti ratione beatae molestias est.', 'Inactive', '2026-08-15 05:09:51', '2026-08-15 05:09:51', NULL),
(974, 82, 2, 'Dignissimos enim iste nulla neque. Mollitia non molestias nam sit in tenetur et. Quia dolores nobis aut aut pariatur. Voluptatem ut culpa sequi velit hic sit.', 'Inactive', '2026-08-15 05:09:51', '2026-08-15 05:09:51', NULL),
(975, 82, 1, 'Eos tempore blanditiis et itaque libero id quaerat asperiores. Dolorem quaerat accusantium iusto modi aliquam rerum ut. Molestiae pariatur eius odio est quos architecto qui. Itaque et est excepturi rerum quibusdam.', 'Inactive', '2026-08-15 05:09:51', '2026-08-15 05:09:51', NULL),
(976, 82, 2, 'Eaque aperiam deleniti est ab. Aliquam soluta dicta quis assumenda corrupti quia. Sunt ut quae molestias facere dolor dolorum rerum aut. Voluptates minima reiciendis commodi. Enim non odio sit et qui minima.', 'Inactive', '2026-08-15 05:09:51', '2026-08-15 05:09:51', NULL),
(977, 82, 4, 'Neque fugit provident ut cupiditate modi dolore officia. Rerum accusamus inventore labore quaerat voluptatibus voluptatibus. Facilis voluptatibus aliquam voluptate eum.', 'Inactive', '2026-08-15 05:09:51', '2026-08-15 05:09:51', NULL),
(978, 82, 5, 'Id aut ipsam accusamus sequi praesentium quibusdam possimus. Dolores officia aut omnis fugiat. Minima minima aut quia qui excepturi dolor. Vitae magnam maxime eveniet. Nemo dolores doloribus ullam sint magnam quisquam officiis eius.', 'Inactive', '2026-08-15 05:09:51', '2026-08-15 05:09:51', NULL),
(979, 83, 4, 'Harum voluptas commodi quas nemo et. Rerum reprehenderit harum voluptatem amet odio deleniti. Tenetur possimus laborum et dolores enim aliquid repudiandae.', 'Inactive', '2026-08-15 05:09:51', '2026-08-15 05:09:51', NULL),
(980, 83, 4, 'Voluptas perferendis necessitatibus autem vitae vero repellat ullam. In maxime occaecati ea autem soluta corporis. Veniam voluptas a ea soluta alias illum vel mollitia. Est doloremque natus vel cupiditate.', 'Inactive', '2026-08-15 05:09:51', '2026-08-15 05:09:51', NULL),
(981, 83, 5, 'Maiores aut eos fuga tempora. Est sit exercitationem enim exercitationem. Dolore quibusdam dolor fugiat accusamus tenetur provident. Omnis velit aperiam voluptatem.', 'Inactive', '2026-08-15 05:09:51', '2026-08-15 05:09:51', NULL),
(982, 83, 4, 'Possimus itaque autem rerum. Et culpa dicta vero quas sint voluptas. Harum ad velit rerum mollitia debitis quae. Culpa aut hic reprehenderit velit assumenda laborum.', 'Inactive', '2026-08-15 05:09:51', '2026-08-15 05:09:51', NULL),
(983, 83, 4, 'Dolor tenetur at dolore. Labore expedita nemo provident voluptate. Tenetur quis sed perspiciatis molestiae repudiandae. Aperiam veniam tenetur et dolorem occaecati.', 'Inactive', '2026-08-15 05:09:51', '2026-08-15 05:09:51', NULL),
(984, 83, 1, 'Dicta assumenda porro reprehenderit qui dolores. Id iure sunt quia delectus suscipit nihil eum. Cupiditate a perferendis aut quis sequi eaque eos. Modi nam dolorem facere aut.', 'Inactive', '2026-08-15 05:09:52', '2026-08-15 05:09:51', NULL),
(985, 83, 1, 'Quas molestias adipisci sed ex est accusantium. Expedita quasi reiciendis at quo molestiae eius ab. Enim deleniti impedit eum aliquam sint nemo eaque temporibus. Exercitationem ex aliquam et et assumenda debitis quisquam provident.', 'Inactive', '2026-08-15 05:09:52', '2026-08-15 05:09:51', NULL),
(986, 83, 5, 'Amet et nam aut quaerat temporibus eos voluptate. Eos animi provident aut consequuntur quisquam accusantium. Ex sed aliquid aspernatur quo at id asperiores alias. Odit quo quia rerum. Delectus perspiciatis et impedit sit.', 'Inactive', '2026-08-15 05:09:52', '2026-08-15 05:09:51', NULL),
(987, 83, 1, 'Officia deleniti debitis porro libero. Quibusdam sint quo occaecati voluptates deleniti. Ab veniam nam enim ut voluptas molestias fugiat dolorem. Velit explicabo corrupti quasi.', 'Inactive', '2026-08-15 05:09:52', '2026-08-15 05:09:51', NULL),
(988, 83, 4, 'Rerum itaque vel ut quos consectetur enim. Quibusdam et aut impedit quas. In ullam dolor aut consequatur iusto. Veritatis animi labore enim non unde ab.', 'Inactive', '2026-08-15 05:09:52', '2026-08-15 05:09:51', NULL),
(989, 83, 3, 'Magnam aspernatur quod consequatur quis. Totam placeat consectetur ad.', 'Inactive', '2026-08-15 05:09:52', '2026-08-15 05:09:51', NULL),
(990, 84, 5, 'Labore modi qui vel facere iure error vel saepe. Quia ut iusto molestiae dolore recusandae in. Facere in sed est omnis ducimus illum minima. Quibusdam repudiandae laudantium voluptatem nobis minima est.', 'Inactive', '2026-08-15 05:09:52', '2026-08-15 05:09:52', NULL),
(991, 84, 1, 'Sint dolorum officia dolores sit quia repudiandae non nihil. Qui totam voluptatem beatae qui laboriosam. Itaque eos consequatur ut numquam ut.', 'Inactive', '2026-08-15 05:09:52', '2026-08-15 05:09:52', NULL),
(992, 84, 5, 'Autem et atque nulla dolore ratione officiis reiciendis. Omnis temporibus et quasi optio alias optio qui. Atque praesentium maxime eaque sequi accusantium repellat numquam.', 'Inactive', '2026-08-15 05:09:52', '2026-08-15 05:09:52', NULL),
(993, 84, 3, 'Et impedit quidem illum. Et expedita labore saepe occaecati fuga autem. Et dolor tempore fugit dignissimos aut itaque quia sed. Aut et numquam omnis eaque voluptatem minus.', 'Inactive', '2026-08-15 05:09:52', '2026-08-15 05:09:52', NULL),
(994, 84, 4, 'Officiis quam assumenda non adipisci voluptatem minima. Eos ab incidunt velit dolorum autem tempora. In similique et aut.', 'Inactive', '2026-08-15 05:09:52', '2026-08-15 05:09:52', NULL),
(995, 84, 4, 'Exercitationem quam qui aut vel nihil architecto omnis. Voluptatibus quae quo soluta ipsa. Tempora molestiae rerum perspiciatis sit omnis.', 'Inactive', '2026-08-15 05:09:52', '2026-08-15 05:09:52', NULL),
(996, 85, 3, 'Quisquam ad ipsa esse quae. Architecto nihil qui laborum corrupti iste atque consequatur. Praesentium sit illo quae debitis numquam beatae. Libero explicabo odio ea nostrum.', 'Inactive', '2026-08-15 05:09:52', '2026-08-15 05:09:52', NULL),
(997, 85, 2, 'Suscipit asperiores molestiae accusantium aut. Aut quia numquam aliquid consectetur nihil qui. Tempora omnis molestiae iusto dolorem totam deleniti.', 'Inactive', '2026-08-15 05:09:52', '2026-08-15 05:09:52', NULL),
(998, 85, 5, 'Provident natus occaecati aspernatur eaque ipsa. Illo quibusdam a et provident. Ut aperiam aut ex consequatur. Fugit maxime animi id labore. Qui molestias earum ullam voluptatem ut praesentium itaque perspiciatis.', 'Inactive', '2026-08-15 05:09:52', '2026-08-15 05:09:52', NULL),
(999, 85, 5, 'Ullam odit inventore necessitatibus voluptatem. Quis facere saepe eum similique. Debitis temporibus eos corrupti explicabo error facilis modi repellat. Voluptatum magnam esse tempore fugiat. Error nam asperiores saepe id inventore nostrum.', 'Inactive', '2026-08-15 05:09:52', '2026-08-15 05:09:52', NULL),
(1000, 85, 3, 'Corrupti est architecto debitis et autem. Assumenda voluptatem fuga alias quis. Ad atque commodi dignissimos.', 'Inactive', '2026-08-15 05:09:52', '2026-08-15 05:09:52', NULL),
(1001, 85, 2, 'Non ullam aliquam qui consequatur suscipit. Facilis rerum fugit rerum. Omnis accusantium dolores odio et nobis mollitia. Id tenetur eos perferendis.', 'Inactive', '2026-08-15 05:09:52', '2026-08-15 05:09:52', NULL),
(1002, 85, 2, 'Incidunt eveniet aliquam nobis libero cupiditate magnam est. Enim sint inventore ut. Dicta molestiae qui nemo qui. Commodi itaque maiores ut est odio quia. Rerum ipsam qui ea maiores voluptas.', 'Inactive', '2026-08-15 05:09:52', '2026-08-15 05:09:52', NULL),
(1003, 85, 1, 'Voluptatem non maiores sint illum. Iste tempora ut eveniet voluptas. Qui consequatur ut odio et.', 'Inactive', '2026-08-15 05:09:52', '2026-08-15 05:09:52', NULL),
(1004, 85, 1, 'Magnam reprehenderit ut sed odio omnis atque voluptatem. Inventore dolores minima voluptas nesciunt repellendus labore sed. Voluptatibus doloribus nihil magni. Necessitatibus numquam debitis et voluptatum. Dolores numquam maiores dolore quos reiciendis non accusamus.', 'Inactive', '2026-08-15 05:09:53', '2026-08-15 05:09:52', NULL),
(1005, 85, 5, 'Sed et ut voluptate esse et eum. Quia voluptatem blanditiis reprehenderit vero consequatur a voluptatem. Accusamus harum animi nostrum consequuntur necessitatibus qui molestiae asperiores. Voluptatibus eum fugit porro quas nesciunt sint ad vel.', 'Inactive', '2026-08-15 05:09:53', '2026-08-15 05:09:52', NULL),
(1006, 86, 1, 'Error doloribus similique mollitia qui omnis autem dolor. Illo est dolores at ut dolorem. Qui autem expedita non et. Temporibus est ea ut quo ullam molestiae ea.', 'Inactive', '2026-08-15 05:09:53', '2026-08-15 05:09:53', NULL),
(1007, 86, 1, 'Et beatae aut dolor natus quaerat accusantium autem. Hic dolores quaerat harum natus et. Unde non molestias aut. Quibusdam suscipit reprehenderit consequatur odit magni accusantium.', 'Inactive', '2026-08-15 05:09:53', '2026-08-15 05:09:53', NULL),
(1008, 86, 3, 'Et sunt et natus laudantium quos quidem rerum. Ea quia sed omnis adipisci. Fuga molestiae laborum in laborum quasi aliquid nesciunt est. Ipsum voluptatem ut corrupti. Suscipit qui laboriosam ut in.', 'Inactive', '2026-08-15 05:09:53', '2026-08-15 05:09:53', NULL),
(1009, 86, 3, 'Et fugiat aut ut id alias consequatur. Quidem molestiae harum omnis excepturi id repellat nesciunt. Ea quia quo repudiandae dolor sit cumque qui asperiores. Sapiente dicta deserunt modi sed deleniti. Illum culpa neque officia corrupti quis blanditiis.', 'Inactive', '2026-08-15 05:09:53', '2026-08-15 05:09:53', NULL),
(1010, 86, 5, 'Quidem sit delectus laborum. Sed officia nisi delectus sit minima.', 'Inactive', '2026-08-15 05:09:53', '2026-08-15 05:09:53', NULL),
(1011, 86, 2, 'Eos ipsum dolores in tenetur illum et facilis consectetur. Nihil impedit impedit non fugit ipsam quia corporis. Enim ipsa qui sint mollitia explicabo enim vel sit.', 'Inactive', '2026-08-15 05:09:53', '2026-08-15 05:09:53', NULL),
(1012, 86, 2, 'Iste quis aut et voluptatem facilis alias soluta suscipit. Unde atque sit doloremque at recusandae soluta nihil. Dolor laudantium architecto id dolor velit ut aut. Laboriosam officiis expedita dolorem.', 'Inactive', '2026-08-15 05:09:53', '2026-08-15 05:09:53', NULL),
(1013, 86, 5, 'Deleniti assumenda perspiciatis dolor exercitationem sequi. Voluptas omnis ipsam debitis officia. Nobis dolor sunt ex doloribus aut. Laudantium magnam ut cumque eum aperiam iusto est.', 'Inactive', '2026-08-15 05:09:53', '2026-08-15 05:09:53', NULL),
(1014, 86, 5, 'Et consequatur quia quae cupiditate iusto voluptatibus. Porro necessitatibus qui nobis odio voluptatem voluptates recusandae. Consequatur aliquam architecto eius enim sunt qui.', 'Inactive', '2026-08-15 05:09:53', '2026-08-15 05:09:53', NULL),
(1015, 86, 3, 'Facilis optio accusamus corporis fugiat. Quidem repellat minima error omnis eum dolorem qui. In omnis et in qui assumenda. Cumque et officia consequatur sit.', 'Inactive', '2026-08-15 05:09:53', '2026-08-15 05:09:53', NULL),
(1016, 86, 3, 'Quis autem non odio cupiditate necessitatibus. Magnam rerum sint dolorem. Maiores est harum ea perferendis suscipit enim animi quo. Consectetur qui est dolor dolor.', 'Inactive', '2026-08-15 05:09:53', '2026-08-15 05:09:53', NULL),
(1017, 86, 1, 'Earum molestiae velit cumque esse. Et voluptate qui incidunt voluptas. Error alias quod tenetur voluptate maiores est.', 'Inactive', '2026-08-15 05:09:53', '2026-08-15 05:09:53', NULL),
(1018, 86, 2, 'Eligendi eum illum dolor consequatur qui quasi sit. Nesciunt dicta asperiores temporibus quod. Quisquam ex magnam aut. Libero non consequatur itaque rerum mollitia tenetur iste.', 'Inactive', '2026-08-15 05:09:53', '2026-08-15 05:09:53', NULL),
(1019, 86, 1, 'Velit quod dolorem dolores eius necessitatibus fugit in. Doloremque vitae et odit sint dolores. Omnis explicabo qui suscipit voluptatem magni libero.', 'Inactive', '2026-08-15 05:09:53', '2026-08-15 05:09:53', NULL),
(1020, 86, 2, 'Sit sit accusantium quod reiciendis quis. Aut sequi temporibus nihil mollitia aliquam. Pariatur rem blanditiis nostrum qui. Rerum adipisci et accusantium.', 'Inactive', '2026-08-15 05:09:53', '2026-08-15 05:09:53', NULL),
(1021, 87, 5, 'Dolor iusto dolor aspernatur similique. Reiciendis est libero omnis consectetur rerum nostrum dolor. Aut sequi possimus commodi cumque ut cumque consequatur.', 'Inactive', '2026-08-15 05:09:53', '2026-08-15 05:09:53', NULL),
(1022, 87, 4, 'Qui impedit molestiae veniam molestiae non. Esse cum dolore et voluptas possimus iure adipisci. Totam ea veritatis amet nemo iure laborum asperiores.', 'Inactive', '2026-08-15 05:09:53', '2026-08-15 05:09:53', NULL),
(1023, 87, 2, 'Magni maxime amet cum vitae qui laudantium. Repellat provident labore sit qui. Ipsam et deserunt ipsum et esse modi et. Ratione voluptate in voluptas hic porro necessitatibus tempora laboriosam.', 'Inactive', '2026-08-15 05:09:53', '2026-08-15 05:09:53', NULL),
(1024, 87, 1, 'Officiis debitis unde deserunt odio aut temporibus. Et omnis unde autem perspiciatis occaecati. Nisi quisquam quia aut est.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:53', NULL),
(1025, 87, 4, 'Est numquam dolorem corrupti vel quod aut odit officia. Nam eum ratione eaque. Praesentium eos aliquam nobis adipisci dolorem provident. Reiciendis maxime consectetur ut ullam.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:53', NULL),
(1026, 87, 3, 'Aut sint quas esse corporis quia eaque. Aut qui sit necessitatibus non. Optio et qui neque fugit tenetur. Sunt quia itaque quisquam.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:53', NULL),
(1027, 87, 3, 'Delectus molestias nihil ipsa qui dolore voluptatem voluptates. Exercitationem totam laboriosam incidunt dolores ducimus et necessitatibus provident. Sunt et iste veniam.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:53', NULL),
(1028, 88, 1, 'Quisquam facilis at debitis voluptas. Voluptatem ex quia ut maxime eius labore sit.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:54', NULL),
(1029, 88, 2, 'Provident qui ut libero doloribus. Nesciunt ea voluptatem libero sed aspernatur. Non et ad numquam dignissimos quis.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:54', NULL),
(1030, 88, 5, 'Numquam nulla fugit earum eaque et facere ducimus. Totam at cupiditate dolores vel eos eos.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:54', NULL),
(1031, 88, 1, 'Non et sapiente nemo. Corrupti maxime rerum voluptas sunt aut eaque provident. Laboriosam voluptatem libero amet deserunt facere ab aut. Animi est earum sit velit facilis nemo.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:54', NULL),
(1032, 88, 2, 'Sed qui consectetur magni. Voluptates dolor aut omnis aperiam. Enim sit et placeat odit. Quia dicta repellat beatae magni eius ut laboriosam. Modi perspiciatis ut natus ut iste nemo ex et.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:54', NULL),
(1033, 88, 2, 'Tempora quod doloribus esse. Vel tenetur veniam nesciunt ab et inventore eligendi. Possimus maiores nemo porro ea odit.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:54', NULL),
(1034, 88, 3, 'Quo doloribus culpa ea illum eaque id autem. Cumque fuga voluptas corrupti. Totam non quam eius molestias deleniti nam aspernatur. Occaecati dolor quis sunt voluptas. Exercitationem ut qui aut.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:54', NULL),
(1035, 88, 3, 'Qui fuga alias neque nemo sit fugiat. Praesentium itaque itaque quisquam eaque deleniti autem. Veritatis sit nulla rerum non qui. Cumque beatae consequatur temporibus dolorem quis.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:54', NULL),
(1036, 88, 5, 'Et in quia dolorem quas. Vel unde dolore culpa sit ipsam. Iusto est repellat quidem consequatur nam eum itaque. Illum corporis et qui voluptate ut dolor.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:54', NULL),
(1037, 88, 2, 'Ea ad laudantium quo neque aliquam autem. Est et magnam doloribus veritatis et. Nisi ut et officiis et est reprehenderit. Praesentium recusandae distinctio nesciunt.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:54', NULL),
(1038, 88, 2, 'Alias cupiditate est et quae ut sunt. Nulla atque commodi sed quo quas. Praesentium facilis perspiciatis placeat eligendi. Cum blanditiis beatae ipsa omnis quam deleniti architecto.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:54', NULL),
(1039, 88, 3, 'Aut velit aut atque magni. Iusto officia cum qui. Eum quas quam nesciunt odio id.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:54', NULL),
(1040, 88, 3, 'Soluta temporibus illo exercitationem modi. Quia porro laborum maiores et voluptates quia voluptatum. Ipsum sit ab qui voluptas et.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:54', NULL),
(1041, 88, 1, 'Ex quasi earum cum ut. Quibusdam sed rerum explicabo id rerum voluptas est officiis. Quo repellendus et quam officiis. Et doloremque debitis odit rerum harum deleniti eligendi. Atque sunt aliquam est reprehenderit doloremque.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:54', NULL),
(1042, 88, 2, 'Rerum quia dolores quas animi animi. Neque esse culpa et voluptatum qui nihil architecto. Quia libero sunt nesciunt et autem.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:54', NULL),
(1043, 88, 2, 'Voluptas odio eligendi ratione modi eaque non quia. In unde ipsum quia praesentium numquam ullam sit. Ratione unde et labore aut qui aspernatur illo. Libero quia blanditiis totam ea. Quo facilis quia laborum dolore.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:54', NULL),
(1044, 88, 3, 'Voluptatem fugit excepturi amet sint voluptas. Quia at doloribus quos aut impedit voluptatum. Ab aut quo saepe ex.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:54', NULL),
(1045, 88, 2, 'Enim qui ex eius molestias exercitationem. Voluptas ipsa tempore eum optio quas illo aut sit. Consequatur voluptatem laboriosam et consequatur tempora.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:54', NULL),
(1046, 88, 1, 'Et consectetur molestiae repellendus deserunt nesciunt quod. Ut neque sunt ut molestiae dignissimos. Alias omnis eveniet fugit voluptas saepe rerum.', 'Inactive', '2026-08-15 05:09:54', '2026-08-15 05:09:54', NULL),
(1047, 89, 1, 'Eaque totam dolores omnis fugiat. Reprehenderit facere voluptatibus nihil. Delectus cupiditate dolor non quia. Et deleniti amet incidunt consequatur.', 'Inactive', '2026-08-15 05:09:55', '2026-08-15 05:09:55', NULL),
(1048, 89, 1, 'Nostrum temporibus fuga nobis et aut et voluptatum. Aut est quia assumenda mollitia aspernatur rerum. Velit doloremque fuga ipsum sint corrupti provident. Consectetur aliquam saepe magni est asperiores iusto. Incidunt reprehenderit sapiente voluptatum ut amet a.', 'Inactive', '2026-08-15 05:09:55', '2026-08-15 05:09:55', NULL),
(1049, 89, 4, 'Veniam ut magni dolorem est enim labore. Voluptas dolor accusamus rerum sed provident et. Rerum et sed et eius aut ipsam praesentium.', 'Inactive', '2026-08-15 05:09:55', '2026-08-15 05:09:55', NULL),
(1050, 89, 1, 'Iure eveniet est voluptatum ratione eligendi minus cupiditate. A harum sit veritatis facilis vel in neque. Facere incidunt quo fuga soluta officia rem quod.', 'Inactive', '2026-08-15 05:09:55', '2026-08-15 05:09:55', NULL);
INSERT INTO `product_ratings` (`id`, `product_id`, `rating`, `review`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1051, 89, 3, 'Dignissimos nihil at blanditiis voluptatibus. Commodi ut suscipit rerum beatae. Alias ut non officiis sed quisquam. Aliquid fuga autem molestiae.', 'Inactive', '2026-08-15 05:09:55', '2026-08-15 05:09:55', NULL),
(1052, 89, 2, 'Sunt ratione iste quia nulla nisi enim. Iusto voluptas hic dolor quam. Aspernatur saepe id praesentium error quia et dolorum aperiam. Natus sit soluta velit molestias architecto debitis.', 'Inactive', '2026-08-15 05:09:55', '2026-08-15 05:09:55', NULL),
(1053, 89, 5, 'Distinctio sequi ullam praesentium. Rem aut reprehenderit quia autem debitis inventore nisi accusamus. Quod magnam eius delectus sunt dolor.', 'Inactive', '2026-08-15 05:09:55', '2026-08-15 05:09:55', NULL),
(1054, 89, 1, 'Rem aut voluptas dicta illum cupiditate nobis unde. Quis minima eligendi eum quo. Repudiandae voluptatem consequatur eius exercitationem. Incidunt velit voluptatem perspiciatis voluptas aut quasi.', 'Inactive', '2026-08-15 05:09:55', '2026-08-15 05:09:55', NULL),
(1055, 89, 5, 'Doloremque corporis tenetur qui repudiandae unde ipsa. Inventore distinctio rerum ab alias non consequatur nam. Consequuntur enim et minus et earum et eaque. Quibusdam ut similique ut rem et.', 'Inactive', '2026-08-15 05:09:55', '2026-08-15 05:09:55', NULL),
(1056, 89, 2, 'Quam praesentium ipsa ipsa ut rem cupiditate error. Voluptatem provident et aspernatur voluptatem est cum sit. Perspiciatis laborum in nobis fuga. Fuga vel minima qui neque nobis harum neque.', 'Inactive', '2026-08-15 05:09:55', '2026-08-15 05:09:55', NULL),
(1057, 89, 3, 'Error distinctio vel dicta adipisci sapiente eos et. Est dicta dolorem consequatur iste accusantium perspiciatis. Et rerum ex itaque. Sit aliquid sit quia velit laboriosam quae dolorem.', 'Inactive', '2026-08-15 05:09:55', '2026-08-15 05:09:55', NULL),
(1058, 89, 5, 'Ab aut est commodi. Sapiente accusamus ut vero quidem est similique beatae. Provident commodi et minus exercitationem.', 'Inactive', '2026-08-15 05:09:55', '2026-08-15 05:09:55', NULL),
(1059, 89, 1, 'Distinctio voluptas dolore sit cum minima ab. Quisquam in consequuntur veritatis voluptatem molestias voluptate natus. Incidunt magnam tenetur sit nihil deserunt dignissimos aut. Quasi porro voluptatibus accusantium illo blanditiis itaque non.', 'Inactive', '2026-08-15 05:09:55', '2026-08-15 05:09:55', NULL),
(1060, 89, 3, 'Qui ut sit ipsam itaque dolorum cumque reiciendis sunt. Magni et veniam ut pariatur labore dolores excepturi. Et voluptas quidem eius ab. Accusantium omnis repudiandae facilis est.', 'Inactive', '2026-08-15 05:09:55', '2026-08-15 05:09:55', NULL),
(1061, 89, 1, 'Architecto quo non beatae in aut. Et molestiae possimus adipisci cumque non reprehenderit. In sint corrupti id aliquid in saepe qui.', 'Inactive', '2026-08-15 05:09:55', '2026-08-15 05:09:55', NULL),
(1062, 89, 5, 'Id nulla est nam debitis nihil sequi esse eius. Tempore laboriosam similique est. Sit exercitationem reiciendis odio quibusdam ullam adipisci occaecati.', 'Inactive', '2026-08-15 05:09:55', '2026-08-15 05:09:55', NULL),
(1063, 89, 2, 'Laudantium modi quasi dolores illo laboriosam quaerat sit. Eveniet id corporis omnis voluptatem placeat aut.', 'Inactive', '2026-08-15 05:09:55', '2026-08-15 05:09:55', NULL),
(1064, 89, 3, 'Eveniet iusto quia pariatur reprehenderit quo officiis nulla. Id incidunt esse tempore sit et ea voluptatem.', 'Inactive', '2026-08-15 05:09:55', '2026-08-15 05:09:55', NULL),
(1065, 89, 3, 'Commodi consequatur vel voluptas consectetur et adipisci sit. Ut facilis ut voluptatem non sed. Et saepe dolores ea minima natus nisi eum. Harum adipisci rerum deleniti officia et.', 'Inactive', '2026-08-15 05:09:55', '2026-08-15 05:09:55', NULL),
(1066, 90, 1, 'Voluptas vel reiciendis dolores amet voluptatem ipsa cupiditate. Et nam est est consequatur. Non reiciendis optio odio et sit amet eum.', 'Inactive', '2026-08-15 05:09:56', '2026-08-15 05:09:55', NULL),
(1067, 90, 4, 'Animi commodi illo possimus officia reprehenderit adipisci. Animi quas neque ut libero voluptatem inventore temporibus. Rem doloremque dolores ea illo nam. Doloremque velit quod suscipit cupiditate rerum in. Aut et consequatur similique dolorum velit.', 'Inactive', '2026-08-15 05:09:56', '2026-08-15 05:09:55', NULL),
(1068, 90, 3, 'Autem illo laboriosam ab ut accusamus illum eos. Veritatis ex excepturi nihil temporibus sunt sapiente. Et aperiam natus quis quia facere.', 'Inactive', '2026-08-15 05:09:56', '2026-08-15 05:09:55', NULL),
(1069, 90, 4, 'Vel deleniti voluptate quia quod veniam explicabo. Ipsam accusamus molestiae voluptate velit sit voluptatem quod molestiae. Minima consequatur voluptate incidunt in nemo magnam.', 'Inactive', '2026-08-15 05:09:56', '2026-08-15 05:09:55', NULL),
(1070, 90, 5, 'Dolor qui animi qui itaque sunt inventore. Qui doloremque quisquam quasi omnis nemo neque vel impedit. Et omnis nam doloremque est labore sapiente.', 'Inactive', '2026-08-15 05:09:56', '2026-08-15 05:09:56', NULL),
(1071, 90, 5, 'Voluptatem est eum possimus fuga quo. Iure dicta quibusdam et voluptatem voluptatem eum. Vitae molestiae aut ut. Sit provident hic blanditiis libero ab veniam consequuntur numquam.', 'Inactive', '2026-08-15 05:09:56', '2026-08-15 05:09:56', NULL),
(1072, 90, 4, 'Perferendis inventore qui distinctio quia voluptatem amet sit. Molestiae impedit ipsa velit eos accusantium laborum. Quis id voluptatibus reprehenderit assumenda. Ad et vel et consequatur sint.', 'Inactive', '2026-08-15 05:09:56', '2026-08-15 05:09:56', NULL),
(1073, 90, 2, 'Cumque totam beatae perspiciatis sed alias aut praesentium. Voluptas deserunt aperiam vitae quasi provident aliquam dolores. Possimus quasi vel ut et aut. In nihil et id ad minus dolores.', 'Inactive', '2026-08-15 05:09:56', '2026-08-15 05:09:56', NULL),
(1074, 91, 5, 'Odit culpa accusantium quo consequatur. Deserunt quis fuga perspiciatis omnis dolores consectetur rerum. Quia non eius sit impedit quia facere sint.', 'Inactive', '2026-08-15 05:09:56', '2026-08-15 05:09:56', NULL),
(1075, 91, 3, 'Sunt sapiente iusto quaerat neque molestiae. Sed quisquam illum sunt voluptas. Corporis maxime unde cupiditate dignissimos voluptate ut.', 'Inactive', '2026-08-15 05:09:56', '2026-08-15 05:09:56', NULL),
(1076, 91, 4, 'At similique blanditiis molestiae consequatur architecto dolor corporis dolores. Veniam quia voluptatum totam eum. Sint saepe minima rerum in.', 'Inactive', '2026-08-15 05:09:56', '2026-08-15 05:09:56', NULL),
(1077, 91, 2, 'Odio et magni similique illum vitae nulla. Suscipit corrupti sit ipsam. Distinctio eos atque numquam beatae aut eveniet. Tenetur ut saepe facere sit et magnam aut.', 'Inactive', '2026-08-15 05:09:56', '2026-08-15 05:09:56', NULL),
(1078, 91, 4, 'Aspernatur at ducimus nihil sapiente dolor dolor aut eaque. Qui odio quo nisi ullam sint. Atque nulla facilis ad molestias accusantium. Provident veniam tenetur rerum explicabo rerum.', 'Inactive', '2026-08-15 05:09:56', '2026-08-15 05:09:56', NULL),
(1079, 91, 1, 'Et asperiores earum reiciendis eum earum eum. Vero natus id fugiat iure. Amet molestiae aut aperiam perferendis omnis.', 'Inactive', '2026-08-15 05:09:56', '2026-08-15 05:09:56', NULL),
(1080, 91, 1, 'Dolore magnam blanditiis et veritatis. A quia itaque aspernatur sint sint consectetur dicta et. Iure sint quibusdam sed sint quisquam temporibus. Omnis ut non dignissimos eum consectetur voluptas hic.', 'Inactive', '2026-08-15 05:09:56', '2026-08-15 05:09:56', NULL),
(1081, 91, 1, 'Voluptatem qui quod culpa perspiciatis aliquid sequi. Repellat rerum et nobis maiores nulla aliquam. Placeat rerum quo cumque omnis quibusdam assumenda facere ratione. Unde et eligendi voluptatum eos consequatur.', 'Inactive', '2026-08-15 05:09:56', '2026-08-15 05:09:56', NULL),
(1082, 91, 1, 'Maiores quidem quaerat enim occaecati quasi sed. Temporibus tempora nulla laudantium quia minima aut a. Est quia provident veniam reiciendis magnam. Qui magnam dolor quo aut adipisci. Necessitatibus qui exercitationem et vero tempora ut.', 'Inactive', '2026-08-15 05:09:56', '2026-08-15 05:09:56', NULL),
(1083, 91, 4, 'Odit omnis qui aut aperiam praesentium et. Dolor possimus voluptatem eos nam est facere. Expedita tempora saepe reiciendis asperiores.', 'Inactive', '2026-08-15 05:09:57', '2026-08-15 05:09:56', NULL),
(1084, 91, 3, 'Laudantium eligendi sapiente quo necessitatibus laboriosam quaerat. Et sint voluptas illo et omnis ratione fugiat deleniti. Ex tenetur earum alias.', 'Inactive', '2026-08-15 05:09:57', '2026-08-15 05:09:56', NULL),
(1085, 91, 3, 'Magnam molestiae repellat quam repellat. Est possimus quod repellendus est velit perferendis. Quasi impedit dicta eum nisi delectus. Vel dicta ducimus saepe repudiandae error labore.', 'Inactive', '2026-08-15 05:09:57', '2026-08-15 05:09:56', NULL),
(1086, 92, 3, 'Perferendis illum vitae praesentium harum. Vero quia voluptatem et temporibus possimus voluptates. Odit nam perspiciatis aspernatur ad maiores et.', 'Inactive', '2026-08-15 05:09:57', '2026-08-15 05:09:57', NULL),
(1087, 92, 4, 'Est ut veniam inventore. Quibusdam reiciendis sapiente illo. Ut qui aut quidem similique. Sapiente beatae enim quam voluptas inventore. Cum et sint officia cupiditate neque deserunt.', 'Inactive', '2026-08-15 05:09:57', '2026-08-15 05:09:57', NULL),
(1088, 92, 1, 'Assumenda voluptatum provident explicabo. Magnam omnis perspiciatis molestiae eius porro ullam. Eveniet voluptas dolor nostrum voluptas. Voluptate numquam quibusdam est enim quibusdam.', 'Inactive', '2026-08-15 05:09:57', '2026-08-15 05:09:57', NULL),
(1089, 92, 4, 'Qui maiores et sit et aut. Consequatur odit dolorem quae veniam doloribus alias unde. Tempora dolore rerum et tempore. Culpa dolorum voluptatem ducimus perspiciatis quia at qui inventore.', 'Inactive', '2026-08-15 05:09:57', '2026-08-15 05:09:57', NULL),
(1090, 92, 3, 'Soluta vitae in hic sit inventore dicta. Iusto non doloremque id dolorem voluptates fugit unde. Corrupti animi velit pariatur praesentium. Dolore ut voluptates tempore commodi rerum.', 'Inactive', '2026-08-15 05:09:57', '2026-08-15 05:09:57', NULL),
(1091, 92, 4, 'Provident quia voluptate repudiandae unde expedita voluptatem. Autem autem aspernatur eos dolor repellat consequatur mollitia. Quisquam explicabo molestias magnam ratione.', 'Inactive', '2026-08-15 05:09:57', '2026-08-15 05:09:57', NULL),
(1092, 92, 4, 'Iste nesciunt aperiam ipsam enim molestiae aut. Ad saepe veniam corporis aut velit rerum. Sit dicta autem modi nostrum impedit magnam. Minima a eligendi nihil magni non placeat modi cum.', 'Inactive', '2026-08-15 05:09:57', '2026-08-15 05:09:57', NULL),
(1093, 92, 5, 'Aut quos aspernatur quod voluptas quia. Sit rerum asperiores est enim. Nobis minus omnis est ut. Ut et vero voluptate doloribus alias. Molestiae quae quis commodi quia.', 'Inactive', '2026-08-15 05:09:57', '2026-08-15 05:09:57', NULL),
(1094, 92, 4, 'Officia exercitationem et et natus et. Eveniet repellat voluptas minima deleniti amet fugit. Suscipit quia et qui omnis dolores nobis numquam dolores. Velit ab necessitatibus quos neque.', 'Inactive', '2026-08-15 05:09:57', '2026-08-15 05:09:57', NULL),
(1095, 92, 4, 'Natus laudantium rerum ex. Magnam officiis suscipit et corrupti. Quia et vel est quas. Autem dolorum repellendus numquam id nihil deleniti.', 'Inactive', '2026-08-15 05:09:57', '2026-08-15 05:09:57', NULL),
(1096, 92, 2, 'Voluptas eaque id nam iste inventore accusantium nesciunt. Eveniet veritatis saepe commodi sit culpa asperiores. Dolorem quia enim quasi. Rerum ut tenetur consequatur delectus. Minus nihil eveniet voluptatem distinctio quaerat.', 'Inactive', '2026-08-15 05:09:57', '2026-08-15 05:09:57', NULL),
(1097, 92, 4, 'Repellendus quia optio quae voluptate fugit deleniti. Blanditiis rerum dolorem est reprehenderit sapiente odio. Delectus optio eligendi quam nihil ipsum soluta. Sit officiis perferendis tempora sint. Ex voluptate fugiat et voluptatem tempore.', 'Inactive', '2026-08-15 05:09:57', '2026-08-15 05:09:57', NULL),
(1098, 92, 1, 'Veritatis ut non sed est. Et et optio facilis eveniet provident laboriosam alias. Nobis numquam consequatur minima sequi earum ut.', 'Inactive', '2026-08-15 05:09:57', '2026-08-15 05:09:57', NULL),
(1099, 92, 5, 'Nesciunt reprehenderit dolores sequi qui aut dolorum. Mollitia nihil sapiente at maiores et exercitationem. Veniam sit facere suscipit totam laudantium molestiae ea.', 'Inactive', '2026-08-15 05:09:57', '2026-08-15 05:09:57', NULL),
(1100, 92, 1, 'Id officiis officia ducimus et qui sit. Vero ut voluptates quidem. Doloremque sed totam dolores et esse temporibus.', 'Inactive', '2026-08-15 05:09:58', '2026-08-15 05:09:57', NULL),
(1101, 92, 5, 'Sunt nihil doloremque itaque vitae voluptas et. Accusantium dolor aut totam aut deleniti praesentium commodi. Praesentium illum praesentium rerum rerum. Sit inventore soluta optio veritatis ipsa cum.', 'Inactive', '2026-08-15 05:09:58', '2026-08-15 05:09:57', NULL),
(1102, 93, 2, 'Iste ea repellat delectus sit est. Architecto aliquam autem maiores cupiditate dolorem ut.', 'Inactive', '2026-08-15 05:09:58', '2026-08-15 05:09:58', NULL),
(1103, 93, 5, 'Expedita iste vel deleniti occaecati. Et impedit saepe et sit nam nesciunt eum.', 'Inactive', '2026-08-15 05:09:58', '2026-08-15 05:09:58', NULL),
(1104, 93, 1, 'Provident in magnam quae illum. Dolore placeat quis quae quia qui sint facilis. Enim est eum aliquid nulla molestiae ex.', 'Inactive', '2026-08-15 05:09:58', '2026-08-15 05:09:58', NULL),
(1105, 93, 4, 'Ut deserunt sint praesentium harum ea. Labore sed mollitia deserunt. Aut perspiciatis rerum qui ut ut pariatur. Quidem blanditiis mollitia est aut sit perspiciatis est debitis.', 'Inactive', '2026-08-15 05:09:58', '2026-08-15 05:09:58', NULL),
(1106, 93, 3, 'Nulla cum nihil at nemo sunt. Suscipit aut est et ut dolorum ad dolore. Facere sit quae tempore tempore magnam quibusdam odio nihil.', 'Inactive', '2026-08-15 05:09:58', '2026-08-15 05:09:58', NULL),
(1107, 93, 3, 'Velit illum est deserunt qui vel. Quod sit ipsa voluptas sit quisquam. Magnam dolore et qui est dolor.', 'Inactive', '2026-08-15 05:09:58', '2026-08-15 05:09:58', NULL),
(1108, 93, 1, 'Totam deleniti ea culpa corrupti deleniti earum tempore recusandae. Tempora dolorum possimus et voluptatem est vel. Reiciendis maiores voluptate deleniti quisquam praesentium quos nobis occaecati.', 'Inactive', '2026-08-15 05:09:58', '2026-08-15 05:09:58', NULL),
(1109, 93, 2, 'Et numquam expedita dolorem rerum et. Quia sunt fuga sunt minima autem doloribus beatae. Repellendus voluptatibus libero sed omnis non est officiis.', 'Inactive', '2026-08-15 05:09:58', '2026-08-15 05:09:58', NULL),
(1110, 93, 4, 'Asperiores sit commodi tempore eum earum voluptas. Laudantium optio iusto mollitia. Magnam nostrum sunt illo.', 'Inactive', '2026-08-15 05:09:58', '2026-08-15 05:09:58', NULL),
(1111, 93, 3, 'Quia qui et accusamus autem quia repellat. Enim ipsum quam omnis vitae. Eius id explicabo quibusdam corporis pariatur sunt. Fugit sit et nam repudiandae excepturi.', 'Inactive', '2026-08-15 05:09:58', '2026-08-15 05:09:58', NULL),
(1112, 94, 5, 'Perspiciatis et quidem atque perferendis modi. Saepe quod eveniet ut ut culpa deserunt.', 'Inactive', '2026-08-15 05:09:58', '2026-08-15 05:09:58', NULL),
(1113, 94, 4, 'Rem sed voluptas aspernatur laborum ratione. Voluptatem et cum quo fuga corporis reiciendis itaque. Blanditiis aut aut voluptatem dolorem. Numquam omnis dolor a accusantium ea.', 'Inactive', '2026-08-15 05:09:58', '2026-08-15 05:09:58', NULL),
(1114, 94, 2, 'Error corrupti sed aliquam vitae eaque. Voluptatem molestias laudantium porro. Delectus dolorum dolores nulla dolores autem.', 'Inactive', '2026-08-15 05:09:58', '2026-08-15 05:09:58', NULL),
(1115, 94, 2, 'Laborum ipsa iure commodi at quis dolore. Est quo iure et. Fugiat aliquid non laborum.', 'Inactive', '2026-08-15 05:09:58', '2026-08-15 05:09:58', NULL),
(1116, 94, 2, 'Rerum aperiam necessitatibus vel culpa enim autem. Magnam alias sed quaerat dolore natus autem nobis quidem. Quo in in eligendi.', 'Inactive', '2026-08-15 05:09:58', '2026-08-15 05:09:58', NULL),
(1117, 95, 2, 'Non temporibus error vel. Ut et quisquam iusto pariatur aspernatur dolorem. Facere deleniti maiores temporibus. Quae quis amet et beatae ut voluptates architecto consectetur.', 'Inactive', '2026-08-15 05:09:58', '2026-08-15 05:09:58', NULL),
(1118, 95, 1, 'Numquam nisi possimus animi commodi repellendus temporibus et. Voluptatum consequatur tenetur ut quia delectus. Magni et autem corporis quis. Qui sed tempora iste officia dolorem dolores quasi voluptas.', 'Inactive', '2026-08-15 05:09:58', '2026-08-15 05:09:58', NULL),
(1119, 95, 4, 'Quo vel iste rerum eveniet fugit et. Ab voluptatem voluptatem enim culpa delectus voluptatibus quo ut.', 'Inactive', '2026-08-15 05:09:59', '2026-08-15 05:09:58', NULL),
(1120, 95, 5, 'Hic vero quia et corporis neque voluptas est voluptas. Sint atque ducimus nostrum. Velit veritatis voluptatem saepe necessitatibus ipsa rerum commodi. Quis ut aut fuga dolorem impedit optio eos laborum.', 'Inactive', '2026-08-15 05:09:59', '2026-08-15 05:09:58', NULL),
(1121, 95, 5, 'Qui eum aut consectetur facere et magnam dolorum. Rerum esse corporis eius blanditiis reiciendis ducimus dolores. Illum tenetur libero aut qui. Cupiditate quasi vel nisi delectus.', 'Inactive', '2026-08-15 05:09:59', '2026-08-15 05:09:58', NULL),
(1122, 95, 1, 'Consequatur eveniet nulla facere explicabo maiores at. Excepturi possimus nam occaecati eos harum sed veniam.', 'Inactive', '2026-08-15 05:09:59', '2026-08-15 05:09:58', NULL),
(1123, 95, 5, 'Temporibus molestias ex modi maxime quas ratione. Unde non inventore nostrum itaque similique. Est impedit sunt esse autem earum.', 'Inactive', '2026-08-15 05:09:59', '2026-08-15 05:09:58', NULL),
(1124, 95, 4, 'Illo cum repellendus tenetur dolores. Ut eligendi qui deserunt repellendus. Aperiam modi praesentium sunt dolor culpa maxime. Placeat animi ipsum ut ab sunt.', 'Inactive', '2026-08-15 05:09:59', '2026-08-15 05:09:58', NULL),
(1125, 95, 1, 'Est et temporibus repellat eum excepturi. Doloremque repellat officiis nesciunt explicabo harum fuga. Odit excepturi reiciendis quas tempora perferendis natus. Dolorum ipsa ut delectus deleniti.', 'Inactive', '2026-08-15 05:09:59', '2026-08-15 05:09:58', NULL),
(1126, 96, 5, 'Odio quas numquam quam voluptas pariatur. Quae sequi sequi similique nemo est sed aut consequatur. Necessitatibus consectetur officia expedita. Quo voluptatum neque dignissimos praesentium consequatur adipisci debitis.', 'Inactive', '2026-08-15 05:09:59', '2026-08-15 05:09:59', NULL),
(1127, 96, 5, 'Temporibus dicta optio mollitia explicabo minus officiis. Numquam id dolorem culpa et ex qui voluptas beatae.', 'Inactive', '2026-08-15 05:09:59', '2026-08-15 05:09:59', NULL),
(1128, 96, 5, 'Eius mollitia ad exercitationem tenetur aut. Delectus asperiores quibusdam maiores in ratione. Qui nisi quae maiores tempora. Quia excepturi maiores mollitia quae.', 'Inactive', '2026-08-15 05:09:59', '2026-08-15 05:09:59', NULL),
(1129, 96, 1, 'Consequuntur deserunt nemo et qui officiis sit vitae. Eaque aut hic magni repudiandae voluptates amet. Voluptatibus laboriosam similique iste impedit architecto illo cumque. Et ut unde laborum dolores libero.', 'Inactive', '2026-08-15 05:09:59', '2026-08-15 05:09:59', NULL),
(1130, 96, 2, 'Minima eius ea qui natus aspernatur. Molestias facere impedit adipisci laudantium consectetur. Voluptas numquam iure corrupti architecto fuga iusto. Et consectetur sint est nisi sunt consectetur deleniti. Optio velit dolor quos dolorum consequuntur officia nihil autem.', 'Inactive', '2026-08-15 05:09:59', '2026-08-15 05:09:59', NULL),
(1131, 96, 3, 'Voluptas et aut voluptas et. Laboriosam ea molestiae quibusdam. Ad velit distinctio omnis minima possimus animi ut ut. Nostrum dolorem eius sunt est. Soluta veritatis consequatur provident quam fugit.', 'Inactive', '2026-08-15 05:09:59', '2026-08-15 05:09:59', NULL),
(1132, 96, 4, 'Dolores corrupti consequuntur et eaque. Enim molestias velit cum possimus. Perferendis sint dignissimos nihil incidunt quam iusto.', 'Inactive', '2026-08-15 05:09:59', '2026-08-15 05:09:59', NULL),
(1133, 96, 3, 'Quia quis eaque laborum. Et et commodi impedit labore ullam. Suscipit sint voluptates incidunt non harum. Enim voluptas consequatur sed quia cupiditate.', 'Inactive', '2026-08-15 05:09:59', '2026-08-15 05:09:59', NULL),
(1134, 96, 3, 'Suscipit et sint doloremque earum. Iure non quasi reiciendis veniam vel. Eaque sunt similique nesciunt sint nisi placeat vitae. Magnam alias consequuntur incidunt nisi nulla aut aut in.', 'Inactive', '2026-08-15 05:09:59', '2026-08-15 05:09:59', NULL),
(1135, 97, 4, 'Beatae autem reprehenderit numquam consequatur reiciendis facilis. Totam qui repellendus ea et. Culpa temporibus natus est sunt doloremque.', 'Inactive', '2026-08-15 05:09:59', '2026-08-15 05:09:59', NULL),
(1136, 97, 3, 'Ipsa molestias consequatur omnis quas labore iure impedit. Quisquam et repellendus quos ratione. Saepe impedit minus commodi sit.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:09:59', NULL),
(1137, 97, 1, 'Sint et sequi cum corrupti cupiditate sed et. Nulla corrupti sint ut sequi doloremque ut. Explicabo sint sit nobis est ducimus. Reiciendis omnis voluptas dicta quia officiis.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:09:59', NULL),
(1138, 97, 3, 'Ad itaque amet est nisi et. Harum quis et eum et tempora. Quo dignissimos minima accusamus modi optio expedita tempore et.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:09:59', NULL),
(1139, 97, 2, 'Ullam velit laboriosam quia perferendis. Aliquid hic earum occaecati repellat sequi reprehenderit. Accusamus ipsam consequatur quia doloribus dolore hic porro aliquid. Beatae sint dolorum perspiciatis voluptatum aut et quos.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:09:59', NULL),
(1140, 97, 4, 'Ut nisi consequuntur doloribus velit. Ut fugit vel aperiam hic. Ipsum perspiciatis repellendus in iure ad quod excepturi.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:09:59', NULL),
(1141, 97, 2, 'Neque numquam aspernatur labore magnam ab laboriosam magni est. Soluta ut quidem fuga dignissimos voluptatum blanditiis. Sit asperiores et non tenetur.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:09:59', NULL),
(1142, 97, 1, 'Quod qui et vel. Fugiat reprehenderit natus illum excepturi eligendi ducimus sit facere.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:09:59', NULL),
(1143, 97, 1, 'Dolor et distinctio atque maxime. Natus in iure enim officia id. Corrupti quidem quia odio non aut iste quia.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:09:59', NULL),
(1144, 97, 5, 'Sint blanditiis ipsa ut laborum et deleniti laborum. Doloribus voluptas fugiat ratione quis eum consectetur. Ratione ducimus commodi culpa et aut quisquam impedit.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:09:59', NULL),
(1145, 97, 3, 'Ipsa dolores architecto modi ut non error. Fugiat ea laudantium aut quaerat quas ipsam nostrum ut. Aliquid nisi eum minus. Sit velit dolorum numquam corporis architecto.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:09:59', NULL),
(1146, 97, 1, 'Facere exercitationem aspernatur quae nemo qui quia nulla. Sunt dignissimos id odit quaerat excepturi aliquid eum qui. Non asperiores tempore est rem ut. Rem enim ipsum et ratione enim iste.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:09:59', NULL),
(1147, 97, 4, 'Ducimus quibusdam et eligendi impedit aut molestiae. Voluptatem cum ut animi sint ad consequatur ullam voluptatem. Omnis sunt quidem suscipit est libero et corrupti. Ut a qui corporis sed similique.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:09:59', NULL),
(1148, 97, 4, 'Corrupti quia vel enim quia aspernatur. Molestiae nostrum voluptates illum veniam. Dolorum odit commodi aut ut dolores. Et doloremque inventore quasi.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:09:59', NULL),
(1149, 98, 4, 'Facere sit voluptatem explicabo totam qui deserunt tempora. Ducimus voluptatum totam ut voluptatem libero. Ut deleniti molestiae porro rerum molestiae eaque.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:10:00', NULL),
(1150, 98, 5, 'Impedit dolores commodi officia et quidem aliquam vel. Dolorem sed magnam earum dolor. Est voluptatem ad molestiae asperiores consequatur maiores. Voluptas blanditiis id fugit eligendi aut qui necessitatibus aspernatur. Molestiae qui repudiandae voluptate explicabo sed sed ut.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:10:00', NULL),
(1151, 98, 4, 'Aliquid ut et est est deserunt tempora libero et. Aliquid eos in ipsa omnis sequi in sunt labore.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:10:00', NULL),
(1152, 98, 3, 'Aut deserunt voluptatem ea minima quam eum. Repudiandae sit mollitia ea aspernatur doloribus ut maxime. Hic ea eligendi in consequuntur. Dolorum enim necessitatibus accusantium ullam voluptatem voluptas.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:10:00', NULL),
(1153, 98, 3, 'Doloremque sint quis voluptatem sapiente in sint. Et consequuntur cupiditate amet alias. Soluta quia ut molestiae qui. Blanditiis tenetur dolore consectetur.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:10:00', NULL),
(1154, 98, 1, 'Qui molestias voluptatem debitis sit consequuntur inventore occaecati sapiente. Quibusdam dolor fuga temporibus excepturi. Quo recusandae debitis accusantium qui quam culpa excepturi.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:10:00', NULL),
(1155, 98, 1, 'Ut eveniet ad consequatur quo consequatur natus. Occaecati consequatur neque reiciendis cum sit quia doloremque sit. Possimus aperiam perspiciatis et eos rerum eligendi. Dolores illum facilis deserunt mollitia et.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:10:00', NULL),
(1156, 98, 1, 'Aut nihil voluptatum quidem qui reiciendis qui. Repellat est omnis eaque temporibus excepturi voluptates. Molestiae laboriosam et sed mollitia qui. Maiores quasi autem dolorem delectus sed.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:10:00', NULL),
(1157, 98, 4, 'Accusantium expedita quo voluptatem qui rerum eveniet. Minus maxime odit ut cum consequuntur. Sed mollitia hic quae voluptas quia corrupti.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:10:00', NULL),
(1158, 98, 1, 'Quo commodi aut soluta illo fuga explicabo aut cum. Sit perferendis possimus suscipit. Nesciunt iure deserunt voluptatem et modi tempore.', 'Inactive', '2026-08-15 05:10:00', '2026-08-15 05:10:00', NULL),
(1159, 98, 4, 'Reprehenderit sint quia aut labore et rerum atque. Repellendus occaecati odit odio ea. Fugiat facere natus pariatur sed. Iusto assumenda aliquam dolores ullam. Velit repellat ut eveniet molestiae sit qui.', 'Inactive', '2026-08-15 05:10:01', '2026-08-15 05:10:00', NULL),
(1160, 99, 1, 'Dolorem culpa incidunt a ratione est et fugit explicabo. Eum esse eum et et voluptatibus minus. Id harum laborum fugiat distinctio numquam et sint omnis. Amet sapiente unde fuga maxime. Est recusandae possimus optio enim animi eos quae.', 'Inactive', '2026-08-15 05:10:01', '2026-08-15 05:10:01', NULL),
(1161, 99, 1, 'Commodi consequatur blanditiis porro cum consequatur voluptatibus. Eos rerum voluptatem velit qui officiis velit. Illum sint blanditiis facilis error vero rerum ratione quis. Quos dolorem ipsam ad illo corrupti quae. In praesentium qui voluptatibus.', 'Inactive', '2026-08-15 05:10:01', '2026-08-15 05:10:01', NULL),
(1162, 99, 1, 'Adipisci et vel et vero veritatis et iusto consequatur. Aut assumenda dolore quia necessitatibus sit eaque consequuntur. Quis qui non consequuntur. At enim quo maxime placeat assumenda ad quam illum.', 'Inactive', '2026-08-15 05:10:01', '2026-08-15 05:10:01', NULL),
(1163, 99, 5, 'Iusto quaerat consequuntur culpa illum autem aliquam. Et error doloremque excepturi vel sunt aut qui dignissimos. Iusto natus quia quo veritatis dolorem.', 'Inactive', '2026-08-15 05:10:01', '2026-08-15 05:10:01', NULL),
(1164, 99, 2, 'Atque sed cumque dolorum rem accusantium adipisci. Vero est et repellendus ut vel vero voluptatem. Velit omnis et beatae et consequatur tempore iure. Vero atque sed quia qui et.', 'Inactive', '2026-08-15 05:10:01', '2026-08-15 05:10:01', NULL),
(1165, 99, 4, 'Beatae consequatur eaque minus reiciendis. Sed expedita placeat ex dicta molestiae rerum autem. Aut et repellendus nulla vero.', 'Inactive', '2026-08-15 05:10:01', '2026-08-15 05:10:01', NULL),
(1166, 99, 2, 'Sit qui at velit quam quia harum qui quisquam. Possimus qui itaque id tempore quos est pariatur. Illo ut repudiandae qui est dolorem.', 'Inactive', '2026-08-15 05:10:01', '2026-08-15 05:10:01', NULL),
(1167, 99, 4, 'Harum eos accusamus in explicabo delectus cum rerum. Tempore fuga recusandae ducimus magni. Aut aspernatur dolores ipsa consequatur tenetur voluptas corrupti. Voluptatem sint perferendis id voluptas id et impedit nihil.', 'Inactive', '2026-08-15 05:10:01', '2026-08-15 05:10:01', NULL),
(1168, 100, 2, 'Iure officiis et omnis animi odit aperiam rerum. Quia eos placeat harum dolorum.', 'Inactive', '2026-08-15 05:10:01', '2026-08-15 05:10:01', NULL),
(1169, 100, 4, 'Et corporis corrupti occaecati nobis provident sint. Omnis ipsam voluptatem nisi delectus tempora. Sunt dolor eligendi et possimus non. Veritatis praesentium ducimus natus.', 'Inactive', '2026-08-15 05:10:01', '2026-08-15 05:10:01', NULL),
(1170, 100, 1, 'Expedita sint aperiam est et accusamus molestiae. Praesentium quam libero vero assumenda saepe et laudantium. Natus itaque adipisci velit soluta dolores et. Et saepe hic quis iusto in nihil.', 'Inactive', '2026-08-15 05:10:01', '2026-08-15 05:10:01', NULL),
(1171, 100, 1, 'Pariatur molestiae est et ut delectus corporis excepturi. Nobis perspiciatis voluptas ut laudantium vero non. Temporibus impedit architecto dolorem aspernatur ratione repellat est.', 'Inactive', '2026-08-15 05:10:01', '2026-08-15 05:10:01', NULL),
(1172, 100, 2, 'Omnis dolores ipsam dolores. Occaecati et inventore et ad aliquam exercitationem. Optio assumenda ut repudiandae fugit. Ipsum nam velit est esse amet dignissimos laboriosam aut.', 'Inactive', '2026-08-15 05:10:01', '2026-08-15 05:10:01', NULL),
(1173, 100, 1, 'Quia alias voluptates quae voluptas. Fuga atque magnam tenetur tempore provident est. Occaecati minima minus consequatur omnis numquam delectus rerum. Cupiditate laborum deleniti quisquam incidunt dolor. Tenetur iste accusamus aut.', 'Inactive', '2026-08-15 05:10:01', '2026-08-15 05:10:01', NULL),
(1174, 100, 4, 'A cum sit tempora fugit et doloribus dolorum et. Placeat necessitatibus mollitia occaecati aut. Voluptatem et eum consectetur qui. Atque quia aut amet fugiat nesciunt ut hic enim.', 'Inactive', '2026-08-15 05:10:01', '2026-08-15 05:10:01', NULL),
(1175, 100, 5, 'Ut corrupti quae debitis exercitationem sed et. Suscipit sunt enim quasi. Facilis at quis quasi culpa totam minus dolores. Iusto officia est ut animi.', 'Inactive', '2026-08-15 05:10:01', '2026-08-15 05:10:01', NULL),
(1176, 100, 5, 'Eveniet qui porro voluptatem facilis qui. Sit voluptatem aliquam ut labore. Ut repellendus cumque omnis illo voluptates explicabo in voluptate.', 'Inactive', '2026-08-15 05:10:02', '2026-08-15 05:10:01', NULL),
(1177, 100, 2, 'Culpa et accusamus at officia. Ducimus dolor ab minima. Temporibus maiores voluptatem occaecati ex velit delectus eveniet. Aut recusandae ut voluptas reiciendis aut.', 'Inactive', '2026-08-15 05:10:02', '2026-08-15 05:10:01', NULL),
(1178, 100, 3, 'Laudantium in sit magnam velit. Ratione fugiat itaque voluptas nobis eos reprehenderit consequuntur. Quis ut modi magni.', 'Inactive', '2026-08-15 05:10:02', '2026-08-15 05:10:01', NULL),
(1179, 100, 4, 'Nostrum aperiam magni consequatur ipsam itaque et fuga. Expedita dolores assumenda ab qui. Corporis eius nostrum dolorum itaque et possimus eum.', 'Inactive', '2026-08-15 05:10:02', '2026-08-15 05:10:01', NULL),
(1180, 100, 5, 'Consectetur placeat quia non provident ducimus minus. Quia unde animi voluptas quis. Quos ullam velit distinctio non et laudantium.', 'Inactive', '2026-08-15 05:10:02', '2026-08-15 05:10:01', NULL),
(1181, 100, 2, 'Est voluptates dolorem vitae aut deserunt voluptates. Quas voluptatem et ut adipisci omnis et. Sit et aperiam non.', 'Inactive', '2026-08-15 05:10:02', '2026-08-15 05:10:01', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_title` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_keywords` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sorting` int NOT NULL DEFAULT '1',
  `type` enum('Upcoming','Ongoing','Completed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Upcoming',
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` bigint UNSIGNED NOT NULL,
  `category_id` bigint UNSIGNED DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_title` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_keywords` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sorting` int NOT NULL DEFAULT '1',
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `category_id`, `title`, `slug`, `image`, `meta_title`, `meta_keywords`, `meta_description`, `sorting`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'admin test', 'admin-test', 'images/services/11-6a818b5a4fab4.jpg', 'Advanced electrical engineering techniques to maximize efficiency.', 'Advanced electrical engineering techniques to maximize efficiency.', 'Advanced electrical engineering techniques to maximize efficiency.', 1, 'Active', '2026-08-16 10:05:14', '2026-08-16 10:05:27', NULL),
(2, 1, 'Advanced electrical engineering', 'advanced-electrical-engineering', 'images/services/9-6a818b8069ed7.jpg', 'Advanced electrical engineering techniques to maximize efficiency.', 'Advanced electrical engineering techniques to maximize efficiency.', 'Advanced electrical engineering techniques to maximize efficiency.', 1, 'Active', '2026-08-16 10:05:52', '2026-08-16 10:05:52', NULL),
(3, 1, 'Why precision instrument calibration', 'why-precision-instrument-calibration', 'images/services/6-6a818bb89aea2.jpg', 'Why precision instrument calibration is the unsung hero of quality control.', 'Why precision instrument calibration is the unsung hero of quality control.', 'Why precision instrument calibration is the unsung hero of quality control.', 1, 'Active', '2026-08-16 10:06:48', '2026-08-16 10:06:48', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `service_categories`
--

CREATE TABLE `service_categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_title` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_keywords` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tagline` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `sorting` int NOT NULL DEFAULT '1',
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `service_categories`
--

INSERT INTO `service_categories` (`id`, `name`, `slug`, `image`, `meta_title`, `meta_keywords`, `meta_description`, `tagline`, `description`, `sorting`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'XYZ Testing', 'xyz-testing', 'ServiceCategory/5-6a815f397d6d2.jpg', 'XYZ Testing', 'XYZ Testing', 'Comprehensive insulation analysis and stress testing for grid-level transformers.', 'Comprehensive insulation analysis and stress testing for grid-level transformers.', NULL, 1, 'Active', '2026-08-16 06:56:57', '2026-08-16 06:58:04', NULL),
(2, 'XYZ Testing 2', 'xyz-testing-2', 'ServiceCategory/7-6a815fec51e73.jpg', 'XYZ Testing 2', 'XYZ Testing 2', 'XYZ Testing 2', 'Comprehensive insulation analysis and stress testing for grid-level transformers.', NULL, 1, 'Active', '2026-08-16 06:59:56', '2026-08-16 06:59:56', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `service_requests`
--

CREATE TABLE `service_requests` (
  `id` bigint UNSIGNED NOT NULL,
  `full_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `company` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `problem_details` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `problem_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `service_requests`
--

INSERT INTO `service_requests` (`id`, `full_name`, `phone`, `email`, `company`, `address`, `problem_details`, `problem_image`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Abdullah FardeeN', '01776637898', 'abdullahfardeen@gmail.com', 'dstgers', 'Mirpur-11, Dhaka Bangladesh', 'dfdsf', NULL, 'Inactive', '2026-08-18 09:17:33', '2026-08-18 09:17:33', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `site_infos`
--

CREATE TABLE `site_infos` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `favicon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `facebook_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `twitter_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `linkedin_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `instagram_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pinterest_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `site_infos`
--

INSERT INTO `site_infos` (`id`, `name`, `address`, `phone`, `email`, `logo`, `favicon`, `facebook_url`, `twitter_url`, `linkedin_url`, `instagram_url`, `pinterest_url`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Corporate Website', 'Mirpur 2, Dhaka', '+8801900000000', 'info@gmail.com', 'logo/qkvdz9QCmB62THrpKinO1lLLSy5w1dx8mqRrva4d.jpg', 'favicon/PXBaMK8srwTOm16Gv6zD4IewMRImlRZyXpqoGraz.jpg', 'https://www.facebook.com', 'https://twitter.com', 'https://bd.linkedin.com', 'https://www.instagram.com', 'https://www.pinterest.com', 'Active', '2026-08-15 05:08:31', '2026-08-18 04:12:56', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sliders`
--

CREATE TABLE `sliders` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slider` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `button_text` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `button_link` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `button_text2` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `button_link2` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url_type` enum('_blank','_self','_parent','_top') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '_self',
  `slider_type` enum('Small','Medium','Large','Normal') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Normal',
  `sorting` int NOT NULL DEFAULT '1',
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sliders`
--

INSERT INTO `sliders` (`id`, `title`, `description`, `slider`, `button_text`, `button_link`, `button_text2`, `button_link2`, `url_type`, `slider_type`, `sorting`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Molestias pariatur cupiditate assumenda animi provident praesentium.', 'Rerum consequuntur voluptatem aut tenetur minus deserunt ut. Error neque est consectetur delectus doloribus nesciunt. Quis libero architecto minima optio eos quae. Veritatis et repellendus suscipit.', 'slider/7-6a815e085a477.jpg', NULL, 'http://ryan.org/iste-eum-non-eveniet-odit-omnis-repellendus', NULL, NULL, '_blank', 'Large', 15, 'Active', '2026-08-15 05:08:33', '2026-08-16 06:51:52', NULL),
(2, 'Minima dignissimos iure delectus eaque voluptas dolore laborum vel.', 'Natus assumenda nesciunt voluptas. Ab officia eum aut consectetur non. Omnis odio id vel dolorem quas corporis voluptatum. Esse et et corrupti qui placeat earum.', 'slider/login-6a803bcc224f3.jpg', NULL, 'http://www.bins.com/', NULL, NULL, '_self', 'Normal', 24, 'Active', '2026-08-15 05:08:33', '2026-08-15 10:13:32', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `supports`
--

CREATE TABLE `supports` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_title` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_keywords` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `sorting` int NOT NULL DEFAULT '1',
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `supports`
--

INSERT INTO `supports` (`id`, `title`, `slug`, `image`, `meta_title`, `meta_keywords`, `meta_description`, `description`, `sorting`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Micron Accuracy', 'micron-accuracy', NULL, 'Micron Accuracy', 'Micron Accuracy', 'Micron Accuracy', '<p>Real-time data visibility into structural health and thermal efficiency</p>', 1, 'Active', '2026-08-16 10:25:34', '2026-08-16 10:56:00', NULL),
(2, 'Fault Tolerance', 'fault-tolerance', NULL, 'Fault Tolerance', 'Fault Tolerance', 'Fault Tolerance', '<p>Real-time data visibility into structural health and thermal efficiency&nbsp;Real-time data visibility into structural health and thermal efficiency</p>', 1, 'Active', '2026-08-16 10:25:54', '2026-08-16 10:53:34', NULL),
(3, 'Smart Monitoring', 'smart-monitoring', NULL, 'Smart Monitoring', 'Smart Monitoring', 'Smart Monitoring', '<p>Real-time data visibility into structural health and thermal efficiency&nbsp;Real-time data visibility into structural health and thermal efficiency</p>', 1, 'Active', '2026-08-16 10:26:14', '2026-08-16 10:53:41', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `system_error_logs`
--

CREATE TABLE `system_error_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `namespace` enum('Admin','Website') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Admin',
  `controller` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `function` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `log` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `system_error_logs`
--

INSERT INTO `system_error_logs` (`id`, `namespace`, `controller`, `function`, `log`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Website', 'quia', 'accusantium', 'Sint autem autem dolorem. Hic minus et ratione aut qui qui est. Magni in sint reiciendis. Dolor ut culpa assumenda rerum quisquam praesentium.', '2026-08-15 05:08:47', '2026-08-14 06:19:12', NULL),
(2, 'Website', 'corrupti', 'natus', 'Voluptas ipsa perspiciatis reiciendis quam nobis rerum sit error. Et in sint fugit excepturi vel iste quaerat. Dolor et aut ea placeat.', '2026-08-15 05:08:47', '2026-08-09 04:23:22', NULL),
(3, 'Admin', 'consequatur', 'numquam', 'Vitae perferendis neque ut. Est facilis eaque hic deleniti. Consequatur voluptates molestias sed rerum.', '2026-08-15 05:08:47', '2026-08-12 06:53:50', NULL),
(4, 'Admin', 'ducimus', 'impedit', 'Et eaque sit numquam aliquid. Est reiciendis perspiciatis molestiae dolore illum. Libero odit est et sint deleniti non. Sunt provident magnam rem enim iure.', '2026-08-15 05:08:47', '2026-08-14 01:54:32', NULL),
(5, 'Admin', 'labore', 'et', 'Dolorem non optio error nulla cupiditate omnis suscipit. Voluptatem illum quas non occaecati aut dolorem. Unde rerum adipisci et et id tempore. Eum id voluptas rerum et ea.', '2026-08-15 05:08:48', '2026-08-09 13:02:40', NULL),
(6, 'Admin', 'vitae', 'rem', 'Est minus consequatur perspiciatis velit. Velit consequatur nam assumenda eius beatae dolore. Amet eum excepturi mollitia aliquid iusto eos aperiam.', '2026-08-15 05:08:48', '2026-08-09 11:56:23', NULL),
(7, 'Admin', 'placeat', 'aspernatur', 'Soluta adipisci sunt nostrum a explicabo tempore tenetur. Illum quibusdam ut quia alias qui omnis. Incidunt accusantium velit dolore aliquam vel tempore. Odit ea qui ipsa ipsa eaque.', '2026-08-15 05:08:48', '2026-08-09 13:40:26', NULL),
(8, 'Admin', 'fugit', 'nam', 'In ea ipsum fugiat in cumque quae nostrum. Quo sed est rem fugit. Natus maiores perferendis provident omnis ullam voluptatibus est.', '2026-08-15 05:08:48', '2026-08-14 13:14:13', NULL),
(9, 'Website', 'maiores', 'quia', 'Placeat qui perspiciatis iure vel aut. Sunt numquam a labore dolorem. Qui aut quo quaerat excepturi veritatis.', '2026-08-15 05:08:48', '2026-08-12 11:35:29', NULL),
(10, 'Admin', 'voluptatem', 'sequi', 'Est qui a eum vero. Incidunt necessitatibus voluptatem esse repellendus in dolores. Provident pariatur et itaque tenetur est officiis ducimus. Modi magnam vel odit mollitia dolor et sit.', '2026-08-15 05:08:48', '2026-08-12 14:02:22', NULL),
(11, 'Website', 'WebsiteController', 'dynamicUrl', 'No query results for model [App\\Models\\Product].', '2026-08-16 06:45:45', '2026-08-16 06:45:45', NULL),
(12, 'Website', 'WebsiteController', 'dynamicUrl', 'No query results for model [App\\Models\\Product].', '2026-08-16 10:53:10', '2026-08-16 10:53:10', NULL),
(13, 'Website', 'WebsiteController', 'dynamicUrl', 'No query results for model [App\\Models\\Product].', '2026-08-16 10:53:31', '2026-08-16 10:53:31', NULL),
(14, 'Website', 'WebsiteController', 'dynamicUrl', 'No query results for model [App\\Models\\Product].', '2026-08-16 10:53:38', '2026-08-16 10:53:38', NULL),
(15, 'Website', 'WebsiteController', 'dynamicUrl', 'No query results for model [App\\Models\\Product].', '2026-08-16 10:55:53', '2026-08-16 10:55:53', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `system_logs`
--

CREATE TABLE `system_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `data_id` bigint DEFAULT NULL COMMENT 'no of id of table',
  `user_id` bigint UNSIGNED DEFAULT NULL COMMENT 'done by who',
  `user_type` enum('Admin') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Admin',
  `reference_table` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'data table name',
  `note` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'data transaction details',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `system_logs`
--

INSERT INTO `system_logs` (`id`, `data_id`, `user_id`, `user_type`, `reference_table`, `note`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 99, 9, 'Admin', 'a', 'Aperiam illo ducimus quidem aperiam consequatur numquam. Quis facere officiis nobis.', '2026-08-15 05:08:48', '2026-08-15 05:08:48', NULL),
(2, 27, 10, 'Admin', 'et', 'Nisi et porro molestiae in ea laudantium. At tempore ducimus vero error quasi expedita.', '2026-08-15 05:08:48', '2026-08-15 05:08:48', NULL),
(3, 81, 4, 'Admin', 'ut', 'Ut nobis quasi quisquam architecto. Sit dolorem ab velit culpa dignissimos temporibus est.', '2026-08-15 05:08:48', '2026-08-15 05:08:48', NULL),
(4, 24, 4, 'Admin', 'omnis', 'Animi odit qui ea consequatur. Dolore consequuntur sit ut vel doloremque ipsum sed repellendus.', '2026-08-15 05:08:48', '2026-08-15 05:08:48', NULL),
(5, 28, 6, 'Admin', 'aspernatur', 'Distinctio explicabo qui ab culpa similique nostrum. Rerum eos et nam nulla cumque sit dicta.', '2026-08-15 05:08:48', '2026-08-15 05:08:48', NULL),
(6, 38, 8, 'Admin', 'quam', 'Saepe aut non reiciendis modi ut et. Non voluptatibus illo blanditiis possimus veniam est fuga.', '2026-08-15 05:08:48', '2026-08-15 05:08:48', NULL),
(7, 63, 7, 'Admin', 'et', 'Soluta qui mollitia magni dolores eius quidem. Perferendis enim nostrum quos a vel veritatis iusto.', '2026-08-15 05:08:48', '2026-08-15 05:08:48', NULL),
(8, 43, 8, 'Admin', 'iusto', 'Quia quisquam unde quisquam temporibus. Repudiandae pariatur sunt distinctio deserunt.', '2026-08-15 05:08:48', '2026-08-15 05:08:48', NULL),
(9, 42, 10, 'Admin', 'alias', 'Corporis placeat quibusdam sunt. Odio minus repellat quasi aliquid.', '2026-08-15 05:08:48', '2026-08-15 05:08:48', NULL),
(10, 23, 6, 'Admin', 'qui', 'Corrupti perferendis minus et doloribus dolores nemo. Ut quae provident totam. Et harum et sit.', '2026-08-15 05:08:48', '2026-08-15 05:08:48', NULL),
(11, 52, 2, 'Admin', 'dolorem', 'Voluptas dolorem ratione repellendus occaecati velit culpa. Cumque magni ut ab voluptates.', '2026-08-15 05:08:48', '2026-08-15 05:08:48', NULL),
(12, 68, 5, 'Admin', 'asperiores', 'Exercitationem voluptatum earum deleniti est. Iure aut ex nesciunt.', '2026-08-15 05:08:48', '2026-08-15 05:08:48', NULL),
(13, 95, 1, 'Admin', 'iure', 'Magni dolor nulla ducimus iure a. Quo quod ducimus laudantium illum reiciendis.', '2026-08-15 05:08:48', '2026-08-15 05:08:48', NULL),
(14, 11, 1, 'Admin', 'deserunt', 'Voluptatem veniam est officia libero ea. Est commodi minus quia qui.', '2026-08-15 05:08:49', '2026-08-15 05:08:49', NULL),
(15, 41, 5, 'Admin', 'quo', 'Rerum qui fuga nostrum quia optio in architecto. Ducimus aut ut tenetur ea. Et ut autem cumque cum.', '2026-08-15 05:08:49', '2026-08-15 05:08:49', NULL),
(16, 1, 1, 'Admin', 'site_infos', 'Company Info Updated Successfully', '2026-08-15 05:40:09', '2026-08-15 05:40:09', NULL),
(17, 1, 1, 'Admin', 'sliders', 'Slider Updated Successfully', '2026-08-15 10:10:33', '2026-08-15 10:10:33', NULL),
(18, 2, 1, 'Admin', 'sliders', 'Slider Updated Successfully', '2026-08-15 10:13:32', '2026-08-15 10:13:32', NULL),
(19, 2, 1, 'Admin', 'Modules', 'Module Inactive Successfully', '2026-08-15 17:15:04', '2026-08-15 17:15:04', NULL),
(20, 3, 1, 'Admin', 'Modules', 'Module Inactive Successfully', '2026-08-15 17:15:10', '2026-08-15 17:15:10', NULL),
(21, 6, 1, 'Admin', 'Modules', 'Module Inactive Successfully', '2026-08-15 17:15:16', '2026-08-15 17:15:16', NULL),
(22, 3, 1, 'Admin', 'Modules', 'Module Active Successfully', '2026-08-15 17:15:25', '2026-08-15 17:15:25', NULL),
(23, 7, 1, 'Admin', 'Modules', 'Module Inactive Successfully', '2026-08-15 17:15:33', '2026-08-15 17:15:33', NULL),
(24, 3, 1, 'Admin', 'Modules', 'Module Inactive Successfully', '2026-08-15 17:15:45', '2026-08-15 17:15:45', NULL),
(25, 4, 1, 'Admin', 'Modules', 'Module Inactive Successfully', '2026-08-15 17:15:54', '2026-08-15 17:15:54', NULL),
(26, 5, 1, 'Admin', 'Modules', 'Module Inactive Successfully', '2026-08-15 17:16:04', '2026-08-15 17:16:04', NULL),
(27, 52, 1, 'Admin', 'Modules', 'Module Inactive Successfully', '2026-08-15 17:21:16', '2026-08-15 17:21:16', NULL),
(28, 53, 1, 'Admin', 'Modules', 'Module Inactive Successfully', '2026-08-15 17:21:28', '2026-08-15 17:21:28', NULL),
(29, 41, 1, 'Admin', 'Modules', 'Module Inactive Successfully', '2026-08-15 17:26:17', '2026-08-15 17:26:17', NULL),
(30, 46, 1, 'Admin', 'Modules', 'Module Inactive Successfully', '2026-08-15 17:26:25', '2026-08-15 17:26:25', NULL),
(31, 45, 1, 'Admin', 'Modules', 'Module Inactive Successfully', '2026-08-15 17:26:32', '2026-08-15 17:26:32', NULL),
(32, 44, 1, 'Admin', 'Modules', 'Module Inactive Successfully', '2026-08-15 17:26:41', '2026-08-15 17:26:41', NULL),
(33, 43, 1, 'Admin', 'Modules', 'Module Inactive Successfully', '2026-08-15 17:26:50', '2026-08-15 17:26:50', NULL),
(34, 42, 1, 'Admin', 'Modules', 'Module Inactive Successfully', '2026-08-15 17:26:58', '2026-08-15 17:26:58', NULL),
(35, 1, 1, 'Admin', 'brands', 'Brand Updated Successfully', '2026-08-16 06:43:59', '2026-08-16 06:43:59', NULL),
(36, 2, 1, 'Admin', 'brands', 'Brand Updated Successfully', '2026-08-16 06:44:31', '2026-08-16 06:44:31', NULL),
(37, 3, 1, 'Admin', 'brands', 'Brand Updated Successfully', '2026-08-16 06:44:40', '2026-08-16 06:44:40', NULL),
(38, 4, 1, 'Admin', 'brands', 'Brand Updated Successfully', '2026-08-16 06:44:50', '2026-08-16 06:44:50', NULL),
(39, 5, 1, 'Admin', 'brands', 'Brand Updated Successfully', '2026-08-16 06:45:02', '2026-08-16 06:45:02', NULL),
(40, 6, 1, 'Admin', 'brands', 'Brand Updated Successfully', '2026-08-16 06:45:25', '2026-08-16 06:45:25', NULL),
(41, 7, 1, 'Admin', 'brands', 'Brand Updated Successfully', '2026-08-16 06:45:36', '2026-08-16 06:45:36', NULL),
(42, 1, 1, 'Admin', 'categories', 'Category Updated Successfully', '2026-08-16 06:46:48', '2026-08-16 06:46:48', NULL),
(43, 2, 1, 'Admin', 'categories', 'Category Updated Successfully', '2026-08-16 06:47:01', '2026-08-16 06:47:01', NULL),
(44, 4, 1, 'Admin', 'banners', 'Banner Updated Successfully', '2026-08-16 06:50:22', '2026-08-16 06:50:22', NULL),
(45, 6, 1, 'Admin', 'banners', 'Banner Updated Successfully', '2026-08-16 06:51:02', '2026-08-16 06:51:02', NULL),
(46, 8, 1, 'Admin', 'banners', 'Banner Updated Successfully', '2026-08-16 06:51:13', '2026-08-16 06:51:13', NULL),
(47, 1, 1, 'Admin', 'sliders', 'Slider Updated Successfully', '2026-08-16 06:51:52', '2026-08-16 06:51:52', NULL),
(48, 1, 1, 'Admin', 'service_categories', 'Service Category Store Successfully', '2026-08-16 06:56:57', '2026-08-16 06:56:57', NULL),
(49, 1, 1, 'Admin', 'service_categories', 'Service Category Updated Successfully', '2026-08-16 06:57:19', '2026-08-16 06:57:19', NULL),
(50, 1, 1, 'Admin', 'service_categories', 'Service Category Updated Successfully', '2026-08-16 06:57:37', '2026-08-16 06:57:37', NULL),
(51, 1, 1, 'Admin', 'service_categories', 'Service Category Updated Successfully', '2026-08-16 06:58:04', '2026-08-16 06:58:04', NULL),
(52, 2, 1, 'Admin', 'service_categories', 'Service Category Store Successfully', '2026-08-16 06:59:56', '2026-08-16 06:59:56', NULL),
(53, 1, 1, 'Admin', 'services', 'Services Created Successfully', '2026-08-16 10:05:14', '2026-08-16 10:05:14', NULL),
(54, 1, 1, 'Admin', 'services', 'Service Updated Successfully', '2026-08-16 10:05:27', '2026-08-16 10:05:27', NULL),
(55, 2, 1, 'Admin', 'services', 'Services Created Successfully', '2026-08-16 10:05:52', '2026-08-16 10:05:52', NULL),
(56, 3, 1, 'Admin', 'services', 'Services Created Successfully', '2026-08-16 10:06:48', '2026-08-16 10:06:48', NULL),
(57, 96, 1, 'Admin', 'products', 'Product Updated Successfully', '2026-08-16 10:12:21', '2026-08-16 10:12:21', NULL),
(58, 95, 1, 'Admin', 'products', 'Product Updated Successfully', '2026-08-16 10:12:58', '2026-08-16 10:12:58', NULL),
(59, 94, 1, 'Admin', 'products', 'Product Updated Successfully', '2026-08-16 10:14:26', '2026-08-16 10:14:26', NULL),
(60, 93, 1, 'Admin', 'products', 'Product Updated Successfully', '2026-08-16 10:18:25', '2026-08-16 10:18:25', NULL),
(61, 92, 1, 'Admin', 'products', 'Product Updated Successfully', '2026-08-16 10:20:09', '2026-08-16 10:20:09', NULL),
(62, 91, 1, 'Admin', 'products', 'Product Updated Successfully', '2026-08-16 10:20:36', '2026-08-16 10:20:36', NULL),
(63, 100, 1, 'Admin', 'products', 'Product Updated Successfully', '2026-08-16 10:21:38', '2026-08-16 10:21:38', NULL),
(64, 99, 1, 'Admin', 'products', 'Product Updated Successfully', '2026-08-16 10:22:04', '2026-08-16 10:22:04', NULL),
(65, 98, 1, 'Admin', 'products', 'Product Updated Successfully', '2026-08-16 10:22:47', '2026-08-16 10:22:47', NULL),
(66, 1, 1, 'Admin', 'supports', 'Support Created Successfully', '2026-08-16 10:25:34', '2026-08-16 10:25:34', NULL),
(67, 2, 1, 'Admin', 'supports', 'Support Created Successfully', '2026-08-16 10:25:54', '2026-08-16 10:25:54', NULL),
(68, 3, 1, 'Admin', 'supports', 'Support Created Successfully', '2026-08-16 10:26:14', '2026-08-16 10:26:14', NULL),
(69, 1, 1, 'Admin', 'supports', 'Support Updated Successfully', '2026-08-16 10:53:27', '2026-08-16 10:53:27', NULL),
(70, 2, 1, 'Admin', 'supports', 'Support Updated Successfully', '2026-08-16 10:53:34', '2026-08-16 10:53:34', NULL),
(71, 3, 1, 'Admin', 'supports', 'Support Updated Successfully', '2026-08-16 10:53:41', '2026-08-16 10:53:41', NULL),
(72, 1, 1, 'Admin', 'supports', 'Support Updated Successfully', '2026-08-16 10:56:01', '2026-08-16 10:56:01', NULL),
(73, 1, 1, 'Admin', 'why_choose_us', 'Why Choose Us Item Created Successfully', '2026-08-16 11:15:20', '2026-08-16 11:15:20', NULL),
(74, 2, 1, 'Admin', 'why_choose_us', 'Why Choose Us Item Created Successfully', '2026-08-16 11:15:37', '2026-08-16 11:15:37', NULL),
(75, 3, 1, 'Admin', 'why_choose_us', 'Why Choose Us Item Created Successfully', '2026-08-16 11:15:55', '2026-08-16 11:15:55', NULL),
(76, 4, 1, 'Admin', 'why_choose_us', 'Why Choose Us Item Created Successfully', '2026-08-16 11:16:10', '2026-08-16 11:16:10', NULL),
(77, 1, 1, 'Admin', 'industry', 'Industry Created Successfully', '2026-08-16 12:03:22', '2026-08-16 12:03:22', NULL),
(78, 97, 1, 'Admin', 'products', 'Product Updated Successfully', '2026-08-17 03:51:56', '2026-08-17 03:51:56', NULL),
(79, 51, 1, 'Admin', 'products', 'Product Updated Successfully', '2026-08-17 03:52:34', '2026-08-17 03:52:34', NULL),
(80, 30, 1, 'Admin', 'products', 'Product Updated Successfully', '2026-08-17 03:58:45', '2026-08-17 03:58:45', NULL),
(81, 12, 1, 'Admin', 'products', 'Product Updated Successfully', '2026-08-17 04:34:45', '2026-08-17 04:34:45', NULL),
(82, 20, 1, 'Admin', 'products', 'Product Updated Successfully', '2026-08-17 04:35:22', '2026-08-17 04:35:22', NULL),
(83, 75, 1, 'Admin', 'products', 'Product Updated Successfully', '2026-08-17 04:36:32', '2026-08-17 04:36:32', NULL),
(84, 77, 1, 'Admin', 'products', 'Product Updated Successfully', '2026-08-17 04:38:12', '2026-08-17 04:38:12', NULL),
(85, 81, 1, 'Admin', 'products', 'Product Updated Successfully', '2026-08-17 04:38:43', '2026-08-17 04:38:43', NULL),
(86, 37, 1, 'Admin', 'products', 'Product Updated Successfully', '2026-08-17 04:39:20', '2026-08-17 04:39:20', NULL),
(87, 1, 1, 'Admin', 'site_infos', 'Company Info Updated Successfully', '2026-08-18 04:12:56', '2026-08-18 04:12:56', NULL),
(88, 19, 1, 'Admin', 'Modules', 'Module Inactive Successfully', '2026-08-18 09:19:36', '2026-08-18 09:19:36', NULL),
(89, 22, 1, 'Admin', 'modules', 'Module Updated Successfully.', '2026-08-18 09:20:06', '2026-08-18 09:20:06', NULL),
(90, 23, 1, 'Admin', 'modules', 'Module Updated Successfully.', '2026-08-18 09:21:15', '2026-08-18 09:21:15', NULL),
(91, 24, 1, 'Admin', 'modules', 'Module Updated Successfully.', '2026-08-18 09:21:30', '2026-08-18 09:21:30', NULL),
(92, 25, 1, 'Admin', 'modules', 'Module Updated Successfully.', '2026-08-18 09:21:48', '2026-08-18 09:21:48', NULL),
(93, 26, 1, 'Admin', 'modules', 'Module Updated Successfully.', '2026-08-18 09:22:07', '2026-08-18 09:22:07', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `visitor_logs`
--

CREATE TABLE `visitor_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `user_ip` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `browser_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `device_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `platform_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `platform_version` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `region_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `region_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `zip_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `iso_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `postal_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `latitude` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `longitude` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `metro_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_bot` tinyint(1) NOT NULL DEFAULT '0',
  `visited_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('Active','Inactive','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `why_choose_us`
--

CREATE TABLE `why_choose_us` (
  `id` bigint UNSIGNED NOT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `sorting` int NOT NULL DEFAULT '1',
  `status` enum('Active','Inactive','Deleted') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `why_choose_us`
--

INSERT INTO `why_choose_us` (`id`, `icon`, `title`, `description`, `sorting`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'images/why_choose_us/favorite-24dp-e3e3e3-fill0-wght400-grad0-opsz24-6a819bc8b2a29.png', 'Quality Assured', 'Genuine, warranty-backed products sourced from trusted manufacturers.', 1, 'Active', '2026-08-16 11:15:20', '2026-08-16 11:15:20', NULL),
(2, 'images/why_choose_us/check-circle-24dp-e3e3e3-fill0-wght400-grad0-opsz24-6a819bd95eff6.png', 'Expert Support', 'Responsive technical assistance for maintenance and procurement.', 1, 'Active', '2026-08-16 11:15:37', '2026-08-16 11:15:37', NULL),
(3, 'images/why_choose_us/settings-24dp-e3e3e3-fill0-wght400-grad0-opsz24-6a819bebe8b5a.png', 'Wide Selection', 'A growing catalogue spanning 10+ categories and 10+ brands.', 1, 'Active', '2026-08-16 11:15:55', '2026-08-16 11:15:55', NULL),
(4, 'images/why_choose_us/check-circle-24dp-e3e3e3-fill0-wght400-grad0-opsz24-6a819bfaa21fa.png', 'Nationwide Reach', 'Delivery and support that scales with your operations.', 1, 'Active', '2026-08-16 11:16:10', '2026-08-16 11:16:10', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `about_us`
--
ALTER TABLE `about_us`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD KEY `admins_role_id_foreign` (`role_id`);

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categories_parent_id_foreign` (`parent_id`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_us`
--
ALTER TABLE `contact_us`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `descriptions`
--
ALTER TABLE `descriptions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `footer_menus`
--
ALTER TABLE `footer_menus`
  ADD PRIMARY KEY (`id`),
  ADD KEY `footer_menus_parent_id_foreign` (`parent_id`);

--
-- Indexes for table `industries`
--
ALTER TABLE `industries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `modules`
--
ALTER TABLE `modules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `modules_parent_id_foreign` (`parent_id`);

--
-- Indexes for table `newsletter_subscribers`
--
ALTER TABLE `newsletter_subscribers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `newsletter_subscribers_email_unique` (`email`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_category_id_foreign` (`category_id`),
  ADD KEY `products_sub_category_id_foreign` (`sub_category_id`),
  ADD KEY `products_brand_id_foreign` (`brand_id`);

--
-- Indexes for table `product_images`
--
ALTER TABLE `product_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_images_product_id_foreign` (`product_id`);

--
-- Indexes for table `product_ratings`
--
ALTER TABLE `product_ratings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_ratings_product_id_foreign` (`product_id`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`),
  ADD KEY `services_category_id_foreign` (`category_id`);

--
-- Indexes for table `service_categories`
--
ALTER TABLE `service_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `service_requests`
--
ALTER TABLE `service_requests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `site_infos`
--
ALTER TABLE `site_infos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sliders`
--
ALTER TABLE `sliders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `supports`
--
ALTER TABLE `supports`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `system_error_logs`
--
ALTER TABLE `system_error_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `system_logs`
--
ALTER TABLE `system_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `visitor_logs`
--
ALTER TABLE `visitor_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `why_choose_us`
--
ALTER TABLE `why_choose_us`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `about_us`
--
ALTER TABLE `about_us`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `contact_us`
--
ALTER TABLE `contact_us`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `descriptions`
--
ALTER TABLE `descriptions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `footer_menus`
--
ALTER TABLE `footer_menus`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `industries`
--
ALTER TABLE `industries`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `modules`
--
ALTER TABLE `modules`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT for table `newsletter_subscribers`
--
ALTER TABLE `newsletter_subscribers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `product_images`
--
ALTER TABLE `product_images`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `product_ratings`
--
ALTER TABLE `product_ratings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1182;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `service_categories`
--
ALTER TABLE `service_categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `service_requests`
--
ALTER TABLE `service_requests`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `site_infos`
--
ALTER TABLE `site_infos`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sliders`
--
ALTER TABLE `sliders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `supports`
--
ALTER TABLE `supports`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `system_error_logs`
--
ALTER TABLE `system_error_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `system_logs`
--
ALTER TABLE `system_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=94;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `visitor_logs`
--
ALTER TABLE `visitor_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `why_choose_us`
--
ALTER TABLE `why_choose_us`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admins`
--
ALTER TABLE `admins`
  ADD CONSTRAINT `admins_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `footer_menus`
--
ALTER TABLE `footer_menus`
  ADD CONSTRAINT `footer_menus_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `footer_menus` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `modules`
--
ALTER TABLE `modules`
  ADD CONSTRAINT `modules_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `modules` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_sub_category_id_foreign` FOREIGN KEY (`sub_category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_images`
--
ALTER TABLE `product_images`
  ADD CONSTRAINT `product_images_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_ratings`
--
ALTER TABLE `product_ratings`
  ADD CONSTRAINT `product_ratings_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `services`
--
ALTER TABLE `services`
  ADD CONSTRAINT `services_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `service_categories` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
