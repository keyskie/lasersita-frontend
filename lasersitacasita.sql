-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: lasersitacasita
-- ------------------------------------------------------
-- Server version	8.0.42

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
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admins` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES (1,'admin','admin123'),(2,'kian','kian123');
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bookings`
--

DROP TABLE IF EXISTS `bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bookings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `guestName` varchar(255) NOT NULL,
  `guestEmail` varchar(255) NOT NULL,
  `checkInDate` datetime NOT NULL,
  `checkOutDate` datetime NOT NULL,
  `numberOfGuests` int NOT NULL,
  `status` enum('pending','confirmed','cancelled') DEFAULT 'pending',
  `createdAt` datetime DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `roomId` int DEFAULT NULL,
  `userId` int DEFAULT NULL,
  `paymentStatus` enum('pending','paid','failed') NOT NULL DEFAULT 'pending',
  PRIMARY KEY (`id`),
  KEY `fk_room` (`roomId`),
  KEY `fk_user_booking` (`userId`),
  CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`roomId`) REFERENCES `rooms` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_room` FOREIGN KEY (`roomId`) REFERENCES `rooms` (`id`),
  CONSTRAINT `fk_user_booking` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bookings`
--

LOCK TABLES `bookings` WRITE;
/*!40000 ALTER TABLE `bookings` DISABLE KEYS */;
INSERT INTO `bookings` VALUES (33,'keys','kian111@gmail.com','2025-09-16 14:35:00','2025-09-17 14:35:00',1,'pending','2025-09-15 14:35:20','2025-09-15 14:35:20',15,13,'pending'),(34,'kian andrei','kian@gmail.com','2025-09-16 20:22:00','2025-09-17 20:22:00',1,'pending','2025-09-15 20:22:18','2025-09-15 20:22:18',15,NULL,'pending'),(35,'kian andrei','kian@gmail.com','2025-09-17 10:15:00','2025-09-18 10:15:00',12,'pending','2025-09-16 10:16:22','2025-09-16 10:16:22',16,NULL,'pending'),(37,'kian','kian@gmail.com','2025-09-17 11:10:00','2025-09-18 11:10:00',3,'pending','2025-09-16 11:10:37','2025-09-16 11:10:37',15,NULL,'pending'),(38,'kian','kian@gmail.com','2025-09-17 11:35:00','2025-09-18 11:35:00',1,'pending','2025-09-16 11:35:38','2025-09-16 11:35:38',15,NULL,'pending'),(39,'aaa','porteskian2@gmail.com','2025-09-23 21:55:00','2025-09-24 21:55:00',1,'pending','2025-09-22 21:55:44','2025-09-22 21:55:44',16,NULL,'pending'),(40,'kian andrei','kian@gmail.com','2025-09-23 22:32:00','2025-09-24 22:32:00',3,'pending','2025-09-22 22:33:10','2025-09-22 22:33:10',15,NULL,'pending'),(41,'kian andrei','porteskian2@gmail.com','2025-09-24 09:18:00','2025-09-25 09:18:00',3,'pending','2025-09-23 09:18:22','2025-09-23 09:18:22',19,NULL,'pending'),(42,'kian andrei','porteskian2@gmail.com','2025-09-24 09:22:00','2025-09-25 09:22:00',1,'pending','2025-09-23 09:22:07','2025-09-23 09:22:07',20,NULL,'pending'),(43,'kian andrei','kian111@gmail.com','2025-09-24 10:02:00','2025-09-25 10:02:00',2,'pending','2025-09-23 10:02:49','2025-09-23 10:02:49',25,NULL,'pending'),(44,'kian andrei','porteskian2@gmail.com','2025-09-24 10:20:00','2025-09-25 10:20:00',1,'pending','2025-09-23 10:20:17','2025-09-23 10:20:17',25,NULL,'pending'),(45,'kian andrei','porteskian2@gmail.com','2025-09-24 10:21:00','2025-09-25 10:21:00',1,'pending','2025-09-23 10:22:03','2025-09-23 10:22:03',25,NULL,'pending'),(46,'kian andrei','kian@gmail.com','2025-09-24 10:43:00','2025-09-25 10:43:00',1,'pending','2025-09-23 10:43:59','2025-09-23 10:43:59',20,NULL,'pending'),(47,'kian andrei','porteskian2@gmail.com','2025-09-24 10:45:00','2025-09-25 10:45:00',1,'pending','2025-09-23 10:45:14','2025-09-23 10:45:14',19,NULL,'pending');
/*!40000 ALTER TABLE `bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `login_history`
--

