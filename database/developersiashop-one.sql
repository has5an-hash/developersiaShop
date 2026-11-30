/*M!999999\- enable the sandbox mode */ 

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_actionscheduler_actions` (
  `action_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `hook` varchar(191) NOT NULL,
  `status` varchar(20) NOT NULL,
  `scheduled_date_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `scheduled_date_local` datetime DEFAULT '0000-00-00 00:00:00',
  `priority` tinyint(3) unsigned NOT NULL DEFAULT 10,
  `args` varchar(191) DEFAULT NULL,
  `schedule` longtext DEFAULT NULL,
  `group_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `attempts` int(11) NOT NULL DEFAULT 0,
  `last_attempt_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `last_attempt_local` datetime DEFAULT '0000-00-00 00:00:00',
  `claim_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `extended_args` varchar(8000) DEFAULT NULL,
  PRIMARY KEY (`action_id`),
  KEY `hook_status_scheduled_date_gmt` (`hook`(163),`status`,`scheduled_date_gmt`),
  KEY `status_scheduled_date_gmt` (`status`,`scheduled_date_gmt`),
  KEY `scheduled_date_gmt` (`scheduled_date_gmt`),
  KEY `args` (`args`),
  KEY `group_id` (`group_id`),
  KEY `last_attempt_gmt` (`last_attempt_gmt`),
  KEY `claim_id_status_priority_scheduled_date_gmt` (`claim_id`,`status`,`priority`,`scheduled_date_gmt`),
  KEY `status_last_attempt_gmt` (`status`,`last_attempt_gmt`),
  KEY `status_claim_id` (`status`,`claim_id`)
) ENGINE=InnoDB AUTO_INCREMENT=103 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_actionscheduler_actions` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_actions` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_actionscheduler_actions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_actionscheduler_claims` (
  `claim_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `date_created_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`claim_id`),
  KEY `date_created_gmt` (`date_created_gmt`)
) ENGINE=InnoDB AUTO_INCREMENT=118 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_actionscheduler_claims` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_claims` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_actionscheduler_claims` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_actionscheduler_groups` (
  `group_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `slug` varchar(255) NOT NULL,
  PRIMARY KEY (`group_id`),
  KEY `slug` (`slug`(191))
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_actionscheduler_groups` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_groups` DISABLE KEYS */;
INSERT INTO `wp_actionscheduler_groups` VALUES
(8,'woocommerce-db-updates'),
(9,'ActionScheduler'),
(10,'woocommerce'),
(11,'count'),
(12,'wc_batch_processes'),
(13,'');
/*!40000 ALTER TABLE `wp_actionscheduler_groups` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_actionscheduler_logs` (
  `log_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `action_id` bigint(20) unsigned NOT NULL,
  `message` text NOT NULL,
  `log_date_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `log_date_local` datetime DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`log_id`),
  KEY `action_id` (`action_id`),
  KEY `log_date_gmt` (`log_date_gmt`)
) ENGINE=InnoDB AUTO_INCREMENT=267 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_actionscheduler_logs` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_actionscheduler_logs` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_commentmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `comment_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `comment_id` (`comment_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_commentmeta` WRITE;
/*!40000 ALTER TABLE `wp_commentmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_commentmeta` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_comments` (
  `comment_ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `comment_post_ID` bigint(20) unsigned NOT NULL DEFAULT 0,
  `comment_author` tinytext NOT NULL,
  `comment_author_email` varchar(100) NOT NULL DEFAULT '',
  `comment_author_url` varchar(200) NOT NULL DEFAULT '',
  `comment_author_IP` varchar(100) NOT NULL DEFAULT '',
  `comment_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_content` text NOT NULL,
  `comment_karma` int(11) NOT NULL DEFAULT 0,
  `comment_approved` varchar(20) NOT NULL DEFAULT '1',
  `comment_agent` varchar(255) NOT NULL DEFAULT '',
  `comment_type` varchar(20) NOT NULL DEFAULT 'comment',
  `comment_parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`comment_ID`),
  KEY `comment_post_ID` (`comment_post_ID`),
  KEY `comment_approved_date_gmt` (`comment_approved`,`comment_date_gmt`),
  KEY `comment_date_gmt` (`comment_date_gmt`),
  KEY `comment_parent` (`comment_parent`),
  KEY `comment_author_email` (`comment_author_email`(10)),
  KEY `woo_idx_comment_type` (`comment_type`),
  KEY `woo_idx_comment_date_type` (`comment_date_gmt`,`comment_type`,`comment_approved`,`comment_post_ID`),
  KEY `woo_idx_comment_approved_type` (`comment_approved`,`comment_type`,`comment_post_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_comments` WRITE;
/*!40000 ALTER TABLE `wp_comments` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_comments` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_ds_product_title_index` (
  `product_id` bigint(20) unsigned NOT NULL,
  `source_hash` char(32) NOT NULL,
  `normalized_title` varchar(512) NOT NULL,
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_ds_product_title_index` WRITE;
/*!40000 ALTER TABLE `wp_ds_product_title_index` DISABLE KEYS */;
INSERT INTO `wp_ds_product_title_index` VALUES
(102,'fcda3c073fc0839a4b0b35dde0535625','گوشی هوشمند مدل P1'),
(104,'a814a6b4aa2ccad8ebafc0e0bc0dd19d','چراغ مطالعه بازویی'),
(106,'226ab3c1c1593a8ada7a0dea7b7e12a7','پیراهن لینن روزمره'),
(108,'f39ebccfe63259300c06699a8c6f645c','سرم آبرسان روزانه'),
(110,'d8aa8b0b17a9da1cafd3c7d70e57ff24','کفش دویدن مدل حرکت'),
(112,'8872e2c4c28d9d783d136dba3fc7d79f','دریل ستونی کارگاهی'),
(114,'b0f54e712fdcde06599ad88da0240479','هدفون بی سیم دورگوشی'),
(116,'c23f64583773908e4c412daba546e76e','صندلی چوبی مدل آوا'),
(118,'239bd1360e00562c97e674574a748e42','کت زنانه برش آزاد'),
(120,'5d3c38cfc17d8d970d1b8a6bdcdc1afe','کرم مرطوب کننده روز'),
(122,'12b775b6bcef65be369ce46f167c9465','دمبل تمرینی سبک'),
(124,'55d93c9832b354673c12893bd92ac522','آچار لوله گیر فلزی'),
(126,'3f2d51a306b47903421b2cdf13870a4c','ساعت هوشمند مدل S2'),
(128,'08992ab4eac9db05a1273667a8f5d984','گلدان سرامیکی مات'),
(130,'bdfdf7a1eb837319dbe3a712300cffc5','کوله شهری مدل راه'),
(132,'73caf0ab4136bfcc90a28c3ae388a836','ژل پاک کننده صورت'),
(134,'0e05f43c33fbd26978a3a3171147f254','قمقمه سفری'),
(136,'8b11ff96eaa2d86450070365f220f155','متر نواری پنج متری'),
(138,'071bc4c17cc3f770f64b6c4dac15f94b','پاوربانک 10000 میلی آمپر'),
(140,'33de57f59bfa7eaf7c30ca51b267248b','میز عسلی چوبی'),
(142,'203b1a476662d4840a4ec49bc5797870','شال بافت سبک'),
(144,'c2d9c8420e878813d3810fb37db1c631','لوسیون بدن'),
(146,'c8b2829d49f999e819fc8c24cd02ec73','کوله ورزشی'),
(148,'fcd1e9bfc1e5ef73a606cca17f52aba9','فیلتر هوا خودرو'),
(150,'d8a022a9c304b8ab726c25721fc6cb95','اسپیکر بلوتوثی رومیزی'),
(152,'54564e4afb28cec2b6aa487d40f7c495','چراغ ایستاده مدل نور'),
(154,'8c8a84b469d3e45d13b44ce574ca2065','کیف دوشی مینیمال'),
(156,'20dd704a3f9df9c648b8cced7cb91040','بالم مراقبت لب'),
(158,'7ca2479dc75fb98946f7d94a89a709a5','کش تمرینی'),
(160,'ce881895233c67e754130a1e82c6e6e4','دریل شارژی'),
(176,'b252943048868325d34122b4e69ba0c1','پیراهن لینن | نمونهٔ آزمایشی اندازه و موجودی');
/*!40000 ALTER TABLE `wp_ds_product_title_index` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_e_events` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `event_data` text DEFAULT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `created_at_index` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_e_events` WRITE;
/*!40000 ALTER TABLE `wp_e_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_e_events` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_links` (
  `link_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `link_url` varchar(255) NOT NULL DEFAULT '',
  `link_name` varchar(255) NOT NULL DEFAULT '',
  `link_image` varchar(255) NOT NULL DEFAULT '',
  `link_target` varchar(25) NOT NULL DEFAULT '',
  `link_description` varchar(255) NOT NULL DEFAULT '',
  `link_visible` varchar(20) NOT NULL DEFAULT 'Y',
  `link_owner` bigint(20) unsigned NOT NULL DEFAULT 1,
  `link_rating` int(11) NOT NULL DEFAULT 0,
  `link_updated` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `link_rel` varchar(255) NOT NULL DEFAULT '',
  `link_notes` mediumtext NOT NULL,
  `link_rss` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`link_id`),
  KEY `link_visible` (`link_visible`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_links` WRITE;
/*!40000 ALTER TABLE `wp_links` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_links` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_options` (
  `option_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `option_name` varchar(191) NOT NULL DEFAULT '',
  `option_value` longtext NOT NULL,
  `autoload` varchar(20) NOT NULL DEFAULT 'yes',
  PRIMARY KEY (`option_id`),
  UNIQUE KEY `option_name` (`option_name`),
  KEY `autoload` (`autoload`)
) ENGINE=InnoDB AUTO_INCREMENT=10698 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_options` WRITE;
/*!40000 ALTER TABLE `wp_options` DISABLE KEYS */;
INSERT INTO `wp_options` VALUES
(6,'users_can_register','0','on'),
(8,'start_of_week','1','on'),
(11,'require_name_email','1','on'),
(19,'default_category','1','on'),
(20,'default_comment_status','open','on'),
(21,'default_ping_status','open','on'),
(23,'posts_per_page','10','on'),
(24,'date_format','F j, Y','on'),
(25,'time_format','g:i a','on'),
(32,'blog_charset','UTF-8','on'),
(38,'gmt_offset','0','on'),
(43,'comment_registration','0','on'),
(46,'default_role','subscriber','on'),
(47,'db_version','61833','on'),
(48,'uploads_use_yearmonth_folders','1','on'),
(54,'show_avatars','1','on'),
(76,'sticky_posts','a:0:{}','on'),
(81,'timezone_string','Asia/Tehran','on'),
(92,'admin_email_lifespan','1811511127','on'),
(99,'wp_force_deactivated_plugins','a:0:{}','on'),
(100,'wp_attachment_pages_enabled','0','on'),
(101,'wp_notes_notify','1','on'),
(102,'initial_db_version','61833','on'),
(103,'wp_user_roles','a:7:{s:13:\"administrator\";a:2:{s:4:\"name\";s:13:\"Administrator\";s:12:\"capabilities\";a:120:{s:13:\"switch_themes\";b:1;s:11:\"edit_themes\";b:1;s:16:\"activate_plugins\";b:1;s:12:\"edit_plugins\";b:1;s:10:\"edit_users\";b:1;s:10:\"edit_files\";b:1;s:14:\"manage_options\";b:1;s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:6:\"import\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:8:\"level_10\";b:1;s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:12:\"delete_users\";b:1;s:12:\"create_users\";b:1;s:17:\"unfiltered_upload\";b:1;s:14:\"edit_dashboard\";b:1;s:14:\"update_plugins\";b:1;s:14:\"delete_plugins\";b:1;s:15:\"install_plugins\";b:1;s:13:\"update_themes\";b:1;s:14:\"install_themes\";b:1;s:11:\"update_core\";b:1;s:10:\"list_users\";b:1;s:12:\"remove_users\";b:1;s:13:\"promote_users\";b:1;s:18:\"edit_theme_options\";b:1;s:13:\"delete_themes\";b:1;s:6:\"export\";b:1;s:18:\"manage_woocommerce\";b:1;s:16:\"create_customers\";b:1;s:24:\"view_woocommerce_reports\";b:1;s:12:\"edit_product\";b:1;s:12:\"read_product\";b:1;s:14:\"delete_product\";b:1;s:13:\"edit_products\";b:1;s:20:\"edit_others_products\";b:1;s:16:\"publish_products\";b:1;s:21:\"read_private_products\";b:1;s:15:\"delete_products\";b:1;s:23:\"delete_private_products\";b:1;s:25:\"delete_published_products\";b:1;s:22:\"delete_others_products\";b:1;s:21:\"edit_private_products\";b:1;s:23:\"edit_published_products\";b:1;s:20:\"manage_product_terms\";b:1;s:18:\"edit_product_terms\";b:1;s:20:\"delete_product_terms\";b:1;s:20:\"assign_product_terms\";b:1;s:15:\"edit_shop_order\";b:1;s:15:\"read_shop_order\";b:1;s:17:\"delete_shop_order\";b:1;s:16:\"edit_shop_orders\";b:1;s:23:\"edit_others_shop_orders\";b:1;s:19:\"publish_shop_orders\";b:1;s:24:\"read_private_shop_orders\";b:1;s:18:\"delete_shop_orders\";b:1;s:26:\"delete_private_shop_orders\";b:1;s:28:\"delete_published_shop_orders\";b:1;s:25:\"delete_others_shop_orders\";b:1;s:24:\"edit_private_shop_orders\";b:1;s:26:\"edit_published_shop_orders\";b:1;s:23:\"manage_shop_order_terms\";b:1;s:21:\"edit_shop_order_terms\";b:1;s:23:\"delete_shop_order_terms\";b:1;s:23:\"assign_shop_order_terms\";b:1;s:16:\"edit_shop_coupon\";b:1;s:16:\"read_shop_coupon\";b:1;s:18:\"delete_shop_coupon\";b:1;s:17:\"edit_shop_coupons\";b:1;s:24:\"edit_others_shop_coupons\";b:1;s:20:\"publish_shop_coupons\";b:1;s:25:\"read_private_shop_coupons\";b:1;s:19:\"delete_shop_coupons\";b:1;s:27:\"delete_private_shop_coupons\";b:1;s:29:\"delete_published_shop_coupons\";b:1;s:26:\"delete_others_shop_coupons\";b:1;s:25:\"edit_private_shop_coupons\";b:1;s:27:\"edit_published_shop_coupons\";b:1;s:24:\"manage_shop_coupon_terms\";b:1;s:22:\"edit_shop_coupon_terms\";b:1;s:24:\"delete_shop_coupon_terms\";b:1;s:24:\"assign_shop_coupon_terms\";b:1;s:42:\"elementor_atomic_widgets_access_styles_tab\";b:1;s:45:\"elementor_atomic_widgets_edit_local_css_class\";b:1;s:37:\"elementor_global_classes_update_class\";b:1;s:37:\"elementor_global_classes_remove_class\";b:1;s:36:\"elementor_global_classes_apply_class\";b:1;}}s:6:\"editor\";a:2:{s:4:\"name\";s:6:\"Editor\";s:12:\"capabilities\";a:38:{s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:42:\"elementor_atomic_widgets_access_styles_tab\";b:1;s:45:\"elementor_atomic_widgets_edit_local_css_class\";b:1;s:37:\"elementor_global_classes_remove_class\";b:1;s:36:\"elementor_global_classes_apply_class\";b:1;}}s:6:\"author\";a:2:{s:4:\"name\";s:6:\"Author\";s:12:\"capabilities\";a:14:{s:12:\"upload_files\";b:1;s:10:\"edit_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:42:\"elementor_atomic_widgets_access_styles_tab\";b:1;s:45:\"elementor_atomic_widgets_edit_local_css_class\";b:1;s:37:\"elementor_global_classes_remove_class\";b:1;s:36:\"elementor_global_classes_apply_class\";b:1;}}s:11:\"contributor\";a:2:{s:4:\"name\";s:11:\"Contributor\";s:12:\"capabilities\";a:9:{s:10:\"edit_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;s:42:\"elementor_atomic_widgets_access_styles_tab\";b:1;s:45:\"elementor_atomic_widgets_edit_local_css_class\";b:1;s:37:\"elementor_global_classes_remove_class\";b:1;s:36:\"elementor_global_classes_apply_class\";b:1;}}s:10:\"subscriber\";a:2:{s:4:\"name\";s:10:\"Subscriber\";s:12:\"capabilities\";a:2:{s:4:\"read\";b:1;s:7:\"level_0\";b:1;}}s:8:\"customer\";a:2:{s:4:\"name\";s:8:\"Customer\";s:12:\"capabilities\";a:1:{s:4:\"read\";b:1;}}s:12:\"shop_manager\";a:2:{s:4:\"name\";s:12:\"Shop manager\";s:12:\"capabilities\";a:97:{s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:4:\"read\";b:1;s:18:\"read_private_pages\";b:1;s:18:\"read_private_posts\";b:1;s:10:\"edit_posts\";b:1;s:10:\"edit_pages\";b:1;s:20:\"edit_published_posts\";b:1;s:20:\"edit_published_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"edit_private_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:17:\"edit_others_pages\";b:1;s:13:\"publish_posts\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_posts\";b:1;s:12:\"delete_pages\";b:1;s:20:\"delete_private_pages\";b:1;s:20:\"delete_private_posts\";b:1;s:22:\"delete_published_pages\";b:1;s:22:\"delete_published_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:19:\"delete_others_pages\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:17:\"moderate_comments\";b:1;s:12:\"upload_files\";b:1;s:6:\"export\";b:1;s:6:\"import\";b:1;s:10:\"list_users\";b:1;s:18:\"edit_theme_options\";b:1;s:18:\"manage_woocommerce\";b:1;s:16:\"create_customers\";b:1;s:24:\"view_woocommerce_reports\";b:1;s:12:\"edit_product\";b:1;s:12:\"read_product\";b:1;s:14:\"delete_product\";b:1;s:13:\"edit_products\";b:1;s:20:\"edit_others_products\";b:1;s:16:\"publish_products\";b:1;s:21:\"read_private_products\";b:1;s:15:\"delete_products\";b:1;s:23:\"delete_private_products\";b:1;s:25:\"delete_published_products\";b:1;s:22:\"delete_others_products\";b:1;s:21:\"edit_private_products\";b:1;s:23:\"edit_published_products\";b:1;s:20:\"manage_product_terms\";b:1;s:18:\"edit_product_terms\";b:1;s:20:\"delete_product_terms\";b:1;s:20:\"assign_product_terms\";b:1;s:15:\"edit_shop_order\";b:1;s:15:\"read_shop_order\";b:1;s:17:\"delete_shop_order\";b:1;s:16:\"edit_shop_orders\";b:1;s:23:\"edit_others_shop_orders\";b:1;s:19:\"publish_shop_orders\";b:1;s:24:\"read_private_shop_orders\";b:1;s:18:\"delete_shop_orders\";b:1;s:26:\"delete_private_shop_orders\";b:1;s:28:\"delete_published_shop_orders\";b:1;s:25:\"delete_others_shop_orders\";b:1;s:24:\"edit_private_shop_orders\";b:1;s:26:\"edit_published_shop_orders\";b:1;s:23:\"manage_shop_order_terms\";b:1;s:21:\"edit_shop_order_terms\";b:1;s:23:\"delete_shop_order_terms\";b:1;s:23:\"assign_shop_order_terms\";b:1;s:16:\"edit_shop_coupon\";b:1;s:16:\"read_shop_coupon\";b:1;s:18:\"delete_shop_coupon\";b:1;s:17:\"edit_shop_coupons\";b:1;s:24:\"edit_others_shop_coupons\";b:1;s:20:\"publish_shop_coupons\";b:1;s:25:\"read_private_shop_coupons\";b:1;s:19:\"delete_shop_coupons\";b:1;s:27:\"delete_private_shop_coupons\";b:1;s:29:\"delete_published_shop_coupons\";b:1;s:26:\"delete_others_shop_coupons\";b:1;s:25:\"edit_private_shop_coupons\";b:1;s:27:\"edit_published_shop_coupons\";b:1;s:24:\"manage_shop_coupon_terms\";b:1;s:22:\"edit_shop_coupon_terms\";b:1;s:24:\"delete_shop_coupon_terms\";b:1;s:24:\"assign_shop_coupon_terms\";b:1;s:42:\"elementor_atomic_widgets_access_styles_tab\";b:1;s:45:\"elementor_atomic_widgets_edit_local_css_class\";b:1;s:37:\"elementor_global_classes_remove_class\";b:1;s:36:\"elementor_global_classes_apply_class\";b:1;}}}','on'),
(104,'fresh_site','0','off'),
(132,'WPLANG','fa_IR','auto'),
(139,'woocommerce_newly_installed','no','auto'),
(140,'woocommerce_order_stats_has_fulfillment_column','no','off'),
(141,'woocommerce_schema_version','920','auto'),
(142,'woocommerce_store_address','','on'),
(143,'woocommerce_store_address_2','','on'),
(144,'woocommerce_store_city','','on'),
(146,'woocommerce_store_postcode','','on'),
(147,'woocommerce_allowed_countries','all','on'),
(148,'woocommerce_all_except_countries','','on'),
(149,'woocommerce_specific_allowed_countries','','on'),
(150,'woocommerce_ship_to_countries','','on'),
(151,'woocommerce_specific_ship_to_countries','','on'),
(153,'woocommerce_address_autocomplete_enabled','no','on'),
(154,'woocommerce_calc_taxes','no','on'),
(155,'woocommerce_enable_coupons','yes','on'),
(156,'woocommerce_calc_discounts_sequentially','no','off'),
(158,'woocommerce_currency_pos','right_space','on'),
(159,'woocommerce_price_thousand_sep',',','on'),
(160,'woocommerce_price_decimal_sep','.','on'),
(163,'woocommerce_cart_redirect_after_add','no','on'),
(164,'woocommerce_enable_ajax_add_to_cart','yes','on'),
(166,'woocommerce_weight_unit','lbs','on'),
(167,'woocommerce_dimension_unit','in','on'),
(168,'woocommerce_enable_reviews','yes','on'),
(169,'woocommerce_review_rating_verification_label','yes','off'),
(170,'woocommerce_review_rating_verification_required','no','off'),
(171,'woocommerce_enable_review_rating','yes','on'),
(172,'woocommerce_review_rating_required','yes','off'),
(173,'woocommerce_manage_stock','yes','on'),
(174,'woocommerce_hold_stock_minutes','60','off'),
(175,'woocommerce_notify_low_stock','yes','off'),
(176,'woocommerce_notify_no_stock','yes','off'),
(177,'woocommerce_notify_backorder','yes','off'),
(179,'woocommerce_notify_low_stock_amount','2','off'),
(180,'woocommerce_notify_no_stock_amount','0','on'),
(182,'woocommerce_stock_format','','on'),
(183,'woocommerce_file_download_method','force','off'),
(184,'woocommerce_downloads_redirect_fallback_allowed','no','off'),
(185,'woocommerce_downloads_require_login','no','off'),
(186,'woocommerce_downloads_grant_access_after_payment','yes','off'),
(187,'woocommerce_downloads_deliver_inline','','off'),
(188,'woocommerce_downloads_add_hash_to_filename','yes','on'),
(189,'woocommerce_downloads_count_partial','yes','on'),
(193,'woocommerce_product_match_featured_image_by_sku','no','on'),
(194,'woocommerce_prices_include_tax','no','on'),
(195,'woocommerce_tax_based_on','shipping','on'),
(196,'woocommerce_shipping_tax_class','inherit','on'),
(197,'woocommerce_tax_round_at_subtotal','no','on'),
(198,'woocommerce_tax_classes','','on'),
(199,'woocommerce_tax_display_shop','excl','on'),
(200,'woocommerce_tax_display_cart','excl','on'),
(201,'woocommerce_price_display_suffix','','on'),
(202,'woocommerce_tax_total_display','itemized','off'),
(203,'woocommerce_enable_shipping_calc','yes','off'),
(204,'woocommerce_shipping_cost_requires_address','no','on'),
(205,'woocommerce_shipping_hide_rates_when_free','no','off'),
(206,'woocommerce_ship_to_destination','billing','off'),
(207,'woocommerce_shipping_debug_mode','no','on'),
(209,'woocommerce_enable_checkout_login_reminder','no','off'),
(210,'woocommerce_enable_signup_and_login_from_checkout','no','off'),
(212,'woocommerce_registration_generate_password','yes','off'),
(213,'woocommerce_registration_generate_username','yes','off'),
(214,'woocommerce_erasure_request_removes_order_data','no','off'),
(215,'woocommerce_erasure_request_removes_download_data','no','off'),
(216,'woocommerce_allow_bulk_remove_personal_data','no','off'),
(219,'woocommerce_delete_inactive_accounts','a:2:{s:6:\"number\";s:0:\"\";s:4:\"unit\";s:6:\"months\";}','off'),
(220,'woocommerce_trash_pending_orders','','off'),
(221,'woocommerce_trash_failed_orders','','off'),
(222,'woocommerce_trash_cancelled_orders','','off'),
(223,'woocommerce_anonymize_refunded_orders','a:2:{s:6:\"number\";s:0:\"\";s:4:\"unit\";s:6:\"months\";}','off'),
(224,'woocommerce_anonymize_completed_orders','a:2:{s:6:\"number\";s:0:\"\";s:4:\"unit\";s:6:\"months\";}','off'),
(226,'woocommerce_email_reply_to_enabled','no','off'),
(227,'woocommerce_email_reply_to_name','','off'),
(228,'woocommerce_email_reply_to_address','','off'),
(229,'woocommerce_email_header_image','','off'),
(230,'woocommerce_email_header_image_width','120','on'),
(231,'woocommerce_email_header_alignment','left','on'),
(232,'woocommerce_email_font_family','Helvetica','on'),
(233,'woocommerce_email_footer_text','{site_title}<br />{store_address}','off'),
(234,'woocommerce_email_base_color','#8526ff','off'),
(235,'woocommerce_email_background_color','#ffffff','off'),
(236,'woocommerce_email_body_background_color','#ffffff','off'),
(237,'woocommerce_email_text_color','#1e1e1e','off'),
(238,'woocommerce_email_footer_text_color','#787c82','off'),
(239,'woocommerce_email_auto_sync_with_theme','yes','off'),
(249,'woocommerce_unforce_ssl_checkout','no','on'),
(250,'woocommerce_checkout_pay_endpoint','order-pay','on'),
(251,'woocommerce_checkout_order_received_endpoint','order-received','on'),
(252,'woocommerce_myaccount_add_payment_method_endpoint','add-payment-method','on'),
(253,'woocommerce_myaccount_delete_payment_method_endpoint','delete-payment-method','on'),
(254,'woocommerce_myaccount_set_default_payment_method_endpoint','set-default-payment-method','on'),
(255,'woocommerce_myaccount_orders_endpoint','orders','on'),
(256,'woocommerce_myaccount_view_order_endpoint','view-order','on'),
(257,'woocommerce_myaccount_downloads_endpoint','downloads','on'),
(258,'woocommerce_myaccount_edit_account_endpoint','edit-account','on'),
(259,'woocommerce_myaccount_edit_address_endpoint','edit-address','on'),
(260,'woocommerce_myaccount_payment_methods_endpoint','payment-methods','on'),
(261,'woocommerce_myaccount_lost_password_endpoint','lost-password','on'),
(262,'woocommerce_logout_endpoint','customer-logout','on'),
(267,'woocommerce_feature_rate_limit_checkout_enabled','no','on'),
(268,'woocommerce_feature_order_withdrawal_enabled','no','on'),
(269,'woocommerce_queue_flush_rewrite_rules','no','auto'),
(270,'woocommerce_feature_order_attribution_enabled','yes','on'),
(273,'woocommerce_feature_deferred_transactional_emails_enabled','no','on'),
(274,'woocommerce_feature_customer_review_request_enabled','no','on'),
(275,'woocommerce_feature_email_improvements_enabled','yes','on'),
(278,'woocommerce_email_improvements_disabled_count','1','auto'),
(279,'woocommerce_email_improvements_first_disabled_at','2026-11-29 13:34:44','auto'),
(280,'woocommerce_email_improvements_last_disabled_at','2026-11-29 13:34:44','auto'),
(281,'woocommerce_feature_blueprint_enabled','yes','on'),
(282,'woocommerce_feature_cost_of_goods_sold_enabled','no','on'),
(283,'woocommerce_feature_product_gallery_videos_enabled','no','on'),
(285,'woocommerce_feature_block_email_editor_enabled','no','on'),
(286,'woocommerce_feature_mcp_integration_enabled','no','on'),
(289,'woocommerce_cart_save_for_later_enabled','no','on'),
(290,'woocommerce_product_wishlist_enabled','no','on'),
(291,'woocommerce_feature_product_instance_caching_enabled','yes','on'),
(292,'woocommerce_feature_customer_stock_notifications_enabled','no','on'),
(293,'woocommerce_feature_block_editor_unified_assets_enabled','no','on'),
(294,'woocommerce_single_image_width','600','on'),
(295,'woocommerce_thumbnail_image_width','300','on'),
(296,'woocommerce_checkout_highlight_required_fields','yes','on'),
(299,'woocommerce_permalinks','a:5:{s:12:\"product_base\";s:7:\"product\";s:13:\"category_base\";s:16:\"product-category\";s:8:\"tag_base\";s:11:\"product-tag\";s:14:\"attribute_base\";s:0:\"\";s:22:\"use_verbose_page_rules\";b:0;}','auto'),
(310,'woocommerce_version','11.2.1','auto'),
(311,'woocommerce_db_version','11.2.1','auto'),
(383,'woocommerce_checkout_phone_field','optional','auto'),
(384,'woocommerce_checkout_company_field','hidden','auto'),
(385,'woocommerce_checkout_address_2_field','optional','auto'),
(392,'action_scheduler_migration_status','complete','auto'),
(418,'woocommerce_gateway_order','a:4:{s:33:\"_wc_offline_payment_methods_group\";i:0;s:4:\"bacs\";i:1;s:6:\"cheque\";i:2;s:3:\"cod\";i:3;}','auto'),
(430,'woocommerce_coming_soon','no','auto'),
(431,'woocommerce_store_pages_only','yes','auto'),
(432,'woocommerce_email_improvements_enabled_count','1','auto'),
(433,'woocommerce_email_improvements_first_enabled_at','2026-11-29 13:56:51','auto'),
(434,'woocommerce_email_improvements_last_enabled_at','2026-11-29 13:56:51','auto'),
(435,'woocommerce_email_improvements_default_enabled','yes','auto'),
(436,'woocommerce_customer_stock_notifications_allow_signups','yes','auto'),
(437,'woocommerce_analytics_scheduled_import','yes','auto'),
(438,'woocommerce_admin_scheduler_last_processed_order_modified_date','2026-11-29 13:56:54','off'),
(439,'woocommerce_admin_scheduler_last_processed_order_id','0','off'),
(440,'woocommerce_initial_installed_version','11.2.1','off'),
(10000,'siteurl','http://127.0.0.1:19315/','yes'),
(10001,'home','http://127.0.0.1:19315/','yes'),
(10002,'blogname','دولوپرشیاشاپ وان','yes'),
(10003,'blogdescription','فروشگاه جامع آزمایشی','yes'),
(10004,'admin_email','one-admin@example.test','yes'),
(10005,'active_plugins','a:2:{i:0;s:23:\"elementor/elementor.php\";i:1;s:27:\"woocommerce/woocommerce.php\";}','yes'),
(10006,'template','developersiashop','yes'),
(10007,'stylesheet','developersiashop','yes'),
(10008,'current_theme','DevelopersiaShop','yes'),
(10009,'theme_mods_developersiashop','a:4:{s:17:\"developersia_demo\";s:3:\"one\";s:18:\"custom_css_post_id\";i:-1;s:32:\"developersiashop_search_keyboard\";b:0;s:32:\"developersiashop_search_synonyms\";s:0:\"\";}','yes'),
(10010,'show_on_front','page','yes'),
(10011,'page_on_front','30','yes'),
(10012,'page_for_posts','0','yes'),
(10013,'permalink_structure','/index.php/%postname%/','yes'),
(10014,'rewrite_rules','a:280:{s:24:\"^wc-auth/v([1]{1})/(.*)?\";s:63:\"index.php?wc-auth-version=$matches[1]&wc-auth-route=$matches[2]\";s:21:\"^wc/file/transient/?$\";s:33:\"index.php?wc-transient-file-name=\";s:24:\"^wc/file/transient/(.+)$\";s:44:\"index.php?wc-transient-file-name=$matches[1]\";s:22:\"^wc-api/v([1-3]{1})/?$\";s:51:\"index.php?wc-api-version=$matches[1]&wc-api-route=/\";s:24:\"^wc-api/v([1-3]{1})(.*)?\";s:61:\"index.php?wc-api-version=$matches[1]&wc-api-route=$matches[2]\";s:17:\"index.php/shop/?$\";s:27:\"index.php?post_type=product\";s:47:\"index.php/shop/feed/(feed|rdf|rss|rss2|atom)/?$\";s:44:\"index.php?post_type=product&feed=$matches[1]\";s:42:\"index.php/shop/(feed|rdf|rss|rss2|atom)/?$\";s:44:\"index.php?post_type=product&feed=$matches[1]\";s:34:\"index.php/shop/page/([0-9]{1,})/?$\";s:45:\"index.php?post_type=product&paged=$matches[1]\";s:11:\"^wp-json/?$\";s:22:\"index.php?rest_route=/\";s:14:\"^wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:21:\"^index.php/wp-json/?$\";s:22:\"index.php?rest_route=/\";s:24:\"^index.php/wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:17:\"^wp-sitemap\\.xml$\";s:23:\"index.php?sitemap=index\";s:17:\"^wp-sitemap\\.xsl$\";s:36:\"index.php?sitemap-stylesheet=sitemap\";s:23:\"^wp-sitemap-index\\.xsl$\";s:34:\"index.php?sitemap-stylesheet=index\";s:48:\"^wp-sitemap-([a-z]+?)-([a-z\\d_-]+?)-(\\d+?)\\.xml$\";s:75:\"index.php?sitemap=$matches[1]&sitemap-subtype=$matches[2]&paged=$matches[3]\";s:34:\"^wp-sitemap-([a-z]+?)-(\\d+?)\\.xml$\";s:47:\"index.php?sitemap=$matches[1]&paged=$matches[2]\";s:15:\"^checkout-link$\";s:28:\"index.php?checkout-link=true\";s:57:\"index.php/category/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:52:\"index.php/category/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:33:\"index.php/category/(.+?)/embed/?$\";s:46:\"index.php?category_name=$matches[1]&embed=true\";s:45:\"index.php/category/(.+?)/page/?([0-9]{1,})/?$\";s:53:\"index.php?category_name=$matches[1]&paged=$matches[2]\";s:53:\"index.php/category/(.+?)/wc/file/transient(/(.*))?/?$\";s:65:\"index.php?category_name=$matches[1]&wc/file/transient=$matches[3]\";s:42:\"index.php/category/(.+?)/wc-api(/(.*))?/?$\";s:54:\"index.php?category_name=$matches[1]&wc-api=$matches[3]\";s:27:\"index.php/category/(.+?)/?$\";s:35:\"index.php?category_name=$matches[1]\";s:54:\"index.php/tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:49:\"index.php/tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:30:\"index.php/tag/([^/]+)/embed/?$\";s:36:\"index.php?tag=$matches[1]&embed=true\";s:42:\"index.php/tag/([^/]+)/page/?([0-9]{1,})/?$\";s:43:\"index.php?tag=$matches[1]&paged=$matches[2]\";s:50:\"index.php/tag/([^/]+)/wc/file/transient(/(.*))?/?$\";s:55:\"index.php?tag=$matches[1]&wc/file/transient=$matches[3]\";s:39:\"index.php/tag/([^/]+)/wc-api(/(.*))?/?$\";s:44:\"index.php?tag=$matches[1]&wc-api=$matches[3]\";s:24:\"index.php/tag/([^/]+)/?$\";s:25:\"index.php?tag=$matches[1]\";s:55:\"index.php/type/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:50:\"index.php/type/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:31:\"index.php/type/([^/]+)/embed/?$\";s:44:\"index.php?post_format=$matches[1]&embed=true\";s:43:\"index.php/type/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?post_format=$matches[1]&paged=$matches[2]\";s:25:\"index.php/type/([^/]+)/?$\";s:33:\"index.php?post_format=$matches[1]\";s:56:\"index.php/e-floating-buttons/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:66:\"index.php/e-floating-buttons/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:86:\"index.php/e-floating-buttons/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:81:\"index.php/e-floating-buttons/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:81:\"index.php/e-floating-buttons/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:62:\"index.php/e-floating-buttons/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:45:\"index.php/e-floating-buttons/([^/]+)/embed/?$\";s:51:\"index.php?e-floating-buttons=$matches[1]&embed=true\";s:49:\"index.php/e-floating-buttons/([^/]+)/trackback/?$\";s:45:\"index.php?e-floating-buttons=$matches[1]&tb=1\";s:57:\"index.php/e-floating-buttons/([^/]+)/page/?([0-9]{1,})/?$\";s:58:\"index.php?e-floating-buttons=$matches[1]&paged=$matches[2]\";s:64:\"index.php/e-floating-buttons/([^/]+)/comment-page-([0-9]{1,})/?$\";s:58:\"index.php?e-floating-buttons=$matches[1]&cpage=$matches[2]\";s:65:\"index.php/e-floating-buttons/([^/]+)/wc/file/transient(/(.*))?/?$\";s:70:\"index.php?e-floating-buttons=$matches[1]&wc/file/transient=$matches[3]\";s:54:\"index.php/e-floating-buttons/([^/]+)/wc-api(/(.*))?/?$\";s:59:\"index.php?e-floating-buttons=$matches[1]&wc-api=$matches[3]\";s:71:\"index.php/e-floating-buttons/[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:82:\"index.php/e-floating-buttons/[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:60:\"index.php/e-floating-buttons/[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:71:\"index.php/e-floating-buttons/[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:53:\"index.php/e-floating-buttons/([^/]+)(?:/([0-9]+))?/?$\";s:57:\"index.php?e-floating-buttons=$matches[1]&page=$matches[2]\";s:45:\"index.php/e-floating-buttons/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:55:\"index.php/e-floating-buttons/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:75:\"index.php/e-floating-buttons/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:70:\"index.php/e-floating-buttons/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:70:\"index.php/e-floating-buttons/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:51:\"index.php/e-floating-buttons/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:57:\"index.php/elementor_component/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:67:\"index.php/elementor_component/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:87:\"index.php/elementor_component/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:82:\"index.php/elementor_component/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:82:\"index.php/elementor_component/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:63:\"index.php/elementor_component/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:46:\"index.php/elementor_component/([^/]+)/embed/?$\";s:52:\"index.php?elementor_component=$matches[1]&embed=true\";s:50:\"index.php/elementor_component/([^/]+)/trackback/?$\";s:46:\"index.php?elementor_component=$matches[1]&tb=1\";s:58:\"index.php/elementor_component/([^/]+)/page/?([0-9]{1,})/?$\";s:59:\"index.php?elementor_component=$matches[1]&paged=$matches[2]\";s:65:\"index.php/elementor_component/([^/]+)/comment-page-([0-9]{1,})/?$\";s:59:\"index.php?elementor_component=$matches[1]&cpage=$matches[2]\";s:66:\"index.php/elementor_component/([^/]+)/wc/file/transient(/(.*))?/?$\";s:71:\"index.php?elementor_component=$matches[1]&wc/file/transient=$matches[3]\";s:55:\"index.php/elementor_component/([^/]+)/wc-api(/(.*))?/?$\";s:60:\"index.php?elementor_component=$matches[1]&wc-api=$matches[3]\";s:72:\"index.php/elementor_component/[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:83:\"index.php/elementor_component/[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:61:\"index.php/elementor_component/[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:72:\"index.php/elementor_component/[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:54:\"index.php/elementor_component/([^/]+)(?:/([0-9]+))?/?$\";s:58:\"index.php?elementor_component=$matches[1]&page=$matches[2]\";s:46:\"index.php/elementor_component/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:56:\"index.php/elementor_component/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:76:\"index.php/elementor_component/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:71:\"index.php/elementor_component/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:71:\"index.php/elementor_component/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:52:\"index.php/elementor_component/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:57:\"index.php/برند/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?product_brand=$matches[1]&feed=$matches[2]\";s:52:\"index.php/برند/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?product_brand=$matches[1]&feed=$matches[2]\";s:33:\"index.php/برند/(.+?)/embed/?$\";s:46:\"index.php?product_brand=$matches[1]&embed=true\";s:45:\"index.php/برند/(.+?)/page/?([0-9]{1,})/?$\";s:53:\"index.php?product_brand=$matches[1]&paged=$matches[2]\";s:27:\"index.php/برند/(.+?)/?$\";s:35:\"index.php?product_brand=$matches[1]\";s:65:\"index.php/product-category/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?product_cat=$matches[1]&feed=$matches[2]\";s:60:\"index.php/product-category/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?product_cat=$matches[1]&feed=$matches[2]\";s:41:\"index.php/product-category/(.+?)/embed/?$\";s:44:\"index.php?product_cat=$matches[1]&embed=true\";s:53:\"index.php/product-category/(.+?)/page/?([0-9]{1,})/?$\";s:51:\"index.php?product_cat=$matches[1]&paged=$matches[2]\";s:35:\"index.php/product-category/(.+?)/?$\";s:33:\"index.php?product_cat=$matches[1]\";s:62:\"index.php/product-tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?product_tag=$matches[1]&feed=$matches[2]\";s:57:\"index.php/product-tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?product_tag=$matches[1]&feed=$matches[2]\";s:38:\"index.php/product-tag/([^/]+)/embed/?$\";s:44:\"index.php?product_tag=$matches[1]&embed=true\";s:50:\"index.php/product-tag/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?product_tag=$matches[1]&paged=$matches[2]\";s:32:\"index.php/product-tag/([^/]+)/?$\";s:33:\"index.php?product_tag=$matches[1]\";s:45:\"index.php/product/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:55:\"index.php/product/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:75:\"index.php/product/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:70:\"index.php/product/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:70:\"index.php/product/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:51:\"index.php/product/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:34:\"index.php/product/([^/]+)/embed/?$\";s:40:\"index.php?product=$matches[1]&embed=true\";s:38:\"index.php/product/([^/]+)/trackback/?$\";s:34:\"index.php?product=$matches[1]&tb=1\";s:58:\"index.php/product/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:46:\"index.php?product=$matches[1]&feed=$matches[2]\";s:53:\"index.php/product/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:46:\"index.php?product=$matches[1]&feed=$matches[2]\";s:46:\"index.php/product/([^/]+)/page/?([0-9]{1,})/?$\";s:47:\"index.php?product=$matches[1]&paged=$matches[2]\";s:53:\"index.php/product/([^/]+)/comment-page-([0-9]{1,})/?$\";s:47:\"index.php?product=$matches[1]&cpage=$matches[2]\";s:54:\"index.php/product/([^/]+)/wc/file/transient(/(.*))?/?$\";s:59:\"index.php?product=$matches[1]&wc/file/transient=$matches[3]\";s:43:\"index.php/product/([^/]+)/wc-api(/(.*))?/?$\";s:48:\"index.php?product=$matches[1]&wc-api=$matches[3]\";s:60:\"index.php/product/[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:71:\"index.php/product/[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:49:\"index.php/product/[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:60:\"index.php/product/[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:42:\"index.php/product/([^/]+)(?:/([0-9]+))?/?$\";s:46:\"index.php?product=$matches[1]&page=$matches[2]\";s:34:\"index.php/product/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:44:\"index.php/product/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:64:\"index.php/product/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:59:\"index.php/product/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:59:\"index.php/product/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:40:\"index.php/product/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:52:\"index.php/e_global_class/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:62:\"index.php/e_global_class/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:82:\"index.php/e_global_class/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:77:\"index.php/e_global_class/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:77:\"index.php/e_global_class/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:58:\"index.php/e_global_class/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:41:\"index.php/e_global_class/([^/]+)/embed/?$\";s:47:\"index.php?e_global_class=$matches[1]&embed=true\";s:45:\"index.php/e_global_class/([^/]+)/trackback/?$\";s:41:\"index.php?e_global_class=$matches[1]&tb=1\";s:53:\"index.php/e_global_class/([^/]+)/page/?([0-9]{1,})/?$\";s:54:\"index.php?e_global_class=$matches[1]&paged=$matches[2]\";s:60:\"index.php/e_global_class/([^/]+)/comment-page-([0-9]{1,})/?$\";s:54:\"index.php?e_global_class=$matches[1]&cpage=$matches[2]\";s:61:\"index.php/e_global_class/([^/]+)/wc/file/transient(/(.*))?/?$\";s:66:\"index.php?e_global_class=$matches[1]&wc/file/transient=$matches[3]\";s:50:\"index.php/e_global_class/([^/]+)/wc-api(/(.*))?/?$\";s:55:\"index.php?e_global_class=$matches[1]&wc-api=$matches[3]\";s:67:\"index.php/e_global_class/[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:78:\"index.php/e_global_class/[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:56:\"index.php/e_global_class/[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:67:\"index.php/e_global_class/[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:49:\"index.php/e_global_class/([^/]+)(?:/([0-9]+))?/?$\";s:53:\"index.php?e_global_class=$matches[1]&page=$matches[2]\";s:41:\"index.php/e_global_class/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:51:\"index.php/e_global_class/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:71:\"index.php/e_global_class/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:66:\"index.php/e_global_class/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:66:\"index.php/e_global_class/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:47:\"index.php/e_global_class/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:53:\"index.php/e_default_style/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:63:\"index.php/e_default_style/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:83:\"index.php/e_default_style/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:78:\"index.php/e_default_style/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:78:\"index.php/e_default_style/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:59:\"index.php/e_default_style/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:42:\"index.php/e_default_style/([^/]+)/embed/?$\";s:48:\"index.php?e_default_style=$matches[1]&embed=true\";s:46:\"index.php/e_default_style/([^/]+)/trackback/?$\";s:42:\"index.php?e_default_style=$matches[1]&tb=1\";s:54:\"index.php/e_default_style/([^/]+)/page/?([0-9]{1,})/?$\";s:55:\"index.php?e_default_style=$matches[1]&paged=$matches[2]\";s:61:\"index.php/e_default_style/([^/]+)/comment-page-([0-9]{1,})/?$\";s:55:\"index.php?e_default_style=$matches[1]&cpage=$matches[2]\";s:62:\"index.php/e_default_style/([^/]+)/wc/file/transient(/(.*))?/?$\";s:67:\"index.php?e_default_style=$matches[1]&wc/file/transient=$matches[3]\";s:51:\"index.php/e_default_style/([^/]+)/wc-api(/(.*))?/?$\";s:56:\"index.php?e_default_style=$matches[1]&wc-api=$matches[3]\";s:68:\"index.php/e_default_style/[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:79:\"index.php/e_default_style/[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:57:\"index.php/e_default_style/[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:68:\"index.php/e_default_style/[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:50:\"index.php/e_default_style/([^/]+)(?:/([0-9]+))?/?$\";s:54:\"index.php?e_default_style=$matches[1]&page=$matches[2]\";s:42:\"index.php/e_default_style/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:52:\"index.php/e_default_style/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:72:\"index.php/e_default_style/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:67:\"index.php/e_default_style/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:67:\"index.php/e_default_style/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:48:\"index.php/e_default_style/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:12:\"robots\\.txt$\";s:18:\"index.php?robots=1\";s:13:\"favicon\\.ico$\";s:19:\"index.php?favicon=1\";s:12:\"sitemap\\.xml\";s:23:\"index.php?sitemap=index\";s:48:\".*wp-(atom|rdf|rss|rss2|feed|commentsrss2)\\.php$\";s:18:\"index.php?feed=old\";s:20:\".*wp-app\\.php(/.*)?$\";s:19:\"index.php?error=403\";s:18:\".*wp-register.php$\";s:23:\"index.php?register=true\";s:42:\"index.php/feed/(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:37:\"index.php/(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:18:\"index.php/embed/?$\";s:21:\"index.php?&embed=true\";s:30:\"index.php/page/?([0-9]{1,})/?$\";s:28:\"index.php?&paged=$matches[1]\";s:37:\"index.php/comment-page-([0-9]{1,})/?$\";s:39:\"index.php?&page_id=30&cpage=$matches[1]\";s:38:\"index.php/wc/file/transient(/(.*))?/?$\";s:40:\"index.php?&wc/file/transient=$matches[2]\";s:27:\"index.php/wc-api(/(.*))?/?$\";s:29:\"index.php?&wc-api=$matches[2]\";s:51:\"index.php/comments/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:46:\"index.php/comments/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:27:\"index.php/comments/embed/?$\";s:21:\"index.php?&embed=true\";s:47:\"index.php/comments/wc/file/transient(/(.*))?/?$\";s:40:\"index.php?&wc/file/transient=$matches[2]\";s:36:\"index.php/comments/wc-api(/(.*))?/?$\";s:29:\"index.php?&wc-api=$matches[2]\";s:54:\"index.php/search/(.+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:49:\"index.php/search/(.+)/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:30:\"index.php/search/(.+)/embed/?$\";s:34:\"index.php?s=$matches[1]&embed=true\";s:42:\"index.php/search/(.+)/page/?([0-9]{1,})/?$\";s:41:\"index.php?s=$matches[1]&paged=$matches[2]\";s:50:\"index.php/search/(.+)/wc/file/transient(/(.*))?/?$\";s:53:\"index.php?s=$matches[1]&wc/file/transient=$matches[3]\";s:39:\"index.php/search/(.+)/wc-api(/(.*))?/?$\";s:42:\"index.php?s=$matches[1]&wc-api=$matches[3]\";s:24:\"index.php/search/(.+)/?$\";s:23:\"index.php?s=$matches[1]\";s:57:\"index.php/author/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:52:\"index.php/author/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:33:\"index.php/author/([^/]+)/embed/?$\";s:44:\"index.php?author_name=$matches[1]&embed=true\";s:45:\"index.php/author/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?author_name=$matches[1]&paged=$matches[2]\";s:53:\"index.php/author/([^/]+)/wc/file/transient(/(.*))?/?$\";s:63:\"index.php?author_name=$matches[1]&wc/file/transient=$matches[3]\";s:42:\"index.php/author/([^/]+)/wc-api(/(.*))?/?$\";s:52:\"index.php?author_name=$matches[1]&wc-api=$matches[3]\";s:27:\"index.php/author/([^/]+)/?$\";s:33:\"index.php?author_name=$matches[1]\";s:79:\"index.php/([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:74:\"index.php/([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:55:\"index.php/([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/embed/?$\";s:74:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&embed=true\";s:67:\"index.php/([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:81:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&paged=$matches[4]\";s:75:\"index.php/([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/wc/file/transient(/(.*))?/?$\";s:93:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&wc/file/transient=$matches[5]\";s:64:\"index.php/([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/wc-api(/(.*))?/?$\";s:82:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&wc-api=$matches[5]\";s:49:\"index.php/([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/?$\";s:63:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]\";s:66:\"index.php/([0-9]{4})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:61:\"index.php/([0-9]{4})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:42:\"index.php/([0-9]{4})/([0-9]{1,2})/embed/?$\";s:58:\"index.php?year=$matches[1]&monthnum=$matches[2]&embed=true\";s:54:\"index.php/([0-9]{4})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:65:\"index.php?year=$matches[1]&monthnum=$matches[2]&paged=$matches[3]\";s:62:\"index.php/([0-9]{4})/([0-9]{1,2})/wc/file/transient(/(.*))?/?$\";s:77:\"index.php?year=$matches[1]&monthnum=$matches[2]&wc/file/transient=$matches[4]\";s:51:\"index.php/([0-9]{4})/([0-9]{1,2})/wc-api(/(.*))?/?$\";s:66:\"index.php?year=$matches[1]&monthnum=$matches[2]&wc-api=$matches[4]\";s:36:\"index.php/([0-9]{4})/([0-9]{1,2})/?$\";s:47:\"index.php?year=$matches[1]&monthnum=$matches[2]\";s:53:\"index.php/([0-9]{4})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:48:\"index.php/([0-9]{4})/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:29:\"index.php/([0-9]{4})/embed/?$\";s:37:\"index.php?year=$matches[1]&embed=true\";s:41:\"index.php/([0-9]{4})/page/?([0-9]{1,})/?$\";s:44:\"index.php?year=$matches[1]&paged=$matches[2]\";s:49:\"index.php/([0-9]{4})/wc/file/transient(/(.*))?/?$\";s:56:\"index.php?year=$matches[1]&wc/file/transient=$matches[3]\";s:38:\"index.php/([0-9]{4})/wc-api(/(.*))?/?$\";s:45:\"index.php?year=$matches[1]&wc-api=$matches[3]\";s:23:\"index.php/([0-9]{4})/?$\";s:26:\"index.php?year=$matches[1]\";s:37:\"index.php/.?.+?/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:47:\"index.php/.?.+?/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:67:\"index.php/.?.+?/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:62:\"index.php/.?.+?/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:62:\"index.php/.?.+?/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:43:\"index.php/.?.+?/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:26:\"index.php/(.?.+?)/embed/?$\";s:41:\"index.php?pagename=$matches[1]&embed=true\";s:30:\"index.php/(.?.+?)/trackback/?$\";s:35:\"index.php?pagename=$matches[1]&tb=1\";s:50:\"index.php/(.?.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:45:\"index.php/(.?.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:38:\"index.php/(.?.+?)/page/?([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&paged=$matches[2]\";s:45:\"index.php/(.?.+?)/comment-page-([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&cpage=$matches[2]\";s:46:\"index.php/(.?.+?)/wc/file/transient(/(.*))?/?$\";s:60:\"index.php?pagename=$matches[1]&wc/file/transient=$matches[3]\";s:35:\"index.php/(.?.+?)/wc-api(/(.*))?/?$\";s:49:\"index.php?pagename=$matches[1]&wc-api=$matches[3]\";s:38:\"index.php/(.?.+?)/order-pay(/(.*))?/?$\";s:52:\"index.php?pagename=$matches[1]&order-pay=$matches[3]\";s:43:\"index.php/(.?.+?)/order-received(/(.*))?/?$\";s:57:\"index.php?pagename=$matches[1]&order-received=$matches[3]\";s:35:\"index.php/(.?.+?)/orders(/(.*))?/?$\";s:49:\"index.php?pagename=$matches[1]&orders=$matches[3]\";s:39:\"index.php/(.?.+?)/view-order(/(.*))?/?$\";s:53:\"index.php?pagename=$matches[1]&view-order=$matches[3]\";s:38:\"index.php/(.?.+?)/downloads(/(.*))?/?$\";s:52:\"index.php?pagename=$matches[1]&downloads=$matches[3]\";s:41:\"index.php/(.?.+?)/edit-account(/(.*))?/?$\";s:55:\"index.php?pagename=$matches[1]&edit-account=$matches[3]\";s:41:\"index.php/(.?.+?)/edit-address(/(.*))?/?$\";s:55:\"index.php?pagename=$matches[1]&edit-address=$matches[3]\";s:44:\"index.php/(.?.+?)/payment-methods(/(.*))?/?$\";s:58:\"index.php?pagename=$matches[1]&payment-methods=$matches[3]\";s:42:\"index.php/(.?.+?)/lost-password(/(.*))?/?$\";s:56:\"index.php?pagename=$matches[1]&lost-password=$matches[3]\";s:44:\"index.php/(.?.+?)/customer-logout(/(.*))?/?$\";s:58:\"index.php?pagename=$matches[1]&customer-logout=$matches[3]\";s:47:\"index.php/(.?.+?)/add-payment-method(/(.*))?/?$\";s:61:\"index.php?pagename=$matches[1]&add-payment-method=$matches[3]\";s:50:\"index.php/(.?.+?)/delete-payment-method(/(.*))?/?$\";s:64:\"index.php?pagename=$matches[1]&delete-payment-method=$matches[3]\";s:55:\"index.php/(.?.+?)/set-default-payment-method(/(.*))?/?$\";s:69:\"index.php?pagename=$matches[1]&set-default-payment-method=$matches[3]\";s:52:\"index.php/.?.+?/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:63:\"index.php/.?.+?/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:41:\"index.php/.?.+?/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:52:\"index.php/.?.+?/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:34:\"index.php/(.?.+?)(?:/([0-9]+))?/?$\";s:47:\"index.php?pagename=$matches[1]&page=$matches[2]\";s:37:\"index.php/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:47:\"index.php/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:67:\"index.php/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:62:\"index.php/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:62:\"index.php/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:43:\"index.php/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:26:\"index.php/([^/]+)/embed/?$\";s:37:\"index.php?name=$matches[1]&embed=true\";s:30:\"index.php/([^/]+)/trackback/?$\";s:31:\"index.php?name=$matches[1]&tb=1\";s:50:\"index.php/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:45:\"index.php/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:38:\"index.php/([^/]+)/page/?([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&paged=$matches[2]\";s:45:\"index.php/([^/]+)/comment-page-([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&cpage=$matches[2]\";s:46:\"index.php/([^/]+)/wc/file/transient(/(.*))?/?$\";s:56:\"index.php?name=$matches[1]&wc/file/transient=$matches[3]\";s:35:\"index.php/([^/]+)/wc-api(/(.*))?/?$\";s:45:\"index.php?name=$matches[1]&wc-api=$matches[3]\";s:52:\"index.php/[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:63:\"index.php/[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:41:\"index.php/[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:52:\"index.php/[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:34:\"index.php/([^/]+)(?:/([0-9]+))?/?$\";s:43:\"index.php?name=$matches[1]&page=$matches[2]\";s:26:\"index.php/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:36:\"index.php/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:56:\"index.php/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:51:\"index.php/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:51:\"index.php/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:32:\"index.php/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";}','yes'),
(10015,'blog_public','0','yes'),
(10016,'woocommerce_currency','IRT','yes'),
(10017,'woocommerce_price_num_decimals','0','yes'),
(10018,'woocommerce_default_country','IR','yes'),
(10019,'woocommerce_placeholder_image','4','yes'),
(10020,'woocommerce_refund_returns_page_id','9','yes'),
(10021,'woocommerce_terms_page_id','32','yes'),
(10022,'woocommerce_enable_myaccount_registration','yes','yes'),
(10023,'woocommerce_email_from_address','admin@localhost.test','yes'),
(10024,'woocommerce_stock_email_recipient','admin@localhost.test','yes'),
(10025,'woocommerce_cod_settings','a:3:{s:7:\"enabled\";s:3:\"yes\";s:5:\"title\";s:51:\"پرداخت هنگام تحویل (آزمایشی)\";s:11:\"description\";s:62:\"این فروشگاه صرفاً برای آزمایش است.\";}','yes'),
(10026,'woocommerce_free_shipping_1_settings','a:2:{s:5:\"title\";s:38:\"ارسال آزمایشی رایگان\";s:8:\"requires\";s:0:\"\";}','yes'),
(10027,'woocommerce_analytics_enabled','no','yes'),
(10028,'woocommerce_feature_remote_logging_enabled','no','yes'),
(10029,'woocommerce_demo_store','no','yes'),
(10030,'woocommerce_myaccount_page_id','8','yes'),
(10031,'woocommerce_shop_page_id','5','yes'),
(10032,'woocommerce_cart_page_id','6','yes'),
(10033,'woocommerce_checkout_page_id','7','yes'),
(10034,'woocommerce_default_customer_address','base','yes'),
(10035,'woocommerce_attribute_lookup_enabled','no','yes'),
(10036,'woocommerce_custom_orders_table_enabled','no','yes'),
(10037,'woocommerce_force_ssl_checkout','no','yes'),
(10038,'woocommerce_registration_privacy_policy_text','اطلاعات صرفاً برای آزمایش حساب استفاده می‌شود.','yes'),
(10039,'woocommerce_checkout_privacy_policy_text','اطلاعات صرفاً برای آزمایش سفارش استفاده می‌شود.','yes'),
(10040,'elementor_active_kit','17','yes'),
(10041,'wp_page_for_privacy_policy','3','yes'),
(10042,'default_product_cat','15','yes'),
(10043,'user_count','1','yes'),
(10044,'sidebars_widgets','a:2:{s:19:\"wp_inactive_widgets\";a:0:{}s:13:\"array_version\";i:3;}','yes'),
(10045,'woocommerce_allow_tracking','no','yes'),
(10046,'woocommerce_show_marketplace_suggestions','no','yes'),
(10047,'woocommerce_enable_guest_checkout','yes','yes'),
(10048,'woocommerce_hide_out_of_stock_items','no','yes'),
(10050,'uninstall_plugins','a:2:{i:0;b:0;s:23:\"elementor/elementor.php\";a:2:{i:0;s:21:\"Elementor\\Maintenance\";i:1;s:9:\"uninstall\";}}','auto'),
(10051,'elementor_landing_pages_activation','0','auto'),
(10052,'elementor_version','4.4.2','auto'),
(10053,'elementor_install_history','a:1:{s:5:\"4.4.2\";i:1795966600;}','auto'),
(10054,'woocommerce_maxmind_geolocation_settings','a:1:{s:15:\"database_prefix\";s:32:\"EsbkebAWxHEgvj4WjEUPDuLHY8DtydG1\";}','on'),
(10056,'widget_pages','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10057,'widget_calendar','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10058,'widget_archives','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10059,'widget_links','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10060,'widget_media_audio','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10061,'widget_media_image','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10062,'widget_media_gallery','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10063,'widget_media_video','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10064,'widget_meta','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10065,'widget_search','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10066,'widget_text','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10067,'widget_categories','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10068,'widget_recent-posts','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10069,'widget_recent-comments','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10070,'widget_rss','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10071,'widget_tag_cloud','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10072,'widget_nav_menu','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10073,'widget_custom_html','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10074,'widget_block','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10075,'widget_woocommerce_widget_cart','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10076,'widget_woocommerce_layered_nav_filters','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10077,'widget_woocommerce_layered_nav','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10078,'widget_woocommerce_price_filter','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10079,'widget_woocommerce_product_categories','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10080,'widget_woocommerce_product_search','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10081,'widget_woocommerce_product_tag_cloud','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10082,'widget_woocommerce_products','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10083,'widget_woocommerce_recently_viewed_products','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10084,'widget_woocommerce_top_rated_products','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10085,'widget_woocommerce_recent_reviews','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10086,'widget_woocommerce_rating_filter','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10087,'widget_wc_brands_brand_description','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10088,'widget_woocommerce_brand_nav','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10089,'widget_wc_brands_brand_thumbnails','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(10090,'schema-ActionScheduler_StoreSchema','8.0.1795966604','auto'),
(10091,'schema-ActionScheduler_LoggerSchema','3.0.1795966604','auto'),
(10093,'current_theme_supports_woocommerce','yes','auto'),
(10119,'product_cat_children','a:0:{}','auto'),
(10140,'recovery_keys','a:0:{}','off'),
(10141,'jetpack_options','a:1:{s:14:\"last_heartbeat\";i:1796054141;}','auto'),
(10144,'wc_variation_gallery_migration_completed_at','1795966624','auto'),
(10164,'auto_core_update_notified','a:4:{s:4:\"type\";s:7:\"success\";s:5:\"email\";s:20:\"admin@localhost.test\";s:7:\"version\";s:5:\"7.1.5\";s:9:\"timestamp\";i:1795966662;}','off'),
(10178,'elementor_log','a:2:{s:32:\"1668ce165f32e38fa2bfc91636aad18b\";O:31:\"Elementor\\Core\\Logger\\Items\\PHP\":9:{s:7:\"\0*\0date\";s:19:\"2026-11-29 23:11:08\";s:7:\"\0*\0type\";s:6:\"notice\";s:10:\"\0*\0message\";s:52:\"Automatic conversion of false to array is deprecated\";s:7:\"\0*\0meta\";a:1:{s:5:\"trace\";a:1:{i:0;a:3:{s:8:\"function\";s:8:\"shutdown\";s:5:\"class\";s:29:\"Elementor\\Core\\Logger\\Manager\";s:4:\"type\";s:2:\"->\";}}}s:8:\"\0*\0times\";i:3;s:14:\"\0*\0times_dates\";a:3:{i:0;s:19:\"2026-11-29 23:11:08\";i:1;s:19:\"2026-11-30 12:36:17\";i:2;s:19:\"2026-11-30 19:25:54\";}s:7:\"\0*\0args\";a:5:{s:4:\"type\";s:6:\"notice\";s:7:\"message\";s:52:\"Automatic conversion of false to array is deprecated\";s:4:\"file\";s:82:\"C:\\xampp\\htdocs\\developersiashop-one\\wp-content\\plugins\\elementor\\includes\\api.php\";s:4:\"line\";i:181;s:5:\"trace\";b:1;}s:7:\"\0*\0file\";s:82:\"C:\\xampp\\htdocs\\developersiashop-one\\wp-content\\plugins\\elementor\\includes\\api.php\";s:7:\"\0*\0line\";i:181;}s:32:\"d2789a371c2216e1d065748a1b28a2d1\";O:31:\"Elementor\\Core\\Logger\\Items\\PHP\":9:{s:7:\"\0*\0date\";s:19:\"2026-11-30 19:42:02\";s:7:\"\0*\0type\";s:7:\"warning\";s:10:\"\0*\0message\";s:44:\"Undefined array key &quot;_column_size&quot;\";s:7:\"\0*\0meta\";a:1:{s:5:\"trace\";a:1:{i:0;a:3:{s:8:\"function\";s:8:\"shutdown\";s:5:\"class\";s:29:\"Elementor\\Core\\Logger\\Manager\";s:4:\"type\";s:2:\"->\";}}}s:8:\"\0*\0times\";i:2;s:14:\"\0*\0times_dates\";a:2:{i:0;s:19:\"2026-11-30 19:42:02\";i:1;s:19:\"2026-11-30 19:42:03\";}s:7:\"\0*\0args\";a:5:{s:4:\"type\";s:7:\"warning\";s:7:\"message\";s:34:\"Undefined array key \"_column_size\"\";s:4:\"file\";s:122:\"/workspace/scratch/b7a2fe1f8ce3/runtime/www/developersiashop-one/wp-content/plugins/elementor/includes/elements/column.php\";s:4:\"line\";i:1052;s:5:\"trace\";b:1;}s:7:\"\0*\0file\";s:122:\"/workspace/scratch/b7a2fe1f8ce3/runtime/www/developersiashop-one/wp-content/plugins/elementor/includes/elements/column.php\";s:7:\"\0*\0line\";i:1052;}}','off'),
(10185,'woocommerce_paypal_settings','a:25:{s:7:\"enabled\";s:2:\"no\";s:5:\"title\";s:13:\"پی‌پال\";s:11:\"description\";s:168:\"پرداخت از راه پی‌پال، اگر حساب کاربری پی‌پال ندارید، می توانید با کارت اعتباری پرداخت کنید.\";s:5:\"email\";s:20:\"admin@localhost.test\";s:8:\"advanced\";s:0:\"\";s:8:\"testmode\";s:2:\"no\";s:13:\"paymentaction\";s:4:\"sale\";s:14:\"paypal_buttons\";s:3:\"yes\";s:14:\"invoice_prefix\";s:3:\"WC-\";s:13:\"send_shipping\";s:3:\"yes\";s:16:\"address_override\";s:2:\"no\";s:5:\"debug\";s:2:\"no\";s:9:\"image_url\";s:0:\"\";s:16:\"ipn_notification\";s:3:\"yes\";s:14:\"receiver_email\";s:20:\"admin@localhost.test\";s:14:\"identity_token\";s:0:\"\";s:11:\"api_details\";s:0:\"\";s:12:\"api_username\";s:0:\"\";s:12:\"api_password\";s:0:\"\";s:13:\"api_signature\";s:0:\"\";s:20:\"sandbox_api_username\";s:0:\"\";s:20:\"sandbox_api_password\";s:0:\"\";s:21:\"sandbox_api_signature\";s:0:\"\";s:28:\"transact_onboarding_complete\";s:2:\"no\";s:12:\"_should_load\";s:2:\"no\";}','on'),
(10188,'elementor_theme_builder_promotion_assets_data','a:2:{s:7:\"timeout\";i:1796068541;s:5:\"value\";s:2:\"[]\";}','off'),
(10189,'action_scheduler_lock_async-request-runner','6b0d9c7d6edda9.49643110|1796054201','no'),
(10191,'woocommerce_admin_notices','a:0:{}','auto'),
(10243,'ds_core_title_index_schema','1','on'),
(10244,'wc_blocks_db_schema_version','260','auto'),
(10245,'elementor_atomic_widgets_db_version','1','auto'),
(10246,'elementor_global_classes_db_version','4','auto'),
(10258,'woocommerce_task_list_tracked_completed_tasks','a:1:{i:0;s:8:\"products\";}','auto'),
(10342,'_elementor_design_system_sync_css_meta','a:2:{s:4:\"time\";i:1796054154;i:0;b:0;}','auto'),
(10347,'finished_splitting_shared_terms','1','auto'),
(10349,'finished_updating_comment_type','1','auto'),
(10496,'elementor_atomic_cache_validity__component-styles-related-posts','a:2:{s:5:\"state\";b:0;s:8:\"children\";a:1:{i:102;a:2:{s:5:\"state\";b:1;s:4:\"meta\";a:0:{}}}}','off'),
(10497,'elementor_atomic_cache_validity__base','a:3:{s:5:\"state\";b:1;s:4:\"meta\";s:13:\"6b0da052d0b69\";s:8:\"children\";a:3:{s:7:\"desktop\";a:2:{s:5:\"state\";b:1;s:4:\"meta\";a:1:{s:12:\"should_exist\";b:1;}}s:6:\"tablet\";a:2:{s:5:\"state\";b:1;s:4:\"meta\";a:1:{s:12:\"should_exist\";b:0;}}s:6:\"mobile\";a:2:{s:5:\"state\";b:1;s:4:\"meta\";a:1:{s:12:\"should_exist\";b:1;}}}}','off'),
(10498,'elementor_atomic_cache_validity__default','a:3:{s:5:\"state\";b:1;s:4:\"meta\";s:13:\"6b0da052d1aa1\";s:8:\"children\";a:3:{s:7:\"desktop\";a:2:{s:5:\"state\";b:1;s:4:\"meta\";a:1:{s:12:\"should_exist\";b:0;}}s:6:\"tablet\";a:2:{s:5:\"state\";b:1;s:4:\"meta\";a:1:{s:12:\"should_exist\";b:0;}}s:6:\"mobile\";a:2:{s:5:\"state\";b:1;s:4:\"meta\";a:1:{s:12:\"should_exist\";b:0;}}}}','off'),
(10499,'elementor_atomic_cache_validity__global','a:2:{s:5:\"state\";b:0;s:8:\"children\";a:1:{i:102;a:2:{s:5:\"state\";b:0;s:8:\"children\";a:1:{s:8:\"frontend\";a:3:{s:5:\"state\";b:1;s:4:\"meta\";s:13:\"6b0da052d2247\";s:8:\"children\";a:3:{s:7:\"desktop\";a:2:{s:5:\"state\";b:1;s:4:\"meta\";a:1:{s:12:\"should_exist\";b:0;}}s:6:\"tablet\";a:2:{s:5:\"state\";b:1;s:4:\"meta\";a:1:{s:12:\"should_exist\";b:0;}}s:6:\"mobile\";a:2:{s:5:\"state\";b:1;s:4:\"meta\";a:1:{s:12:\"should_exist\";b:0;}}}}}}}}','off'),
(10500,'elementor_atomic_cache_validity__local','a:2:{s:5:\"state\";b:0;s:8:\"children\";a:1:{i:102;a:2:{s:5:\"state\";b:0;s:8:\"children\";a:1:{s:8:\"frontend\";a:3:{s:5:\"state\";b:1;s:4:\"meta\";s:13:\"6b0da052d27ee\";s:8:\"children\";a:3:{s:7:\"desktop\";a:2:{s:5:\"state\";b:1;s:4:\"meta\";a:1:{s:12:\"should_exist\";b:0;}}s:6:\"tablet\";a:2:{s:5:\"state\";b:1;s:4:\"meta\";a:1:{s:12:\"should_exist\";b:0;}}s:6:\"mobile\";a:2:{s:5:\"state\";b:1;s:4:\"meta\";a:1:{s:12:\"should_exist\";b:0;}}}}}}}}','off'),
(10542,'wc_pending_batch_processes','a:0:{}','off'),
(10545,'woocommerce_custom_orders_table_created','yes','auto'),
(10561,'woocommerce_pickup_location_settings','a:4:{s:7:\"enabled\";s:2:\"no\";s:5:\"title\";s:0:\"\";s:4:\"cost\";s:0:\"\";s:10:\"tax_status\";s:7:\"taxable\";}','auto'),
(10596,'product_brand_children','a:0:{}','auto'),
(10684,'pa_one-use_children','a:0:{}','auto');
/*!40000 ALTER TABLE `wp_options` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_postmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `post_id` (`post_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=11476 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_postmeta` WRITE;
/*!40000 ALTER TABLE `wp_postmeta` DISABLE KEYS */;
INSERT INTO `wp_postmeta` VALUES
(10000,4,'_wp_attached_file','woocommerce-placeholder.webp'),
(10001,17,'_elementor_template_type','kit'),
(10002,17,'_elementor_edit_mode','builder'),
(10003,17,'_elementor_data','[]'),
(10004,17,'_elementor_page_settings','a:1:{s:9:\"site_name\";s:3:\"One\";}'),
(10005,34,'_elementor_edit_mode','builder'),
(10006,34,'_elementor_template_type','wp-page'),
(10007,34,'_elementor_data','[{\"id\":\"a000001\",\"elType\":\"container\",\"settings\":{\"content_width\":\"full\"},\"elements\":[{\"id\":\"b000001\",\"elType\":\"widget\",\"widgetType\":\"ds_one_market_hero\",\"settings\":{},\"elements\":[]},{\"id\":\"b000002\",\"elType\":\"widget\",\"widgetType\":\"ds_one_market_categories\",\"settings\":{},\"elements\":[]},{\"id\":\"b000003\",\"elType\":\"widget\",\"widgetType\":\"ds_one_market_offers\",\"settings\":{},\"elements\":[]},{\"id\":\"b000004\",\"elType\":\"widget\",\"widgetType\":\"ds_one_category_products\",\"settings\":{},\"elements\":[]},{\"id\":\"b000005\",\"elType\":\"widget\",\"widgetType\":\"ds2_hero\",\"settings\":{},\"elements\":[]},{\"id\":\"b000006\",\"elType\":\"widget\",\"widgetType\":\"ds2_categories\",\"settings\":{},\"elements\":[]},{\"id\":\"b000007\",\"elType\":\"widget\",\"widgetType\":\"ds2_products\",\"settings\":{},\"elements\":[]},{\"id\":\"b000008\",\"elType\":\"widget\",\"widgetType\":\"ds2_story\",\"settings\":{},\"elements\":[]},{\"id\":\"b000009\",\"elType\":\"widget\",\"widgetType\":\"ds2_service\",\"settings\":{},\"elements\":[]},{\"id\":\"b000010\",\"elType\":\"widget\",\"widgetType\":\"ds2_tracking\",\"settings\":{},\"elements\":[]},{\"id\":\"b000011\",\"elType\":\"widget\",\"widgetType\":\"developersiashop_product_selection\",\"settings\":{},\"elements\":[]}],\"isInner\":false}]'),
(10008,34,'_elementor_version','4.4.2'),
(10009,103,'_wp_attached_file','one/pulse-1.png'),
(10010,103,'_wp_attachment_image_alt','گوشی هوشمند مدل P1 — تصویر نمونه'),
(10011,103,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:15:\"one/pulse-1.png\";s:5:\"sizes\";a:2:{s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:19:\"pulse-1-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:3389;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:19:\"pulse-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:13029;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10012,102,'_sku','DS-ONE-01'),
(10013,102,'_regular_price','12990000'),
(10014,102,'_sale_price','11041000'),
(10015,102,'_price','11041000'),
(10016,102,'_stock','12'),
(10017,102,'_stock_status','instock'),
(10018,102,'_manage_stock','yes'),
(10019,102,'_backorders','no'),
(10020,102,'_virtual','no'),
(10021,102,'_downloadable','no'),
(10022,102,'_sold_individually','no'),
(10023,102,'_tax_status','taxable'),
(10024,102,'_tax_class',''),
(10025,102,'_thumbnail_id','197'),
(10026,102,'total_sales','0'),
(10027,102,'_wc_average_rating','0'),
(10028,102,'_wc_review_count','0'),
(10029,102,'_ds2_demo','one'),
(10030,102,'_product_attributes','a:1:{s:10:\"pa_one-use\";a:6:{s:4:\"name\";s:10:\"pa_one-use\";s:5:\"value\";s:0:\"\";s:8:\"position\";i:0;s:10:\"is_visible\";i:1;s:12:\"is_variation\";i:0;s:11:\"is_taxonomy\";i:1;}}'),
(10031,105,'_wp_attached_file','one/one-2.png'),
(10032,105,'_wp_attachment_image_alt','چراغ مطالعه بازویی — تصویر نمونه'),
(10033,105,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:13:\"one/one-2.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:17:\"one-2-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:13906;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10034,104,'_sku','DS-ONE-02'),
(10035,104,'_regular_price','1890000'),
(10036,104,'_sale_price',''),
(10037,104,'_price','1890000'),
(10038,104,'_stock','10'),
(10039,104,'_stock_status','instock'),
(10040,104,'_manage_stock','yes'),
(10041,104,'_backorders','no'),
(10042,104,'_virtual','no'),
(10043,104,'_downloadable','no'),
(10044,104,'_sold_individually','no'),
(10045,104,'_tax_status','taxable'),
(10046,104,'_tax_class',''),
(10047,104,'_thumbnail_id','174'),
(10048,104,'total_sales','0'),
(10049,104,'_wc_average_rating','0'),
(10050,104,'_wc_review_count','0'),
(10051,104,'_ds2_demo','one'),
(10052,104,'_product_attributes','a:1:{s:10:\"pa_one-use\";a:6:{s:4:\"name\";s:10:\"pa_one-use\";s:5:\"value\";s:0:\"\";s:8:\"position\";i:0;s:10:\"is_visible\";i:1;s:12:\"is_variation\";i:0;s:11:\"is_taxonomy\";i:1;}}'),
(10053,107,'_wp_attached_file','one/atelier-3.png'),
(10054,107,'_wp_attachment_image_alt','پیراهن لینن روزمره — تصویر نمونه'),
(10055,107,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:17:\"one/atelier-3.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"atelier-3-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:22253;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10056,106,'_sku','DS-ONE-03'),
(10057,106,'_regular_price','1190000'),
(10058,106,'_sale_price','1011000'),
(10059,106,'_price','1011000'),
(10060,106,'_stock','12'),
(10061,106,'_stock_status','instock'),
(10062,106,'_manage_stock','yes'),
(10063,106,'_backorders','no'),
(10064,106,'_virtual','no'),
(10065,106,'_downloadable','no'),
(10066,106,'_sold_individually','no'),
(10067,106,'_tax_status','taxable'),
(10068,106,'_tax_class',''),
(10069,106,'_thumbnail_id','199'),
(10070,106,'total_sales','0'),
(10071,106,'_wc_average_rating','0'),
(10072,106,'_wc_review_count','0'),
(10073,106,'_ds2_demo','one'),
(10074,106,'_product_attributes','a:0:{}'),
(10075,109,'_wp_attached_file','one/eclat-1.png'),
(10076,109,'_wp_attachment_image_alt','سرم آبرسان روزانه — تصویر نمونه'),
(10077,109,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:15:\"one/eclat-1.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:19:\"eclat-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:13257;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10078,108,'_sku','DS-ONE-04'),
(10079,108,'_regular_price','395000'),
(10080,108,'_sale_price',''),
(10081,108,'_price','395000'),
(10082,108,'_stock','12'),
(10083,108,'_stock_status','instock'),
(10084,108,'_manage_stock','yes'),
(10085,108,'_backorders','no'),
(10086,108,'_virtual','no'),
(10087,108,'_downloadable','no'),
(10088,108,'_sold_individually','no'),
(10089,108,'_tax_status','taxable'),
(10090,108,'_tax_class',''),
(10091,108,'_thumbnail_id','201'),
(10092,108,'total_sales','0'),
(10093,108,'_wc_average_rating','0'),
(10094,108,'_wc_review_count','0'),
(10095,108,'_ds2_demo','one'),
(10096,108,'_product_attributes','a:0:{}'),
(10097,111,'_wp_attached_file','one/motion-1.png'),
(10098,111,'_wp_attachment_image_alt','کفش دویدن مدل حرکت — تصویر نمونه'),
(10099,111,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:16:\"one/motion-1.png\";s:5:\"sizes\";a:1:{s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:20:\"motion-1-100x100.png\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:4107;}}s:10:\"image_meta\";a:0:{}}'),
(10100,110,'_sku','DS-ONE-05'),
(10101,110,'_regular_price','2490000'),
(10102,110,'_sale_price','2116000'),
(10103,110,'_price','2116000'),
(10104,110,'_stock','12'),
(10105,110,'_stock_status','instock'),
(10106,110,'_manage_stock','yes'),
(10107,110,'_backorders','no'),
(10108,110,'_virtual','no'),
(10109,110,'_downloadable','no'),
(10110,110,'_sold_individually','no'),
(10111,110,'_tax_status','taxable'),
(10112,110,'_tax_class',''),
(10113,110,'_thumbnail_id','203'),
(10114,110,'total_sales','0'),
(10115,110,'_wc_average_rating','0'),
(10116,110,'_wc_review_count','0'),
(10117,110,'_ds2_demo','one'),
(10118,110,'_product_attributes','a:1:{s:10:\"pa_one-use\";a:6:{s:4:\"name\";s:10:\"pa_one-use\";s:5:\"value\";s:0:\"\";s:8:\"position\";i:0;s:10:\"is_visible\";i:1;s:12:\"is_variation\";i:0;s:11:\"is_taxonomy\";i:1;}}'),
(10119,113,'_wp_attached_file','one/forge-1.png'),
(10120,113,'_wp_attachment_image_alt','دریل برقی خانگی — تصویر نمونه'),
(10121,113,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:15:\"one/forge-1.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:19:\"forge-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:16958;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10122,112,'_sku','DS-ONE-06'),
(10123,112,'_regular_price','2890000'),
(10124,112,'_sale_price',''),
(10125,112,'_price','2890000'),
(10126,112,'_stock','12'),
(10127,112,'_stock_status','instock'),
(10128,112,'_manage_stock','yes'),
(10129,112,'_backorders','no'),
(10130,112,'_virtual','no'),
(10131,112,'_downloadable','no'),
(10132,112,'_sold_individually','no'),
(10133,112,'_tax_status','taxable'),
(10134,112,'_tax_class',''),
(10135,112,'_thumbnail_id','231'),
(10136,112,'total_sales','0'),
(10137,112,'_wc_average_rating','0'),
(10138,112,'_wc_review_count','0'),
(10139,112,'_ds2_demo','one'),
(10140,112,'_product_attributes','a:0:{}'),
(10141,115,'_wp_attached_file','one/one-1.png'),
(10142,115,'_wp_attachment_image_alt','هدفون بی‌سیم دورگوشی — تصویر نمونه'),
(10143,115,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:13:\"one/one-1.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:17:\"one-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:18718;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10144,114,'_sku','DS-ONE-07'),
(10145,114,'_regular_price','1490000'),
(10146,114,'_sale_price','1266000'),
(10147,114,'_price','1266000'),
(10148,114,'_stock','15'),
(10149,114,'_stock_status','instock'),
(10150,114,'_manage_stock','yes'),
(10151,114,'_backorders','no'),
(10152,114,'_virtual','no'),
(10153,114,'_downloadable','no'),
(10154,114,'_sold_individually','no'),
(10155,114,'_tax_status','taxable'),
(10156,114,'_tax_class',''),
(10157,114,'_thumbnail_id','204'),
(10158,114,'total_sales','0'),
(10159,114,'_wc_average_rating','0'),
(10160,114,'_wc_review_count','0'),
(10161,114,'_ds2_demo','one'),
(10162,114,'_product_attributes','a:1:{s:10:\"pa_one-use\";a:6:{s:4:\"name\";s:10:\"pa_one-use\";s:5:\"value\";s:0:\"\";s:8:\"position\";i:0;s:10:\"is_visible\";i:1;s:12:\"is_variation\";i:0;s:11:\"is_taxonomy\";i:1;}}'),
(10163,117,'_wp_attached_file','one/forme-2.png'),
(10164,117,'_wp_attachment_image_alt','صندلی چوبی مدل آوا — تصویر نمونه'),
(10165,117,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:15:\"one/forme-2.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:19:\"forme-2-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:18815;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10166,116,'_sku','DS-ONE-08'),
(10167,116,'_regular_price','2850000'),
(10168,116,'_sale_price','2422000'),
(10169,116,'_price','2422000'),
(10170,116,'_stock','15'),
(10171,116,'_stock_status','instock'),
(10172,116,'_manage_stock','yes'),
(10173,116,'_backorders','no'),
(10174,116,'_virtual','no'),
(10175,116,'_downloadable','no'),
(10176,116,'_sold_individually','no'),
(10177,116,'_tax_status','taxable'),
(10178,116,'_tax_class',''),
(10179,116,'_thumbnail_id','206'),
(10180,116,'total_sales','0'),
(10181,116,'_wc_average_rating','0'),
(10182,116,'_wc_review_count','0'),
(10183,116,'_ds2_demo','one'),
(10184,116,'_product_attributes','a:1:{s:10:\"pa_one-use\";a:6:{s:4:\"name\";s:10:\"pa_one-use\";s:5:\"value\";s:0:\"\";s:8:\"position\";i:0;s:10:\"is_visible\";i:1;s:12:\"is_variation\";i:0;s:11:\"is_taxonomy\";i:1;}}'),
(10185,119,'_wp_attached_file','one/coat.jpg'),
(10186,119,'_wp_attachment_image_alt','کت زنانه برش آزاد — تصویر نمونه'),
(10187,119,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:768;s:6:\"height\";i:1024;s:4:\"file\";s:12:\"one/coat.jpg\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:16:\"coat-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:18451;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10188,118,'_sku','DS-ONE-09'),
(10189,118,'_regular_price','2990000'),
(10190,118,'_sale_price','2541000'),
(10191,118,'_price','2541000'),
(10192,118,'_stock','15'),
(10193,118,'_stock_status','instock'),
(10194,118,'_manage_stock','yes'),
(10195,118,'_backorders','no'),
(10196,118,'_virtual','no'),
(10197,118,'_downloadable','no'),
(10198,118,'_sold_individually','no'),
(10199,118,'_tax_status','taxable'),
(10200,118,'_tax_class',''),
(10201,118,'_thumbnail_id','208'),
(10202,118,'total_sales','0'),
(10203,118,'_wc_average_rating','0'),
(10204,118,'_wc_review_count','0'),
(10205,118,'_ds2_demo','one'),
(10206,118,'_product_attributes','a:0:{}'),
(10207,121,'_wp_attached_file','one/eclat-2.png'),
(10208,121,'_wp_attachment_image_alt','کرم مرطوب‌کننده روز — تصویر نمونه'),
(10209,121,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:15:\"one/eclat-2.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:19:\"eclat-2-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:13806;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10210,120,'_sku','DS-ONE-10'),
(10211,120,'_regular_price','329000'),
(10212,120,'_sale_price','279000'),
(10213,120,'_price','279000'),
(10214,120,'_stock','15'),
(10215,120,'_stock_status','instock'),
(10216,120,'_manage_stock','yes'),
(10217,120,'_backorders','no'),
(10218,120,'_virtual','no'),
(10219,120,'_downloadable','no'),
(10220,120,'_sold_individually','no'),
(10221,120,'_tax_status','taxable'),
(10222,120,'_tax_class',''),
(10223,120,'_thumbnail_id','209'),
(10224,120,'total_sales','0'),
(10225,120,'_wc_average_rating','0'),
(10226,120,'_wc_review_count','0'),
(10227,120,'_ds2_demo','one'),
(10228,120,'_product_attributes','a:1:{s:10:\"pa_one-use\";a:6:{s:4:\"name\";s:10:\"pa_one-use\";s:5:\"value\";s:0:\"\";s:8:\"position\";i:0;s:10:\"is_visible\";i:1;s:12:\"is_variation\";i:0;s:11:\"is_taxonomy\";i:1;}}'),
(10229,123,'_wp_attached_file','one/motion-4.png'),
(10230,123,'_wp_attachment_image_alt','دمبل تمرینی سبک — تصویر نمونه'),
(10231,123,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:16:\"one/motion-4.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:20:\"motion-4-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:14074;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10232,122,'_sku','DS-ONE-11'),
(10233,122,'_regular_price','640000'),
(10234,122,'_sale_price','544000'),
(10235,122,'_price','544000'),
(10236,122,'_stock','15'),
(10237,122,'_stock_status','instock'),
(10238,122,'_manage_stock','yes'),
(10239,122,'_backorders','no'),
(10240,122,'_virtual','no'),
(10241,122,'_downloadable','no'),
(10242,122,'_sold_individually','no'),
(10243,122,'_tax_status','taxable'),
(10244,122,'_tax_class',''),
(10245,122,'_thumbnail_id','211'),
(10246,122,'total_sales','0'),
(10247,122,'_wc_average_rating','0'),
(10248,122,'_wc_review_count','0'),
(10249,122,'_ds2_demo','one'),
(10250,122,'_product_attributes','a:0:{}'),
(10251,125,'_wp_attached_file','one/forge-2.png'),
(10252,125,'_wp_attachment_image_alt','آچار فرانسه — تصویر نمونه'),
(10253,125,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:15:\"one/forge-2.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:19:\"forge-2-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:19439;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10254,124,'_sku','DS-ONE-12'),
(10255,124,'_regular_price','470000'),
(10256,124,'_sale_price','399000'),
(10257,124,'_price','399000'),
(10258,124,'_stock','15'),
(10259,124,'_stock_status','instock'),
(10260,124,'_manage_stock','yes'),
(10261,124,'_backorders','no'),
(10262,124,'_virtual','no'),
(10263,124,'_downloadable','no'),
(10264,124,'_sold_individually','no'),
(10265,124,'_tax_status','taxable'),
(10266,124,'_tax_class',''),
(10267,124,'_thumbnail_id','232'),
(10268,124,'total_sales','0'),
(10269,124,'_wc_average_rating','0'),
(10270,124,'_wc_review_count','0'),
(10271,124,'_ds2_demo','one'),
(10272,124,'_product_attributes','a:0:{}'),
(10273,127,'_wp_attached_file','one/one-4.png'),
(10274,127,'_wp_attachment_image_alt','ساعت هوشمند مدل S2 — تصویر نمونه'),
(10275,127,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:13:\"one/one-4.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:17:\"one-4-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:15290;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10276,126,'_sku','DS-ONE-13'),
(10277,126,'_regular_price','2190000'),
(10278,126,'_sale_price',''),
(10279,126,'_price','2190000'),
(10280,126,'_stock','18'),
(10281,126,'_stock_status','instock'),
(10282,126,'_manage_stock','yes'),
(10283,126,'_backorders','no'),
(10284,126,'_virtual','no'),
(10285,126,'_downloadable','no'),
(10286,126,'_sold_individually','no'),
(10287,126,'_tax_status','taxable'),
(10288,126,'_tax_class',''),
(10289,126,'_thumbnail_id','212'),
(10290,126,'total_sales','0'),
(10291,126,'_wc_average_rating','0'),
(10292,126,'_wc_review_count','0'),
(10293,126,'_ds2_demo','one'),
(10294,126,'_product_attributes','a:1:{s:10:\"pa_one-use\";a:6:{s:4:\"name\";s:10:\"pa_one-use\";s:5:\"value\";s:0:\"\";s:8:\"position\";i:0;s:10:\"is_visible\";i:1;s:12:\"is_variation\";i:0;s:11:\"is_taxonomy\";i:1;}}'),
(10295,129,'_wp_attached_file','one/forme-3.png'),
(10296,129,'_wp_attachment_image_alt','گلدان سرامیکی مات — تصویر نمونه'),
(10297,129,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:15:\"one/forme-3.png\";s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:0:{}}'),
(10298,128,'_sku','DS-ONE-14'),
(10299,128,'_regular_price','490000'),
(10300,128,'_sale_price',''),
(10301,128,'_price','490000'),
(10302,128,'_stock','18'),
(10303,128,'_stock_status','instock'),
(10304,128,'_manage_stock','yes'),
(10305,128,'_backorders','no'),
(10306,128,'_virtual','no'),
(10307,128,'_downloadable','no'),
(10308,128,'_sold_individually','no'),
(10309,128,'_tax_status','taxable'),
(10310,128,'_tax_class',''),
(10311,128,'_thumbnail_id','175'),
(10312,128,'total_sales','0'),
(10313,128,'_wc_average_rating','0'),
(10314,128,'_wc_review_count','0'),
(10315,128,'_ds2_demo','one'),
(10316,128,'_product_attributes','a:1:{s:10:\"pa_one-use\";a:6:{s:4:\"name\";s:10:\"pa_one-use\";s:5:\"value\";s:0:\"\";s:8:\"position\";i:0;s:10:\"is_visible\";i:1;s:12:\"is_variation\";i:0;s:11:\"is_taxonomy\";i:1;}}'),
(10317,131,'_wp_attached_file','one/one-3.png'),
(10318,131,'_wp_attachment_image_alt','کوله شهری مدل راه — تصویر نمونه'),
(10319,131,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:13:\"one/one-3.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:17:\"one-3-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:19600;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10320,130,'_sku','DS-ONE-15'),
(10321,130,'_regular_price','890000'),
(10322,130,'_sale_price',''),
(10323,130,'_price','890000'),
(10324,130,'_stock','18'),
(10325,130,'_stock_status','instock'),
(10326,130,'_manage_stock','yes'),
(10327,130,'_backorders','no'),
(10328,130,'_virtual','no'),
(10329,130,'_downloadable','no'),
(10330,130,'_sold_individually','no'),
(10331,130,'_tax_status','taxable'),
(10332,130,'_tax_class',''),
(10333,130,'_thumbnail_id','213'),
(10334,130,'total_sales','0'),
(10335,130,'_wc_average_rating','0'),
(10336,130,'_wc_review_count','0'),
(10337,130,'_ds2_demo','one'),
(10338,130,'_product_attributes','a:1:{s:10:\"pa_one-use\";a:6:{s:4:\"name\";s:10:\"pa_one-use\";s:5:\"value\";s:0:\"\";s:8:\"position\";i:0;s:10:\"is_visible\";i:1;s:12:\"is_variation\";i:0;s:11:\"is_taxonomy\";i:1;}}'),
(10339,133,'_wp_attached_file','one/eclat-3.png'),
(10340,133,'_wp_attachment_image_alt','ژل پاک‌کننده صورت — تصویر نمونه'),
(10341,133,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:15:\"one/eclat-3.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:19:\"eclat-3-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:15430;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10342,132,'_sku','DS-ONE-16'),
(10343,132,'_regular_price','295000'),
(10344,132,'_sale_price',''),
(10345,132,'_price','295000'),
(10346,132,'_stock','18'),
(10347,132,'_stock_status','instock'),
(10348,132,'_manage_stock','yes'),
(10349,132,'_backorders','no'),
(10350,132,'_virtual','no'),
(10351,132,'_downloadable','no'),
(10352,132,'_sold_individually','no'),
(10353,132,'_tax_status','taxable'),
(10354,132,'_tax_class',''),
(10355,132,'_thumbnail_id','214'),
(10356,132,'total_sales','0'),
(10357,132,'_wc_average_rating','0'),
(10358,132,'_wc_review_count','0'),
(10359,132,'_ds2_demo','one'),
(10360,132,'_product_attributes','a:0:{}'),
(10361,135,'_wp_attached_file','one/one-7.png'),
(10362,135,'_wp_attachment_image_alt','قمقمه سفری — تصویر نمونه'),
(10363,135,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:13:\"one/one-7.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:17:\"one-7-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:14011;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10364,134,'_sku','DS-ONE-17'),
(10365,134,'_regular_price','385000'),
(10366,134,'_sale_price',''),
(10367,134,'_price','385000'),
(10368,134,'_stock','18'),
(10369,134,'_stock_status','instock'),
(10370,134,'_manage_stock','yes'),
(10371,134,'_backorders','no'),
(10372,134,'_virtual','no'),
(10373,134,'_downloadable','no'),
(10374,134,'_sold_individually','no'),
(10375,134,'_tax_status','taxable'),
(10376,134,'_tax_class',''),
(10377,134,'_thumbnail_id','215'),
(10378,134,'total_sales','0'),
(10379,134,'_wc_average_rating','0'),
(10380,134,'_wc_review_count','0'),
(10381,134,'_ds2_demo','one'),
(10382,134,'_product_attributes','a:1:{s:10:\"pa_one-use\";a:6:{s:4:\"name\";s:10:\"pa_one-use\";s:5:\"value\";s:0:\"\";s:8:\"position\";i:0;s:10:\"is_visible\";i:1;s:12:\"is_variation\";i:0;s:11:\"is_taxonomy\";i:1;}}'),
(10383,137,'_wp_attached_file','one/forge-4.png'),
(10384,137,'_wp_attachment_image_alt','متر نواری پنج متری — تصویر نمونه'),
(10385,137,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:15:\"one/forge-4.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:19:\"forge-4-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:12690;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10386,136,'_sku','DS-ONE-18'),
(10387,136,'_regular_price','195000'),
(10388,136,'_sale_price',''),
(10389,136,'_price','195000'),
(10390,136,'_stock','18'),
(10391,136,'_stock_status','instock'),
(10392,136,'_manage_stock','yes'),
(10393,136,'_backorders','no'),
(10394,136,'_virtual','no'),
(10395,136,'_downloadable','no'),
(10396,136,'_sold_individually','no'),
(10397,136,'_tax_status','taxable'),
(10398,136,'_tax_class',''),
(10399,136,'_thumbnail_id','216'),
(10400,136,'total_sales','0'),
(10401,136,'_wc_average_rating','0'),
(10402,136,'_wc_review_count','0'),
(10403,136,'_ds2_demo','one'),
(10404,136,'_product_attributes','a:0:{}'),
(10405,139,'_wp_attached_file','one/pulse-6.png'),
(10406,139,'_wp_attachment_image_alt','پاوربانک ۱۰۰۰۰ میلی‌آمپر — تصویر نمونه'),
(10407,139,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:15:\"one/pulse-6.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:19:\"pulse-6-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:20233;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10408,138,'_sku','DS-ONE-19'),
(10409,138,'_regular_price','849000'),
(10410,138,'_sale_price',''),
(10411,138,'_price','849000'),
(10412,138,'_stock','21'),
(10413,138,'_stock_status','instock'),
(10414,138,'_manage_stock','yes'),
(10415,138,'_backorders','no'),
(10416,138,'_virtual','no'),
(10417,138,'_downloadable','no'),
(10418,138,'_sold_individually','no'),
(10419,138,'_tax_status','taxable'),
(10420,138,'_tax_class',''),
(10421,138,'_thumbnail_id','217'),
(10422,138,'total_sales','0'),
(10423,138,'_wc_average_rating','0'),
(10424,138,'_wc_review_count','0'),
(10425,138,'_ds2_demo','one'),
(10426,138,'_product_attributes','a:1:{s:10:\"pa_one-use\";a:6:{s:4:\"name\";s:10:\"pa_one-use\";s:5:\"value\";s:0:\"\";s:8:\"position\";i:0;s:10:\"is_visible\";i:1;s:12:\"is_variation\";i:0;s:11:\"is_taxonomy\";i:1;}}'),
(10427,141,'_wp_attached_file','one/forme-4.png'),
(10428,141,'_wp_attachment_image_alt','میز عسلی چوبی — تصویر نمونه'),
(10429,141,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:15:\"one/forme-4.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:19:\"forme-4-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:15801;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10430,140,'_sku','DS-ONE-20'),
(10431,140,'_regular_price','2390000'),
(10432,140,'_sale_price',''),
(10433,140,'_price','2390000'),
(10434,140,'_stock','21'),
(10435,140,'_stock_status','instock'),
(10436,140,'_manage_stock','yes'),
(10437,140,'_backorders','no'),
(10438,140,'_virtual','no'),
(10439,140,'_downloadable','no'),
(10440,140,'_sold_individually','no'),
(10441,140,'_tax_status','taxable'),
(10442,140,'_tax_class',''),
(10443,140,'_thumbnail_id','233'),
(10444,140,'total_sales','0'),
(10445,140,'_wc_average_rating','0'),
(10446,140,'_wc_review_count','0'),
(10447,140,'_ds2_demo','one'),
(10448,140,'_product_attributes','a:1:{s:10:\"pa_one-use\";a:6:{s:4:\"name\";s:10:\"pa_one-use\";s:5:\"value\";s:0:\"\";s:8:\"position\";i:0;s:10:\"is_visible\";i:1;s:12:\"is_variation\";i:0;s:11:\"is_taxonomy\";i:1;}}'),
(10449,143,'_wp_attached_file','one/atelier-5.png'),
(10450,143,'_wp_attachment_image_alt','شال بافت سبک — تصویر نمونه'),
(10451,143,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:17:\"one/atelier-5.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"atelier-5-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:21289;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10452,142,'_sku','DS-ONE-21'),
(10453,142,'_regular_price','395000'),
(10454,142,'_sale_price',''),
(10455,142,'_price','395000'),
(10456,142,'_stock','21'),
(10457,142,'_stock_status','instock'),
(10458,142,'_manage_stock','yes'),
(10459,142,'_backorders','no'),
(10460,142,'_virtual','no'),
(10461,142,'_downloadable','no'),
(10462,142,'_sold_individually','no'),
(10463,142,'_tax_status','taxable'),
(10464,142,'_tax_class',''),
(10465,142,'_thumbnail_id','218'),
(10466,142,'total_sales','0'),
(10467,142,'_wc_average_rating','0'),
(10468,142,'_wc_review_count','0'),
(10469,142,'_ds2_demo','one'),
(10470,142,'_product_attributes','a:0:{}'),
(10471,145,'_wp_attached_file','one/eclat-7.png'),
(10472,145,'_wp_attachment_image_alt','لوسیون بدن — تصویر نمونه'),
(10473,145,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:15:\"one/eclat-7.png\";s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:0:{}}'),
(10474,144,'_sku','DS-ONE-22'),
(10475,144,'_regular_price','359000'),
(10476,144,'_sale_price',''),
(10477,144,'_price','359000'),
(10478,144,'_stock','21'),
(10479,144,'_stock_status','instock'),
(10480,144,'_manage_stock','yes'),
(10481,144,'_backorders','no'),
(10482,144,'_virtual','no'),
(10483,144,'_downloadable','no'),
(10484,144,'_sold_individually','no'),
(10485,144,'_tax_status','taxable'),
(10486,144,'_tax_class',''),
(10487,144,'_thumbnail_id','220'),
(10488,144,'total_sales','0'),
(10489,144,'_wc_average_rating','0'),
(10490,144,'_wc_review_count','0'),
(10491,144,'_ds2_demo','one'),
(10492,144,'_product_attributes','a:0:{}'),
(10493,147,'_wp_attached_file','one/motion-6.png'),
(10494,147,'_wp_attachment_image_alt','کوله ورزشی — تصویر نمونه'),
(10495,147,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:16:\"one/motion-6.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:20:\"motion-6-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:20174;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10496,146,'_sku','DS-ONE-23'),
(10497,146,'_regular_price','990000'),
(10498,146,'_sale_price',''),
(10499,146,'_price','990000'),
(10500,146,'_stock','21'),
(10501,146,'_stock_status','instock'),
(10502,146,'_manage_stock','yes'),
(10503,146,'_backorders','no'),
(10504,146,'_virtual','no'),
(10505,146,'_downloadable','no'),
(10506,146,'_sold_individually','no'),
(10507,146,'_tax_status','taxable'),
(10508,146,'_tax_class',''),
(10509,146,'_thumbnail_id','221'),
(10510,146,'total_sales','0'),
(10511,146,'_wc_average_rating','0'),
(10512,146,'_wc_review_count','0'),
(10513,146,'_ds2_demo','one'),
(10514,146,'_product_attributes','a:1:{s:10:\"pa_one-use\";a:6:{s:4:\"name\";s:10:\"pa_one-use\";s:5:\"value\";s:0:\"\";s:8:\"position\";i:0;s:10:\"is_visible\";i:1;s:12:\"is_variation\";i:0;s:11:\"is_taxonomy\";i:1;}}'),
(10515,149,'_wp_attached_file','one/torque-1.png'),
(10516,149,'_wp_attachment_image_alt','فیلتر هوا خودرو — تصویر نمونه'),
(10517,149,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:16:\"one/torque-1.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:20:\"torque-1-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:15979;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10518,148,'_sku','DS-ONE-24'),
(10519,148,'_regular_price','270000'),
(10520,148,'_sale_price',''),
(10521,148,'_price','270000'),
(10522,148,'_stock','21'),
(10523,148,'_stock_status','instock'),
(10524,148,'_manage_stock','yes'),
(10525,148,'_backorders','no'),
(10526,148,'_virtual','no'),
(10527,148,'_downloadable','no'),
(10528,148,'_sold_individually','no'),
(10529,148,'_tax_status','taxable'),
(10530,148,'_tax_class',''),
(10531,148,'_thumbnail_id','222'),
(10532,148,'total_sales','0'),
(10533,148,'_wc_average_rating','0'),
(10534,148,'_wc_review_count','0'),
(10535,148,'_ds2_demo','one'),
(10536,148,'_product_attributes','a:0:{}'),
(10537,151,'_wp_attached_file','one/one-6.png'),
(10538,151,'_wp_attachment_image_alt','اسپیکر بلوتوثی رومیزی — تصویر نمونه'),
(10539,151,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:13:\"one/one-6.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:17:\"one-6-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:19654;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10540,150,'_sku','DS-ONE-25'),
(10541,150,'_regular_price','1190000'),
(10542,150,'_sale_price',''),
(10543,150,'_price','1190000'),
(10544,150,'_stock','0'),
(10545,150,'_stock_status','outofstock'),
(10546,150,'_manage_stock','yes'),
(10547,150,'_backorders','no'),
(10548,150,'_virtual','no'),
(10549,150,'_downloadable','no'),
(10550,150,'_sold_individually','no'),
(10551,150,'_tax_status','taxable'),
(10552,150,'_tax_class',''),
(10553,150,'_thumbnail_id','223'),
(10554,150,'total_sales','0'),
(10555,150,'_wc_average_rating','0'),
(10556,150,'_wc_review_count','0'),
(10557,150,'_ds2_demo','one'),
(10558,150,'_product_attributes','a:1:{s:10:\"pa_one-use\";a:6:{s:4:\"name\";s:10:\"pa_one-use\";s:5:\"value\";s:0:\"\";s:8:\"position\";i:0;s:10:\"is_visible\";i:1;s:12:\"is_variation\";i:0;s:11:\"is_taxonomy\";i:1;}}'),
(10559,153,'_wp_attached_file','one/forme-5.png'),
(10560,153,'_wp_attachment_image_alt','چراغ ایستاده مدل نور — تصویر نمونه'),
(10561,153,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:15:\"one/forme-5.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:19:\"forme-5-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:14500;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10562,152,'_sku','DS-ONE-26'),
(10563,152,'_regular_price','2690000'),
(10564,152,'_sale_price',''),
(10565,152,'_price','2690000'),
(10566,152,'_stock','24'),
(10567,152,'_stock_status','instock'),
(10568,152,'_manage_stock','yes'),
(10569,152,'_backorders','no'),
(10570,152,'_virtual','no'),
(10571,152,'_downloadable','no'),
(10572,152,'_sold_individually','no'),
(10573,152,'_tax_status','taxable'),
(10574,152,'_tax_class',''),
(10575,152,'_thumbnail_id','224'),
(10576,152,'total_sales','0'),
(10577,152,'_wc_average_rating','0'),
(10578,152,'_wc_review_count','0'),
(10579,152,'_ds2_demo','one'),
(10580,152,'_product_attributes','a:1:{s:10:\"pa_one-use\";a:6:{s:4:\"name\";s:10:\"pa_one-use\";s:5:\"value\";s:0:\"\";s:8:\"position\";i:0;s:10:\"is_visible\";i:1;s:12:\"is_variation\";i:0;s:11:\"is_taxonomy\";i:1;}}'),
(10581,155,'_wp_attached_file','one/atelier-8.png'),
(10582,155,'_wp_attachment_image_alt','کیف دوشی مینیمال — تصویر نمونه'),
(10583,155,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:17:\"one/atelier-8.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"atelier-8-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:20349;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10584,154,'_sku','DS-ONE-27'),
(10585,154,'_regular_price','975000'),
(10586,154,'_sale_price',''),
(10587,154,'_price','975000'),
(10588,154,'_stock','24'),
(10589,154,'_stock_status','instock'),
(10590,154,'_manage_stock','yes'),
(10591,154,'_backorders','no'),
(10592,154,'_virtual','no'),
(10593,154,'_downloadable','no'),
(10594,154,'_sold_individually','no'),
(10595,154,'_tax_status','taxable'),
(10596,154,'_tax_class',''),
(10597,154,'_thumbnail_id','225'),
(10598,154,'total_sales','0'),
(10599,154,'_wc_average_rating','0'),
(10600,154,'_wc_review_count','0'),
(10601,154,'_ds2_demo','one'),
(10602,154,'_product_attributes','a:0:{}'),
(10603,157,'_wp_attached_file','one/eclat-8.png'),
(10604,157,'_wp_attachment_image_alt','بالم مراقبت لب — تصویر نمونه'),
(10605,157,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:15:\"one/eclat-8.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:19:\"eclat-8-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:14103;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10606,156,'_sku','DS-ONE-28'),
(10607,156,'_regular_price','149000'),
(10608,156,'_sale_price',''),
(10609,156,'_price','149000'),
(10610,156,'_stock','0'),
(10611,156,'_stock_status','outofstock'),
(10612,156,'_manage_stock','yes'),
(10613,156,'_backorders','no'),
(10614,156,'_virtual','no'),
(10615,156,'_downloadable','no'),
(10616,156,'_sold_individually','no'),
(10617,156,'_tax_status','taxable'),
(10618,156,'_tax_class',''),
(10619,156,'_thumbnail_id','227'),
(10620,156,'total_sales','0'),
(10621,156,'_wc_average_rating','0'),
(10622,156,'_wc_review_count','0'),
(10623,156,'_ds2_demo','one'),
(10624,156,'_product_attributes','a:0:{}'),
(10625,159,'_wp_attached_file','one/motion-8.png'),
(10626,159,'_wp_attachment_image_alt','کش تمرینی — تصویر نمونه'),
(10627,159,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:16:\"one/motion-8.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:20:\"motion-8-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:18076;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10628,158,'_sku','DS-ONE-29'),
(10629,158,'_regular_price','185000'),
(10630,158,'_sale_price',''),
(10631,158,'_price','185000'),
(10632,158,'_stock','24'),
(10633,158,'_stock_status','instock'),
(10634,158,'_manage_stock','yes'),
(10635,158,'_backorders','no'),
(10636,158,'_virtual','no'),
(10637,158,'_downloadable','no'),
(10638,158,'_sold_individually','no'),
(10639,158,'_tax_status','taxable'),
(10640,158,'_tax_class',''),
(10641,158,'_thumbnail_id','228'),
(10642,158,'total_sales','0'),
(10643,158,'_wc_average_rating','0'),
(10644,158,'_wc_review_count','0'),
(10645,158,'_ds2_demo','one'),
(10646,158,'_product_attributes','a:0:{}'),
(10647,161,'_wp_attached_file','one/forge-5.png'),
(10648,161,'_wp_attachment_image_alt','دریل شارژی — تصویر نمونه'),
(10649,161,'_wp_attachment_metadata','a:5:{s:5:\"width\";i:600;s:6:\"height\";i:450;s:4:\"file\";s:15:\"one/forge-5.png\";s:5:\"sizes\";a:1:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:19:\"forge-5-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:16923;s:9:\"uncropped\";b:0;}}s:10:\"image_meta\";a:0:{}}'),
(10650,160,'_sku','DS-ONE-30'),
(10651,160,'_regular_price','3390000'),
(10652,160,'_sale_price',''),
(10653,160,'_price','3390000'),
(10654,160,'_stock','24'),
(10655,160,'_stock_status','instock'),
(10656,160,'_manage_stock','yes'),
(10657,160,'_backorders','no'),
(10658,160,'_virtual','no'),
(10659,160,'_downloadable','no'),
(10660,160,'_sold_individually','no'),
(10661,160,'_tax_status','taxable'),
(10662,160,'_tax_class',''),
(10663,160,'_thumbnail_id','229'),
(10664,160,'total_sales','0'),
(10665,160,'_wc_average_rating','0'),
(10666,160,'_wc_review_count','0'),
(10667,160,'_ds2_demo','one'),
(10668,160,'_product_attributes','a:0:{}'),
(10873,174,'_wp_attached_file','2026/11/one-lamp-swing-arm.webp'),
(10874,174,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:980;s:6:\"height\";i:980;s:4:\"file\";s:31:\"2026/11/one-lamp-swing-arm.webp\";s:8:\"filesize\";i:226992;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:31:\"one-lamp-swing-arm-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:32528;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:31:\"one-lamp-swing-arm-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:108688;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:31:\"one-lamp-swing-arm-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:4188;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(10875,174,'_wp_attachment_image_alt','چراغ بازویی مشکی روی میز مطالعه'),
(10876,175,'_wp_attached_file','2026/11/one-matte-ceramic-vase.webp'),
(10877,175,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:920;s:6:\"height\";i:920;s:4:\"file\";s:35:\"2026/11/one-matte-ceramic-vase.webp\";s:8:\"filesize\";i:21690;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:35:\"one-matte-ceramic-vase-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:5344;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:35:\"one-matte-ceramic-vase-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:12646;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:35:\"one-matte-ceramic-vase-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:1530;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(10878,175,'_wp_attachment_image_alt','گلدان سرامیکی مات به رنگ بژ با حفرهٔ مرکزی'),
(10879,174,'_ds_one_media_source','https://wordpress.org/photos/photo/75969730cd/'),
(10880,175,'_ds_one_media_source','https://wordpress.org/photos/photo/6766ade860/'),
(10881,176,'_sku','DSQA-ONE-LINEN'),
(10882,176,'total_sales','0'),
(10883,176,'_tax_status','taxable'),
(10884,176,'_tax_class',''),
(10885,176,'_manage_stock','no'),
(10886,176,'_backorders','no'),
(10887,176,'_sold_individually','no'),
(10888,176,'_virtual','no'),
(10889,176,'_downloadable','no'),
(10890,176,'_product_image_gallery','119'),
(10891,176,'_download_limit','-1'),
(10892,176,'_download_expiry','-1'),
(10893,176,'_thumbnail_id','107'),
(10894,176,'_stock',NULL),
(10895,176,'_stock_status','instock'),
(10896,176,'_wc_average_rating','0'),
(10897,176,'_wc_review_count','0'),
(10898,176,'_product_attributes','a:1:{s:36:\"%d8%a7%d9%86%d8%af%d8%a7%d8%b2%d9%87\";a:6:{s:4:\"name\";s:12:\"اندازه\";s:5:\"value\";s:5:\"M | L\";s:8:\"position\";i:0;s:10:\"is_visible\";i:1;s:12:\"is_variation\";i:1;s:11:\"is_taxonomy\";i:0;}}'),
(10899,176,'_product_version','11.2.1'),
(10900,176,'_ds_one_fixture','one-t007-variation-v1'),
(10901,177,'_variation_description',''),
(10902,177,'_sku','DSQA-ONE-LINEN-M'),
(10903,177,'_regular_price','1190000'),
(10904,177,'total_sales','0'),
(10905,177,'_tax_status','taxable'),
(10906,177,'_tax_class','parent'),
(10907,177,'_manage_stock','yes'),
(10908,177,'_backorders','no'),
(10909,177,'_sold_individually','no'),
(10910,177,'_virtual','no'),
(10911,177,'_downloadable','no'),
(10912,177,'_download_limit','-1'),
(10913,177,'_download_expiry','-1'),
(10914,177,'_stock','5'),
(10915,177,'_stock_status','instock'),
(10916,177,'_wc_average_rating','0'),
(10917,177,'_wc_review_count','0'),
(10918,177,'attribute_%d8%a7%d9%86%d8%af%d8%a7%d8%b2%d9%87','M'),
(10919,177,'_price','1190000'),
(10920,177,'_ds_one_fixture','one-t007-variation-v1'),
(10921,177,'_product_version','11.2.1'),
(10922,178,'_variation_description',''),
(10923,178,'_sku','DSQA-ONE-LINEN-L'),
(10924,178,'_regular_price','1290000'),
(10925,178,'total_sales','0'),
(10926,178,'_tax_status','taxable'),
(10927,178,'_tax_class','parent'),
(10928,178,'_manage_stock','yes'),
(10929,178,'_backorders','no'),
(10930,178,'_sold_individually','no'),
(10931,178,'_virtual','no'),
(10932,178,'_downloadable','no'),
(10933,178,'_download_limit','-1'),
(10934,178,'_download_expiry','-1'),
(10935,178,'_stock','0'),
(10936,178,'_stock_status','outofstock'),
(10937,178,'_wc_average_rating','0'),
(10938,178,'_wc_review_count','0'),
(10939,178,'attribute_%d8%a7%d9%86%d8%af%d8%a7%d8%b2%d9%87','L'),
(10940,178,'_price','1290000'),
(10941,178,'_ds_one_fixture','one-t007-variation-v1'),
(10942,178,'_product_version','11.2.1'),
(10971,17,'_elementor_css','a:6:{s:4:\"time\";i:1796055122;s:5:\"fonts\";a:2:{i:0;s:6:\"Roboto\";i:1;s:11:\"Roboto Slab\";}s:5:\"icons\";a:0:{}s:20:\"dynamic_elements_ids\";a:0:{}s:6:\"status\";s:4:\"file\";i:0;s:0:\"\";}'),
(10976,102,'_elementor_page_assets','a:0:{}'),
(10977,102,'_elementor_global_class_usage_indexed','1'),
(11046,104,'_download_limit','-1'),
(11047,104,'_download_expiry','-1'),
(11048,104,'_product_version','11.2.1'),
(11051,197,'_wp_attached_file','2026/11/one-102-018.webp'),
(11052,197,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-102-018.webp\";s:8:\"filesize\";i:49256;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-102-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:13542;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-102-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:30520;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-102-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:3038;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11053,197,'_wp_attachment_image_alt','گوشی هوشمند روشن روی میز کار'),
(11054,197,'_ds_one_media_asset','one-102-018'),
(11055,197,'_ds_one_media_source','https://www.pexels.com/photo/a-white-iphone-sitting-on-a-black-desk-27559557/'),
(11056,197,'_ds_one_media_license','Pexels License'),
(11057,197,'_ds_one_media_variant','primary'),
(11058,198,'_wp_attached_file','2026/11/one-102-detail-018.webp'),
(11059,198,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:660;s:6:\"height\";i:660;s:4:\"file\";s:31:\"2026/11/one-102-detail-018.webp\";s:8:\"filesize\";i:19576;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:31:\"one-102-detail-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:6540;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:31:\"one-102-detail-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:15944;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:31:\"one-102-detail-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:1748;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11060,198,'_wp_attachment_image_alt','برش جزئیات، گوشی هوشمند روشن روی میز کار'),
(11061,198,'_ds_one_media_asset','one-102-detail-018'),
(11062,198,'_ds_one_media_source','https://www.pexels.com/photo/a-white-iphone-sitting-on-a-black-desk-27559557/'),
(11063,198,'_ds_one_media_license','Pexels License'),
(11064,198,'_ds_one_media_variant','detail'),
(11065,102,'_product_image_gallery','198'),
(11066,102,'_download_limit','-1'),
(11067,102,'_download_expiry','-1'),
(11068,102,'_product_version','11.2.1'),
(11069,199,'_wp_attached_file','2026/11/one-106-018.webp'),
(11070,199,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-106-018.webp\";s:8:\"filesize\";i:34758;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-106-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:6422;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-106-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:17860;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-106-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:1438;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11071,199,'_wp_attachment_image_alt','پیراهن لینن روشن آویخته به رگال'),
(11072,199,'_ds_one_media_asset','one-106-018'),
(11073,199,'_ds_one_media_source','https://www.pexels.com/photo/rack-with-hanging-clothes-8788679/'),
(11074,199,'_ds_one_media_license','Pexels License'),
(11075,199,'_ds_one_media_variant','primary'),
(11076,200,'_wp_attached_file','2026/11/one-106-detail-018.webp'),
(11077,200,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:660;s:6:\"height\";i:660;s:4:\"file\";s:31:\"2026/11/one-106-detail-018.webp\";s:8:\"filesize\";i:35442;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:31:\"one-106-detail-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:9868;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:31:\"one-106-detail-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:28794;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:31:\"one-106-detail-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:1520;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11078,200,'_wp_attachment_image_alt','برش جزئیات، پیراهن لینن روشن آویخته به رگال'),
(11079,200,'_ds_one_media_asset','one-106-detail-018'),
(11080,200,'_ds_one_media_source','https://www.pexels.com/photo/rack-with-hanging-clothes-8788679/'),
(11081,200,'_ds_one_media_license','Pexels License'),
(11082,200,'_ds_one_media_variant','detail'),
(11083,106,'_product_image_gallery','200'),
(11084,106,'_download_limit','-1'),
(11085,106,'_download_expiry','-1'),
(11086,106,'_product_version','11.2.1'),
(11087,201,'_wp_attached_file','2026/11/one-108-018.webp'),
(11088,201,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-108-018.webp\";s:8:\"filesize\";i:50202;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-108-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:12508;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-108-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:30468;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-108-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:2580;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11089,201,'_wp_attachment_image_alt','شیشهٔ قطره‌چکان در میان محصولات مراقبت پوست'),
(11090,201,'_ds_one_media_asset','one-108-018'),
(11091,201,'_ds_one_media_source','https://www.pexels.com/photo/beauty-products-in-brown-bottles-8709576/'),
(11092,201,'_ds_one_media_license','Pexels License'),
(11093,201,'_ds_one_media_variant','primary'),
(11094,202,'_wp_attached_file','2026/11/one-108-detail-018.webp'),
(11095,202,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:660;s:6:\"height\";i:660;s:4:\"file\";s:31:\"2026/11/one-108-detail-018.webp\";s:8:\"filesize\";i:32586;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:31:\"one-108-detail-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:12716;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:31:\"one-108-detail-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:28362;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:31:\"one-108-detail-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:3034;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11096,202,'_wp_attachment_image_alt','برش جزئیات، شیشهٔ قطره‌چکان در میان محصولات مراقبت پوست'),
(11097,202,'_ds_one_media_asset','one-108-detail-018'),
(11098,202,'_ds_one_media_source','https://www.pexels.com/photo/beauty-products-in-brown-bottles-8709576/'),
(11099,202,'_ds_one_media_license','Pexels License'),
(11100,202,'_ds_one_media_variant','detail'),
(11101,108,'_product_image_gallery','202'),
(11102,108,'_download_limit','-1'),
(11103,108,'_download_expiry','-1'),
(11104,108,'_product_version','11.2.1'),
(11105,203,'_wp_attached_file','2026/11/one-110-018.webp'),
(11106,203,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-110-018.webp\";s:8:\"filesize\";i:74780;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-110-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:16350;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-110-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:43700;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-110-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:3288;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11107,203,'_wp_attachment_image_alt','نمای جانبی کفش ورزشی روی سنگفرش'),
(11108,203,'_ds_one_media_asset','one-110-018'),
(11109,203,'_ds_one_media_source','https://www.pexels.com/photo/a-person-wearing-a-pair-of-sneakers-9692172/'),
(11110,203,'_ds_one_media_license','Pexels License'),
(11111,203,'_ds_one_media_variant','primary'),
(11112,110,'_download_limit','-1'),
(11113,110,'_download_expiry','-1'),
(11114,110,'_product_version','11.2.1'),
(11115,204,'_wp_attached_file','2026/11/one-114-018.webp'),
(11116,204,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-114-018.webp\";s:8:\"filesize\";i:32284;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-114-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:8218;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-114-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:19698;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-114-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:2110;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11117,204,'_wp_attachment_image_alt','هدفون دورگوشی مشکی روی سطح چوبی'),
(11118,204,'_ds_one_media_asset','one-114-018'),
(11119,204,'_ds_one_media_source','https://www.pexels.com/photo/close-up-photo-of-wireless-black-headphones-10695713/'),
(11120,204,'_ds_one_media_license','Pexels License'),
(11121,204,'_ds_one_media_variant','primary'),
(11122,205,'_wp_attached_file','2026/11/one-114-detail-018.webp'),
(11123,205,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:660;s:6:\"height\";i:660;s:4:\"file\";s:31:\"2026/11/one-114-detail-018.webp\";s:8:\"filesize\";i:22778;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:31:\"one-114-detail-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:8388;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:31:\"one-114-detail-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:19534;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:31:\"one-114-detail-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:2208;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11124,205,'_wp_attachment_image_alt','برش جزئیات، هدفون دورگوشی مشکی روی سطح چوبی'),
(11125,205,'_ds_one_media_asset','one-114-detail-018'),
(11126,205,'_ds_one_media_source','https://www.pexels.com/photo/close-up-photo-of-wireless-black-headphones-10695713/'),
(11127,205,'_ds_one_media_license','Pexels License'),
(11128,205,'_ds_one_media_variant','detail'),
(11129,114,'_product_image_gallery','205'),
(11130,114,'_download_limit','-1'),
(11131,114,'_download_expiry','-1'),
(11132,114,'_product_version','11.2.1'),
(11133,206,'_wp_attached_file','2026/11/one-116-018.webp'),
(11134,206,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-116-018.webp\";s:8:\"filesize\";i:26000;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-116-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:5048;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-116-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:13652;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-116-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:1252;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11135,206,'_wp_attachment_image_alt','صندلی چوبی کنار دیوار روشن'),
(11136,206,'_ds_one_media_asset','one-116-018'),
(11137,206,'_ds_one_media_source','https://www.pexels.com/photo/minimalist-wooden-chair-against-white-wall-33254885/'),
(11138,206,'_ds_one_media_license','Pexels License'),
(11139,206,'_ds_one_media_variant','primary'),
(11140,207,'_wp_attached_file','2026/11/one-116-detail-018.webp'),
(11141,207,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:660;s:6:\"height\";i:660;s:4:\"file\";s:31:\"2026/11/one-116-detail-018.webp\";s:8:\"filesize\";i:16894;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:31:\"one-116-detail-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:5048;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:31:\"one-116-detail-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:12648;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:31:\"one-116-detail-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:1364;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11142,207,'_wp_attachment_image_alt','برش جزئیات، صندلی چوبی کنار دیوار روشن'),
(11143,207,'_ds_one_media_asset','one-116-detail-018'),
(11144,207,'_ds_one_media_source','https://www.pexels.com/photo/minimalist-wooden-chair-against-white-wall-33254885/'),
(11145,207,'_ds_one_media_license','Pexels License'),
(11146,207,'_ds_one_media_variant','detail'),
(11147,116,'_product_image_gallery','207'),
(11148,116,'_download_limit','-1'),
(11149,116,'_download_expiry','-1'),
(11150,116,'_product_version','11.2.1'),
(11151,208,'_wp_attached_file','2026/11/one-118-018.webp'),
(11152,208,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-118-018.webp\";s:8:\"filesize\";i:43730;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-118-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:11358;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-118-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:26612;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-118-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:2788;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11153,208,'_wp_attachment_image_alt','کت بژ با برش آزاد و یقهٔ پهن'),
(11154,208,'_ds_one_media_asset','one-118-018'),
(11155,208,'_ds_one_media_source','https://www.pexels.com/photo/woman-in-beige-coat-leaning-on-wall-7682063/'),
(11156,208,'_ds_one_media_license','Pexels License'),
(11157,208,'_ds_one_media_variant','primary'),
(11158,118,'_download_limit','-1'),
(11159,118,'_download_expiry','-1'),
(11160,118,'_product_version','11.2.1'),
(11161,209,'_wp_attached_file','2026/11/one-120-018.webp'),
(11162,209,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-120-018.webp\";s:8:\"filesize\";i:16750;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-120-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:4946;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-120-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:10832;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-120-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:1452;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11163,209,'_wp_attachment_image_alt','نمای بالا از ظرف کرم مرطوب‌کننده'),
(11164,209,'_ds_one_media_asset','one-120-018'),
(11165,209,'_ds_one_media_source','https://www.pexels.com/photo/cream-in-a-jar-6690236/'),
(11166,209,'_ds_one_media_license','Pexels License'),
(11167,209,'_ds_one_media_variant','primary'),
(11168,210,'_wp_attached_file','2026/11/one-120-detail-018.webp'),
(11169,210,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:660;s:6:\"height\";i:660;s:4:\"file\";s:31:\"2026/11/one-120-detail-018.webp\";s:8:\"filesize\";i:7096;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:31:\"one-120-detail-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:2780;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:31:\"one-120-detail-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:6306;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:31:\"one-120-detail-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:814;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11170,210,'_wp_attachment_image_alt','برش جزئیات، نمای بالا از ظرف کرم مرطوب‌کننده'),
(11171,210,'_ds_one_media_asset','one-120-detail-018'),
(11172,210,'_ds_one_media_source','https://www.pexels.com/photo/cream-in-a-jar-6690236/'),
(11173,210,'_ds_one_media_license','Pexels License'),
(11174,210,'_ds_one_media_variant','detail'),
(11175,120,'_product_image_gallery','210'),
(11176,120,'_download_limit','-1'),
(11177,120,'_download_expiry','-1'),
(11178,120,'_product_version','11.2.1'),
(11179,211,'_wp_attached_file','2026/11/one-122-018.webp'),
(11180,211,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-122-018.webp\";s:8:\"filesize\";i:44872;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-122-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:11170;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-122-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:27984;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-122-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:2418;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11181,211,'_wp_attachment_image_alt','یک جفت دمبل روی کف کارگاه تمرین'),
(11182,211,'_ds_one_media_asset','one-122-018'),
(11183,211,'_ds_one_media_source','https://www.pexels.com/photo/dumbbells-on-concrete-floor-in-jail-10475451/'),
(11184,211,'_ds_one_media_license','Pexels License'),
(11185,211,'_ds_one_media_variant','primary'),
(11186,122,'_download_limit','-1'),
(11187,122,'_download_expiry','-1'),
(11188,122,'_product_version','11.2.1'),
(11189,212,'_wp_attached_file','2026/11/one-126-018.webp'),
(11190,212,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-126-018.webp\";s:8:\"filesize\";i:48614;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-126-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:11126;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-126-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:28014;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-126-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:1848;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11191,212,'_wp_attachment_image_alt','ساعت هوشمند با بند مشکی روی سطح سنگی'),
(11192,212,'_ds_one_media_asset','one-126-018'),
(11193,212,'_ds_one_media_source','https://www.pexels.com/photo/black-apple-watch-with-black-sport-band-5054541/'),
(11194,212,'_ds_one_media_license','Pexels License'),
(11195,212,'_ds_one_media_variant','primary'),
(11196,126,'_download_limit','-1'),
(11197,126,'_download_expiry','-1'),
(11198,126,'_product_version','11.2.1'),
(11199,213,'_wp_attached_file','2026/11/one-130-018.webp'),
(11200,213,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-130-018.webp\";s:8:\"filesize\";i:38538;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-130-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:10194;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-130-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:24908;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-130-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:2328;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11201,213,'_wp_attachment_image_alt','کولهٔ مشکی روی میز هنگام قراردادن لپ‌تاپ'),
(11202,213,'_ds_one_media_asset','one-130-018'),
(11203,213,'_ds_one_media_source','https://www.pexels.com/photo/man-wearing-casual-outfit-with-backpack-18269634/'),
(11204,213,'_ds_one_media_license','Pexels License'),
(11205,213,'_ds_one_media_variant','primary'),
(11206,130,'_download_limit','-1'),
(11207,130,'_download_expiry','-1'),
(11208,130,'_product_version','11.2.1'),
(11209,214,'_wp_attached_file','2026/11/one-132-018.webp'),
(11210,214,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-132-018.webp\";s:8:\"filesize\";i:33928;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-132-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:6894;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-132-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:17912;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-132-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:1456;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11211,214,'_wp_attachment_image_alt','تیوب‌های محصولات پاک‌کننده روی سطح بژ'),
(11212,214,'_ds_one_media_asset','one-132-018'),
(11213,214,'_ds_one_media_source','https://www.pexels.com/photo/close-up-of-cosmetics-11525197/'),
(11214,214,'_ds_one_media_license','Pexels License'),
(11215,214,'_ds_one_media_variant','primary'),
(11216,132,'_download_limit','-1'),
(11217,132,'_download_expiry','-1'),
(11218,132,'_product_version','11.2.1'),
(11219,215,'_wp_attached_file','2026/11/one-134-018.webp'),
(11220,215,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-134-018.webp\";s:8:\"filesize\";i:41046;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-134-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:10482;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-134-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:23992;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-134-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:2510;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11221,215,'_wp_attachment_image_alt','قمقمه و درپوش فلزی روی نرده'),
(11222,215,'_ds_one_media_asset','one-134-018'),
(11223,215,'_ds_one_media_source','https://www.pexels.com/photo/metal-thermos-on-the-balcony-in-the-mountains-travel-17662565/'),
(11224,215,'_ds_one_media_license','Pexels License'),
(11225,215,'_ds_one_media_variant','primary'),
(11226,134,'_download_limit','-1'),
(11227,134,'_download_expiry','-1'),
(11228,134,'_product_version','11.2.1'),
(11229,216,'_wp_attached_file','2026/11/one-136-018.webp'),
(11230,216,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-136-018.webp\";s:8:\"filesize\";i:31346;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-136-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:7946;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-136-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:19022;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-136-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:2056;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11231,216,'_wp_attachment_image_alt','متر نواری جمع‌شونده روی میز چوبی'),
(11232,216,'_ds_one_media_asset','one-136-018'),
(11233,216,'_ds_one_media_source','https://www.pexels.com/photo/measuring-tape-on-wooden-table-5973892/'),
(11234,216,'_ds_one_media_license','Pexels License'),
(11235,216,'_ds_one_media_variant','primary'),
(11236,136,'_download_limit','-1'),
(11237,136,'_download_expiry','-1'),
(11238,136,'_product_version','11.2.1'),
(11239,217,'_wp_attached_file','2026/11/one-138-018.webp'),
(11240,217,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-138-018.webp\";s:8:\"filesize\";i:37124;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-138-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:8722;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-138-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:21126;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-138-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:2356;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11241,217,'_wp_attachment_image_alt','پاوربانک سفید همراه کابل روی میز'),
(11242,217,'_ds_one_media_asset','one-138-018'),
(11243,217,'_ds_one_media_source','https://www.pexels.com/photo/portable-power-bank-on-minimalist-tech-desk-38648941/'),
(11244,217,'_ds_one_media_license','Pexels License'),
(11245,217,'_ds_one_media_variant','primary'),
(11246,138,'_download_limit','-1'),
(11247,138,'_download_expiry','-1'),
(11248,138,'_product_version','11.2.1'),
(11249,218,'_wp_attached_file','2026/11/one-142-018.webp'),
(11250,218,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-142-018.webp\";s:8:\"filesize\";i:105354;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-142-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:25040;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-142-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:68852;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-142-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:4016;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11251,218,'_wp_attachment_image_alt','شال بافت تاخورده روی میز'),
(11252,218,'_ds_one_media_asset','one-142-018'),
(11253,218,'_ds_one_media_source','https://www.pexels.com/photo/folded-crochet-scarf-19814912/'),
(11254,218,'_ds_one_media_license','Pexels License'),
(11255,218,'_ds_one_media_variant','primary'),
(11256,219,'_wp_attached_file','2026/11/one-142-detail-018.webp'),
(11257,219,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:660;s:6:\"height\";i:660;s:4:\"file\";s:31:\"2026/11/one-142-detail-018.webp\";s:8:\"filesize\";i:81446;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:31:\"one-142-detail-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:32200;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:31:\"one-142-detail-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:76720;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:31:\"one-142-detail-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:4666;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11258,219,'_wp_attachment_image_alt','برش جزئیات، شال بافت تاخورده روی میز'),
(11259,219,'_ds_one_media_asset','one-142-detail-018'),
(11260,219,'_ds_one_media_source','https://www.pexels.com/photo/folded-crochet-scarf-19814912/'),
(11261,219,'_ds_one_media_license','Pexels License'),
(11262,219,'_ds_one_media_variant','detail'),
(11263,142,'_product_image_gallery','219'),
(11264,142,'_download_limit','-1'),
(11265,142,'_download_expiry','-1'),
(11266,142,'_product_version','11.2.1'),
(11267,220,'_wp_attached_file','2026/11/one-144-018.webp'),
(11268,220,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-144-018.webp\";s:8:\"filesize\";i:25096;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-144-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:6414;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-144-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:15542;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-144-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:1524;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11269,220,'_wp_attachment_image_alt','بطری‌های پمپی مراقبت بدن'),
(11270,220,'_ds_one_media_asset','one-144-018'),
(11271,220,'_ds_one_media_source','https://www.pexels.com/photo/assorted-plastic-pump-bottles-on-the-shelf-8634410/'),
(11272,220,'_ds_one_media_license','Pexels License'),
(11273,220,'_ds_one_media_variant','primary'),
(11274,144,'_download_limit','-1'),
(11275,144,'_download_expiry','-1'),
(11276,144,'_product_version','11.2.1'),
(11277,221,'_wp_attached_file','2026/11/one-146-018.webp'),
(11278,221,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-146-018.webp\";s:8:\"filesize\";i:31646;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-146-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:8724;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-146-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:19974;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-146-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:2412;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11279,221,'_wp_attachment_image_alt','نمای نزدیک کولهٔ مشکی تجهیزات'),
(11280,221,'_ds_one_media_asset','one-146-018'),
(11281,221,'_ds_one_media_source','https://www.pexels.com/photo/a-gimble-packed-in-a-backpack-17492005/'),
(11282,221,'_ds_one_media_license','Pexels License'),
(11283,221,'_ds_one_media_variant','primary'),
(11284,146,'_download_limit','-1'),
(11285,146,'_download_expiry','-1'),
(11286,146,'_product_version','11.2.1'),
(11287,222,'_wp_attached_file','2026/11/one-148-018.webp'),
(11288,222,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-148-018.webp\";s:8:\"filesize\";i:89410;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-148-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:24616;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-148-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:58104;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-148-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:4548;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11289,222,'_wp_attachment_image_alt','فیلتر هوای فلزی در نمای محفظهٔ موتور'),
(11290,222,'_ds_one_media_asset','one-148-018'),
(11291,222,'_ds_one_media_source','https://www.pexels.com/photo/car-engine-with-a-stainless-air-filter-15496927/'),
(11292,222,'_ds_one_media_license','Pexels License'),
(11293,222,'_ds_one_media_variant','primary'),
(11294,148,'_download_limit','-1'),
(11295,148,'_download_expiry','-1'),
(11296,148,'_product_version','11.2.1'),
(11297,223,'_wp_attached_file','2026/11/one-150-018.webp'),
(11298,223,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-150-018.webp\";s:8:\"filesize\";i:18790;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-150-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:4600;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-150-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:11896;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-150-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:842;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11299,223,'_wp_attachment_image_alt','اسپیکر گرد مشکی و دکمهٔ روشن و خاموش'),
(11300,223,'_ds_one_media_asset','one-150-018'),
(11301,223,'_ds_one_media_source','https://www.pexels.com/photo/modern-speaker-with-wireless-connection-6800754/'),
(11302,223,'_ds_one_media_license','Pexels License'),
(11303,223,'_ds_one_media_variant','primary'),
(11304,150,'_download_limit','-1'),
(11305,150,'_download_expiry','-1'),
(11306,150,'_product_version','11.2.1'),
(11307,224,'_wp_attached_file','2026/11/one-152-018.webp'),
(11308,224,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-152-018.webp\";s:8:\"filesize\";i:51062;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-152-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:9248;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-152-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:27660;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-152-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:1844;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11309,224,'_wp_attachment_image_alt','چراغ ایستادهٔ سفید کنار مبل'),
(11310,224,'_ds_one_media_asset','one-152-018'),
(11311,224,'_ds_one_media_source','https://www.pexels.com/photo/woman-sitting-on-gray-couch-with-floor-lamp-beside-her-6707171/'),
(11312,224,'_ds_one_media_license','Pexels License'),
(11313,224,'_ds_one_media_variant','primary'),
(11314,152,'_download_limit','-1'),
(11315,152,'_download_expiry','-1'),
(11316,152,'_product_version','11.2.1'),
(11317,225,'_wp_attached_file','2026/11/one-154-018.webp'),
(11318,225,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-154-018.webp\";s:8:\"filesize\";i:49394;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-154-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:9344;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-154-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:26638;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-154-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:2032;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11319,225,'_wp_attachment_image_alt','کیف دوشی چرمی و بند آن روی زمینهٔ گرم'),
(11320,225,'_ds_one_media_asset','one-154-018'),
(11321,225,'_ds_one_media_source','https://www.pexels.com/photo/close-up-shot-of-a-brown-leather-sling-bag-10858053/'),
(11322,225,'_ds_one_media_license','Pexels License'),
(11323,225,'_ds_one_media_variant','primary'),
(11324,226,'_wp_attached_file','2026/11/one-154-detail-018.webp'),
(11325,226,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:660;s:6:\"height\";i:660;s:4:\"file\";s:31:\"2026/11/one-154-detail-018.webp\";s:8:\"filesize\";i:84930;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:31:\"one-154-detail-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:25214;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:31:\"one-154-detail-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:73610;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:31:\"one-154-detail-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:3378;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11326,226,'_wp_attachment_image_alt','برش جزئیات، کیف دوشی چرمی و بند آن روی زمینهٔ گرم'),
(11327,226,'_ds_one_media_asset','one-154-detail-018'),
(11328,226,'_ds_one_media_source','https://www.pexels.com/photo/close-up-shot-of-a-brown-leather-sling-bag-10858053/'),
(11329,226,'_ds_one_media_license','Pexels License'),
(11330,226,'_ds_one_media_variant','detail'),
(11331,154,'_product_image_gallery','226'),
(11332,154,'_download_limit','-1'),
(11333,154,'_download_expiry','-1'),
(11334,154,'_product_version','11.2.1'),
(11335,227,'_wp_attached_file','2026/11/one-156-018.webp'),
(11336,227,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-156-018.webp\";s:8:\"filesize\";i:27026;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-156-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:5376;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-156-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:14716;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-156-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:1196;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11337,227,'_wp_attachment_image_alt','تیوب‌های بالم لب در چیدمان مینیمال'),
(11338,227,'_ds_one_media_asset','one-156-018'),
(11339,227,'_ds_one_media_source','https://www.pexels.com/photo/stylish-lip-balm-tubes-on-minimalist-background-36701006/'),
(11340,227,'_ds_one_media_license','Pexels License'),
(11341,227,'_ds_one_media_variant','primary'),
(11342,156,'_download_limit','-1'),
(11343,156,'_download_expiry','-1'),
(11344,156,'_product_version','11.2.1'),
(11345,228,'_wp_attached_file','2026/11/one-158-018.webp'),
(11346,228,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-158-018.webp\";s:8:\"filesize\";i:97714;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-158-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:19574;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-158-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:58544;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-158-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:3006;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11347,228,'_wp_attachment_image_alt','کش تمرینی سبز در حین استفاده'),
(11348,228,'_ds_one_media_asset','one-158-018'),
(11349,228,'_ds_one_media_source','https://www.pexels.com/photo/a-person-using-an-elasticated-exercise-equipment-4920440/'),
(11350,228,'_ds_one_media_license','Pexels License'),
(11351,228,'_ds_one_media_variant','primary'),
(11352,158,'_download_limit','-1'),
(11353,158,'_download_expiry','-1'),
(11354,158,'_product_version','11.2.1'),
(11355,229,'_wp_attached_file','2026/11/one-160-018.webp'),
(11356,229,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-160-018.webp\";s:8:\"filesize\";i:64506;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-160-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:16160;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-160-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:39924;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-160-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:3998;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11357,229,'_wp_attachment_image_alt','دریل شارژی زرد روی میز کارگاه'),
(11358,229,'_ds_one_media_asset','one-160-018'),
(11359,229,'_ds_one_media_source','https://www.pexels.com/photo/yellow-cordless-drill-on-workshop-table-30486882/'),
(11360,229,'_ds_one_media_license','Pexels License'),
(11361,229,'_ds_one_media_variant','primary'),
(11362,230,'_wp_attached_file','2026/11/one-160-detail-018.webp'),
(11363,230,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:660;s:6:\"height\";i:660;s:4:\"file\";s:31:\"2026/11/one-160-detail-018.webp\";s:8:\"filesize\";i:46750;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:31:\"one-160-detail-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:16364;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:31:\"one-160-detail-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:39630;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:31:\"one-160-detail-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:3692;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11364,230,'_wp_attachment_image_alt','برش جزئیات، دریل شارژی زرد روی میز کارگاه'),
(11365,230,'_ds_one_media_asset','one-160-detail-018'),
(11366,230,'_ds_one_media_source','https://www.pexels.com/photo/yellow-cordless-drill-on-workshop-table-30486882/'),
(11367,230,'_ds_one_media_license','Pexels License'),
(11368,230,'_ds_one_media_variant','detail'),
(11369,160,'_product_image_gallery','230'),
(11370,160,'_download_limit','-1'),
(11371,160,'_download_expiry','-1'),
(11372,160,'_product_version','11.2.1'),
(11373,231,'_wp_attached_file','2026/11/one-112-018.webp'),
(11374,231,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-112-018.webp\";s:8:\"filesize\";i:45888;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-112-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:12514;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-112-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:29450;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-112-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:2746;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11375,231,'_wp_attachment_image_alt','دریل ستونی و قطعهٔ چوبی در گیرهٔ کارگاهی'),
(11376,231,'_ds_one_media_asset','one-112-018'),
(11377,231,'_ds_one_media_source','https://www.pexels.com/photo/drill-press-and-clamp-with-timber-in-workroom-5974026/'),
(11378,231,'_ds_one_media_license','Pexels License'),
(11379,231,'_ds_one_media_variant','primary'),
(11380,112,'_download_limit','-1'),
(11381,112,'_download_expiry','-1'),
(11382,112,'_product_version','11.2.1'),
(11383,232,'_wp_attached_file','2026/11/one-124-018.webp'),
(11384,232,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-124-018.webp\";s:8:\"filesize\";i:67152;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-124-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:12348;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-124-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:37672;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-124-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:1442;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11385,232,'_wp_attachment_image_alt','آچار فلزی لوله‌گیر روی سطح چوبی'),
(11386,232,'_ds_one_media_asset','one-124-018'),
(11387,232,'_ds_one_media_source','https://www.pexels.com/photo/close-up-photo-of-plumbers-wrench-on-wooden-surface-8488058/'),
(11388,232,'_ds_one_media_license','Pexels License'),
(11389,232,'_ds_one_media_variant','primary'),
(11390,124,'_download_limit','-1'),
(11391,124,'_download_expiry','-1'),
(11392,124,'_product_version','11.2.1'),
(11393,233,'_wp_attached_file','2026/11/one-140-018.webp'),
(11394,233,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:850;s:6:\"height\";i:850;s:4:\"file\";s:24:\"2026/11/one-140-018.webp\";s:8:\"filesize\";i:88802;s:5:\"sizes\";a:3:{s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"one-140-018-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:14824;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"one-140-018-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:48058;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"one-140-018-100x100.webp\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:1986;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(11395,233,'_wp_attachment_image_alt','میز گرد چوبی کنار مبل روشن'),
(11396,233,'_ds_one_media_asset','one-140-018'),
(11397,233,'_ds_one_media_source','https://www.pexels.com/photo/wooden-table-near-couch-in-living-room-7607454/'),
(11398,233,'_ds_one_media_license','Pexels License'),
(11399,233,'_ds_one_media_variant','primary'),
(11400,140,'_download_limit','-1'),
(11401,140,'_download_expiry','-1'),
(11402,140,'_product_version','11.2.1'),
(11471,176,'_price','1190000'),
(11472,176,'_price','1290000'),
(11473,128,'_download_limit','-1'),
(11474,128,'_download_expiry','-1'),
(11475,128,'_product_version','11.2.1');
/*!40000 ALTER TABLE `wp_postmeta` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_posts` (
  `ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_author` bigint(20) unsigned NOT NULL DEFAULT 0,
  `post_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content` longtext NOT NULL,
  `post_title` text NOT NULL,
  `post_excerpt` text NOT NULL,
  `post_status` varchar(20) NOT NULL DEFAULT 'publish',
  `comment_status` varchar(20) NOT NULL DEFAULT 'open',
  `ping_status` varchar(20) NOT NULL DEFAULT 'open',
  `post_password` varchar(255) NOT NULL DEFAULT '',
  `post_name` varchar(200) NOT NULL DEFAULT '',
  `to_ping` text NOT NULL,
  `pinged` text NOT NULL,
  `post_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content_filtered` longtext NOT NULL,
  `post_parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `guid` varchar(255) NOT NULL DEFAULT '',
  `menu_order` int(11) NOT NULL DEFAULT 0,
  `post_type` varchar(20) NOT NULL DEFAULT 'post',
  `post_mime_type` varchar(100) NOT NULL DEFAULT '',
  `comment_count` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`),
  KEY `post_name` (`post_name`(191)),
  KEY `type_status_date` (`post_type`,`post_status`,`post_date`,`ID`),
  KEY `post_parent` (`post_parent`),
  KEY `post_author` (`post_author`),
  KEY `type_status_author` (`post_type`,`post_status`,`post_author`)
) ENGINE=InnoDB AUTO_INCREMENT=242 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_posts` WRITE;
/*!40000 ALTER TABLE `wp_posts` DISABLE KEYS */;
INSERT INTO `wp_posts` VALUES
(3,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>این نصب فقط برای آزمایش محلی است. از ثبت اطلاعات واقعی خودداری کنید.</p>','حریم خصوصی','','publish','closed','closed','','privacy-policy','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',0,'http://127.0.0.1:19315/?p=3',0,'page','',0),
(4,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','تصویر جایگزین','','inherit','closed','closed','','woocommerce-placeholder','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',0,'http://127.0.0.1:19315/wp-content/uploads/woocommerce-placeholder.webp',0,'attachment','image/webp',0),
(5,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','فروشگاه','','publish','closed','closed','','shop','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',0,'http://127.0.0.1:19315/?p=5',0,'page','',0),
(6,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','[woocommerce_cart]','سبد خرید','','publish','closed','closed','','cart','','','2026-11-30 20:42:48','2026-11-30 17:12:48','',0,'http://127.0.0.1:19315/?p=6',0,'page','',0),
(7,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','[woocommerce_checkout]','تسویه حساب','','publish','closed','closed','','checkout','','','2026-11-30 20:42:48','2026-11-30 17:12:48','',0,'http://127.0.0.1:19315/?p=7',0,'page','',0),
(8,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','[woocommerce_my_account]','حساب کاربری','','publish','closed','closed','','my-account','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',0,'http://127.0.0.1:19315/?p=8',0,'page','',0),
(9,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>این فروشگاه آزمایشی است و ارسال یا فروش واقعی انجام نمی‌شود.</p>','شرایط بازگشت','','publish','closed','closed','','returns','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',0,'http://127.0.0.1:19315/?p=9',0,'page','',0),
(17,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','Default Kit','','publish','closed','closed','','default-kit','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',0,'http://127.0.0.1:19315/?p=17',0,'elementor_library','',0),
(30,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','خانه','','publish','closed','closed','','home','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',0,'http://127.0.0.1:19315/?p=30',0,'page','',0),
(31,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','[woocommerce_order_tracking]','پیگیری سفارش','','publish','closed','closed','','track-order','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',0,'http://127.0.0.1:19315/?p=31',0,'page','',0),
(32,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>این نصب صرفاً برای آزمایش محلی قالب است. هیچ پرداخت یا ارسال واقعی صورت نمی‌گیرد.</p>','شرایط استفاده','','publish','closed','closed','','terms','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',0,'http://127.0.0.1:19315/?p=32',0,'page','',0),
(33,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>وان، دموی فروشگاه جامع دولوپرشیاشاپ است. کالاها و قیمت‌ها نمونه‌اند.</p>','درباره وان','','publish','closed','closed','','about','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',0,'http://127.0.0.1:19315/?p=33',0,'page','',0),
(34,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','آزمایش ابزارک المنتور','','publish','closed','closed','','elementor-lab','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',0,'http://127.0.0.1:19315/?p=34',0,'page','',0),
(102,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته موبایل و دیجیتال برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','گوشی هوشمند مدل P1','کالای نمونه از دسته موبایل و دیجیتال برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-01','','','2026-11-30 20:58:57','2026-11-30 17:28:57','',0,'http://127.0.0.1:19315/?p=102',0,'product','',0),
(103,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','گوشی هوشمند مدل P1','','inherit','closed','closed','','image-103','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',102,'http://127.0.0.1:19315/wp-content/uploads/one/pulse-1.png',0,'attachment','image/png',0),
(104,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته خانه و زندگی برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','چراغ مطالعه بازویی','کالای نمونه از دسته خانه و زندگی برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-02','','','2026-11-30 20:58:57','2026-11-30 17:28:57','',0,'http://127.0.0.1:19315/?p=104',0,'product','',0),
(105,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','چراغ مطالعه بازویی','','inherit','closed','closed','','image-105','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',104,'http://127.0.0.1:19315/wp-content/uploads/one/one-2.png',0,'attachment','image/png',0),
(106,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته مد و پوشاک برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','پیراهن لینن روزمره','کالای نمونه از دسته مد و پوشاک برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-03','','','2026-11-30 20:38:58','2026-11-30 17:08:58','',0,'http://127.0.0.1:19315/?p=106',0,'product','',0),
(107,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','پیراهن لینن روزمره','','inherit','closed','closed','','image-107','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',106,'http://127.0.0.1:19315/wp-content/uploads/one/atelier-3.png',0,'attachment','image/png',0),
(108,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته زیبایی و سلامت برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','سرم آبرسان روزانه','کالای نمونه از دسته زیبایی و سلامت برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-04','','','2026-11-30 20:38:58','2026-11-30 17:08:58','',0,'http://127.0.0.1:19315/?p=108',0,'product','',0),
(109,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','سرم آبرسان روزانه','','inherit','closed','closed','','image-109','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',108,'http://127.0.0.1:19315/wp-content/uploads/one/eclat-1.png',0,'attachment','image/png',0),
(110,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته ورزش و سفر برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','کفش دویدن مدل حرکت','کالای نمونه از دسته ورزش و سفر برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-05','','','2026-11-30 20:58:58','2026-11-30 17:28:58','',0,'http://127.0.0.1:19315/?p=110',0,'product','',0),
(111,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','کفش دویدن مدل حرکت','','inherit','closed','closed','','image-111','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',110,'http://127.0.0.1:19315/wp-content/uploads/one/motion-1.png',0,'attachment','image/png',0),
(112,1,'2026-11-29 15:30:00','2026-11-29 12:00:00','نمونهٔ دریل ستونی برای سوراخ‌کاری قطعه روی میز کار. در تصویر، قطعهٔ چوبی داخل گیره ثابت شده است.','دریل ستونی کارگاهی','نمونهٔ دریل ستونی برای سوراخ‌کاری قطعه روی میز کار. در تصویر، قطعهٔ چوبی داخل گیره ثابت شده است.','publish','open','closed','','ds-one-06','','','2026-11-30 20:38:58','2026-11-30 17:08:58','',0,'http://127.0.0.1:19315/?p=112',0,'product','',0),
(113,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','دریل برقی خانگی','','inherit','closed','closed','','image-113','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',112,'http://127.0.0.1:19315/wp-content/uploads/one/forge-1.png',0,'attachment','image/png',0),
(114,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته موبایل و دیجیتال برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','هدفون بی‌سیم دورگوشی','کالای نمونه از دسته موبایل و دیجیتال برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-07','','','2026-11-30 20:58:57','2026-11-30 17:28:57','',0,'http://127.0.0.1:19315/?p=114',0,'product','',0),
(115,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','هدفون بی‌سیم دورگوشی','','inherit','closed','closed','','image-115','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',114,'http://127.0.0.1:19315/wp-content/uploads/one/one-1.png',0,'attachment','image/png',0),
(116,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته خانه و زندگی برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','صندلی چوبی مدل آوا','کالای نمونه از دسته خانه و زندگی برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-08','','','2026-11-30 20:58:57','2026-11-30 17:28:57','',0,'http://127.0.0.1:19315/?p=116',0,'product','',0),
(117,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','صندلی چوبی مدل آوا','','inherit','closed','closed','','image-117','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',116,'http://127.0.0.1:19315/wp-content/uploads/one/forme-2.png',0,'attachment','image/png',0),
(118,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته مد و پوشاک برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','کت زنانه برش آزاد','کالای نمونه از دسته مد و پوشاک برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-09','','','2026-11-30 20:38:58','2026-11-30 17:08:58','',0,'http://127.0.0.1:19315/?p=118',0,'product','',0),
(119,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','کت زنانه برش آزاد','','inherit','closed','closed','','image-119','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',118,'http://127.0.0.1:19315/wp-content/uploads/one/coat.jpg',0,'attachment','image/jpeg',0),
(120,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته زیبایی و سلامت برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','کرم مرطوب‌کننده روز','کالای نمونه از دسته زیبایی و سلامت برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-10','','','2026-11-30 20:58:57','2026-11-30 17:28:57','',0,'http://127.0.0.1:19315/?p=120',0,'product','',0),
(121,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','کرم مرطوب‌کننده روز','','inherit','closed','closed','','image-121','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',120,'http://127.0.0.1:19315/wp-content/uploads/one/eclat-2.png',0,'attachment','image/png',0),
(122,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته ورزش و سفر برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','دمبل تمرینی سبک','کالای نمونه از دسته ورزش و سفر برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-11','','','2026-11-30 20:38:58','2026-11-30 17:08:58','',0,'http://127.0.0.1:19315/?p=122',0,'product','',0),
(123,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','دمبل تمرینی سبک','','inherit','closed','closed','','image-123','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',122,'http://127.0.0.1:19315/wp-content/uploads/one/motion-4.png',0,'attachment','image/png',0),
(124,1,'2026-11-29 15:30:00','2026-11-29 12:00:00','آچار با فک متحرک برای گرفتن و چرخاندن قطعات گرد در کارهای لوله‌کشی.','آچار لوله‌گیر فلزی','آچار با فک متحرک برای گرفتن و چرخاندن قطعات گرد در کارهای لوله‌کشی.','publish','open','closed','','ds-one-12','','','2026-11-30 20:38:59','2026-11-30 17:08:59','',0,'http://127.0.0.1:19315/?p=124',0,'product','',0),
(125,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','آچار فرانسه','','inherit','closed','closed','','image-125','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',124,'http://127.0.0.1:19315/wp-content/uploads/one/forge-2.png',0,'attachment','image/png',0),
(126,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته موبایل و دیجیتال برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','ساعت هوشمند مدل S2','کالای نمونه از دسته موبایل و دیجیتال برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-13','','','2026-11-30 20:58:57','2026-11-30 17:28:57','',0,'http://127.0.0.1:19315/?p=126',0,'product','',0),
(127,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','ساعت هوشمند مدل S2','','inherit','closed','closed','','image-127','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',126,'http://127.0.0.1:19315/wp-content/uploads/one/one-4.png',0,'attachment','image/png',0),
(128,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته خانه و زندگی برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','گلدان سرامیکی مات','کالای نمونه از دسته خانه و زندگی برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-14','','','2026-11-30 20:58:57','2026-11-30 17:28:57','',0,'http://127.0.0.1:19315/?p=128',0,'product','',0),
(129,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','گلدان سرامیکی مات','','inherit','closed','closed','','image-129','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',128,'http://127.0.0.1:19315/wp-content/uploads/one/forme-3.png',0,'attachment','image/png',0),
(130,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته مد و پوشاک برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','کوله شهری مدل راه','کالای نمونه از دسته مد و پوشاک برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-15','','','2026-11-30 20:58:58','2026-11-30 17:28:58','',0,'http://127.0.0.1:19315/?p=130',0,'product','',0),
(131,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','کوله شهری مدل راه','','inherit','closed','closed','','image-131','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',130,'http://127.0.0.1:19315/wp-content/uploads/one/one-3.png',0,'attachment','image/png',0),
(132,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته زیبایی و سلامت برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','ژل پاک‌کننده صورت','کالای نمونه از دسته زیبایی و سلامت برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-16','','','2026-11-30 20:38:59','2026-11-30 17:08:59','',0,'http://127.0.0.1:19315/?p=132',0,'product','',0),
(133,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','ژل پاک‌کننده صورت','','inherit','closed','closed','','image-133','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',132,'http://127.0.0.1:19315/wp-content/uploads/one/eclat-3.png',0,'attachment','image/png',0),
(134,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته ورزش و سفر برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','قمقمه سفری','کالای نمونه از دسته ورزش و سفر برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-17','','','2026-11-30 20:58:58','2026-11-30 17:28:58','',0,'http://127.0.0.1:19315/?p=134',0,'product','',0),
(135,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','قمقمه سفری','','inherit','closed','closed','','image-135','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',134,'http://127.0.0.1:19315/wp-content/uploads/one/one-7.png',0,'attachment','image/png',0),
(136,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته ابزار و خودرو برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','متر نواری پنج متری','کالای نمونه از دسته ابزار و خودرو برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-18','','','2026-11-30 20:38:59','2026-11-30 17:08:59','',0,'http://127.0.0.1:19315/?p=136',0,'product','',0),
(137,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','متر نواری پنج متری','','inherit','closed','closed','','image-137','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',136,'http://127.0.0.1:19315/wp-content/uploads/one/forge-4.png',0,'attachment','image/png',0),
(138,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته موبایل و دیجیتال برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','پاوربانک ۱۰۰۰۰ میلی‌آمپر','کالای نمونه از دسته موبایل و دیجیتال برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-19','','','2026-11-30 20:58:57','2026-11-30 17:28:57','',0,'http://127.0.0.1:19315/?p=138',0,'product','',0),
(139,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','پاوربانک ۱۰۰۰۰ میلی‌آمپر','','inherit','closed','closed','','image-139','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',138,'http://127.0.0.1:19315/wp-content/uploads/one/pulse-6.png',0,'attachment','image/png',0),
(140,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته خانه و زندگی برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','میز عسلی چوبی','کالای نمونه از دسته خانه و زندگی برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-20','','','2026-11-30 20:58:57','2026-11-30 17:28:57','',0,'http://127.0.0.1:19315/?p=140',0,'product','',0),
(141,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','میز عسلی چوبی','','inherit','closed','closed','','image-141','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',140,'http://127.0.0.1:19315/wp-content/uploads/one/forme-4.png',0,'attachment','image/png',0),
(142,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته مد و پوشاک برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','شال بافت سبک','کالای نمونه از دسته مد و پوشاک برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-21','','','2026-11-30 20:38:59','2026-11-30 17:08:59','',0,'http://127.0.0.1:19315/?p=142',0,'product','',0),
(143,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','شال بافت سبک','','inherit','closed','closed','','image-143','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',142,'http://127.0.0.1:19315/wp-content/uploads/one/atelier-5.png',0,'attachment','image/png',0),
(144,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته زیبایی و سلامت برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','لوسیون بدن','کالای نمونه از دسته زیبایی و سلامت برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-22','','','2026-11-30 20:38:59','2026-11-30 17:08:59','',0,'http://127.0.0.1:19315/?p=144',0,'product','',0),
(145,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','لوسیون بدن','','inherit','closed','closed','','image-145','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',144,'http://127.0.0.1:19315/wp-content/uploads/one/eclat-7.png',0,'attachment','image/png',0),
(146,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته ورزش و سفر برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','کوله ورزشی','کالای نمونه از دسته ورزش و سفر برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-23','','','2026-11-30 20:58:58','2026-11-30 17:28:58','',0,'http://127.0.0.1:19315/?p=146',0,'product','',0),
(147,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','کوله ورزشی','','inherit','closed','closed','','image-147','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',146,'http://127.0.0.1:19315/wp-content/uploads/one/motion-6.png',0,'attachment','image/png',0),
(148,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته ابزار و خودرو برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','فیلتر هوا خودرو','کالای نمونه از دسته ابزار و خودرو برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-24','','','2026-11-30 20:38:59','2026-11-30 17:08:59','',0,'http://127.0.0.1:19315/?p=148',0,'product','',0),
(149,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','فیلتر هوا خودرو','','inherit','closed','closed','','image-149','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',148,'http://127.0.0.1:19315/wp-content/uploads/one/torque-1.png',0,'attachment','image/png',0),
(150,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته موبایل و دیجیتال برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','اسپیکر بلوتوثی رومیزی','کالای نمونه از دسته موبایل و دیجیتال برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-25','','','2026-11-30 20:58:57','2026-11-30 17:28:57','',0,'http://127.0.0.1:19315/?p=150',0,'product','',0),
(151,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','اسپیکر بلوتوثی رومیزی','','inherit','closed','closed','','image-151','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',150,'http://127.0.0.1:19315/wp-content/uploads/one/one-6.png',0,'attachment','image/png',0),
(152,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته خانه و زندگی برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','چراغ ایستاده مدل نور','کالای نمونه از دسته خانه و زندگی برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-26','','','2026-11-30 20:58:57','2026-11-30 17:28:57','',0,'http://127.0.0.1:19315/?p=152',0,'product','',0),
(153,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','چراغ ایستاده مدل نور','','inherit','closed','closed','','image-153','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',152,'http://127.0.0.1:19315/wp-content/uploads/one/forme-5.png',0,'attachment','image/png',0),
(154,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته مد و پوشاک برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','کیف دوشی مینیمال','کالای نمونه از دسته مد و پوشاک برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-27','','','2026-11-30 20:38:59','2026-11-30 17:08:59','',0,'http://127.0.0.1:19315/?p=154',0,'product','',0),
(155,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','کیف دوشی مینیمال','','inherit','closed','closed','','image-155','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',154,'http://127.0.0.1:19315/wp-content/uploads/one/atelier-8.png',0,'attachment','image/png',0),
(156,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته زیبایی و سلامت برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','بالم مراقبت لب','کالای نمونه از دسته زیبایی و سلامت برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-28','','','2026-11-30 20:38:59','2026-11-30 17:08:59','',0,'http://127.0.0.1:19315/?p=156',0,'product','',0),
(157,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','بالم مراقبت لب','','inherit','closed','closed','','image-157','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',156,'http://127.0.0.1:19315/wp-content/uploads/one/eclat-8.png',0,'attachment','image/png',0),
(158,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته ورزش و سفر برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','کش تمرینی','کالای نمونه از دسته ورزش و سفر برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-29','','','2026-11-30 20:38:59','2026-11-30 17:08:59','',0,'http://127.0.0.1:19315/?p=158',0,'product','',0),
(159,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','کش تمرینی','','inherit','closed','closed','','image-159','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',158,'http://127.0.0.1:19315/wp-content/uploads/one/motion-8.png',0,'attachment','image/png',0),
(160,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','<p>کالای نمونه از دسته ابزار و خودرو برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.</p>','دریل شارژی','کالای نمونه از دسته ابزار و خودرو برای بررسی چیدمان فروشگاه. تصویر، قیمت و مشخصات صرفاً نمایشی هستند و عرضه واقعی کالا انجام نمی‌شود.','publish','open','closed','','ds-one-30','','','2026-11-30 20:38:59','2026-11-30 17:08:59','',0,'http://127.0.0.1:19315/?p=160',0,'product','',0),
(161,1,'2026-11-29 12:00:00','2026-11-29 12:00:00','','دریل شارژی','','inherit','closed','closed','','image-161','','','2026-11-29 12:00:00','2026-11-29 12:00:00','',160,'http://127.0.0.1:19315/wp-content/uploads/one/forge-5.png',0,'attachment','image/png',0),
(174,0,'2026-11-30 19:33:58','2026-11-30 16:03:58','','چراغ مطالعه بازویی','','inherit','open','closed','','%da%86%d8%b1%d8%a7%d8%ba-%d9%85%d8%b7%d8%a7%d9%84%d8%b9%d9%87-%d8%a8%d8%a7%d8%b2%d9%88%db%8c%db%8c','','','2026-11-30 19:33:58','2026-11-30 16:03:58','',104,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-lamp-swing-arm.webp',0,'attachment','image/webp',0),
(175,0,'2026-11-30 19:33:59','2026-11-30 16:03:59','','گلدان سرامیکی مات','','inherit','open','closed','','%da%af%d9%84%d8%af%d8%a7%d9%86-%d8%b3%d8%b1%d8%a7%d9%85%db%8c%da%a9%db%8c-%d9%85%d8%a7%d8%aa','','','2026-11-30 19:33:59','2026-11-30 16:03:59','',128,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-matte-ceramic-vase.webp',0,'attachment','image/webp',0),
(176,0,'2026-11-30 19:34:03','2026-11-30 16:04:03','این کالا برای آزمون فنی انتخاب اندازه و موجودی در نسخهٔ آزمایشی ایجاد شده است. تصاویر نمونه فقط برای آزمون گالری استفاده می‌شوند.','پیراهن لینن | نمونهٔ آزمایشی اندازه و موجودی','نمونهٔ آزمون ووکامرس با یک اندازهٔ قابل خرید و یک اندازهٔ ناموجود.','publish','open','closed','','one-fit-qa','','','2026-11-30 20:42:48','2026-11-30 17:12:48','',0,'http://127.0.0.1:19315/index.php/product/one-fit-qa/',0,'product','',0),
(177,0,'2026-11-30 19:34:03','2026-11-30 16:04:03','','پیراهن لینن | نمونهٔ آزمایشی اندازه و موجودی - M','اندازه: M','publish','closed','closed','','%d9%be%db%8c%d8%b1%d8%a7%d9%87%d9%86-%d9%84%db%8c%d9%86%d9%86-%d9%86%d9%85%d9%88%d9%86%d9%87%d9%94-%d8%a2%d8%b2%d9%85%d8%a7%db%8c%d8%b4%db%8c-%d8%a7%d9%86%d8%af%d8%a7%d8%b2%d9%87-%d9%88-%d9%85%d9%88','','','2026-11-30 20:42:48','2026-11-30 17:12:48','',176,'http://127.0.0.1:19315/?post_type=product_variation&p=177',0,'product_variation','',0),
(178,0,'2026-11-30 19:34:03','2026-11-30 16:04:03','','پیراهن لینن | نمونهٔ آزمایشی اندازه و موجودی - L','اندازه: L','publish','closed','closed','','%d9%be%db%8c%d8%b1%d8%a7%d9%87%d9%86-%d9%84%db%8c%d9%86%d9%86-%d9%86%d9%85%d9%88%d9%86%d9%87%d9%94-%d8%a2%d8%b2%d9%85%d8%a7%db%8c%d8%b4%db%8c-%d8%a7%d9%86%d8%af%d8%a7%d8%b2%d9%87-%d9%88-%d9%85%d9%88-2','','','2026-11-30 19:34:03','2026-11-30 16:04:03','',176,'http://127.0.0.1:19315/?post_type=product_variation&p=178',0,'product_variation','',0),
(184,0,'2026-11-30 19:42:04','2026-11-30 16:12:04','[woocommerce_cart]','سبد خرید','','inherit','closed','closed','','6-revision-v1','','','2026-11-30 19:42:04','2026-11-30 16:12:04','',6,'http://127.0.0.1:19315/?p=184',0,'revision','',0),
(185,0,'2026-11-30 19:42:04','2026-11-30 16:12:04','[woocommerce_checkout]','تسویه حساب','','inherit','closed','closed','','7-revision-v1','','','2026-11-30 19:42:04','2026-11-30 16:12:04','',7,'http://127.0.0.1:19315/?p=185',0,'revision','',0),
(187,0,'2026-11-30 19:46:45','2026-11-30 16:16:45','<!-- wp:woocommerce/cart -->\n<div class=\"wp-block-woocommerce-cart alignwide is-loading\"><!-- wp:woocommerce/filled-cart-block -->\n<div class=\"wp-block-woocommerce-filled-cart-block\"><!-- wp:woocommerce/cart-items-block -->\n<div class=\"wp-block-woocommerce-cart-items-block\"><!-- wp:woocommerce/cart-line-items-block -->\n<div class=\"wp-block-woocommerce-cart-line-items-block\"></div>\n<!-- /wp:woocommerce/cart-line-items-block -->\n\n<!-- wp:woocommerce/product-collection {\"queryId\":0,\"query\":{\"perPage\":3,\"pages\":1,\"offset\":0,\"postType\":\"product\",\"order\":\"asc\",\"orderBy\":\"title\",\"search\":\"\",\"exclude\":[],\"inherit\":false,\"taxQuery\":{},\"isProductCollectionBlock\":true,\"featured\":false,\"woocommerceOnSale\":false,\"woocommerceStockStatus\":[\"instock\",\"outofstock\",\"onbackorder\"],\"woocommerceAttributes\":[],\"woocommerceHandPickedProducts\":[],\"filterable\":false,\"relatedBy\":{\"categories\":true,\"tags\":true}},\"tagName\":\"div\",\"displayLayout\":{\"type\":\"flex\",\"columns\":3,\"shrinkColumns\":true},\"dimensions\":{\"widthType\":\"fill\"},\"collection\":\"woocommerce/product-collection/cross-sells\",\"hideControls\":[\"filterable\"],\"queryContextIncludes\":[\"collection\"]} -->\n<div class=\"wp-block-woocommerce-product-collection\"><!-- wp:heading {\"textAlign\":\"left\",\"style\":{\"spacing\":{\"margin\":{\"bottom\":\"1rem\"}}}} -->\n<h2 class=\"wp-block-heading has-text-align-left\" style=\"margin-bottom:1rem\">ممکن است علاقه‌مند باشید به;</h2>\n\n<!-- /wp:heading -->\n\n<!-- wp:woocommerce/product-template -->\n<!-- wp:woocommerce/product-image {\"showSaleBadge\":false,\"imageSizing\":\"thumbnail\",\"isDescendentOfQueryLoop\":true} -->\n<!-- wp:woocommerce/product-sale-badge {\"align\":\"right\"} /-->\n<!-- /wp:woocommerce/product-image -->\n\n<!-- wp:post-title {\"textAlign\":\"center\",\"isLink\":true,\"style\":{\"spacing\":{\"margin\":{\"bottom\":\"0.75rem\",\"top\":\"0\"}},\"typography\":{\"lineHeight\":\"1.4\"}},\"fontSize\":\"medium\",\"__woocommerceNamespace\":\"woocommerce/product-collection/product-title\"} /-->\n\n<!-- wp:woocommerce/product-price {\"isDescendentOfQueryLoop\":true,\"textAlign\":\"center\",\"fontSize\":\"small\"} /-->\n\n<!-- wp:woocommerce/product-button {\"textAlign\":\"center\",\"isDescendentOfQueryLoop\":true,\"fontSize\":\"small\"} /-->\n<!-- /wp:woocommerce/product-template --></div>\n<!-- /wp:woocommerce/product-collection --></div>\n\n<!-- /wp:woocommerce/cart-items-block -->\n\n<!-- wp:woocommerce/cart-totals-block -->\n<div class=\"wp-block-woocommerce-cart-totals-block\"><!-- wp:woocommerce/cart-order-summary-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-block\"><!-- wp:woocommerce/cart-order-summary-heading-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-heading-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-heading-block -->\n\n<!-- wp:woocommerce/cart-order-summary-coupon-form-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-coupon-form-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-coupon-form-block -->\n\n<!-- wp:woocommerce/cart-order-summary-subtotal-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-subtotal-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-subtotal-block -->\n\n<!-- wp:woocommerce/cart-order-summary-fee-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-fee-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-fee-block -->\n\n<!-- wp:woocommerce/cart-order-summary-discount-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-discount-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-discount-block -->\n\n<!-- wp:woocommerce/cart-order-summary-shipping-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-shipping-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-shipping-block -->\n\n<!-- wp:woocommerce/cart-order-summary-taxes-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-taxes-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-taxes-block --></div>\n<!-- /wp:woocommerce/cart-order-summary-block -->\n\n<!-- wp:woocommerce/cart-express-payment-block -->\n<div class=\"wp-block-woocommerce-cart-express-payment-block\"></div>\n<!-- /wp:woocommerce/cart-express-payment-block -->\n\n<!-- wp:woocommerce/proceed-to-checkout-block -->\n<div class=\"wp-block-woocommerce-proceed-to-checkout-block\"></div>\n<!-- /wp:woocommerce/proceed-to-checkout-block -->\n\n<!-- wp:woocommerce/cart-accepted-payment-methods-block -->\n<div class=\"wp-block-woocommerce-cart-accepted-payment-methods-block\"></div>\n<!-- /wp:woocommerce/cart-accepted-payment-methods-block --></div>\n<!-- /wp:woocommerce/cart-totals-block --></div>\n<!-- /wp:woocommerce/filled-cart-block -->\n\n<!-- wp:woocommerce/empty-cart-block -->\n<div class=\"wp-block-woocommerce-empty-cart-block\"><!-- wp:pattern {\"slug\":\"woocommerce/cart-empty-message\"} /-->\n\n<!-- wp:separator {\"className\":\"is-style-dots\"} -->\n<hr class=\"wp-block-separator has-alpha-channel-opacity is-style-dots\"/>\n<!-- /wp:separator -->\n\n<!-- wp:pattern {\"slug\":\"woocommerce/cart-new-in-store-message\"} /-->\n\n<!-- wp:woocommerce/product-new {\"columns\":4,\"rows\":1} /--></div>\n<!-- /wp:woocommerce/empty-cart-block --></div>\n<!-- /wp:woocommerce/cart -->','سبد خرید','','inherit','closed','closed','','6-revision-v1','','','2026-11-30 19:46:45','2026-11-30 16:16:45','',6,'http://127.0.0.1:19315/?p=187',0,'revision','',0),
(188,0,'2026-11-30 19:46:45','2026-11-30 16:16:45','<!-- wp:woocommerce/checkout -->\n<div class=\"wp-block-woocommerce-checkout alignwide wc-block-checkout is-loading\"><!-- wp:woocommerce/checkout-fields-block -->\n<div class=\"wp-block-woocommerce-checkout-fields-block\"><!-- wp:woocommerce/checkout-express-payment-block -->\n<div class=\"wp-block-woocommerce-checkout-express-payment-block\"></div>\n<!-- /wp:woocommerce/checkout-express-payment-block -->\n\n<!-- wp:woocommerce/checkout-contact-information-block -->\n<div class=\"wp-block-woocommerce-checkout-contact-information-block\"></div>\n<!-- /wp:woocommerce/checkout-contact-information-block -->\n\n<!-- wp:woocommerce/checkout-shipping-method-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-method-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-method-block -->\n\n<!-- wp:woocommerce/checkout-pickup-options-block -->\n<div class=\"wp-block-woocommerce-checkout-pickup-options-block\"></div>\n<!-- /wp:woocommerce/checkout-pickup-options-block -->\n\n<!-- wp:woocommerce/checkout-shipping-address-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-address-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-address-block -->\n\n<!-- wp:woocommerce/checkout-billing-address-block -->\n<div class=\"wp-block-woocommerce-checkout-billing-address-block\"></div>\n<!-- /wp:woocommerce/checkout-billing-address-block -->\n\n<!-- wp:woocommerce/checkout-shipping-methods-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-methods-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-methods-block -->\n\n<!-- wp:woocommerce/checkout-payment-block -->\n<div class=\"wp-block-woocommerce-checkout-payment-block\"></div>\n<!-- /wp:woocommerce/checkout-payment-block -->\n\n<!-- wp:woocommerce/checkout-additional-information-block -->\n<div class=\"wp-block-woocommerce-checkout-additional-information-block\"></div>\n<!-- /wp:woocommerce/checkout-additional-information-block -->\n\n<!-- wp:woocommerce/checkout-order-note-block -->\n<div class=\"wp-block-woocommerce-checkout-order-note-block\"></div>\n<!-- /wp:woocommerce/checkout-order-note-block -->\n\n<!-- wp:woocommerce/checkout-terms-block -->\n<div class=\"wp-block-woocommerce-checkout-terms-block\"></div>\n<!-- /wp:woocommerce/checkout-terms-block -->\n\n<!-- wp:woocommerce/checkout-actions-block -->\n<div class=\"wp-block-woocommerce-checkout-actions-block\"></div>\n<!-- /wp:woocommerce/checkout-actions-block --></div>\n<!-- /wp:woocommerce/checkout-fields-block -->\n\n<!-- wp:woocommerce/checkout-totals-block -->\n<div class=\"wp-block-woocommerce-checkout-totals-block\"><!-- wp:woocommerce/checkout-order-summary-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-block\"><!-- wp:woocommerce/checkout-order-summary-cart-items-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-cart-items-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-cart-items-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-coupon-form-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-coupon-form-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-coupon-form-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-subtotal-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-subtotal-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-subtotal-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-fee-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-fee-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-fee-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-discount-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-discount-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-discount-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-shipping-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-shipping-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-shipping-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-taxes-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-taxes-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-taxes-block --></div>\n<!-- /wp:woocommerce/checkout-order-summary-block --></div>\n<!-- /wp:woocommerce/checkout-totals-block --></div>\n<!-- /wp:woocommerce/checkout -->','تسویه حساب','','inherit','closed','closed','','7-revision-v1','','','2026-11-30 19:46:45','2026-11-30 16:16:45','',7,'http://127.0.0.1:19315/?p=188',0,'revision','',0),
(189,0,'2026-11-30 19:46:49','2026-11-30 16:16:49','[woocommerce_cart]','سبد خرید','','inherit','closed','closed','','6-revision-v1','','','2026-11-30 19:46:49','2026-11-30 16:16:49','',6,'http://127.0.0.1:19315/?p=189',0,'revision','',0),
(190,0,'2026-11-30 19:46:49','2026-11-30 16:16:49','[woocommerce_checkout]','تسویه حساب','','inherit','closed','closed','','7-revision-v1','','','2026-11-30 19:46:49','2026-11-30 16:16:49','',7,'http://127.0.0.1:19315/?p=190',0,'revision','',0),
(191,0,'2026-11-30 19:47:48','2026-11-30 16:17:48','<!-- wp:woocommerce/cart -->\n<div class=\"wp-block-woocommerce-cart alignwide is-loading\"><!-- wp:woocommerce/filled-cart-block -->\n<div class=\"wp-block-woocommerce-filled-cart-block\"><!-- wp:woocommerce/cart-items-block -->\n<div class=\"wp-block-woocommerce-cart-items-block\"><!-- wp:woocommerce/cart-line-items-block -->\n<div class=\"wp-block-woocommerce-cart-line-items-block\"></div>\n<!-- /wp:woocommerce/cart-line-items-block -->\n\n<!-- wp:woocommerce/product-collection {\"queryId\":0,\"query\":{\"perPage\":3,\"pages\":1,\"offset\":0,\"postType\":\"product\",\"order\":\"asc\",\"orderBy\":\"title\",\"search\":\"\",\"exclude\":[],\"inherit\":false,\"taxQuery\":{},\"isProductCollectionBlock\":true,\"featured\":false,\"woocommerceOnSale\":false,\"woocommerceStockStatus\":[\"instock\",\"outofstock\",\"onbackorder\"],\"woocommerceAttributes\":[],\"woocommerceHandPickedProducts\":[],\"filterable\":false,\"relatedBy\":{\"categories\":true,\"tags\":true}},\"tagName\":\"div\",\"displayLayout\":{\"type\":\"flex\",\"columns\":3,\"shrinkColumns\":true},\"dimensions\":{\"widthType\":\"fill\"},\"collection\":\"woocommerce/product-collection/cross-sells\",\"hideControls\":[\"filterable\"],\"queryContextIncludes\":[\"collection\"]} -->\n<div class=\"wp-block-woocommerce-product-collection\"><!-- wp:heading {\"textAlign\":\"left\",\"style\":{\"spacing\":{\"margin\":{\"bottom\":\"1rem\"}}}} -->\n<h2 class=\"wp-block-heading has-text-align-left\" style=\"margin-bottom:1rem\">ممکن است علاقه‌مند باشید به;</h2>\n\n<!-- /wp:heading -->\n\n<!-- wp:woocommerce/product-template -->\n<!-- wp:woocommerce/product-image {\"showSaleBadge\":false,\"imageSizing\":\"thumbnail\",\"isDescendentOfQueryLoop\":true} -->\n<!-- wp:woocommerce/product-sale-badge {\"align\":\"right\"} /-->\n<!-- /wp:woocommerce/product-image -->\n\n<!-- wp:post-title {\"textAlign\":\"center\",\"isLink\":true,\"style\":{\"spacing\":{\"margin\":{\"bottom\":\"0.75rem\",\"top\":\"0\"}},\"typography\":{\"lineHeight\":\"1.4\"}},\"fontSize\":\"medium\",\"__woocommerceNamespace\":\"woocommerce/product-collection/product-title\"} /-->\n\n<!-- wp:woocommerce/product-price {\"isDescendentOfQueryLoop\":true,\"textAlign\":\"center\",\"fontSize\":\"small\"} /-->\n\n<!-- wp:woocommerce/product-button {\"textAlign\":\"center\",\"isDescendentOfQueryLoop\":true,\"fontSize\":\"small\"} /-->\n<!-- /wp:woocommerce/product-template --></div>\n<!-- /wp:woocommerce/product-collection --></div>\n\n<!-- /wp:woocommerce/cart-items-block -->\n\n<!-- wp:woocommerce/cart-totals-block -->\n<div class=\"wp-block-woocommerce-cart-totals-block\"><!-- wp:woocommerce/cart-order-summary-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-block\"><!-- wp:woocommerce/cart-order-summary-heading-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-heading-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-heading-block -->\n\n<!-- wp:woocommerce/cart-order-summary-coupon-form-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-coupon-form-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-coupon-form-block -->\n\n<!-- wp:woocommerce/cart-order-summary-subtotal-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-subtotal-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-subtotal-block -->\n\n<!-- wp:woocommerce/cart-order-summary-fee-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-fee-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-fee-block -->\n\n<!-- wp:woocommerce/cart-order-summary-discount-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-discount-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-discount-block -->\n\n<!-- wp:woocommerce/cart-order-summary-shipping-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-shipping-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-shipping-block -->\n\n<!-- wp:woocommerce/cart-order-summary-taxes-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-taxes-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-taxes-block --></div>\n<!-- /wp:woocommerce/cart-order-summary-block -->\n\n<!-- wp:woocommerce/cart-express-payment-block -->\n<div class=\"wp-block-woocommerce-cart-express-payment-block\"></div>\n<!-- /wp:woocommerce/cart-express-payment-block -->\n\n<!-- wp:woocommerce/proceed-to-checkout-block -->\n<div class=\"wp-block-woocommerce-proceed-to-checkout-block\"></div>\n<!-- /wp:woocommerce/proceed-to-checkout-block -->\n\n<!-- wp:woocommerce/cart-accepted-payment-methods-block -->\n<div class=\"wp-block-woocommerce-cart-accepted-payment-methods-block\"></div>\n<!-- /wp:woocommerce/cart-accepted-payment-methods-block --></div>\n<!-- /wp:woocommerce/cart-totals-block --></div>\n<!-- /wp:woocommerce/filled-cart-block -->\n\n<!-- wp:woocommerce/empty-cart-block -->\n<div class=\"wp-block-woocommerce-empty-cart-block\"><!-- wp:pattern {\"slug\":\"woocommerce/cart-empty-message\"} /-->\n\n<!-- wp:separator {\"className\":\"is-style-dots\"} -->\n<hr class=\"wp-block-separator has-alpha-channel-opacity is-style-dots\"/>\n<!-- /wp:separator -->\n\n<!-- wp:pattern {\"slug\":\"woocommerce/cart-new-in-store-message\"} /-->\n\n<!-- wp:woocommerce/product-new {\"columns\":4,\"rows\":1} /--></div>\n<!-- /wp:woocommerce/empty-cart-block --></div>\n<!-- /wp:woocommerce/cart -->','سبد خرید','','inherit','closed','closed','','6-revision-v1','','','2026-11-30 19:47:48','2026-11-30 16:17:48','',6,'http://127.0.0.1:19315/?p=191',0,'revision','',0),
(192,0,'2026-11-30 19:47:48','2026-11-30 16:17:48','<!-- wp:woocommerce/checkout -->\n<div class=\"wp-block-woocommerce-checkout alignwide wc-block-checkout is-loading\"><!-- wp:woocommerce/checkout-fields-block -->\n<div class=\"wp-block-woocommerce-checkout-fields-block\"><!-- wp:woocommerce/checkout-express-payment-block -->\n<div class=\"wp-block-woocommerce-checkout-express-payment-block\"></div>\n<!-- /wp:woocommerce/checkout-express-payment-block -->\n\n<!-- wp:woocommerce/checkout-contact-information-block -->\n<div class=\"wp-block-woocommerce-checkout-contact-information-block\"></div>\n<!-- /wp:woocommerce/checkout-contact-information-block -->\n\n<!-- wp:woocommerce/checkout-shipping-method-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-method-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-method-block -->\n\n<!-- wp:woocommerce/checkout-pickup-options-block -->\n<div class=\"wp-block-woocommerce-checkout-pickup-options-block\"></div>\n<!-- /wp:woocommerce/checkout-pickup-options-block -->\n\n<!-- wp:woocommerce/checkout-shipping-address-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-address-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-address-block -->\n\n<!-- wp:woocommerce/checkout-billing-address-block -->\n<div class=\"wp-block-woocommerce-checkout-billing-address-block\"></div>\n<!-- /wp:woocommerce/checkout-billing-address-block -->\n\n<!-- wp:woocommerce/checkout-shipping-methods-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-methods-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-methods-block -->\n\n<!-- wp:woocommerce/checkout-payment-block -->\n<div class=\"wp-block-woocommerce-checkout-payment-block\"></div>\n<!-- /wp:woocommerce/checkout-payment-block -->\n\n<!-- wp:woocommerce/checkout-additional-information-block -->\n<div class=\"wp-block-woocommerce-checkout-additional-information-block\"></div>\n<!-- /wp:woocommerce/checkout-additional-information-block -->\n\n<!-- wp:woocommerce/checkout-order-note-block -->\n<div class=\"wp-block-woocommerce-checkout-order-note-block\"></div>\n<!-- /wp:woocommerce/checkout-order-note-block -->\n\n<!-- wp:woocommerce/checkout-terms-block -->\n<div class=\"wp-block-woocommerce-checkout-terms-block\"></div>\n<!-- /wp:woocommerce/checkout-terms-block -->\n\n<!-- wp:woocommerce/checkout-actions-block -->\n<div class=\"wp-block-woocommerce-checkout-actions-block\"></div>\n<!-- /wp:woocommerce/checkout-actions-block --></div>\n<!-- /wp:woocommerce/checkout-fields-block -->\n\n<!-- wp:woocommerce/checkout-totals-block -->\n<div class=\"wp-block-woocommerce-checkout-totals-block\"><!-- wp:woocommerce/checkout-order-summary-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-block\"><!-- wp:woocommerce/checkout-order-summary-cart-items-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-cart-items-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-cart-items-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-coupon-form-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-coupon-form-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-coupon-form-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-subtotal-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-subtotal-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-subtotal-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-fee-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-fee-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-fee-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-discount-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-discount-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-discount-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-shipping-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-shipping-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-shipping-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-taxes-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-taxes-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-taxes-block --></div>\n<!-- /wp:woocommerce/checkout-order-summary-block --></div>\n<!-- /wp:woocommerce/checkout-totals-block --></div>\n<!-- /wp:woocommerce/checkout -->','تسویه حساب','','inherit','closed','closed','','7-revision-v1','','','2026-11-30 19:47:48','2026-11-30 16:17:48','',7,'http://127.0.0.1:19315/?p=192',0,'revision','',0),
(195,0,'2026-11-30 19:47:54','2026-11-30 16:17:54','[woocommerce_cart]','سبد خرید','','inherit','closed','closed','','6-revision-v1','','','2026-11-30 19:47:54','2026-11-30 16:17:54','',6,'http://127.0.0.1:19315/?p=195',0,'revision','',0),
(196,0,'2026-11-30 19:47:54','2026-11-30 16:17:54','[woocommerce_checkout]','تسویه حساب','','inherit','closed','closed','','7-revision-v1','','','2026-11-30 19:47:54','2026-11-30 16:17:54','',7,'http://127.0.0.1:19315/?p=196',0,'revision','',0),
(197,0,'2026-11-30 20:32:34','2026-11-30 17:02:34','','گوشی هوشمند مدل P1','','inherit','open','closed','','%da%af%d9%88%d8%b4%db%8c-%d9%87%d9%88%d8%b4%d9%85%d9%86%d8%af-%d9%85%d8%af%d9%84-p1','','','2026-11-30 20:32:34','2026-11-30 17:02:34','',102,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-102-018.webp',0,'attachment','image/webp',0),
(198,0,'2026-11-30 20:32:34','2026-11-30 17:02:34','','گوشی هوشمند مدل P1 | برش جزئیات','','inherit','open','closed','','%da%af%d9%88%d8%b4%db%8c-%d9%87%d9%88%d8%b4%d9%85%d9%86%d8%af-%d9%85%d8%af%d9%84-p1-%d8%a8%d8%b1%d8%b4-%d8%ac%d8%b2%d8%a6%db%8c%d8%a7%d8%aa','','','2026-11-30 20:32:34','2026-11-30 17:02:34','',102,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-102-detail-018.webp',0,'attachment','image/webp',0),
(199,0,'2026-11-30 20:32:34','2026-11-30 17:02:34','','پیراهن لینن روزمره','','inherit','open','closed','','%d9%be%db%8c%d8%b1%d8%a7%d9%87%d9%86-%d9%84%db%8c%d9%86%d9%86-%d8%b1%d9%88%d8%b2%d9%85%d8%b1%d9%87','','','2026-11-30 20:32:34','2026-11-30 17:02:34','',106,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-106-018.webp',0,'attachment','image/webp',0),
(200,0,'2026-11-30 20:32:34','2026-11-30 17:02:34','','پیراهن لینن روزمره | برش جزئیات','','inherit','open','closed','','%d9%be%db%8c%d8%b1%d8%a7%d9%87%d9%86-%d9%84%db%8c%d9%86%d9%86-%d8%b1%d9%88%d8%b2%d9%85%d8%b1%d9%87-%d8%a8%d8%b1%d8%b4-%d8%ac%d8%b2%d8%a6%db%8c%d8%a7%d8%aa','','','2026-11-30 20:32:34','2026-11-30 17:02:34','',106,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-106-detail-018.webp',0,'attachment','image/webp',0),
(201,0,'2026-11-30 20:32:34','2026-11-30 17:02:34','','سرم آبرسان روزانه','','inherit','open','closed','','%d8%b3%d8%b1%d9%85-%d8%a2%d8%a8%d8%b1%d8%b3%d8%a7%d9%86-%d8%b1%d9%88%d8%b2%d8%a7%d9%86%d9%87','','','2026-11-30 20:32:34','2026-11-30 17:02:34','',108,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-108-018.webp',0,'attachment','image/webp',0),
(202,0,'2026-11-30 20:32:35','2026-11-30 17:02:35','','سرم آبرسان روزانه | برش جزئیات','','inherit','open','closed','','%d8%b3%d8%b1%d9%85-%d8%a2%d8%a8%d8%b1%d8%b3%d8%a7%d9%86-%d8%b1%d9%88%d8%b2%d8%a7%d9%86%d9%87-%d8%a8%d8%b1%d8%b4-%d8%ac%d8%b2%d8%a6%db%8c%d8%a7%d8%aa','','','2026-11-30 20:32:35','2026-11-30 17:02:35','',108,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-108-detail-018.webp',0,'attachment','image/webp',0),
(203,0,'2026-11-30 20:32:35','2026-11-30 17:02:35','','کفش دویدن مدل حرکت','','inherit','open','closed','','%da%a9%d9%81%d8%b4-%d8%af%d9%88%db%8c%d8%af%d9%86-%d9%85%d8%af%d9%84-%d8%ad%d8%b1%da%a9%d8%aa','','','2026-11-30 20:32:35','2026-11-30 17:02:35','',110,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-110-018.webp',0,'attachment','image/webp',0),
(204,0,'2026-11-30 20:32:35','2026-11-30 17:02:35','','هدفون بی‌سیم دورگوشی','','inherit','open','closed','','%d9%87%d8%af%d9%81%d9%88%d9%86-%d8%a8%db%8c%d8%b3%db%8c%d9%85-%d8%af%d9%88%d8%b1%da%af%d9%88%d8%b4%db%8c','','','2026-11-30 20:32:35','2026-11-30 17:02:35','',114,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-114-018.webp',0,'attachment','image/webp',0),
(205,0,'2026-11-30 20:32:35','2026-11-30 17:02:35','','هدفون بی‌سیم دورگوشی | برش جزئیات','','inherit','open','closed','','%d9%87%d8%af%d9%81%d9%88%d9%86-%d8%a8%db%8c%d8%b3%db%8c%d9%85-%d8%af%d9%88%d8%b1%da%af%d9%88%d8%b4%db%8c-%d8%a8%d8%b1%d8%b4-%d8%ac%d8%b2%d8%a6%db%8c%d8%a7%d8%aa','','','2026-11-30 20:32:35','2026-11-30 17:02:35','',114,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-114-detail-018.webp',0,'attachment','image/webp',0),
(206,0,'2026-11-30 20:32:35','2026-11-30 17:02:35','','صندلی چوبی مدل آوا','','inherit','open','closed','','%d8%b5%d9%86%d8%af%d9%84%db%8c-%da%86%d9%88%d8%a8%db%8c-%d9%85%d8%af%d9%84-%d8%a2%d9%88%d8%a7','','','2026-11-30 20:32:35','2026-11-30 17:02:35','',116,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-116-018.webp',0,'attachment','image/webp',0),
(207,0,'2026-11-30 20:32:35','2026-11-30 17:02:35','','صندلی چوبی مدل آوا | برش جزئیات','','inherit','open','closed','','%d8%b5%d9%86%d8%af%d9%84%db%8c-%da%86%d9%88%d8%a8%db%8c-%d9%85%d8%af%d9%84-%d8%a2%d9%88%d8%a7-%d8%a8%d8%b1%d8%b4-%d8%ac%d8%b2%d8%a6%db%8c%d8%a7%d8%aa','','','2026-11-30 20:32:35','2026-11-30 17:02:35','',116,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-116-detail-018.webp',0,'attachment','image/webp',0),
(208,0,'2026-11-30 20:32:35','2026-11-30 17:02:35','','کت زنانه برش آزاد','','inherit','open','closed','','%da%a9%d8%aa-%d8%b2%d9%86%d8%a7%d9%86%d9%87-%d8%a8%d8%b1%d8%b4-%d8%a2%d8%b2%d8%a7%d8%af','','','2026-11-30 20:32:35','2026-11-30 17:02:35','',118,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-118-018.webp',0,'attachment','image/webp',0),
(209,0,'2026-11-30 20:32:36','2026-11-30 17:02:36','','کرم مرطوب‌کننده روز','','inherit','open','closed','','%da%a9%d8%b1%d9%85-%d9%85%d8%b1%d8%b7%d9%88%d8%a8%da%a9%d9%86%d9%86%d8%af%d9%87-%d8%b1%d9%88%d8%b2','','','2026-11-30 20:32:36','2026-11-30 17:02:36','',120,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-120-018.webp',0,'attachment','image/webp',0),
(210,0,'2026-11-30 20:32:36','2026-11-30 17:02:36','','کرم مرطوب‌کننده روز | برش جزئیات','','inherit','open','closed','','%da%a9%d8%b1%d9%85-%d9%85%d8%b1%d8%b7%d9%88%d8%a8%da%a9%d9%86%d9%86%d8%af%d9%87-%d8%b1%d9%88%d8%b2-%d8%a8%d8%b1%d8%b4-%d8%ac%d8%b2%d8%a6%db%8c%d8%a7%d8%aa','','','2026-11-30 20:32:36','2026-11-30 17:02:36','',120,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-120-detail-018.webp',0,'attachment','image/webp',0),
(211,0,'2026-11-30 20:32:36','2026-11-30 17:02:36','','دمبل تمرینی سبک','','inherit','open','closed','','%d8%af%d9%85%d8%a8%d9%84-%d8%aa%d9%85%d8%b1%db%8c%d9%86%db%8c-%d8%b3%d8%a8%da%a9','','','2026-11-30 20:32:36','2026-11-30 17:02:36','',122,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-122-018.webp',0,'attachment','image/webp',0),
(212,0,'2026-11-30 20:32:36','2026-11-30 17:02:36','','ساعت هوشمند مدل S2','','inherit','open','closed','','%d8%b3%d8%a7%d8%b9%d8%aa-%d9%87%d9%88%d8%b4%d9%85%d9%86%d8%af-%d9%85%d8%af%d9%84-s2','','','2026-11-30 20:32:36','2026-11-30 17:02:36','',126,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-126-018.webp',0,'attachment','image/webp',0),
(213,0,'2026-11-30 20:32:36','2026-11-30 17:02:36','','کوله شهری مدل راه','','inherit','open','closed','','%da%a9%d9%88%d9%84%d9%87-%d8%b4%d9%87%d8%b1%db%8c-%d9%85%d8%af%d9%84-%d8%b1%d8%a7%d9%87','','','2026-11-30 20:32:36','2026-11-30 17:02:36','',130,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-130-018.webp',0,'attachment','image/webp',0),
(214,0,'2026-11-30 20:32:36','2026-11-30 17:02:36','','ژل پاک‌کننده صورت','','inherit','open','closed','','%da%98%d9%84-%d9%be%d8%a7%da%a9%da%a9%d9%86%d9%86%d8%af%d9%87-%d8%b5%d9%88%d8%b1%d8%aa','','','2026-11-30 20:32:36','2026-11-30 17:02:36','',132,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-132-018.webp',0,'attachment','image/webp',0),
(215,0,'2026-11-30 20:32:37','2026-11-30 17:02:37','','قمقمه سفری','','inherit','open','closed','','%d9%82%d9%85%d9%82%d9%85%d9%87-%d8%b3%d9%81%d8%b1%db%8c','','','2026-11-30 20:32:37','2026-11-30 17:02:37','',134,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-134-018.webp',0,'attachment','image/webp',0),
(216,0,'2026-11-30 20:32:37','2026-11-30 17:02:37','','متر نواری پنج متری','','inherit','open','closed','','%d9%85%d8%aa%d8%b1-%d9%86%d9%88%d8%a7%d8%b1%db%8c-%d9%be%d9%86%d8%ac-%d9%85%d8%aa%d8%b1%db%8c','','','2026-11-30 20:32:37','2026-11-30 17:02:37','',136,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-136-018.webp',0,'attachment','image/webp',0),
(217,0,'2026-11-30 20:32:37','2026-11-30 17:02:37','','پاوربانک ۱۰۰۰۰ میلی‌آمپر','','inherit','open','closed','','%d9%be%d8%a7%d9%88%d8%b1%d8%a8%d8%a7%d9%86%da%a9-%db%b1%db%b0%db%b0%db%b0%db%b0-%d9%85%db%8c%d9%84%db%8c%d8%a2%d9%85%d9%be%d8%b1','','','2026-11-30 20:32:37','2026-11-30 17:02:37','',138,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-138-018.webp',0,'attachment','image/webp',0),
(218,0,'2026-11-30 20:32:37','2026-11-30 17:02:37','','شال بافت سبک','','inherit','open','closed','','%d8%b4%d8%a7%d9%84-%d8%a8%d8%a7%d9%81%d8%aa-%d8%b3%d8%a8%da%a9','','','2026-11-30 20:32:37','2026-11-30 17:02:37','',142,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-142-018.webp',0,'attachment','image/webp',0),
(219,0,'2026-11-30 20:32:37','2026-11-30 17:02:37','','شال بافت سبک | برش جزئیات','','inherit','open','closed','','%d8%b4%d8%a7%d9%84-%d8%a8%d8%a7%d9%81%d8%aa-%d8%b3%d8%a8%da%a9-%d8%a8%d8%b1%d8%b4-%d8%ac%d8%b2%d8%a6%db%8c%d8%a7%d8%aa','','','2026-11-30 20:32:37','2026-11-30 17:02:37','',142,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-142-detail-018.webp',0,'attachment','image/webp',0),
(220,0,'2026-11-30 20:32:37','2026-11-30 17:02:37','','لوسیون بدن','','inherit','open','closed','','%d9%84%d9%88%d8%b3%db%8c%d9%88%d9%86-%d8%a8%d8%af%d9%86','','','2026-11-30 20:32:37','2026-11-30 17:02:37','',144,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-144-018.webp',0,'attachment','image/webp',0),
(221,0,'2026-11-30 20:32:38','2026-11-30 17:02:38','','کوله ورزشی','','inherit','open','closed','','%da%a9%d9%88%d9%84%d9%87-%d9%88%d8%b1%d8%b2%d8%b4%db%8c','','','2026-11-30 20:32:38','2026-11-30 17:02:38','',146,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-146-018.webp',0,'attachment','image/webp',0),
(222,0,'2026-11-30 20:32:38','2026-11-30 17:02:38','','فیلتر هوا خودرو','','inherit','open','closed','','%d9%81%db%8c%d9%84%d8%aa%d8%b1-%d9%87%d9%88%d8%a7-%d8%ae%d9%88%d8%af%d8%b1%d9%88','','','2026-11-30 20:32:38','2026-11-30 17:02:38','',148,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-148-018.webp',0,'attachment','image/webp',0),
(223,0,'2026-11-30 20:32:38','2026-11-30 17:02:38','','اسپیکر بلوتوثی رومیزی','','inherit','open','closed','','%d8%a7%d8%b3%d9%be%db%8c%da%a9%d8%b1-%d8%a8%d9%84%d9%88%d8%aa%d9%88%d8%ab%db%8c-%d8%b1%d9%88%d9%85%db%8c%d8%b2%db%8c','','','2026-11-30 20:32:38','2026-11-30 17:02:38','',150,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-150-018.webp',0,'attachment','image/webp',0),
(224,0,'2026-11-30 20:32:38','2026-11-30 17:02:38','','چراغ ایستاده مدل نور','','inherit','open','closed','','%da%86%d8%b1%d8%a7%d8%ba-%d8%a7%db%8c%d8%b3%d8%aa%d8%a7%d8%af%d9%87-%d9%85%d8%af%d9%84-%d9%86%d9%88%d8%b1','','','2026-11-30 20:32:38','2026-11-30 17:02:38','',152,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-152-018.webp',0,'attachment','image/webp',0),
(225,0,'2026-11-30 20:32:38','2026-11-30 17:02:38','','کیف دوشی مینیمال','','inherit','open','closed','','%da%a9%db%8c%d9%81-%d8%af%d9%88%d8%b4%db%8c-%d9%85%db%8c%d9%86%db%8c%d9%85%d8%a7%d9%84','','','2026-11-30 20:32:38','2026-11-30 17:02:38','',154,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-154-018.webp',0,'attachment','image/webp',0),
(226,0,'2026-11-30 20:32:38','2026-11-30 17:02:38','','کیف دوشی مینیمال | برش جزئیات','','inherit','open','closed','','%da%a9%db%8c%d9%81-%d8%af%d9%88%d8%b4%db%8c-%d9%85%db%8c%d9%86%db%8c%d9%85%d8%a7%d9%84-%d8%a8%d8%b1%d8%b4-%d8%ac%d8%b2%d8%a6%db%8c%d8%a7%d8%aa','','','2026-11-30 20:32:38','2026-11-30 17:02:38','',154,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-154-detail-018.webp',0,'attachment','image/webp',0),
(227,0,'2026-11-30 20:32:39','2026-11-30 17:02:39','','بالم مراقبت لب','','inherit','open','closed','','%d8%a8%d8%a7%d9%84%d9%85-%d9%85%d8%b1%d8%a7%d9%82%d8%a8%d8%aa-%d9%84%d8%a8','','','2026-11-30 20:32:39','2026-11-30 17:02:39','',156,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-156-018.webp',0,'attachment','image/webp',0),
(228,0,'2026-11-30 20:32:39','2026-11-30 17:02:39','','کش تمرینی','','inherit','open','closed','','%da%a9%d8%b4-%d8%aa%d9%85%d8%b1%db%8c%d9%86%db%8c','','','2026-11-30 20:32:39','2026-11-30 17:02:39','',158,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-158-018.webp',0,'attachment','image/webp',0),
(229,0,'2026-11-30 20:32:39','2026-11-30 17:02:39','','دریل شارژی','','inherit','open','closed','','%d8%af%d8%b1%db%8c%d9%84-%d8%b4%d8%a7%d8%b1%da%98%db%8c','','','2026-11-30 20:32:39','2026-11-30 17:02:39','',160,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-160-018.webp',0,'attachment','image/webp',0),
(230,0,'2026-11-30 20:32:39','2026-11-30 17:02:39','','دریل شارژی | برش جزئیات','','inherit','open','closed','','%d8%af%d8%b1%db%8c%d9%84-%d8%b4%d8%a7%d8%b1%da%98%db%8c-%d8%a8%d8%b1%d8%b4-%d8%ac%d8%b2%d8%a6%db%8c%d8%a7%d8%aa','','','2026-11-30 20:32:39','2026-11-30 17:02:39','',160,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-160-detail-018.webp',0,'attachment','image/webp',0),
(231,0,'2026-11-30 20:38:58','2026-11-30 17:08:58','','دریل برقی خانگی','','inherit','open','closed','','%d8%af%d8%b1%db%8c%d9%84-%d8%a8%d8%b1%d9%82%db%8c-%d8%ae%d8%a7%d9%86%da%af%db%8c','','','2026-11-30 20:38:58','2026-11-30 17:08:58','',112,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-112-018.webp',0,'attachment','image/webp',0),
(232,0,'2026-11-30 20:38:58','2026-11-30 17:08:58','','آچار فرانسه','','inherit','open','closed','','%d8%a2%da%86%d8%a7%d8%b1-%d9%81%d8%b1%d8%a7%d9%86%d8%b3%d9%87','','','2026-11-30 20:38:58','2026-11-30 17:08:58','',124,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-124-018.webp',0,'attachment','image/webp',0),
(233,0,'2026-11-30 20:38:59','2026-11-30 17:08:59','','میز عسلی چوبی','','inherit','open','closed','','%d9%85%db%8c%d8%b2-%d8%b9%d8%b3%d9%84%db%8c-%da%86%d9%88%d8%a8%db%8c','','','2026-11-30 20:38:59','2026-11-30 17:08:59','',140,'http://127.0.0.1:19315/wp-content/uploads/2026/11/one-140-018.webp',0,'attachment','image/webp',0),
(236,0,'2026-11-30 20:42:39','2026-11-30 17:12:39','<!-- wp:woocommerce/cart -->\n<div class=\"wp-block-woocommerce-cart alignwide is-loading\"><!-- wp:woocommerce/filled-cart-block -->\n<div class=\"wp-block-woocommerce-filled-cart-block\"><!-- wp:woocommerce/cart-items-block -->\n<div class=\"wp-block-woocommerce-cart-items-block\"><!-- wp:woocommerce/cart-line-items-block -->\n<div class=\"wp-block-woocommerce-cart-line-items-block\"></div>\n<!-- /wp:woocommerce/cart-line-items-block -->\n\n<!-- wp:woocommerce/product-collection {\"queryId\":0,\"query\":{\"perPage\":3,\"pages\":1,\"offset\":0,\"postType\":\"product\",\"order\":\"asc\",\"orderBy\":\"title\",\"search\":\"\",\"exclude\":[],\"inherit\":false,\"taxQuery\":{},\"isProductCollectionBlock\":true,\"featured\":false,\"woocommerceOnSale\":false,\"woocommerceStockStatus\":[\"instock\",\"outofstock\",\"onbackorder\"],\"woocommerceAttributes\":[],\"woocommerceHandPickedProducts\":[],\"filterable\":false,\"relatedBy\":{\"categories\":true,\"tags\":true}},\"tagName\":\"div\",\"displayLayout\":{\"type\":\"flex\",\"columns\":3,\"shrinkColumns\":true},\"dimensions\":{\"widthType\":\"fill\"},\"collection\":\"woocommerce/product-collection/cross-sells\",\"hideControls\":[\"filterable\"],\"queryContextIncludes\":[\"collection\"]} -->\n<div class=\"wp-block-woocommerce-product-collection\"><!-- wp:heading {\"textAlign\":\"left\",\"style\":{\"spacing\":{\"margin\":{\"bottom\":\"1rem\"}}}} -->\n<h2 class=\"wp-block-heading has-text-align-left\" style=\"margin-bottom:1rem\">ممکن است علاقه‌مند باشید به;</h2>\n\n<!-- /wp:heading -->\n\n<!-- wp:woocommerce/product-template -->\n<!-- wp:woocommerce/product-image {\"showSaleBadge\":false,\"imageSizing\":\"thumbnail\",\"isDescendentOfQueryLoop\":true} -->\n<!-- wp:woocommerce/product-sale-badge {\"align\":\"right\"} /-->\n<!-- /wp:woocommerce/product-image -->\n\n<!-- wp:post-title {\"textAlign\":\"center\",\"isLink\":true,\"style\":{\"spacing\":{\"margin\":{\"bottom\":\"0.75rem\",\"top\":\"0\"}},\"typography\":{\"lineHeight\":\"1.4\"}},\"fontSize\":\"medium\",\"__woocommerceNamespace\":\"woocommerce/product-collection/product-title\"} /-->\n\n<!-- wp:woocommerce/product-price {\"isDescendentOfQueryLoop\":true,\"textAlign\":\"center\",\"fontSize\":\"small\"} /-->\n\n<!-- wp:woocommerce/product-button {\"textAlign\":\"center\",\"isDescendentOfQueryLoop\":true,\"fontSize\":\"small\"} /-->\n<!-- /wp:woocommerce/product-template --></div>\n<!-- /wp:woocommerce/product-collection --></div>\n\n<!-- /wp:woocommerce/cart-items-block -->\n\n<!-- wp:woocommerce/cart-totals-block -->\n<div class=\"wp-block-woocommerce-cart-totals-block\"><!-- wp:woocommerce/cart-order-summary-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-block\"><!-- wp:woocommerce/cart-order-summary-heading-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-heading-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-heading-block -->\n\n<!-- wp:woocommerce/cart-order-summary-coupon-form-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-coupon-form-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-coupon-form-block -->\n\n<!-- wp:woocommerce/cart-order-summary-subtotal-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-subtotal-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-subtotal-block -->\n\n<!-- wp:woocommerce/cart-order-summary-fee-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-fee-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-fee-block -->\n\n<!-- wp:woocommerce/cart-order-summary-discount-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-discount-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-discount-block -->\n\n<!-- wp:woocommerce/cart-order-summary-shipping-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-shipping-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-shipping-block -->\n\n<!-- wp:woocommerce/cart-order-summary-taxes-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-taxes-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-taxes-block --></div>\n<!-- /wp:woocommerce/cart-order-summary-block -->\n\n<!-- wp:woocommerce/cart-express-payment-block -->\n<div class=\"wp-block-woocommerce-cart-express-payment-block\"></div>\n<!-- /wp:woocommerce/cart-express-payment-block -->\n\n<!-- wp:woocommerce/proceed-to-checkout-block -->\n<div class=\"wp-block-woocommerce-proceed-to-checkout-block\"></div>\n<!-- /wp:woocommerce/proceed-to-checkout-block -->\n\n<!-- wp:woocommerce/cart-accepted-payment-methods-block -->\n<div class=\"wp-block-woocommerce-cart-accepted-payment-methods-block\"></div>\n<!-- /wp:woocommerce/cart-accepted-payment-methods-block --></div>\n<!-- /wp:woocommerce/cart-totals-block --></div>\n<!-- /wp:woocommerce/filled-cart-block -->\n\n<!-- wp:woocommerce/empty-cart-block -->\n<div class=\"wp-block-woocommerce-empty-cart-block\"><!-- wp:pattern {\"slug\":\"woocommerce/cart-empty-message\"} /-->\n\n<!-- wp:separator {\"className\":\"is-style-dots\"} -->\n<hr class=\"wp-block-separator has-alpha-channel-opacity is-style-dots\"/>\n<!-- /wp:separator -->\n\n<!-- wp:pattern {\"slug\":\"woocommerce/cart-new-in-store-message\"} /-->\n\n<!-- wp:woocommerce/product-new {\"columns\":4,\"rows\":1} /--></div>\n<!-- /wp:woocommerce/empty-cart-block --></div>\n<!-- /wp:woocommerce/cart -->','سبد خرید','','inherit','closed','closed','','6-revision-v1','','','2026-11-30 20:42:39','2026-11-30 17:12:39','',6,'http://127.0.0.1:19315/?p=236',0,'revision','',0),
(237,0,'2026-11-30 20:42:39','2026-11-30 17:12:39','<!-- wp:woocommerce/checkout -->\n<div class=\"wp-block-woocommerce-checkout alignwide wc-block-checkout is-loading\"><!-- wp:woocommerce/checkout-fields-block -->\n<div class=\"wp-block-woocommerce-checkout-fields-block\"><!-- wp:woocommerce/checkout-express-payment-block -->\n<div class=\"wp-block-woocommerce-checkout-express-payment-block\"></div>\n<!-- /wp:woocommerce/checkout-express-payment-block -->\n\n<!-- wp:woocommerce/checkout-contact-information-block -->\n<div class=\"wp-block-woocommerce-checkout-contact-information-block\"></div>\n<!-- /wp:woocommerce/checkout-contact-information-block -->\n\n<!-- wp:woocommerce/checkout-shipping-method-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-method-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-method-block -->\n\n<!-- wp:woocommerce/checkout-pickup-options-block -->\n<div class=\"wp-block-woocommerce-checkout-pickup-options-block\"></div>\n<!-- /wp:woocommerce/checkout-pickup-options-block -->\n\n<!-- wp:woocommerce/checkout-shipping-address-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-address-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-address-block -->\n\n<!-- wp:woocommerce/checkout-billing-address-block -->\n<div class=\"wp-block-woocommerce-checkout-billing-address-block\"></div>\n<!-- /wp:woocommerce/checkout-billing-address-block -->\n\n<!-- wp:woocommerce/checkout-shipping-methods-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-methods-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-methods-block -->\n\n<!-- wp:woocommerce/checkout-payment-block -->\n<div class=\"wp-block-woocommerce-checkout-payment-block\"></div>\n<!-- /wp:woocommerce/checkout-payment-block -->\n\n<!-- wp:woocommerce/checkout-additional-information-block -->\n<div class=\"wp-block-woocommerce-checkout-additional-information-block\"></div>\n<!-- /wp:woocommerce/checkout-additional-information-block -->\n\n<!-- wp:woocommerce/checkout-order-note-block -->\n<div class=\"wp-block-woocommerce-checkout-order-note-block\"></div>\n<!-- /wp:woocommerce/checkout-order-note-block -->\n\n<!-- wp:woocommerce/checkout-terms-block -->\n<div class=\"wp-block-woocommerce-checkout-terms-block\"></div>\n<!-- /wp:woocommerce/checkout-terms-block -->\n\n<!-- wp:woocommerce/checkout-actions-block -->\n<div class=\"wp-block-woocommerce-checkout-actions-block\"></div>\n<!-- /wp:woocommerce/checkout-actions-block --></div>\n<!-- /wp:woocommerce/checkout-fields-block -->\n\n<!-- wp:woocommerce/checkout-totals-block -->\n<div class=\"wp-block-woocommerce-checkout-totals-block\"><!-- wp:woocommerce/checkout-order-summary-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-block\"><!-- wp:woocommerce/checkout-order-summary-cart-items-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-cart-items-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-cart-items-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-coupon-form-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-coupon-form-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-coupon-form-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-subtotal-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-subtotal-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-subtotal-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-fee-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-fee-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-fee-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-discount-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-discount-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-discount-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-shipping-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-shipping-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-shipping-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-taxes-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-taxes-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-taxes-block --></div>\n<!-- /wp:woocommerce/checkout-order-summary-block --></div>\n<!-- /wp:woocommerce/checkout-totals-block --></div>\n<!-- /wp:woocommerce/checkout -->','تسویه حساب','','inherit','closed','closed','','7-revision-v1','','','2026-11-30 20:42:39','2026-11-30 17:12:39','',7,'http://127.0.0.1:19315/?p=237',0,'revision','',0),
(240,0,'2026-11-30 20:42:48','2026-11-30 17:12:48','[woocommerce_cart]','سبد خرید','','inherit','closed','closed','','6-revision-v1','','','2026-11-30 20:42:48','2026-11-30 17:12:48','',6,'http://127.0.0.1:19315/?p=240',0,'revision','',0),
(241,0,'2026-11-30 20:42:48','2026-11-30 17:12:48','[woocommerce_checkout]','تسویه حساب','','inherit','closed','closed','','7-revision-v1','','','2026-11-30 20:42:48','2026-11-30 17:12:48','',7,'http://127.0.0.1:19315/?p=241',0,'revision','',0);
/*!40000 ALTER TABLE `wp_posts` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_term_relationships` (
  `object_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `term_taxonomy_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `term_order` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`object_id`,`term_taxonomy_id`),
  KEY `term_taxonomy_id` (`term_taxonomy_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_term_relationships` WRITE;
/*!40000 ALTER TABLE `wp_term_relationships` DISABLE KEYS */;
INSERT INTO `wp_term_relationships` VALUES
(102,2,0),
(102,20,0),
(102,45,0),
(102,46,0),
(104,2,0),
(104,21,0),
(104,43,0),
(104,44,0),
(104,45,0),
(106,2,0),
(106,22,0),
(108,2,0),
(108,23,0),
(110,2,0),
(110,24,0),
(110,46,0),
(112,2,0),
(112,25,0),
(114,2,0),
(114,20,0),
(114,45,0),
(116,2,0),
(116,21,0),
(116,44,0),
(118,2,0),
(118,22,0),
(120,2,0),
(120,23,0),
(120,44,0),
(122,2,0),
(122,24,0),
(124,2,0),
(124,25,0),
(126,2,0),
(126,20,0),
(126,45,0),
(126,46,0),
(128,2,0),
(128,21,0),
(128,43,0),
(128,44,0),
(130,2,0),
(130,22,0),
(130,46,0),
(132,2,0),
(132,23,0),
(134,2,0),
(134,24,0),
(134,46,0),
(136,2,0),
(136,25,0),
(138,2,0),
(138,20,0),
(138,45,0),
(138,46,0),
(140,2,0),
(140,21,0),
(140,44,0),
(142,2,0),
(142,22,0),
(144,2,0),
(144,23,0),
(146,2,0),
(146,24,0),
(146,46,0),
(148,2,0),
(148,25,0),
(150,2,0),
(150,9,0),
(150,20,0),
(150,45,0),
(152,2,0),
(152,21,0),
(152,44,0),
(154,2,0),
(154,22,0),
(156,2,0),
(156,9,0),
(156,23,0),
(158,2,0),
(158,24,0),
(160,2,0),
(160,25,0),
(176,4,0),
(176,6,0),
(176,7,0),
(176,15,0),
(178,9,0);
/*!40000 ALTER TABLE `wp_term_relationships` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_term_taxonomy` (
  `term_taxonomy_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `taxonomy` varchar(32) NOT NULL DEFAULT '',
  `description` longtext NOT NULL,
  `parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `count` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`term_taxonomy_id`),
  UNIQUE KEY `term_id_taxonomy` (`term_id`,`taxonomy`),
  KEY `taxonomy` (`taxonomy`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_term_taxonomy` WRITE;
/*!40000 ALTER TABLE `wp_term_taxonomy` DISABLE KEYS */;
INSERT INTO `wp_term_taxonomy` VALUES
(1,1,'category','',0,0),
(2,2,'product_type','',0,30),
(3,3,'product_type','',0,0),
(4,4,'product_type','',0,1),
(5,5,'product_type','',0,0),
(6,6,'product_visibility','',0,1),
(7,7,'product_visibility','',0,1),
(8,8,'product_visibility','',0,0),
(9,9,'product_visibility','',0,3),
(10,10,'product_visibility','',0,0),
(11,11,'product_visibility','',0,0),
(12,12,'product_visibility','',0,0),
(13,13,'product_visibility','',0,0),
(14,14,'product_visibility','',0,0),
(15,15,'product_cat','',0,1),
(20,20,'product_cat','',0,5),
(21,21,'product_cat','',0,5),
(22,22,'product_cat','',0,5),
(23,23,'product_cat','',0,5),
(24,24,'product_cat','',0,5),
(25,25,'product_cat','',0,5),
(43,43,'product_brand','',0,2),
(44,44,'pa_one-use','',0,6),
(45,45,'pa_one-use','',0,6),
(46,46,'pa_one-use','',0,7);
/*!40000 ALTER TABLE `wp_term_taxonomy` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_termmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `term_id` (`term_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_termmeta` WRITE;
/*!40000 ALTER TABLE `wp_termmeta` DISABLE KEYS */;
INSERT INTO `wp_termmeta` VALUES
(1,15,'product_count_product_cat','0'),
(2,20,'product_count_product_cat','5'),
(3,21,'product_count_product_cat','5'),
(4,22,'product_count_product_cat','5'),
(5,23,'product_count_product_cat','5'),
(6,24,'product_count_product_cat','5'),
(7,25,'product_count_product_cat','5'),
(25,43,'product_count_product_brand','2');
/*!40000 ALTER TABLE `wp_termmeta` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_terms` (
  `term_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL DEFAULT '',
  `slug` varchar(200) NOT NULL DEFAULT '',
  `term_group` bigint(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`term_id`),
  KEY `slug` (`slug`(191)),
  KEY `name` (`name`(191))
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_terms` WRITE;
/*!40000 ALTER TABLE `wp_terms` DISABLE KEYS */;
INSERT INTO `wp_terms` VALUES
(1,'دسته‌بندی نشده','uncategorized',0),
(2,'simple','simple',0),
(3,'grouped','grouped',0),
(4,'variable','variable',0),
(5,'external','external',0),
(6,'exclude-from-search','exclude-from-search',0),
(7,'exclude-from-catalog','exclude-from-catalog',0),
(8,'featured','featured',0),
(9,'outofstock','outofstock',0),
(10,'rated-1','rated-1',0),
(11,'rated-2','rated-2',0),
(12,'rated-3','rated-3',0),
(13,'rated-4','rated-4',0),
(14,'rated-5','rated-5',0),
(15,'دسته‌بندی نشده','uncategorized',0),
(20,'موبایل و دیجیتال','ds-one-1',0),
(21,'خانه و زندگی','ds-one-2',0),
(22,'مد و پوشاک','ds-one-3',0),
(23,'زیبایی و سلامت','ds-one-4',0),
(24,'ورزش و سفر','ds-one-5',0),
(25,'ابزار و خودرو','ds-one-6',0),
(43,'وان آزمایشی','one-demo-brand',0),
(44,'خانه','home',0),
(45,'کار و مطالعه','desk',0),
(46,'سفر و بیرون از خانه','on-the-go',0);
/*!40000 ALTER TABLE `wp_terms` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_usermeta` (
  `umeta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`umeta_id`),
  KEY `user_id` (`user_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_usermeta` WRITE;
/*!40000 ALTER TABLE `wp_usermeta` DISABLE KEYS */;
INSERT INTO `wp_usermeta` VALUES
(1,1,'wp_capabilities','a:1:{s:13:\"administrator\";b:1;}'),
(2,1,'wp_user_level','10'),
(4,1,'locale','fa_IR');
/*!40000 ALTER TABLE `wp_usermeta` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_users` (
  `ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_login` varchar(60) NOT NULL DEFAULT '',
  `user_pass` varchar(255) NOT NULL DEFAULT '',
  `user_nicename` varchar(50) NOT NULL DEFAULT '',
  `user_email` varchar(100) NOT NULL DEFAULT '',
  `user_url` varchar(100) NOT NULL DEFAULT '',
  `user_registered` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `user_activation_key` varchar(255) NOT NULL DEFAULT '',
  `user_status` int(11) NOT NULL DEFAULT 0,
  `display_name` varchar(250) NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`),
  KEY `user_login_key` (`user_login`),
  KEY `user_nicename` (`user_nicename`),
  KEY `user_email` (`user_email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_users` WRITE;
/*!40000 ALTER TABLE `wp_users` DISABLE KEYS */;
INSERT INTO `wp_users` VALUES
(1,'one-demo-1','!','one-demo-1','one-demo-1@example.test','','2026-11-29 12:00:00','',0,'One Demo');
/*!40000 ALTER TABLE `wp_users` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_admin_note_actions` (
  `action_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `note_id` bigint(20) unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `label` varchar(255) NOT NULL,
  `query` longtext NOT NULL,
  `status` varchar(255) NOT NULL,
  `actioned_text` varchar(255) NOT NULL,
  `nonce_action` varchar(255) DEFAULT NULL,
  `nonce_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`action_id`),
  KEY `note_id` (`note_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_admin_note_actions` WRITE;
/*!40000 ALTER TABLE `wp_wc_admin_note_actions` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_admin_note_actions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_admin_notes` (
  `note_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `type` varchar(20) NOT NULL,
  `locale` varchar(20) NOT NULL,
  `title` longtext NOT NULL,
  `content` longtext NOT NULL,
  `content_data` longtext DEFAULT NULL,
  `status` varchar(200) NOT NULL,
  `source` varchar(200) NOT NULL,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_reminder` datetime DEFAULT NULL,
  `is_snoozable` tinyint(1) NOT NULL DEFAULT 0,
  `layout` varchar(20) NOT NULL DEFAULT '',
  `image` varchar(200) DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `icon` varchar(200) NOT NULL DEFAULT 'info',
  PRIMARY KEY (`note_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_admin_notes` WRITE;
/*!40000 ALTER TABLE `wp_wc_admin_notes` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_admin_notes` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_category_lookup` (
  `category_tree_id` bigint(20) unsigned NOT NULL,
  `category_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`category_tree_id`,`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_category_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_category_lookup` DISABLE KEYS */;
INSERT INTO `wp_wc_category_lookup` VALUES
(15,15),
(20,20),
(21,21),
(22,22),
(23,23),
(24,24),
(25,25);
/*!40000 ALTER TABLE `wp_wc_category_lookup` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_customer_lookup` (
  `customer_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `username` varchar(60) NOT NULL DEFAULT '',
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `date_last_active` timestamp NULL DEFAULT NULL,
  `date_registered` timestamp NULL DEFAULT NULL,
  `country` char(2) NOT NULL DEFAULT '',
  `postcode` varchar(20) NOT NULL DEFAULT '',
  `city` varchar(100) NOT NULL DEFAULT '',
  `state` varchar(100) NOT NULL DEFAULT '',
  `billing_phone` varchar(100) NOT NULL DEFAULT '',
  `shipping_phone` varchar(100) NOT NULL DEFAULT '',
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `user_id` (`user_id`),
  KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_customer_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_customer_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_customer_lookup` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_download_log` (
  `download_log_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `timestamp` datetime NOT NULL,
  `permission_id` bigint(20) unsigned NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `user_ip_address` varchar(100) DEFAULT '',
  PRIMARY KEY (`download_log_id`),
  KEY `permission_id` (`permission_id`),
  KEY `timestamp` (`timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_download_log` WRITE;
/*!40000 ALTER TABLE `wp_wc_download_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_download_log` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_addresses` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL,
  `address_type` varchar(20) DEFAULT NULL,
  `first_name` text DEFAULT NULL,
  `last_name` text DEFAULT NULL,
  `company` text DEFAULT NULL,
  `address_1` text DEFAULT NULL,
  `address_2` text DEFAULT NULL,
  `city` text DEFAULT NULL,
  `state` text DEFAULT NULL,
  `postcode` text DEFAULT NULL,
  `country` text DEFAULT NULL,
  `email` varchar(320) DEFAULT NULL,
  `phone` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `address_type_order_id` (`address_type`,`order_id`),
  KEY `order_id` (`order_id`),
  KEY `email` (`email`(191)),
  KEY `phone` (`phone`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_order_addresses` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_addresses` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_addresses` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_coupon_lookup` (
  `order_id` bigint(20) unsigned NOT NULL,
  `coupon_id` bigint(20) NOT NULL,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `discount_amount` double NOT NULL DEFAULT 0,
  PRIMARY KEY (`order_id`,`coupon_id`),
  KEY `coupon_id` (`coupon_id`),
  KEY `date_created` (`date_created`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_order_coupon_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_coupon_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_coupon_lookup` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_operational_data` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned DEFAULT NULL,
  `created_via` varchar(100) DEFAULT NULL,
  `woocommerce_version` varchar(20) DEFAULT NULL,
  `prices_include_tax` tinyint(1) DEFAULT NULL,
  `coupon_usages_are_counted` tinyint(1) DEFAULT NULL,
  `download_permission_granted` tinyint(1) DEFAULT NULL,
  `cart_hash` varchar(100) DEFAULT NULL,
  `new_order_email_sent` tinyint(1) DEFAULT NULL,
  `order_key` varchar(100) DEFAULT NULL,
  `order_stock_reduced` tinyint(1) DEFAULT NULL,
  `date_paid_gmt` datetime DEFAULT NULL,
  `date_completed_gmt` datetime DEFAULT NULL,
  `shipping_tax_amount` decimal(26,8) DEFAULT NULL,
  `shipping_total_amount` decimal(26,8) DEFAULT NULL,
  `discount_tax_amount` decimal(26,8) DEFAULT NULL,
  `discount_total_amount` decimal(26,8) DEFAULT NULL,
  `recorded_sales` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_id` (`order_id`),
  KEY `order_key` (`order_key`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_order_operational_data` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_operational_data` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_operational_data` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_product_lookup` (
  `order_item_id` bigint(20) unsigned NOT NULL,
  `order_id` bigint(20) unsigned NOT NULL,
  `product_id` bigint(20) unsigned NOT NULL,
  `variation_id` bigint(20) unsigned NOT NULL,
  `customer_id` bigint(20) unsigned DEFAULT NULL,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `product_qty` int(11) NOT NULL,
  `product_net_revenue` double NOT NULL DEFAULT 0,
  `product_gross_revenue` double NOT NULL DEFAULT 0,
  `coupon_amount` double NOT NULL DEFAULT 0,
  `tax_amount` double NOT NULL DEFAULT 0,
  `shipping_amount` double NOT NULL DEFAULT 0,
  `shipping_tax_amount` double NOT NULL DEFAULT 0,
  PRIMARY KEY (`order_item_id`,`order_id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  KEY `customer_id` (`customer_id`),
  KEY `date_created` (`date_created`),
  KEY `customer_product_date` (`customer_id`,`product_id`,`date_created`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_order_product_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_product_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_product_lookup` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_stats` (
  `order_id` bigint(20) unsigned NOT NULL,
  `parent_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_created_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_paid` datetime DEFAULT '0000-00-00 00:00:00',
  `date_completed` datetime DEFAULT '0000-00-00 00:00:00',
  `num_items_sold` int(11) NOT NULL DEFAULT 0,
  `total_sales` double NOT NULL DEFAULT 0,
  `tax_total` double NOT NULL DEFAULT 0,
  `shipping_total` double NOT NULL DEFAULT 0,
  `net_total` double NOT NULL DEFAULT 0,
  `returning_customer` tinyint(1) DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `customer_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`order_id`),
  KEY `date_created` (`date_created`),
  KEY `customer_id` (`customer_id`),
  KEY `status` (`status`),
  KEY `idx_date_paid_status_parent` (`date_paid`,`status`,`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_order_stats` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_stats` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_stats` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_tax_lookup` (
  `order_id` bigint(20) unsigned NOT NULL,
  `tax_rate_id` bigint(20) unsigned NOT NULL,
  `order_item_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `shipping_tax` double NOT NULL DEFAULT 0,
  `order_tax` double NOT NULL DEFAULT 0,
  `total_tax` double NOT NULL DEFAULT 0,
  `taxable_amount` double NOT NULL DEFAULT 0,
  PRIMARY KEY (`order_id`,`tax_rate_id`,`order_item_id`),
  KEY `tax_rate_id` (`tax_rate_id`),
  KEY `date_created` (`date_created`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_order_tax_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_tax_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_tax_lookup` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_orders` (
  `id` bigint(20) unsigned NOT NULL,
  `status` varchar(20) DEFAULT NULL,
  `currency` varchar(10) DEFAULT NULL,
  `type` varchar(20) DEFAULT NULL,
  `tax_amount` decimal(26,8) DEFAULT NULL,
  `total_amount` decimal(26,8) DEFAULT NULL,
  `customer_id` bigint(20) unsigned DEFAULT NULL,
  `billing_email` varchar(320) DEFAULT NULL,
  `date_created_gmt` datetime DEFAULT NULL,
  `date_updated_gmt` datetime DEFAULT NULL,
  `parent_order_id` bigint(20) unsigned DEFAULT NULL,
  `payment_method` varchar(100) DEFAULT NULL,
  `payment_method_title` text DEFAULT NULL,
  `transaction_id` varchar(100) DEFAULT NULL,
  `ip_address` varchar(100) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `customer_note` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `status` (`status`),
  KEY `date_created` (`date_created_gmt`),
  KEY `customer_id_billing_email` (`customer_id`,`billing_email`(171)),
  KEY `customer_id_status` (`customer_id`,`status`),
  KEY `billing_email` (`billing_email`(191)),
  KEY `transaction_id` (`transaction_id`(20)),
  KEY `type_status_date` (`type`,`status`,`date_created_gmt`),
  KEY `parent_order_id` (`parent_order_id`),
  KEY `date_updated` (`date_updated_gmt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_orders` WRITE;
/*!40000 ALTER TABLE `wp_wc_orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_orders` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_orders_meta` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned DEFAULT NULL,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `meta_key_value` (`meta_key`(50),`meta_value`(20)),
  KEY `order_id_meta_key_meta_value` (`order_id`,`meta_key`(100),`meta_value`(82))
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_orders_meta` WRITE;
/*!40000 ALTER TABLE `wp_wc_orders_meta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_orders_meta` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_product_attributes_lookup` (
  `product_id` bigint(20) NOT NULL,
  `product_or_parent_id` bigint(20) NOT NULL,
  `taxonomy` varchar(32) NOT NULL,
  `term_id` bigint(20) NOT NULL,
  `is_variation_attribute` tinyint(1) NOT NULL,
  `in_stock` tinyint(1) NOT NULL,
  PRIMARY KEY (`product_or_parent_id`,`term_id`,`product_id`,`taxonomy`),
  KEY `is_variation_attribute_term_id` (`is_variation_attribute`,`term_id`),
  KEY `taxonomy_term_id_in_stock_product_or_parent_id` (`taxonomy`,`term_id`,`in_stock`,`product_or_parent_id`),
  KEY `product_id` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_product_attributes_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_product_attributes_lookup` DISABLE KEYS */;
INSERT INTO `wp_wc_product_attributes_lookup` VALUES
(102,102,'pa_one-use',45,0,1),
(102,102,'pa_one-use',46,0,1),
(104,104,'pa_one-use',44,0,1),
(104,104,'pa_one-use',45,0,1),
(110,110,'pa_one-use',46,0,1),
(114,114,'pa_one-use',45,0,1),
(116,116,'pa_one-use',44,0,1),
(120,120,'pa_one-use',44,0,1),
(126,126,'pa_one-use',45,0,1),
(126,126,'pa_one-use',46,0,1),
(128,128,'pa_one-use',44,0,1),
(130,130,'pa_one-use',46,0,1),
(134,134,'pa_one-use',46,0,1),
(138,138,'pa_one-use',45,0,1),
(138,138,'pa_one-use',46,0,1),
(140,140,'pa_one-use',44,0,1),
(146,146,'pa_one-use',46,0,1),
(150,150,'pa_one-use',45,0,0),
(152,152,'pa_one-use',44,0,1);
/*!40000 ALTER TABLE `wp_wc_product_attributes_lookup` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_product_download_directories` (
  `url_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `url` varchar(256) NOT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`url_id`),
  KEY `url` (`url`(191))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_product_download_directories` WRITE;
/*!40000 ALTER TABLE `wp_wc_product_download_directories` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_product_download_directories` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_product_meta_lookup` (
  `product_id` bigint(20) NOT NULL,
  `sku` varchar(100) DEFAULT '',
  `global_unique_id` varchar(100) DEFAULT '',
  `virtual` tinyint(1) DEFAULT 0,
  `downloadable` tinyint(1) DEFAULT 0,
  `min_price` decimal(19,4) DEFAULT NULL,
  `max_price` decimal(19,4) DEFAULT NULL,
  `onsale` tinyint(1) DEFAULT 0,
  `stock_quantity` double DEFAULT NULL,
  `stock_status` varchar(100) DEFAULT 'instock',
  `rating_count` bigint(20) DEFAULT 0,
  `average_rating` decimal(3,2) DEFAULT 0.00,
  `total_sales` bigint(20) DEFAULT 0,
  `tax_status` varchar(100) DEFAULT 'taxable',
  `tax_class` varchar(100) DEFAULT '',
  PRIMARY KEY (`product_id`),
  KEY `virtual` (`virtual`),
  KEY `downloadable` (`downloadable`),
  KEY `stock_status` (`stock_status`),
  KEY `stock_quantity` (`stock_quantity`),
  KEY `onsale` (`onsale`),
  KEY `min_max_price` (`min_price`,`max_price`),
  KEY `sku` (`sku`(50)),
  KEY `global_unique_id` (`global_unique_id`(50))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_product_meta_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_product_meta_lookup` DISABLE KEYS */;
INSERT INTO `wp_wc_product_meta_lookup` VALUES
(102,'DS-ONE-01','',0,0,11041000.0000,11041000.0000,1,12,'instock',0,0.00,0,'taxable',''),
(104,'DS-ONE-02','',0,0,1890000.0000,1890000.0000,0,10,'instock',0,0.00,0,'taxable',''),
(106,'DS-ONE-03','',0,0,1011000.0000,1011000.0000,1,12,'instock',0,0.00,0,'taxable',''),
(108,'DS-ONE-04','',0,0,395000.0000,395000.0000,0,12,'instock',0,0.00,0,'taxable',''),
(110,'DS-ONE-05','',0,0,2116000.0000,2116000.0000,1,12,'instock',0,0.00,0,'taxable',''),
(112,'DS-ONE-06','',0,0,2890000.0000,2890000.0000,0,12,'instock',0,0.00,0,'taxable',''),
(114,'DS-ONE-07','',0,0,1266000.0000,1266000.0000,1,15,'instock',0,0.00,0,'taxable',''),
(116,'DS-ONE-08','',0,0,2422000.0000,2422000.0000,1,15,'instock',0,0.00,0,'taxable',''),
(118,'DS-ONE-09','',0,0,2541000.0000,2541000.0000,1,15,'instock',0,0.00,0,'taxable',''),
(120,'DS-ONE-10','',0,0,279000.0000,279000.0000,1,15,'instock',0,0.00,0,'taxable',''),
(122,'DS-ONE-11','',0,0,544000.0000,544000.0000,1,15,'instock',0,0.00,0,'taxable',''),
(124,'DS-ONE-12','',0,0,399000.0000,399000.0000,1,15,'instock',0,0.00,0,'taxable',''),
(126,'DS-ONE-13','',0,0,2190000.0000,2190000.0000,0,18,'instock',0,0.00,0,'taxable',''),
(128,'DS-ONE-14','',0,0,490000.0000,490000.0000,0,18,'instock',0,0.00,0,'taxable',''),
(130,'DS-ONE-15','',0,0,890000.0000,890000.0000,0,18,'instock',0,0.00,0,'taxable',''),
(132,'DS-ONE-16','',0,0,295000.0000,295000.0000,0,18,'instock',0,0.00,0,'taxable',''),
(134,'DS-ONE-17','',0,0,385000.0000,385000.0000,0,18,'instock',0,0.00,0,'taxable',''),
(136,'DS-ONE-18','',0,0,195000.0000,195000.0000,0,18,'instock',0,0.00,0,'taxable',''),
(138,'DS-ONE-19','',0,0,849000.0000,849000.0000,0,21,'instock',0,0.00,0,'taxable',''),
(140,'DS-ONE-20','',0,0,2390000.0000,2390000.0000,0,21,'instock',0,0.00,0,'taxable',''),
(142,'DS-ONE-21','',0,0,395000.0000,395000.0000,0,21,'instock',0,0.00,0,'taxable',''),
(144,'DS-ONE-22','',0,0,359000.0000,359000.0000,0,21,'instock',0,0.00,0,'taxable',''),
(146,'DS-ONE-23','',0,0,990000.0000,990000.0000,0,21,'instock',0,0.00,0,'taxable',''),
(148,'DS-ONE-24','',0,0,270000.0000,270000.0000,0,21,'instock',0,0.00,0,'taxable',''),
(150,'DS-ONE-25','',0,0,1190000.0000,1190000.0000,0,0,'outofstock',0,0.00,0,'taxable',''),
(152,'DS-ONE-26','',0,0,2690000.0000,2690000.0000,0,24,'instock',0,0.00,0,'taxable',''),
(154,'DS-ONE-27','',0,0,975000.0000,975000.0000,0,24,'instock',0,0.00,0,'taxable',''),
(156,'DS-ONE-28','',0,0,149000.0000,149000.0000,0,0,'outofstock',0,0.00,0,'taxable',''),
(158,'DS-ONE-29','',0,0,185000.0000,185000.0000,0,24,'instock',0,0.00,0,'taxable',''),
(160,'DS-ONE-30','',0,0,3390000.0000,3390000.0000,0,24,'instock',0,0.00,0,'taxable',''),
(176,'DSQA-ONE-LINEN','',0,0,1190000.0000,1290000.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(177,'DSQA-ONE-LINEN-M','',0,0,1190000.0000,1190000.0000,0,5,'instock',0,0.00,0,'taxable','parent'),
(178,'DSQA-ONE-LINEN-L','',0,0,1290000.0000,1290000.0000,0,0,'outofstock',0,0.00,0,'taxable','parent');
/*!40000 ALTER TABLE `wp_wc_product_meta_lookup` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_rate_limits` (
  `rate_limit_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `rate_limit_key` varchar(200) NOT NULL,
  `rate_limit_expiry` bigint(20) unsigned NOT NULL,
  `rate_limit_remaining` smallint(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`rate_limit_id`),
  UNIQUE KEY `rate_limit_key` (`rate_limit_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_rate_limits` WRITE;
/*!40000 ALTER TABLE `wp_wc_rate_limits` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_rate_limits` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_reserved_stock` (
  `order_id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  `stock_quantity` double NOT NULL DEFAULT 0,
  `timestamp` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `expires` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`order_id`,`product_id`),
  KEY `product_id_expires` (`product_id`,`expires`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_reserved_stock` WRITE;
/*!40000 ALTER TABLE `wp_wc_reserved_stock` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_reserved_stock` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_stock_notificationmeta` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `notification_id` bigint(20) unsigned NOT NULL,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notification_id` (`notification_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_stock_notificationmeta` WRITE;
/*!40000 ALTER TABLE `wp_wc_stock_notificationmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_stock_notificationmeta` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_stock_notifications` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint(20) unsigned NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  `user_email` varchar(100) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `date_created_gmt` datetime DEFAULT NULL,
  `date_modified_gmt` datetime DEFAULT NULL,
  `date_confirmed_gmt` datetime DEFAULT NULL,
  `date_last_attempt_gmt` datetime DEFAULT NULL,
  `date_notified_gmt` datetime DEFAULT NULL,
  `date_cancelled_gmt` datetime DEFAULT NULL,
  `cancellation_source` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_status_attempt` (`product_id`,`status`,`date_last_attempt_gmt`,`id`),
  KEY `user_lookup` (`user_id`,`product_id`,`status`),
  KEY `email_lookup` (`user_email`,`product_id`,`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_stock_notifications` WRITE;
/*!40000 ALTER TABLE `wp_wc_stock_notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_stock_notifications` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_tax_rate_classes` (
  `tax_rate_class_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL DEFAULT '',
  `slug` varchar(200) NOT NULL DEFAULT '',
  PRIMARY KEY (`tax_rate_class_id`),
  UNIQUE KEY `slug` (`slug`(191))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_tax_rate_classes` WRITE;
/*!40000 ALTER TABLE `wp_wc_tax_rate_classes` DISABLE KEYS */;
INSERT INTO `wp_wc_tax_rate_classes` VALUES
(1,'Reduced rate','reduced-rate'),
(2,'Zero rate','zero-rate');
/*!40000 ALTER TABLE `wp_wc_tax_rate_classes` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_webhooks` (
  `webhook_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `status` varchar(200) NOT NULL,
  `name` text NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  `delivery_url` text NOT NULL,
  `secret` text NOT NULL,
  `topic` varchar(200) NOT NULL,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_created_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `api_version` smallint(4) NOT NULL,
  `failure_count` smallint(10) NOT NULL DEFAULT 0,
  `pending_delivery` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`webhook_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_wc_webhooks` WRITE;
/*!40000 ALTER TABLE `wp_wc_webhooks` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_webhooks` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_api_keys` (
  `key_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `description` varchar(200) DEFAULT NULL,
  `permissions` varchar(10) NOT NULL,
  `consumer_key` char(64) NOT NULL,
  `consumer_secret` char(43) NOT NULL,
  `nonces` longtext DEFAULT NULL,
  `truncated_key` char(7) NOT NULL,
  `last_access` datetime DEFAULT NULL,
  PRIMARY KEY (`key_id`),
  KEY `consumer_key` (`consumer_key`),
  KEY `consumer_secret` (`consumer_secret`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_api_keys` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_api_keys` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_api_keys` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_attribute_taxonomies` (
  `attribute_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `attribute_name` varchar(200) NOT NULL,
  `attribute_label` varchar(200) DEFAULT NULL,
  `attribute_type` varchar(20) NOT NULL,
  `attribute_orderby` varchar(20) NOT NULL,
  `attribute_public` int(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`attribute_id`),
  KEY `attribute_name` (`attribute_name`(20))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_attribute_taxonomies` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_attribute_taxonomies` DISABLE KEYS */;
INSERT INTO `wp_woocommerce_attribute_taxonomies` VALUES
(1,'one-use','کاربری پیشنهادی','select','name',0);
/*!40000 ALTER TABLE `wp_woocommerce_attribute_taxonomies` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_downloadable_product_permissions` (
  `permission_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `download_id` varchar(36) NOT NULL,
  `product_id` bigint(20) unsigned NOT NULL,
  `order_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `order_key` varchar(200) NOT NULL,
  `user_email` varchar(200) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `downloads_remaining` varchar(9) DEFAULT NULL,
  `access_granted` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `access_expires` datetime DEFAULT NULL,
  `download_count` bigint(20) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`permission_id`),
  KEY `download_order_key_product` (`product_id`,`order_id`,`order_key`(16),`download_id`),
  KEY `download_order_product` (`download_id`,`order_id`,`product_id`),
  KEY `order_id` (`order_id`),
  KEY `user_order_remaining_expires` (`user_id`,`order_id`,`downloads_remaining`,`access_expires`),
  KEY `idx_user_email` (`user_email`(100))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_downloadable_product_permissions` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_downloadable_product_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_downloadable_product_permissions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_log` (
  `log_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `timestamp` datetime NOT NULL,
  `level` smallint(4) NOT NULL,
  `source` varchar(200) NOT NULL,
  `message` longtext NOT NULL,
  `context` longtext DEFAULT NULL,
  PRIMARY KEY (`log_id`),
  KEY `level` (`level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_log` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_log` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_order_itemmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_item_id` bigint(20) unsigned NOT NULL,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `order_item_id` (`order_item_id`),
  KEY `meta_key` (`meta_key`(32))
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_order_itemmeta` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_order_itemmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_order_itemmeta` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_order_items` (
  `order_item_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_item_name` text NOT NULL,
  `order_item_type` varchar(200) NOT NULL DEFAULT '',
  `order_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`order_item_id`),
  KEY `order_id` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_order_items` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_order_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_order_items` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_payment_tokenmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `payment_token_id` bigint(20) unsigned NOT NULL,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `payment_token_id` (`payment_token_id`),
  KEY `meta_key` (`meta_key`(32))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_payment_tokenmeta` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_payment_tokenmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_payment_tokenmeta` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_payment_tokens` (
  `token_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `gateway_id` varchar(200) NOT NULL,
  `token` text NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `type` varchar(200) NOT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`token_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_payment_tokens` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_payment_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_payment_tokens` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_sessions` (
  `session_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `session_key` char(32) NOT NULL,
  `session_value` longtext NOT NULL,
  `session_expiry` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`session_id`),
  UNIQUE KEY `session_key` (`session_key`),
  KEY `session_expiry` (`session_expiry`)
) ENGINE=InnoDB AUTO_INCREMENT=112 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_sessions` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_sessions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_shipping_zone_locations` (
  `location_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `zone_id` bigint(20) unsigned NOT NULL,
  `location_code` varchar(200) NOT NULL,
  `location_type` varchar(40) NOT NULL,
  PRIMARY KEY (`location_id`),
  KEY `zone_id` (`zone_id`),
  KEY `location_type_code` (`location_type`(10),`location_code`(20))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_shipping_zone_locations` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zone_locations` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zone_locations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_shipping_zone_methods` (
  `zone_id` bigint(20) unsigned NOT NULL,
  `instance_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `method_id` varchar(200) NOT NULL,
  `method_order` bigint(20) unsigned NOT NULL,
  `is_enabled` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`instance_id`),
  KEY `zone_id` (`zone_id`),
  KEY `method_id` (`method_id`(20))
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_shipping_zone_methods` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zone_methods` DISABLE KEYS */;
INSERT INTO `wp_woocommerce_shipping_zone_methods` VALUES
(0,1,'free_shipping',1,1);
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zone_methods` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_shipping_zones` (
  `zone_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `zone_name` varchar(200) NOT NULL,
  `zone_order` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`zone_id`),
  KEY `zone_order_id` (`zone_order`,`zone_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_shipping_zones` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zones` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zones` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_tax_rate_locations` (
  `location_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `location_code` varchar(200) NOT NULL,
  `tax_rate_id` bigint(20) unsigned NOT NULL,
  `location_type` varchar(40) NOT NULL,
  PRIMARY KEY (`location_id`),
  KEY `tax_rate_id` (`tax_rate_id`),
  KEY `location_type_code` (`location_type`(10),`location_code`(20))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_tax_rate_locations` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_tax_rate_locations` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_tax_rate_locations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_tax_rates` (
  `tax_rate_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tax_rate_country` varchar(2) NOT NULL DEFAULT '',
  `tax_rate_state` varchar(200) NOT NULL DEFAULT '',
  `tax_rate` varchar(8) NOT NULL DEFAULT '',
  `tax_rate_name` varchar(200) NOT NULL DEFAULT '',
  `tax_rate_priority` bigint(20) unsigned NOT NULL,
  `tax_rate_compound` int(1) NOT NULL DEFAULT 0,
  `tax_rate_shipping` int(1) NOT NULL DEFAULT 1,
  `tax_rate_order` bigint(20) unsigned NOT NULL,
  `tax_rate_class` varchar(200) NOT NULL DEFAULT '',
  PRIMARY KEY (`tax_rate_id`),
  KEY `tax_rate_country` (`tax_rate_country`),
  KEY `tax_rate_state` (`tax_rate_state`(2)),
  KEY `tax_rate_class` (`tax_rate_class`(10)),
  KEY `tax_rate_priority` (`tax_rate_priority`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_woocommerce_tax_rates` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_tax_rates` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_tax_rates` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

