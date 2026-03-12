-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: supermarket_db
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `bill_items`
--

DROP TABLE IF EXISTS `bill_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bill_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `bill_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `subtotal` double DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bill_id` (`bill_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `bill_items_ibfk_1` FOREIGN KEY (`bill_id`) REFERENCES `bills` (`id`),
  CONSTRAINT `bill_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bill_items`
--

LOCK TABLES `bill_items` WRITE;
/*!40000 ALTER TABLE `bill_items` DISABLE KEYS */;
INSERT INTO `bill_items` VALUES (1,1,1,1,50),(2,2,1,1,50),(3,2,2,1,40),(4,3,2,1,40),(5,4,1,1,50),(6,4,2,1,40),(7,5,1,1,50),(8,6,1,1,50),(9,7,1,1,50),(10,8,1,3,150),(11,8,1,3,150),(12,8,2,1,40),(13,9,1,1,50),(14,9,2,1,40),(15,10,1,1,50),(16,11,1,1,50),(17,12,1,1,50),(18,12,2,1,40),(19,13,1,1,50),(20,13,2,1,40),(21,14,1,1,50),(22,14,2,1,40),(23,15,1,1,50),(24,16,1,2,100),(25,17,1,2,100),(26,17,3,2,240),(27,18,1,2,100),(28,18,2,2,80),(29,19,1,2,100),(30,20,1,2,100),(31,21,1,1,50),(32,22,1,2,100),(34,24,1,1,50),(35,24,3,1,120),(36,25,1,2,100),(37,25,2,1,40),(38,26,1,1,50),(39,27,2,1,40),(40,28,1,2,100),(41,28,3,1,120),(44,29,1,3,1650),(45,29,2,3,120),(46,29,3,6,720),(47,30,1,2,1100),(48,30,2,2,80),(49,30,3,1,120);
/*!40000 ALTER TABLE `bill_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bills`
--

DROP TABLE IF EXISTS `bills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bills` (
  `id` int NOT NULL AUTO_INCREMENT,
  `total_amount` double DEFAULT NULL,
  `generated_by` int DEFAULT NULL,
  `bill_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `generated_by` (`generated_by`),
  CONSTRAINT `bills_ibfk_1` FOREIGN KEY (`generated_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bills`
--

LOCK TABLES `bills` WRITE;
/*!40000 ALTER TABLE `bills` DISABLE KEYS */;
INSERT INTO `bills` VALUES (1,50,2,'2026-02-14 14:45:29'),(2,90,2,'2026-02-14 15:33:02'),(3,40,2,'2026-02-14 15:33:45'),(4,90,2,'2026-02-14 15:50:07'),(5,50,2,'2026-02-14 15:58:35'),(6,50,2,'2026-02-14 16:00:44'),(7,50,2,'2026-02-14 16:01:23'),(8,340,2,'2026-02-14 16:13:20'),(9,90,2,'2026-02-14 16:26:49'),(10,50,2,'2026-02-14 16:27:30'),(11,50,2,'2026-02-14 16:28:37'),(12,90,2,'2026-02-14 16:34:13'),(13,90,2,'2026-02-14 16:36:09'),(14,90,2,'2026-02-15 10:05:40'),(15,50,2,'2026-02-15 10:09:55'),(16,100,2,'2026-02-15 10:51:32'),(17,340,2,'2026-02-15 11:34:56'),(18,180,2,'2026-02-15 12:02:08'),(19,100,2,'2026-02-15 12:39:52'),(20,100,2,'2026-02-15 12:55:18'),(21,50,2,'2026-02-15 12:56:49'),(22,100,7,'2026-02-15 13:05:00'),(23,300,3,'2026-02-15 13:44:16'),(24,170,2,'2026-02-15 14:14:08'),(25,140,3,'2026-02-15 14:17:57'),(26,50,2,'2026-02-18 10:02:38'),(27,40,2,'2026-02-18 10:52:29'),(28,400,3,'2026-02-18 11:41:58'),(29,2490,2,'2026-02-18 14:26:36'),(30,1300,2,'2026-03-12 08:59:40');
/*!40000 ALTER TABLE `bills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `price` double DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Rice',550,100),(2,'Sugar',40,140),(3,'Oil',120,78);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `role` enum('ADMIN','EMPLOYEE') NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','admin','ADMIN','2026-02-14 14:40:45'),(2,'emp1','1234','EMPLOYEE','2026-02-14 14:44:18'),(3,'emp2','1234','EMPLOYEE','2026-02-14 15:37:05'),(7,'emp3','1234','EMPLOYEE','2026-02-15 13:03:57'),(9,'ddc','eed','EMPLOYEE','2026-02-18 14:25:36');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-12 16:56:55