DROP TABLE IF EXISTS `login_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `login_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `userId` int NOT NULL,
  `loginAt` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `userId` (`userId`),
  CONSTRAINT `login_history_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `login_history`
--

LOCK TABLES `login_history` WRITE;
/*!40000 ALTER TABLE `login_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `login_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `menu_item_id` int NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `menu_item_id` (`menu_item_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`menu_item_id`) REFERENCES `restaurantmenu` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (2,2,3,1),(3,3,3,1),(4,3,4,1),(5,3,14,1),(6,4,4,1);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `room_number` varchar(20) NOT NULL,
  `guest_name` varchar(255) NOT NULL,
  `payment_method` varchar(50) DEFAULT 'Cash',
  `total_price` decimal(10,2) DEFAULT '0.00',
  `status` enum('pending','completed','cancelled') DEFAULT 'pending',
  `order_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (2,'5','user','Cash',450.00,'pending','2025-06-14 00:50:42'),(3,'3','user','Cash',1220.00,'pending','2025-06-14 00:52:46'),(4,'4','kian','Cash',350.00,'pending','2025-09-14 10:10:33');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `bookingId` int NOT NULL,
  `bookingType` enum('room','waterspa') NOT NULL,
  `paymentMethod` varchar(50) NOT NULL,
  `transactionId` varchar(100) DEFAULT NULL,
  `proofUrl` varchar(255) DEFAULT NULL,
  `paymentStatus` enum('Unpaid','Pending Verification','Paid','Rejected') DEFAULT 'Pending Verification',
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `bookingId` (`bookingId`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,46,'room','Pay on Arrival',NULL,NULL,'Unpaid','2025-09-23 02:44:04'),(2,47,'room','Pay on Arrival',NULL,NULL,'Unpaid','2025-09-23 02:45:17'),(3,14,'room','Pay on Arrival',NULL,NULL,'Unpaid','2025-09-23 03:11:47'),(4,15,'waterspa','Pay on Arrival',NULL,NULL,'Unpaid','2025-09-23 03:31:13');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `restaurantmenu`
--

DROP TABLE IF EXISTS `restaurantmenu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `restaurantmenu` (
  `id` int NOT NULL AUTO_INCREMENT,
  `dish_name` varchar(255) NOT NULL,
  `description` text,
  `price` decimal(10,2) NOT NULL,
  `availability` tinyint(1) DEFAULT '1',
  `image_urls` text,
  `createdAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `category` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `restaurantmenu`
--

LOCK TABLES `restaurantmenu` WRITE;
/*!40000 ALTER TABLE `restaurantmenu` DISABLE KEYS */;
INSERT INTO `restaurantmenu` VALUES (3,'Chicken Inasal','classic Filipino grilled chicken, flavorful and juicy. Perfect for a quick, tasty meal!',450.00,0,'/uploads/image-1758722185414-962918873.webp','2025-06-06 10:59:20','2025-09-24 21:56:25','Chicken'),(4,'Garlicky Shrimp in Salted Egg','crispy shrimp tossed in rich, creamy salted egg sauce with a hint of garlic. A savory seafood favorite!',350.00,1,'/uploads/image-1758721753866-203266124.jpeg','2025-06-06 11:18:48','2025-09-24 21:49:13','Seafood'),(14,'Sweet And Sour Fish','crispy fish fillet coated in a tangy-sweet sauce with bell peppers and pineapple. A delicious balance of flavors!',420.00,1,'/uploads/image-1758722622511-202450326.jpg','2025-06-06 12:19:35','2025-09-24 22:03:42','Seafood'),(23,'Sisig','hahahaha',222.00,1,'/uploads/image-1758721620070-238485536.jpg','2025-09-24 21:47:00','2025-09-24 21:47:00','Pork'),(24,'Tuna Sisig','hahahahah',222.00,1,'/uploads/image-1758722398250-249661900.jpg','2025-09-24 21:59:58','2025-09-24 21:59:58','Seafood'),(25,'Humbang Pata','hahaha',300.00,1,'/uploads/image-1758722442204-508058744.jpg','2025-09-24 22:00:42','2025-09-24 22:00:42','Pork'),(26,'Chicken Wings','hahaha',222.00,1,'/uploads/image-1758722499815-192119426.jpg','2025-09-24 22:01:39','2025-09-24 22:01:39','Chicken'),(27,'Porkbelly','hahaha',299.98,1,'/uploads/image-1758722559303-411365968.jpg','2025-09-24 22:02:39','2025-09-24 22:02:39','Pork');
/*!40000 ALTER TABLE `restaurantmenu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room_service_orders`
--

DROP TABLE IF EXISTS `room_service_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room_service_orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `userId` int NOT NULL,
  `itemId` int NOT NULL,
  `quantity` int NOT NULL,
  `instructions` text,
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `guestName` varchar(255) NOT NULL DEFAULT 'Unknown',
  `roomNumber` varchar(50) NOT NULL DEFAULT '0',
  `paymentMethod` varchar(50) NOT NULL DEFAULT 'Cash',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room_service_orders`
--

LOCK TABLES `room_service_orders` WRITE;
/*!40000 ALTER TABLE `room_service_orders` DISABLE KEYS */;
INSERT INTO `room_service_orders` VALUES (1,1,123,1,'qqq','2025-06-13 02:13:49','Unknown','0','Cash'),(2,1,123,1,NULL,'2025-06-13 04:53:45','Unknown','0','Cash'),(3,1,123,1,NULL,'2025-06-13 10:17:28','Unknown','0','Cash'),(4,1,123,1,NULL,'2025-06-13 10:29:52','Unknown','0','Cash');
/*!40000 ALTER TABLE `room_service_orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rooms`
--

DROP TABLE IF EXISTS `rooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rooms` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` text,
  `image_urls` text,
  `price` decimal(10,2) NOT NULL,
  `capacity` int DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `availability` tinyint(1) DEFAULT '1',
  `amenities` text,
  `stock` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rooms`
--

LOCK TABLES `rooms` WRITE;
/*!40000 ALTER TABLE `rooms` DISABLE KEYS */;
INSERT INTO `rooms` VALUES (15,'Premier Room w/ Balcony','Enjoy a spacious 52 sq.m. room featuring 2 double beds, air-conditioning, and TV. Stay connected with WiFi just outside the room. Relax in your private bath with shower, towels, and basic toiletries. Complimentary bottled water provided. Step out onto your balcony and take in the stunning mountain view.','[\"http://localhost:3001/uploads/images-1757845163903-216797929.png\"]',4680.00,3,'2025-05-28 17:30:06','2025-09-16 10:28:03',1,'Toiletries, Free Wi-Fi, Air Condition, Body Wash, Beach',2),(16,'Dorm Casitas','Ideal for group stays with bed sharing only. This spacious dorm features 8 queen-sized beds, air-conditioning, and TV for your comfort. Includes a private toilet and bath with shower, towels, and basic toiletries. Complimentary bottled water is provided.','[\"http://localhost:3001/uploads/images-1757845405796-191913638.png\"]',9000.00,12,'2025-05-28 17:33:21','2025-09-14 18:23:25',1,'Beach, Air Condition, Body Wash, Toiletries, Swimming Pool',2),(17,'Garden Casitas','Room with 2 double beds, air-conditioning, and TV. Bathroom is shared/common. Complimentary bottled water included.','[\"http://localhost:3001/uploads/images-1757845250979-629638950.png\"]',2340.00,2,'2025-05-28 17:36:13','2025-09-14 18:20:50',1,'Air Condition, Body Wash, Shampoo, Toiletries',2),(18,'Garden Casitas (Bunk Beds)','Cozy room featuring 2 bunk beds, air-conditioning, and TV. Bathroom is shared/common. Complimentary bottled water provided.','[\"http://localhost:3001/uploads/images-1757845471497-472417519.png\"]',3420.00,4,'2025-05-28 17:39:38','2025-09-14 18:24:31',1,'Air Condition, Toiletries, Body Wash',2),(19,'Campsite Casitas','Room with 3 single beds in a non-air-conditioned (fan) room. Shared toilet and bath with basic toiletries provided. Complimentary bottled water included. Enjoy a relaxing mountain view.','[\"http://localhost:3001/uploads/images-1757845438352-347866316.png\"]',1800.00,3,'2025-05-28 17:42:12','2025-09-14 18:23:58',1,'Shampoo, Body Wash, Toiletries',1),(20,'Spa Casitas','Cozy room with 1 twin bed in a non-air-conditioned (fan) setting. Shared toilet and bath with basic toiletries included. Enjoy welcome cocktail drinks with pica-pica and breakfast for two. Relax with a massage for two and unlimited access to the jacuzzi, sauna room, outdoor hydro massage pool, and Olympic-size swimming pool.','[\"http://localhost:3001/uploads/images-1757845338306-839585866.png\"]',3500.00,2,'2025-05-28 17:43:48','2025-09-14 18:22:18',1,'Toiletries, Body Wash, Swimming Pool, Restaurant Nearby',1),(25,'Deluxe Room','Spacious 52 sq.m. room with 2 double beds, air-conditioning, and TV. Private bath with shower, towels, and basic toiletries included. Wifi available just outside the room. Enjoy complimentary bottled water and a beautiful sea or river view.','[\"http://localhost:3001/uploads/images-1757845102103-552079041.png\"]',3420.00,2,'2025-09-14 18:18:22','2025-09-14 18:18:22',1,'Air Condition, Shampoo, Body Wash, Swimming Pool, Beach, Free Wi-Fi, Toiletries',0);
/*!40000 ALTER TABLE `rooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stocks`
--

DROP TABLE IF EXISTS `stocks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stocks` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_name` varchar(100) NOT NULL,
  `quantity` int NOT NULL DEFAULT '0',
  `price` decimal(10,2) NOT NULL,
  `availability` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stocks`
--

LOCK TABLES `stocks` WRITE;
/*!40000 ALTER TABLE `stocks` DISABLE KEYS */;
/*!40000 ALTER TABLE `stocks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `consentGiven` tinyint(1) NOT NULL DEFAULT '0',
  `consentTimestamp` datetime DEFAULT NULL,
  `passwordHash` varchar(255) NOT NULL,
  `role` enum('admin','guest') DEFAULT 'guest',
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (11,'Kian Portes','2025-09-09 00:01:37','2025-09-09 00:01:37',1,'2025-09-09 00:01:37','$2b$10$iRkH3/y8uTSb5VV93MbHGO/b0sshmrBHSPh2WewhMRPVUpfts1/xe','guest'),(12,'keyskie','2025-09-09 00:30:03','2025-09-09 00:30:03',1,'2025-09-09 00:30:03','$2b$10$38YLL1yuwrjXiJZ3hNNjN.4RC.1OKDqazM5AzRl3xZ.FbOGoD8BSm','guest'),(13,'keys','2025-09-09 13:57:14','2025-09-09 13:57:14',1,'2025-09-09 13:57:14','$2b$10$yYDAs3aitFxsclRJkAM57.Q2DnTByosskk1E.oNKocoUWiAnB9aiK','guest'),(14,'kian11','2025-09-13 20:22:31','2025-09-13 20:22:31',1,'2025-09-13 20:22:31','$2b$10$ojWv.5oZixlN5.PrqbauJeeCxhhelX4IZAa.3a/Zgc/tRqMfLfMLq','guest'),(15,'kian21','2025-09-15 17:18:29','2025-09-15 17:18:29',1,'2025-09-15 17:18:29','$2b$10$61QBfTpGXSCrQ0qMhrmhJ.ekNkvH/pvS/75op86wlulyKuMGzyq4.','guest');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `waterspa`
--

DROP TABLE IF EXISTS `waterspa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `waterspa` (
  `id` int NOT NULL AUTO_INCREMENT,
  `service_name` varchar(255) NOT NULL,
  `description` text,
  `price` decimal(10,2) NOT NULL,
  `image_url` text,
  `createdAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `availability` tinyint(1) DEFAULT '1',
  `stock` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `waterspa`
--

LOCK TABLES `waterspa` WRITE;
/*!40000 ALTER TABLE `waterspa` DISABLE KEYS */;
INSERT INTO `waterspa` VALUES (7,'Signature Massage','a personalized blend of massage techniques tailored to your needs, designed to relieve stress, soothe muscles, and restore balance.',1000.00,'image-1757930699388-73748595.jpg','2025-06-06 14:40:42','2025-09-23 11:11:46',1,3),(8,'Aromatherapy Massage','a relaxing massage using essential oils to calm the mind, ease tension, and uplift your mood through soothing scents and gentle strokes.',1200.00,'image-1757930718811-741934629.jpg','2025-06-06 14:41:34','2025-09-22 22:38:29',1,4),(9,'Traditional Hilot','an ancient Filipino healing massage that uses deep strokes and herbal oils to relieve tension, balance energy, and promote wellness.',998.00,'image-1757930750690-108579720.jpg','2025-06-06 14:42:18','2025-09-23 11:31:11',1,4),(10,'ventosa w/massage','a combination of relaxing massage and traditional cupping therapy to relieve muscle tension, improve circulation, and detoxify the body.',1200.00,'image-1757930775396-170080966.jpg','2025-06-06 14:43:09','2025-09-16 11:27:17',1,4),(11,'Hot Stone Massage','a soothing therapy using warm stones and gentle strokes to melt away muscle tension, improve circulation, and promote deep relaxation.',1200.00,'image-1757930814038-47963528.jpg','2025-06-06 14:43:41','2025-09-15 18:06:54',1,5),(12,'Half body Massage','focused massage on the upper or lower body to relieve tension and stress in targeted areas. Quick, relaxing, and revitalizing.',450.00,'image-1757930825144-722943499.jpg','2025-06-06 14:48:28','2025-09-15 18:07:05',1,5);
/*!40000 ALTER TABLE `waterspa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `waterspa_bookings`
--

DROP TABLE IF EXISTS `waterspa_bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `waterspa_bookings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `guestName` varchar(255) NOT NULL,
  `guestEmail` varchar(255) NOT NULL,
  `bookingDate` datetime NOT NULL,
  `numberOfGuests` int NOT NULL,
  `status` enum('pending','confirmed','cancelled') DEFAULT 'pending',
  `createdAt` datetime DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `userId` int DEFAULT NULL,
  `serviceId` int DEFAULT NULL,
  `paymentStatus` enum('pending','paid','failed') DEFAULT 'pending',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `waterspa_bookings`
--

LOCK TABLES `waterspa_bookings` WRITE;
/*!40000 ALTER TABLE `waterspa_bookings` DISABLE KEYS */;
INSERT INTO `waterspa_bookings` VALUES (1,'kian','kian@gmail.com','2025-06-19 19:28:00',1,'pending','2025-06-09 19:28:54','2025-06-09 19:28:54',NULL,NULL,'pending'),(3,'qqqee','kian@gmail.com','2025-06-19 20:32:00',1,'pending','2025-06-09 20:32:39','2025-06-09 20:32:39',NULL,NULL,'pending'),(4,'aaa','kian@gmail.com','2025-06-19 21:11:00',1,'pending','2025-06-09 21:11:40','2025-06-09 21:11:40',NULL,NULL,'pending'),(5,'kian andrei','kian@gmail.com','2025-06-20 09:09:00',1,'pending','2025-06-10 09:09:24','2025-06-10 09:09:24',NULL,NULL,'pending'),(6,'aaa','portesk1ian2@gmail.com','2025-06-19 13:52:00',1,'pending','2025-06-10 13:53:01','2025-06-10 13:53:01',NULL,NULL,'pending'),(7,'user','kian@gmail.com','2025-06-13 11:24:00',1,'pending','2025-06-12 11:24:16','2025-06-12 11:24:16',NULL,NULL,'pending'),(8,'kian andrei','kian@gmail.com','2025-09-16 13:37:00',1,'pending','2025-09-14 13:37:31','2025-09-14 13:37:31',NULL,13,'pending'),(9,'kian andrei','kian@gmail.com','2025-09-16 13:37:00',1,'pending','2025-09-14 13:37:36','2025-09-14 13:37:36',NULL,13,'pending'),(10,'kian andrei','porteskian2@gmail.com','2025-09-18 13:48:00',1,'pending','2025-09-14 13:48:17','2025-09-14 13:48:17',NULL,15,'pending'),(11,'kian','kian@gmail.com','2025-09-17 22:05:00',1,'pending','2025-09-15 22:06:02','2025-09-15 22:06:02',NULL,7,'pending'),(12,'kian','kian@gmail.com','2025-09-17 11:27:00',1,'pending','2025-09-16 11:27:17','2025-09-16 11:27:17',NULL,10,'pending'),(13,'kian andrei','porteskian2@gmail.com','2025-09-25 22:38:00',1,'pending','2025-09-22 22:38:29','2025-09-22 22:38:29',NULL,8,'pending'),(14,'kian andrei','porteskian2@gmail.com','2025-09-24 11:11:00',1,'pending','2025-09-23 11:11:46','2025-09-23 11:11:46',NULL,7,'pending'),(15,'kian andrei','kian@gmail.com','2025-09-24 11:31:00',1,'pending','2025-09-23 11:31:11','2025-09-23 11:31:11',NULL,9,'pending');
/*!40000 ALTER TABLE `waterspa_bookings` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-10 17:26:24
