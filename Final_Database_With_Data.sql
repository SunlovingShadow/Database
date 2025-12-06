CREATE DATABASE  IF NOT EXISTS `ecommerce_app` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `ecommerce_app`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: ecommerce_app
-- ------------------------------------------------------
-- Server version	8.0.44

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `addresses`
--

DROP TABLE IF EXISTS `addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `addresses` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `phone` varchar(12) DEFAULT NULL,
  `pincode` varchar(6) DEFAULT NULL,
  `address_line1` varchar(200) DEFAULT NULL,
  `address_line2` varchar(200) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `state` varchar(50) DEFAULT NULL,
  `landmark` varchar(150) DEFAULT NULL,
  `address_type` varchar(20) DEFAULT 'HOME',
  `is_default` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `addresses_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `addresses`
--

LOCK TABLES `addresses` WRITE;
/*!40000 ALTER TABLE `addresses` DISABLE KEYS */;
INSERT INTO `addresses` VALUES (1,1,'Anshul','9876543210','110001','CP, Delhi',NULL,'New Delhi','Delhi',NULL,'HOME',1);
/*!40000 ALTER TABLE `addresses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `admin_logs`
--

DROP TABLE IF EXISTS `admin_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_logs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `admin_user_id` bigint NOT NULL,
  `action` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `admin_user_id` (`admin_user_id`),
  CONSTRAINT `admin_logs_ibfk_1` FOREIGN KEY (`admin_user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_logs`
--

LOCK TABLES `admin_logs` WRITE;
/*!40000 ALTER TABLE `admin_logs` DISABLE KEYS */;
INSERT INTO `admin_logs` VALUES (1,6,'VIEW_ALL_SHOPS','2025-12-06 06:45:09'),(2,6,'VIEW_ALL_SHOPS','2025-12-06 06:45:09'),(3,6,'VIEW_PENDING_SHOPS','2025-12-06 06:45:09'),(4,6,'VIEW_PENDING_SHOPS','2025-12-06 06:45:09'),(5,6,'VIEW_ALL_SHOPS','2025-12-06 06:45:45'),(6,6,'VIEW_PENDING_SHOPS','2025-12-06 06:45:45'),(7,6,'VIEW_ALL_SHOPS','2025-12-06 06:45:45'),(8,6,'VIEW_PENDING_SHOPS','2025-12-06 06:45:45'),(9,6,'VIEW_ALL_SHOPS','2025-12-06 06:45:48'),(10,6,'VIEW_ALL_SHOPS','2025-12-06 06:45:48'),(11,6,'VIEW_ALL_SHOPS','2025-12-06 09:20:38'),(12,6,'VIEW_ALL_SHOPS','2025-12-06 09:20:38'),(13,6,'VIEW_PENDING_SHOPS','2025-12-06 09:20:38'),(14,6,'VIEW_PENDING_SHOPS','2025-12-06 09:20:38'),(15,6,'ADMIN_VIEW_COUPONS','2025-12-06 10:12:55'),(16,6,'ADMIN_VIEW_COUPONS','2025-12-06 10:12:55'),(17,6,'UPDATE_COUPON: couponId=3','2025-12-06 10:13:03'),(18,6,'ADMIN_VIEW_COUPONS','2025-12-06 10:13:03'),(19,6,'DELETE_USER:userId=5','2025-12-06 10:31:39'),(20,6,'UPDATE_USER_STATUS:userId=5status=ACTIVE','2025-12-06 10:31:45'),(21,6,'ADMIN_VIEW_COUPONS','2025-12-06 10:32:58'),(22,6,'ADMIN_VIEW_COUPONS','2025-12-06 10:32:58'),(23,6,'VIEW_ALL_DELETED_SHOPS_TOO','2025-12-06 11:14:07'),(24,6,'VIEW_ALL_DELETED_SHOPS_TOO','2025-12-06 11:14:07'),(25,6,'VIEW_ALL_DELETED_SHOPS_TOO','2025-12-06 11:20:40'),(26,6,'VIEW_ALL_DELETED_SHOPS_TOO','2025-12-06 11:20:40');
/*!40000 ALTER TABLE `admin_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_items`
--

DROP TABLE IF EXISTS `cart_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_items` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cart_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `quantity` int NOT NULL,
  `price_at_add` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `cart_id` (`cart_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `cart_items_ibfk_1` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`),
  CONSTRAINT `cart_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_items`
--

LOCK TABLES `cart_items` WRITE;
/*!40000 ALTER TABLE `cart_items` DISABLE KEYS */;
INSERT INTO `cart_items` VALUES (10,1,7,1,1299.00),(11,2,4,1,5999.00);
/*!40000 ALTER TABLE `cart_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carts`
--

DROP TABLE IF EXISTS `carts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carts` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `carts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carts`
--

LOCK TABLES `carts` WRITE;
/*!40000 ALTER TABLE `carts` DISABLE KEYS */;
INSERT INTO `carts` VALUES (1,1,'2025-12-06 08:58:56'),(2,2,'2025-12-06 09:15:36');
/*!40000 ALTER TABLE `carts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `parent_category_id` bigint DEFAULT NULL,
  `name` varchar(150) NOT NULL,
  `slug` varchar(150) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `parent_category_id` (`parent_category_id`),
  CONSTRAINT `categories_ibfk_1` FOREIGN KEY (`parent_category_id`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,NULL,'Fashion','fashion',1),(2,NULL,'Makeup','makeup',1),(3,NULL,'Electronics','electronics',1),(4,1,'Men','men',1),(5,1,'Women','women',1);
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `coupon_usage`
--

DROP TABLE IF EXISTS `coupon_usage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `coupon_usage` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `coupon_id` bigint NOT NULL,
  `order_id` bigint NOT NULL,
  `used_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `coupon_id` (`coupon_id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `coupon_usage_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `coupon_usage_ibfk_2` FOREIGN KEY (`coupon_id`) REFERENCES `coupons` (`id`),
  CONSTRAINT `coupon_usage_ibfk_3` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coupon_usage`
--

LOCK TABLES `coupon_usage` WRITE;
/*!40000 ALTER TABLE `coupon_usage` DISABLE KEYS */;
/*!40000 ALTER TABLE `coupon_usage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `coupons`
--

DROP TABLE IF EXISTS `coupons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `coupons` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` varchar(50) NOT NULL,
  `discount_type` enum('PERCENT','FLAT') DEFAULT NULL,
  `discount_value` decimal(10,2) DEFAULT NULL,
  `min_order_amount` decimal(12,2) DEFAULT '0.00',
  `valid_from` date DEFAULT NULL,
  `valid_to` date DEFAULT NULL,
  `shop_id` bigint DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`),
  KEY `shop_id` (`shop_id`),
  CONSTRAINT `coupons_ibfk_1` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coupons`
--

LOCK TABLES `coupons` WRITE;
/*!40000 ALTER TABLE `coupons` DISABLE KEYS */;
INSERT INTO `coupons` VALUES (1,'NEW50','FLAT',50.00,200.00,'2024-01-01','2025-12-31',NULL,1),(2,'VANSHIKA10','PERCENT',10.00,999.00,'2025-12-05','2025-12-30',1,0),(3,'VANSHOP50','FLAT',50.00,500.00,'2025-12-07','2025-12-31',1,1);
/*!40000 ALTER TABLE `coupons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_notifications`
--

DROP TABLE IF EXISTS `email_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_notifications` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text,
  `status` enum('PENDING','SENT','FAILED') DEFAULT 'PENDING',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `email_notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_notifications`
--

LOCK TABLES `email_notifications` WRITE;
/*!40000 ALTER TABLE `email_notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory`
--

DROP TABLE IF EXISTS `inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory` (
  `product_id` bigint NOT NULL,
  `quantity` int NOT NULL DEFAULT '0',
  `reserved` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`product_id`),
  CONSTRAINT `inventory_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory`
--

LOCK TABLES `inventory` WRITE;
/*!40000 ALTER TABLE `inventory` DISABLE KEYS */;
INSERT INTO `inventory` VALUES (1,50,0),(2,0,0),(3,4,0),(4,8,0),(5,5,0),(13,0,0),(15,0,0),(22,0,0),(23,0,0),(25,0,0);
/*!40000 ALTER TABLE `inventory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `quantity` int NOT NULL,
  `unit_price` decimal(12,2) NOT NULL,
  `total_price` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,1,1,44999.00,44999.00),(2,2,5,1,8999.00,8999.00),(3,3,4,1,5999.00,5999.00);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `shop_id` bigint NOT NULL,
  `order_number` varchar(50) DEFAULT NULL,
  `total_amount` decimal(12,2) NOT NULL,
  `status` enum('PLACED','CONFIRMED','SHIPPED','DELIVERED','CANCELLED','RETURNED') DEFAULT 'PLACED',
  `payment_status` enum('PENDING','PAID','FAILED','REFUNDED') DEFAULT 'PENDING',
  `shipping_address` text,
  `order_parent_id` bigint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_number` (`order_number`),
  KEY `user_id` (`user_id`),
  KEY `shop_id` (`shop_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,1,1,'ORD-1764954960700-1',44999.00,'CONFIRMED','PAID','Anshul, CP, Delhi, New Delhi, Delhi - 110001, Phone: 9876543210',NULL,'2025-12-05 17:16:00','2025-12-05 17:16:15'),(2,1,1,'ORD-1764961705639-1',8999.00,'CANCELLED','REFUNDED','Anshul, CP, Delhi, New Delhi, Delhi - 110001, Phone: 9876543210',NULL,'2025-12-05 19:08:25','2025-12-06 05:05:19'),(3,1,1,'ORD-1765011490602-1',5999.00,'CANCELLED','FAILED','Anshul, CP, Delhi, New Delhi, Delhi - 110001, Phone: 9876543210',NULL,'2025-12-06 08:58:10','2025-12-06 08:58:29');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `otp_codes`
--

DROP TABLE IF EXISTS `otp_codes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `otp_codes` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `identifier` varchar(150) NOT NULL,
  `otp_code` varchar(10) NOT NULL,
  `expires_at` datetime NOT NULL,
  `is_used` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `otp_codes`
--

LOCK TABLES `otp_codes` WRITE;
/*!40000 ALTER TABLE `otp_codes` DISABLE KEYS */;
INSERT INTO `otp_codes` VALUES (1,'admin@gmail.com','5322','2025-12-06 18:12:30',1,'2025-12-06 12:37:29'),(3,'anshuul@gmail.com','6436','2025-12-06 19:28:59',1,'2025-12-06 13:53:59'),(4,'anshul@gmail.com','9434','2025-12-06 19:32:06',1,'2025-12-06 13:57:06'),(5,'anshull@gmail.com','1857','2025-12-06 19:33:49',1,'2025-12-06 13:58:48');
/*!40000 ALTER TABLE `otp_codes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` bigint NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `method` varchar(30) DEFAULT NULL,
  `status` enum('INIT','SUCCESS','FAILED','REFUNDED') DEFAULT NULL,
  `txn_reference` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,1,44999.00,'UPI','SUCCESS','TXN-1764954975255-5502','2025-12-05 17:16:15'),(2,2,8999.00,'UPI','SUCCESS','TXN-1764961746389-5140','2025-12-05 19:09:06'),(3,3,5999.00,'COD','SUCCESS','COD-1765011501195','2025-12-06 08:58:21');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_images`
--

DROP TABLE IF EXISTS `product_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_images` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `product_id` bigint NOT NULL,
  `image_path` varchar(500) NOT NULL,
  `is_primary` tinyint(1) DEFAULT '0',
  `sort_image_order` int DEFAULT '0',
  `is_deleted` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `product_images_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=69 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_images`
--

LOCK TABLES `product_images` WRITE;
/*!40000 ALTER TABLE `product_images` DISABLE KEYS */;
INSERT INTO `product_images` VALUES (1,1,'/product-images/1/1764870062221_TV0.webp',1,0,0),(2,1,'/product-images/1/1764870141285_TV1.webp',0,1,0),(3,2,'/product-images/2/1764870219233_Soundbar0.webp',1,0,0),(4,2,'/product-images/2/1764870280690_Soundbar1.webp',0,1,0),(5,3,'/product-images/3/1764870344866_Earbuds0.webp',1,0,0),(6,3,'/product-images/3/1764870403407_Earbuds1.jpg',0,1,0),(7,4,'/product-images/4/1764870500006_MegaRouter.webp',1,0,0),(8,5,'/product-images/5/1764870597329_Smartwatch0.webp',1,0,0),(9,6,'/product-images/6/1764870700140_Laptop0.webp',1,0,0),(10,7,'/product-images/7/1764870761706_Mouse0.webp',1,0,0),(11,7,'/product-images/7/1764870795020_Mouse1.webp',0,1,0),(12,8,'/product-images/8/1764870867384_SSD0.webp',1,0,0),(13,8,'/product-images/8/1764870952093_SSD1.jpg',0,1,0),(14,9,'/product-images/9/1764871058923_Webcam0.webp',1,0,0),(15,9,'/product-images/9/1764871090913_Webcam1.webp',0,1,0),(16,10,'/product-images/10/1764871163231_1764867689869_10_1.jpeg',1,0,0),(17,11,'/product-images/11/1764871232506_1764867691351_11_1.jpeg',1,0,0),(18,11,'/product-images/11/1764871241002_1764867691377_11_2.jpeg',0,1,0),(19,12,'/product-images/12/1764871549222_Chino0.webp',1,0,0),(20,12,'/product-images/12/1764871574502_Chino1.webp',0,1,0),(21,13,'/product-images/13/1764871789062_Belt0.webp',1,0,0),(22,13,'/product-images/13/1764871803194_Belt1.webp',0,1,0),(23,14,'/product-images/14/1764871922895_Blazer0.webp',1,0,0),(24,14,'/product-images/14/1764871934289_Blazer1.webp',0,1,0),(25,15,'/product-images/15/1764872031194_Shoes0.webp',1,0,0),(26,15,'/product-images/15/1764872040610_Shoes1.webp',0,1,0),(27,16,'/product-images/16/1764872116930_Tee0.webp',1,0,0),(28,16,'/product-images/16/1764872137789_Tee1.webp',0,1,0),(29,17,'/product-images/17/1764872415875_Jack0.webp',1,0,0),(30,17,'/product-images/17/1764872445089_Jack1.webp',0,1,0),(31,18,'/product-images/18/1764872506500_Trou0.webp',1,0,0),(32,18,'/product-images/18/1764872566860_Trou1.webp',0,1,0),(33,19,'/product-images/19/1764872690309_Wallet0.webp',1,0,0),(34,19,'/product-images/19/1764872762608_Wallet1.webp',0,1,0),(35,20,'/product-images/20/1764872947386_socks0.webp',1,0,0),(36,20,'/product-images/20/1764872955925_socks1.webp',0,1,0),(37,21,'/product-images/21/1764873099387_Dress0.webp',1,0,0),(38,21,'/product-images/21/1764873123828_Dress1.webp',0,1,0),(39,22,'/product-images/22/1764873210645_Boots0.webp',1,0,0),(40,22,'/product-images/22/1764873233055_Boots1.webp',0,1,0),(41,23,'/product-images/23/1764873296726_Scarf0.webp',1,0,0),(42,23,'/product-images/23/1764873304713_Scarf1.webp',0,1,0),(43,24,'/product-images/24/1764873412222_Bag0.webp',1,0,0),(44,24,'/product-images/24/1764873434827_Bag1.webp',0,1,0),(45,25,'/product-images/25/1764873559281_Sunglasses0.webp',1,0,0),(46,26,'/product-images/26/1764873632075_Skirt0.webp',1,0,0),(47,26,'/product-images/26/1764873641415_Skirt1.webp',0,1,0),(48,27,'/product-images/27/1764873762329_Blouse0.webp',1,0,0),(49,28,'/product-images/28/1764873841287_Flats0.webp',1,0,0),(50,28,'/product-images/28/1764873852329_Flats1.webp',0,1,0),(51,29,'/product-images/29/1764873933601_Hoops0.webp',1,0,0),(52,30,'/product-images/30/1764873990495_Cardigan0.webp',1,0,0),(53,30,'/product-images/30/1764874015389_Cardigan1.webp',0,1,0),(54,31,'/product-images/31/1764874105779_Found0.webp',1,0,0),(55,31,'/product-images/31/1764874113626_Found1.webp',0,1,0),(56,31,'/product-images/31/1764874121879_1764867727901_31_1.jpeg',0,2,0),(57,32,'/product-images/32/1764874220237_Lipstick0.webp',1,0,0),(58,33,'/product-images/33/1764874304879_Eyeshadow0.webp',1,0,0),(59,33,'/product-images/33/1764874330532_Eyehsadow1.webp',0,1,0),(60,34,'/product-images/34/1764874400047_Mascara0.webp',1,0,0),(61,35,'/product-images/35/1764874476593_FaceMist0.webp',1,0,0),(62,36,'/product-images/36/1764874546899_Gloss0.webp',1,0,0),(63,37,'/product-images/37/1764874629713_Conc0.webp',1,0,0),(64,38,'/product-images/38/1764874705457_High0.webp',1,0,0),(65,38,'/product-images/38/1764874714237_High1.webp',0,1,0),(66,39,'/product-images/39/1764874789102_Brush0.webp',1,0,0),(67,39,'/product-images/39/1764874797061_Brush1.webp',0,1,0),(68,40,'/product-images/40/1764874842503_Rem0.webp',1,0,0);
/*!40000 ALTER TABLE `product_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_variant_group`
--

DROP TABLE IF EXISTS `product_variant_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_variant_group` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `product_id` bigint NOT NULL,
  `group_name` varchar(30) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `product_variant_group_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_variant_group`
--

LOCK TABLES `product_variant_group` WRITE;
/*!40000 ALTER TABLE `product_variant_group` DISABLE KEYS */;
INSERT INTO `product_variant_group` VALUES (1,5,'Colour'),(2,5,'Size');
/*!40000 ALTER TABLE `product_variant_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_variant_stock`
--

DROP TABLE IF EXISTS `product_variant_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_variant_stock` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `product_id` bigint NOT NULL,
  `variant_value_id` bigint NOT NULL,
  `quantity` int DEFAULT '0',
  `price_offset` decimal(12,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  KEY `variant_value_id` (`variant_value_id`),
  CONSTRAINT `product_variant_stock_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  CONSTRAINT `product_variant_stock_ibfk_2` FOREIGN KEY (`variant_value_id`) REFERENCES `product_variant_value` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_variant_stock`
--

LOCK TABLES `product_variant_stock` WRITE;
/*!40000 ALTER TABLE `product_variant_stock` DISABLE KEYS */;
INSERT INTO `product_variant_stock` VALUES (1,5,1,5,0.00),(2,5,2,5,0.00),(3,5,4,6,0.00),(4,5,5,7,0.00);
/*!40000 ALTER TABLE `product_variant_stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_variant_value`
--

DROP TABLE IF EXISTS `product_variant_value`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_variant_value` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` bigint NOT NULL,
  `value_name` varchar(30) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `group_id` (`group_id`),
  CONSTRAINT `product_variant_value_ibfk_1` FOREIGN KEY (`group_id`) REFERENCES `product_variant_group` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_variant_value`
--

LOCK TABLES `product_variant_value` WRITE;
/*!40000 ALTER TABLE `product_variant_value` DISABLE KEYS */;
INSERT INTO `product_variant_value` VALUES (1,1,'Black'),(2,1,'Blue'),(4,2,'S'),(5,2,'M');
/*!40000 ALTER TABLE `product_variant_value` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `shop_id` bigint NOT NULL,
  `category_id` bigint DEFAULT NULL,
  `sku` varchar(100) DEFAULT NULL,
  `name` varchar(150) NOT NULL,
  `short_description` varchar(200) DEFAULT NULL,
  `description` text,
  `selling_price` decimal(12,2) NOT NULL,
  `mrp` decimal(12,2) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sku` (`sku`),
  KEY `shop_id` (`shop_id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`),
  CONSTRAINT `products_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,1,3,'MEG-EL-001','Mega 4K Smart TV 55\"','55\" 4K UHD Smart TV with HDR10, Dolby Audio, built-in apps and voice remote.','55\" 4K UHD Smart TV with HDR10, Dolby Audio, built-in apps and voice remote.',44999.00,54999.00,1,'2025-12-04 12:42:15','2025-12-05 18:32:59'),(2,1,3,'MEG-EL-002','Mega SoundBar X200','Slim soundbar with wireless subwoofer, Bluetooth and virtual surround sound.','Slim soundbar with wireless subwoofer, Bluetooth and virtual surround sound.',7999.00,9999.00,1,'2025-12-04 12:48:50','2025-12-06 07:47:29'),(3,1,3,'MEG-EL-003','Mega Wireless Earbuds Pro','Active Noise Cancellation, 30h total battery, fast charging, water resistance.','Active Noise Cancellation, 30h total battery, fast charging, water resistance.',4999.00,6999.00,1,'2025-12-04 12:49:15','2025-12-05 18:31:14'),(4,1,3,'MEG-EL-004','Mega Router AX3000','WiFi 6 router with AX3000 speeds, MU-MIMO, parental controls and guest network.','WiFi 6 router with AX3000 speeds, MU-MIMO, parental controls and guest network.',5999.00,7999.00,1,'2025-12-04 12:49:47','2025-12-05 18:30:12'),(5,1,3,'MEG-EL-005','Mega Smartwatch Z','GPS, heart-rate, sleep tracking, 7-day battery, water resistant 5ATM.','GPS, heart-rate, sleep tracking, 7-day battery, water resistant 5ATM.',8999.00,10999.00,1,'2025-12-04 12:50:02','2025-12-05 18:29:41'),(6,2,3,'NG-EL-001','NextGen Laptop 14 Pro','Lightweight 14\" laptop, 16GB RAM','14\" ultraportable with 16GB RAM, 512GB SSD, 11th gen processor, thin bezel display.',69999.00,84999.00,1,'2025-12-04 12:50:21','2025-12-04 12:50:21'),(7,2,3,'NG-EL-002','NextGen Wireless Mouse','Ergonomic Bluetooth mouse','Multi-device Bluetooth mouse with adjustable DPI and long battery life.',1299.00,1999.00,1,'2025-12-04 12:51:11','2025-12-04 12:51:11'),(8,2,3,'NG-EL-003','NextGen Portable SSD 1TB','USB-C high-speed portable SSD','Compact 1TB SSD, USB-C 3.2 Gen2, up to 1000MB/s transfer speeds.',7999.00,9999.00,1,'2025-12-04 12:51:52','2025-12-04 12:51:52'),(9,2,3,'NG-EL-004','NextGen Webcam HD','1080p webcam with mic','Full HD 1080p webcam, built-in stereo mics, low-light correction for video calls.',2199.00,2999.00,1,'2025-12-04 12:52:19','2025-12-04 12:52:19'),(10,2,3,'NG-EL-005','NextGen Bluetooth Speaker Mini','Portable Bluetooth speaker','Compact speaker with 12h playtime, IPX5 splashproof, clear mids and bass boost.',1999.00,2799.00,1,'2025-12-04 12:52:38','2025-12-04 12:52:38'),(11,3,4,'UM-MN-001','UrbanMen Casual Shirt','Slim fit casual shirt','Breathable cotton blend shirt, slim fit, multiple colors available.',1499.00,1999.00,1,'2025-12-04 12:52:55','2025-12-04 12:52:55'),(12,3,4,'UM-MN-002','UrbanMen Chino Pants','Comfort stretch chinos','Stretch fabric chinos with tapered fit and durable finish.',1999.00,2499.00,1,'2025-12-04 12:53:19','2025-12-04 12:53:19'),(13,3,1,'UM-MN-003','UrbanMen Leather Belt','Full-grain leather belt with brushed metal buckle.','Full-grain leather belt with brushed metal buckle.',899.00,1299.00,1,'2025-12-04 12:54:08','2025-12-06 09:19:13'),(14,3,4,'UM-MN-004','UrbanMen Formal Blazer','Slim fit blazer','Tailored slim-fit blazer for office and events, wrinkle resistant fabric.',4999.00,6999.00,1,'2025-12-04 12:54:53','2025-12-04 12:54:53'),(15,3,1,'UM-MN-005','UrbanMen Oxford Shoes','Leather oxford shoes with cushioned insole for comfort.','Leather oxford shoes with cushioned insole for comfort.',3299.00,4499.00,1,'2025-12-04 12:55:15','2025-12-06 09:19:01'),(16,4,4,'GC-MN-001','Gentleman\'s Cotton Tee','Premium cotton t-shirt','Premium combed cotton tee, soft finish, true-to-size fit.',999.00,1299.00,1,'2025-12-04 12:55:33','2025-12-04 12:55:33'),(17,4,4,'GC-MN-002','Gentleman\'s Denim Jacket','Washed denim jacket','Classic denim jacket with contrast stitching and metal buttons.',3599.00,4599.00,1,'2025-12-04 12:55:50','2025-12-04 12:55:50'),(18,4,4,'GC-MN-003','Gentleman\'s Formal Trousers','Tailored office trousers','Tailored formal trousers with crease retention technology.',2499.00,3299.00,1,'2025-12-04 12:56:08','2025-12-04 12:56:08'),(19,4,4,'GC-MN-004','Gentleman\'s Leather Wallet','Bi-fold leather wallet','Thin bi-fold wallet with multiple card slots and coin pocket.',699.00,999.00,1,'2025-12-04 12:56:22','2025-12-04 12:56:22'),(20,4,4,'GC-MN-005','Gentleman\'s Dress Socks (Pack 3)','Premium cotton socks pack','Pack of 3 breathable dress socks with cushioned sole.',499.00,699.00,1,'2025-12-04 12:56:35','2025-12-04 12:56:35'),(21,5,5,'SS-WM-001','SheStyle Floral Dress','Midi floral dress','Lightweight midi dress with floral print and waist tie.',2499.00,3499.00,1,'2025-12-04 12:56:51','2025-12-04 12:56:51'),(22,5,1,'SS-WM-002','SheStyle Ankle Boots','Suede ankle boots with block heel and side zip.','Suede ankle boots with block heel and side zip.',3999.00,4999.00,1,'2025-12-04 12:57:04','2025-12-06 09:19:37'),(23,5,1,'SS-WM-003','SheStyle Silk Scarf','Pure silk scarf with vibrant print and rolled edges.','Pure silk scarf with vibrant print and rolled edges.',799.00,1199.00,1,'2025-12-04 12:57:19','2025-12-06 09:20:02'),(24,5,5,'SS-WM-004','SheStyle Handbag Mini','Mini tote handbag','Compact tote with internal zip pocket and adjustable strap.',2199.00,2999.00,1,'2025-12-04 12:57:33','2025-12-04 12:57:33'),(25,5,1,'SS-WM-005','SheStyle Sunglasses','Polarized lenses, classic frame, UV protection.','Polarized lenses, classic frame, UV protection.',999.00,1499.00,1,'2025-12-04 12:57:46','2025-12-06 09:19:45'),(26,6,5,'FA-WM-001','Femme Atelier Midi Skirt','High-waist midi skirt','Flowy high-waist skirt with hidden zip and lining.',1799.00,2299.00,1,'2025-12-04 12:57:57','2025-12-04 12:57:57'),(27,6,5,'FA-WM-002','Femme Atelier Blouse','Chiffon blouse','Elegant chiffon blouse with ruffle collar and button cuffs.',1299.00,1799.00,1,'2025-12-04 12:58:19','2025-12-04 12:58:19'),(28,6,5,'FA-WM-003','Femme Atelier Flats','Comfort slip-on flats','Soft cushioned flats in vegan leather, classic silhouette.',1499.00,1999.00,1,'2025-12-04 12:58:38','2025-12-04 12:58:38'),(29,6,5,'FA-WM-004','Femme Atelier Gold Hoops','Minimal gold-plated hoops','Lightweight gold-plated hoops for daily wear.',599.00,899.00,1,'2025-12-04 12:58:53','2025-12-04 12:58:53'),(30,6,5,'FA-WM-005','Femme Atelier Cardigan','Soft knit cardigan','Cozy knit cardigan with wooden buttons and rib cuffs.',1799.00,2299.00,1,'2025-12-04 12:59:07','2025-12-04 12:59:07'),(31,7,2,'GG-MU-001','Glow & Glam Liquid Foundation','Medium coverage foundation 30ml','Long-wear liquid foundation with natural finish, SPF 15.',899.00,1199.00,1,'2025-12-04 12:59:19','2025-12-04 12:59:19'),(32,7,2,'GG-MU-002','Glow & Glam Matte Lipstick','Matte lipstick - 6 shades','Highly pigmented long-lasting matte lipstick with creamy finish.',499.00,699.00,1,'2025-12-04 12:59:31','2025-12-04 12:59:31'),(33,7,2,'GG-MU-003','Glow & Glam Eyeshadow Palette','12-color eyeshadow palette','Blendable shades with matte and shimmer finishes.',1299.00,1699.00,1,'2025-12-04 12:59:44','2025-12-04 12:59:44'),(34,7,2,'GG-MU-004','Glow & Glam Mascara','Volumizing mascara','Smudge-proof volumizing mascara for long lashes.',399.00,599.00,1,'2025-12-04 13:00:04','2025-12-04 13:00:04'),(35,7,2,'GG-MU-005','Glow & Glam Face Mist','Hydrating face mist 100ml','Refreshing face mist for hydration and makeup setting.',399.00,499.00,1,'2025-12-04 13:00:42','2025-12-04 13:00:42'),(36,8,2,'VH-MU-001','Vanity House Lip Gloss','Shiny lip gloss','Non-sticky lip gloss with high shine and moisturizing oils.',299.00,399.00,1,'2025-12-04 13:00:54','2025-12-04 13:00:54'),(37,8,2,'VH-MU-002','Vanity House Concealer','Full coverage concealer','Full coverage concealer for under-eye and blemishes.',499.00,699.00,1,'2025-12-04 13:01:06','2025-12-04 13:01:06'),(38,8,2,'VH-MU-003','Vanity House Highlighter','Pressed powder highlighter','Buildable highlighter with smooth shimmer finish.',599.00,799.00,1,'2025-12-04 13:01:19','2025-12-04 13:01:19'),(39,8,2,'VH-MU-004','Vanity House Makeup Brushes (Set)','5 piece brush set','Essential brushes for foundation, eyeshadow, blush and blending.',799.00,999.00,1,'2025-12-04 13:01:51','2025-12-04 13:01:51'),(40,8,2,'VH-MU-005','Vanity House Makeup Remover','Gentle cleansing oil 200ml','Gentle cleansing oil to remove makeup without drying skin.',399.00,499.00,1,'2025-12-04 13:02:11','2025-12-04 13:02:11');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recently_viewed`
--

DROP TABLE IF EXISTS `recently_viewed`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recently_viewed` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `viewed_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `recently_viewed_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `recently_viewed_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recently_viewed`
--

LOCK TABLES `recently_viewed` WRITE;
/*!40000 ALTER TABLE `recently_viewed` DISABLE KEYS */;
/*!40000 ALTER TABLE `recently_viewed` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `return_requests`
--

DROP TABLE IF EXISTS `return_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `return_requests` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` bigint NOT NULL,
  `reason` text,
  `status` enum('REQUESTED','APPROVED','REJECTED','REFUNDED') DEFAULT 'REQUESTED',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `return_requests_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `return_requests`
--

LOCK TABLES `return_requests` WRITE;
/*!40000 ALTER TABLE `return_requests` DISABLE KEYS */;
/*!40000 ALTER TABLE `return_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `product_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `rating` tinyint NOT NULL,
  `title` varchar(150) DEFAULT NULL,
  `body` text,
  `is_deleted` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (1,5,1,5,NULL,'Good Looking Watch',0,'2025-12-05 19:02:33'),(2,5,1,3,NULL,'Average Quality',0,'2025-12-05 19:04:08');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shops`
--

DROP TABLE IF EXISTS `shops`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shops` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `owner_user_id` bigint NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text,
  `address` text,
  `is_approved` tinyint(1) DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `owner_user_id` (`owner_user_id`),
  CONSTRAINT `shops_ibfk_1` FOREIGN KEY (`owner_user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shops`
--

LOCK TABLES `shops` WRITE;
/*!40000 ALTER TABLE `shops` DISABLE KEYS */;
INSERT INTO `shops` VALUES (1,2,'Mega Electronics Store','Premium electronics','123 Market Street, City',0,1,'2025-12-04 11:39:54'),(2,2,'NextGen Gadgets','Latest gadgets, accessories and home electronics.','44 Tech Park Road, Hyderabad',0,1,'2025-12-04 11:44:25'),(3,2,'UrbanMen Outfitters','Contemporary menswear — casuals, formal & accessories.','12 Fashion Street, Mumbai',0,1,'2025-12-04 11:45:14'),(4,2,'Gentleman\'s Corner','Premium suits, shoes and mens grooming essentials.','8 Elite Avenue, New Delhi',0,1,'2025-12-04 11:45:29'),(5,2,'SheStyle Boutique','Trendy women\'s wear, dresses and accessories.','21 Rose Lane, Bengaluru',0,1,'2025-12-04 11:45:43'),(6,2,'Femme Atelier','Designer womenswear, curated collections and essentials.','5 Magnolia Street, Pune',0,1,'2025-12-04 11:45:58'),(7,2,'Glow & Glam Cosmetics','Makeup, skincare and beauty essentials.','77 Beauty Plaza, Chennai',0,1,'2025-12-04 11:46:14'),(8,2,'Vanity House','Professional makeup brands and beauty tools.','9 Avenue Road, Kolkata',0,1,'2025-12-04 11:46:29');
/*!40000 ALTER TABLE `shops` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('CUSTOMER','SHOPKEEPER','ADMIN') NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `phone` varchar(12) DEFAULT NULL,
  `account_status` enum('ACTIVE','SUSPENDED','PENDING') DEFAULT 'ACTIVE',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'anshul','anshuul@gmail.com','$2a$10$6eEUThd.IRxaxW1y.IWUDu7FEJ5Mhti4ToTPl2n2Gq/nYZDKuXWYq','CUSTOMER','Anshul','9876543210','ACTIVE','2025-12-05 08:55:21'),(2,'vanshika_shop','vanshika.shop@gmail.com','$2a$10$VIyIhRLW.95lQ2kONiv.iOjWy1vT7SPM99d4wmyv7WqerelN3XpgC','SHOPKEEPER','Vanshika Sharma','9899001122','ACTIVE','2025-12-05 08:55:45'),(3,'snigdha','snigdha@gmail.com','$2a$10$sZlwvwSuYBn3kSm4dsmzw.zBJm.DXsvx9lgVyoIihe5oI/gMlRllK','CUSTOMER','Snigdha Verma','9810012233','ACTIVE','2025-12-05 08:56:01'),(4,'rahul','rahul@gmail.com','$2a$10$pJepKDEJXkn167fYMANrSev.1gUitU3t/t7aOoTjsu5KX82mar9ES','SHOPKEEPER','Rahul Singh','9876501122','ACTIVE','2025-12-05 08:56:13'),(5,'priya','priya@gmail.com','$2a$10$LmY.s.aO9qdbCjGJb2OVzep1mfzlOixpv9IohtIETZomF3dEsxqzS','CUSTOMER','Priya Mehra','9818897722','ACTIVE','2025-12-05 08:56:29'),(6,'admin','admin@gmail.com','$2a$10$qaOWEHgbfmZqsPZNxxAcqOGXXgcu4gcARk4qLcriZLvY./132.AO.','ADMIN','Admin','9999999999','ACTIVE','2025-12-05 08:56:42');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wishlist_items`
--

DROP TABLE IF EXISTS `wishlist_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wishlist_items` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `added_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`,`product_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `wishlist_items_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `wishlist_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wishlist_items`
--

LOCK TABLES `wishlist_items` WRITE;
/*!40000 ALTER TABLE `wishlist_items` DISABLE KEYS */;
INSERT INTO `wishlist_items` VALUES (3,1,5,'2025-12-06 04:59:24');
/*!40000 ALTER TABLE `wishlist_items` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-06 19:49:02
