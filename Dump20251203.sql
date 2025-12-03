-- MySQL dump 10.13  Distrib 8.0.43, for macos15 (arm64)
--
-- Host: localhost    Database: vijayawada_traffic
-- ------------------------------------------------------
-- Server version	9.4.0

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
-- Table structure for table `accidents`
--

DROP TABLE IF EXISTS `accidents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accidents` (
  `accident_id` varchar(10) NOT NULL,
  `location` varchar(50) DEFAULT NULL,
  `accident_date_time` datetime DEFAULT NULL,
  `severity` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`accident_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accidents`
--

LOCK TABLES `accidents` WRITE;
/*!40000 ALTER TABLE `accidents` DISABLE KEYS */;
INSERT INTO `accidents` VALUES ('A1','Autonagar','2025-06-01 09:05:00','medium'),('A2','Ramavarappadu','2025-06-01 18:00:00','high'),('A3','Benz Circle','2025-06-02 08:50:00','low'),('A4','Autonagar','2025-06-02 19:10:00','high'),('A5','Governorpet','2025-06-03 08:45:00','medium'),('A6','Ramavarappadu','2025-06-03 17:40:00','high');
/*!40000 ALTER TABLE `accidents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `road_info`
--

DROP TABLE IF EXISTS `road_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `road_info` (
  `location` varchar(50) NOT NULL,
  `road_type` varchar(50) DEFAULT NULL,
  `lanes_count` int DEFAULT NULL,
  PRIMARY KEY (`location`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `road_info`
--

LOCK TABLES `road_info` WRITE;
/*!40000 ALTER TABLE `road_info` DISABLE KEYS */;
INSERT INTO `road_info` VALUES ('Autonagar','Urban',3),('Benz Circle','Urban',4),('Gandhi Hill','Urban',2),('Governorpet','Urban',3),('M G Road','Urban',2),('Ramavarappadu','National Highway',6);
/*!40000 ALTER TABLE `road_info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `signals`
--

DROP TABLE IF EXISTS `signals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `signals` (
  `signal_id` varchar(10) NOT NULL,
  `location` varchar(50) DEFAULT NULL,
  `green_time` int DEFAULT NULL,
  `red_time` int DEFAULT NULL,
  `yellow_time` int DEFAULT NULL,
  PRIMARY KEY (`signal_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `signals`
--

LOCK TABLES `signals` WRITE;
/*!40000 ALTER TABLE `signals` DISABLE KEYS */;
INSERT INTO `signals` VALUES ('S1','Benz Circle',45,90,5),('S2','Autonagar',30,60,5),('S3','Ramavarappadu',40,120,5),('S4','M G Road',50,70,5),('S5','Gandhi Hill',60,40,5),('S6','Governorpet',35,65,5);
/*!40000 ALTER TABLE `signals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `traffic_data`
--

DROP TABLE IF EXISTS `traffic_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `traffic_data` (
  `id` int NOT NULL,
  `location` varchar(50) DEFAULT NULL,
  `date_time` datetime DEFAULT NULL,
  `vehicle_count` int DEFAULT NULL,
  `avg_speed` float DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `traffic_data`
--

LOCK TABLES `traffic_data` WRITE;
/*!40000 ALTER TABLE `traffic_data` DISABLE KEYS */;
INSERT INTO `traffic_data` VALUES (1,'Benz Circle','2025-06-01 08:15:00',380,14.5),(2,'Benz Circle','2025-06-01 09:00:00',420,12.2),(3,'Autonagar','2025-06-01 08:30:00',210,22),(4,'Ramavarappadu','2025-06-01 17:45:00',560,10.1),(5,'M G Road','2025-06-01 12:00:00',180,28.5),(6,'Gandhi Hill','2025-06-01 07:50:00',150,30),(7,'Benz Circle','2025-06-01 18:10:00',490,11.3),(8,'Autonagar','2025-06-01 19:05:00',300,18.4),(9,'Ramavarappadu','2025-06-02 08:20:00',530,9.5),(10,'Benz Circle','2025-06-02 08:45:00',410,13),(11,'M G Road','2025-06-02 18:30:00',220,25),(12,'Governorpet','2025-06-02 09:15:00',260,20),(13,'Autonagar','2025-06-02 08:10:00',240,21.2),(14,'Ramavarappadu','2025-06-02 17:50:00',580,9.2),(15,'Gandhi Hill','2025-06-02 18:05:00',190,27),(16,'Governorpet','2025-06-03 08:40:00',300,19),(17,'Benz Circle','2025-06-03 09:10:00',435,12.5),(18,'M G Road','2025-06-03 08:55:00',200,26),(19,'Autonagar','2025-06-03 17:30:00',320,17.8),(20,'Ramavarappadu','2025-06-03 19:00:00',450,11);
/*!40000 ALTER TABLE `traffic_data` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-03 12:58:11
