-- MySQL dump 10.13  Distrib 26.7.0, for Win64 (x86_64)
--
-- Host: localhost    Database: cottonwood_creek
-- ------------------------------------------------------
-- Server version	26.7.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '50496fbb-a234-11f1-8c70-8cec4bff7fac:1-101';

--
-- Table structure for table `amenity`
--

DROP TABLE IF EXISTS `amenity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `amenity` (
  `amenity_id` int NOT NULL AUTO_INCREMENT,
  `amenity_name` varchar(100) NOT NULL,
  `category` varchar(50) NOT NULL,
  PRIMARY KEY (`amenity_id`),
  UNIQUE KEY `amenity_name` (`amenity_name`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `amenity`
--

LOCK TABLES `amenity` WRITE;
/*!40000 ALTER TABLE `amenity` DISABLE KEYS */;
INSERT INTO `amenity` VALUES (1,'50A Electric Hookup','Hookup'),(2,'30A Electric Hookup','Hookup'),(3,'Water Hookup','Hookup'),(4,'Sewer Hookup','Hookup'),(5,'Fire Pit','Site Feature'),(6,'Covered Picnic Shelter','Day-Use Feature'),(7,'Creek Access Trail','Access');
/*!40000 ALTER TABLE `amenity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `camper`
--

DROP TABLE IF EXISTS `camper`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `camper` (
  `camper_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(80) NOT NULL,
  `last_name` varchar(80) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(25) NOT NULL,
  `emergency_contact` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`camper_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `camper`
--

LOCK TABLES `camper` WRITE;
/*!40000 ALTER TABLE `camper` DISABLE KEYS */;
INSERT INTO `camper` VALUES (1,'Hannah','Miller','hannah.miller84@gmail.com','801-555-0211','David Miller - 801-555-0212'),(2,'Carlos','Reyes','carlos.reyes.ut@outlook.com','801-555-0233','Sofia Reyes - 801-555-0234'),(3,'Megan','Brooks','megan.brooks90@icloud.com','385-555-0255','Tom Brooks - 385-555-0256'),(4,'Noah','Patel','noah.patel.work@yahoo.com','801-555-0277','Priya Patel - 801-555-0278'),(5,'Claire','Bennett','claire.bennett79@proton.me','435-555-0299','Mark Bennett - 435-555-0300'),(6,'Yared','Nevarez','yared.nevarez88@gmail.com','801-419-7721','Kyle Parker - 801-520-9134'),(7,'Kyle','Parker','kyle.parker.dev@outlook.com','801-520-9134','Yared Nevarez - 801-419-7721'),(8,'Gregory','Mortensen','greg.mortensen@icloud.com','801-682-3390','Hannah Mortensen - 801-682-4412'),(9,'Hannah','Mortensen','hannah.mortensen@yahoo.com','801-682-4412','Gregory Mortensen - 801-682-3390'),(10,'Devon','Carter','devon.carter94@gmail.com','385-290-1184','Lauren Carter - 385-290-1185'),(11,'Maya','Lin','mayalin.travels@proton.me','435-771-6023','Kevin Lin - 435-771-6024'),(12,'Caleb','Jensen','caleb.jensen@hotmail.com','801-934-2267','Rachel Jensen - 801-934-2268'),(13,'Rachel','Jensen','rachel.jensen21@gmail.com','801-934-2268','Caleb Jensen - 801-934-2267'),(14,'Sofia','Alvarez','sofia.alvarez.ut@icloud.com','385-612-8840','Mateo Alvarez - 385-612-8841'),(15,'Trevor','Hall','trevor.hall82@yahoo.com','801-309-5519','Ashley Hall - 801-309-5520'),(16,'Naomi','Kim','naomi.kim.work@outlook.com','435-518-9042','Daniel Kim - 435-518-9043'),(17,'Liam','OConnor','liam.oconnor77@gmail.com','801-745-1938','Claire OConnor - 801-745-1939');
/*!40000 ALTER TABLE `camper` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `campground`
--

DROP TABLE IF EXISTS `campground`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `campground` (
  `campground_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(120) NOT NULL,
  `address` varchar(255) NOT NULL,
  `phone` varchar(25) NOT NULL,
  `operating_hours` varchar(100) NOT NULL,
  PRIMARY KEY (`campground_id`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `campground`
--

LOCK TABLES `campground` WRITE;
/*!40000 ALTER TABLE `campground` DISABLE KEYS */;
INSERT INTO `campground` VALUES (1,'Cottonwood Creek North','1420 Cottonwood Canyon Rd, Provo, UT 84604','801-555-0142','Daily 6:00 AM - 10:00 PM'),(2,'Cottonwood Creek South','885 Creekside Overlook Dr, Springville, UT 84663','801-555-0198','Daily 6:00 AM - 10:00 PM');
/*!40000 ALTER TABLE `campground` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `extra_item`
--

DROP TABLE IF EXISTS `extra_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `extra_item` (
  `extra_item_id` int NOT NULL AUTO_INCREMENT,
  `item_name` varchar(100) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`extra_item_id`),
  UNIQUE KEY `item_name` (`item_name`),
  CONSTRAINT `extra_item_chk_1` CHECK ((`unit_price` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `extra_item`
--

LOCK TABLES `extra_item` WRITE;
/*!40000 ALTER TABLE `extra_item` DISABLE KEYS */;
INSERT INTO `extra_item` VALUES (1,'Firewood Bundle',8.00),(2,'Single Kayak Rental (Day)',25.00),(3,'Extra Vehicle Pass',12.00),(4,'Cooler Ice Bag',5.00);
/*!40000 ALTER TABLE `extra_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `facility`
--

DROP TABLE IF EXISTS `facility`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `facility` (
  `facility_id` int NOT NULL AUTO_INCREMENT,
  `campground_id` int NOT NULL,
  `facility_type_id` int NOT NULL,
  `spot_code` varchar(25) NOT NULL,
  `max_capacity` int NOT NULL,
  `max_rv_length_ft` int NOT NULL DEFAULT '0',
  `status` enum('Available','Maintenance','Closed') NOT NULL DEFAULT 'Available',
  PRIMARY KEY (`facility_id`),
  UNIQUE KEY `uq_facility_campground_spot` (`campground_id`,`spot_code`),
  KEY `fk_facility_type` (`facility_type_id`),
  KEY `idx_facility_campground_type` (`campground_id`,`facility_type_id`),
  CONSTRAINT `fk_facility_campground` FOREIGN KEY (`campground_id`) REFERENCES `campground` (`campground_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_facility_type` FOREIGN KEY (`facility_type_id`) REFERENCES `facility_type` (`facility_type_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `facility_chk_1` CHECK ((`max_capacity` > 0)),
  CONSTRAINT `facility_chk_2` CHECK ((`max_rv_length_ft` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `facility`
--

LOCK TABLES `facility` WRITE;
/*!40000 ALTER TABLE `facility` DISABLE KEYS */;
INSERT INTO `facility` VALUES (1,1,1,'T-01',6,0,'Available'),(2,1,1,'T-02',6,0,'Available'),(3,1,2,'RV-01',6,40,'Available'),(4,1,2,'RV-02',8,45,'Available'),(5,1,3,'C-01',5,0,'Available'),(6,1,4,'DU-P1',40,0,'Available'),(7,2,1,'T-10',4,0,'Available'),(8,2,2,'RV-10',6,38,'Maintenance'),(9,2,3,'C-10',6,0,'Available'),(10,2,5,'DU-W1',25,0,'Available'),(11,1,1,'T-03',6,0,'Available'),(12,1,1,'T-04',4,0,'Available'),(13,1,2,'RV-03',6,42,'Available'),(14,1,2,'RV-04',8,50,'Available'),(15,1,3,'C-02',4,0,'Available'),(16,1,4,'DU-P2',50,0,'Available'),(17,1,5,'DU-W2',20,0,'Available'),(18,2,1,'T-11',6,0,'Available'),(19,2,2,'RV-11',8,45,'Available'),(20,2,3,'C-11',5,0,'Available'),(21,2,4,'DU-P3',35,0,'Available'),(22,2,5,'DU-W3',30,0,'Maintenance');
/*!40000 ALTER TABLE `facility` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `facility_amenity`
--

DROP TABLE IF EXISTS `facility_amenity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `facility_amenity` (
  `facility_id` int NOT NULL,
  `amenity_id` int NOT NULL,
  PRIMARY KEY (`facility_id`,`amenity_id`),
  KEY `fk_fa_amenity` (`amenity_id`),
  CONSTRAINT `fk_fa_amenity` FOREIGN KEY (`amenity_id`) REFERENCES `amenity` (`amenity_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_fa_facility` FOREIGN KEY (`facility_id`) REFERENCES `facility` (`facility_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `facility_amenity`
--

LOCK TABLES `facility_amenity` WRITE;
/*!40000 ALTER TABLE `facility_amenity` DISABLE KEYS */;
INSERT INTO `facility_amenity` VALUES (3,1),(4,1),(9,1),(13,1),(14,1),(19,1),(5,2),(8,2),(15,2),(20,2),(3,3),(4,3),(5,3),(8,3),(9,3),(13,3),(14,3),(15,3),(19,3),(20,3),(3,4),(4,4),(13,4),(14,4),(19,4),(1,5),(2,5),(3,5),(4,5),(5,5),(6,5),(7,5),(8,5),(9,5),(11,5),(12,5),(13,5),(14,5),(15,5),(16,5),(18,5),(19,5),(20,5),(21,5),(6,6),(10,6),(16,6),(21,6),(22,6),(1,7),(2,7),(6,7),(7,7),(10,7),(11,7),(14,7),(16,7),(17,7),(18,7),(21,7),(22,7);
/*!40000 ALTER TABLE `facility_amenity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `facility_type`
--

DROP TABLE IF EXISTS `facility_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `facility_type` (
  `facility_type_id` int NOT NULL AUTO_INCREMENT,
  `type_name` varchar(80) NOT NULL,
  `billing_unit` enum('Per Night','Per Day') NOT NULL,
  `base_rate` decimal(10,2) NOT NULL,
  PRIMARY KEY (`facility_type_id`),
  UNIQUE KEY `type_name` (`type_name`),
  CONSTRAINT `facility_type_chk_1` CHECK ((`base_rate` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `facility_type`
--

LOCK TABLES `facility_type` WRITE;
/*!40000 ALTER TABLE `facility_type` DISABLE KEYS */;
INSERT INTO `facility_type` VALUES (1,'Tent Site','Per Night',28.00),(2,'RV Hookup','Per Night',55.00),(3,'Cabin','Per Night',110.00),(4,'Day-Use Pavilion','Per Day',65.00),(5,'Day-Use Waterfront','Per Day',40.00);
/*!40000 ALTER TABLE `facility_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `reservation_id` int NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_method` enum('Credit Card','Debit Card','Cash','Online Transfer') NOT NULL,
  `payment_status` enum('Paid','Pending','Refunded') NOT NULL DEFAULT 'Pending',
  PRIMARY KEY (`payment_id`),
  KEY `idx_payment_reservation` (`reservation_id`,`payment_status`),
  CONSTRAINT `fk_payment_reservation` FOREIGN KEY (`reservation_id`) REFERENCES `reservation` (`reservation_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `payment_chk_1` CHECK ((`amount` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
INSERT INTO `payment` VALUES (1,1,165.00,'2026-07-01','Credit Card','Paid'),(2,2,65.00,'2026-07-12','Debit Card','Paid'),(3,3,330.00,'2026-07-20','Online Transfer','Paid'),(4,4,56.00,'2026-08-01','Credit Card','Pending'),(5,5,40.00,'2026-08-05','Cash','Paid'),(6,6,220.00,'2026-06-01','Credit Card','Refunded'),(7,7,165.00,'2026-08-01','Credit Card','Paid'),(8,8,65.00,'2026-08-12','Debit Card','Paid'),(9,9,220.00,'2026-09-05','Credit Card','Paid'),(10,10,330.00,'2026-08-10','Online Transfer','Paid'),(11,11,65.00,'2026-08-28','Credit Card','Paid'),(12,12,56.00,'2026-09-20','Debit Card','Pending'),(13,13,220.00,'2026-08-15','Credit Card','Paid'),(14,14,65.00,'2026-09-01','Cash','Paid'),(15,15,330.00,'2026-09-25','Online Transfer','Paid'),(16,16,40.00,'2026-09-08','Debit Card','Paid'),(17,17,56.00,'2026-09-15','Credit Card','Refunded'),(18,18,165.00,'2026-10-01','Credit Card','Paid'),(19,19,56.00,'2026-10-10','Debit Card','Paid'),(20,20,40.00,'2026-10-28','Cash','Paid');
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservation`
--

DROP TABLE IF EXISTS `reservation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservation` (
  `reservation_id` int NOT NULL AUTO_INCREMENT,
  `camper_id` int NOT NULL,
  `facility_id` int NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `booking_type` enum('Overnight','Day-Use') NOT NULL,
  `num_guests` int NOT NULL,
  `status` enum('Pending','Confirmed','Checked-In','Completed','Cancelled') NOT NULL DEFAULT 'Pending',
  PRIMARY KEY (`reservation_id`),
  KEY `idx_reservation_camper` (`camper_id`),
  KEY `idx_reservation_facility_dates` (`facility_id`,`start_date`,`end_date`,`status`),
  CONSTRAINT `fk_res_camper` FOREIGN KEY (`camper_id`) REFERENCES `camper` (`camper_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_res_facility` FOREIGN KEY (`facility_id`) REFERENCES `facility` (`facility_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_res_dates_and_type` CHECK ((((`booking_type` = _utf8mb4'Overnight') and (`end_date` > `start_date`)) or ((`booking_type` = _utf8mb4'Day-Use') and (`end_date` >= `start_date`)))),
  CONSTRAINT `reservation_chk_1` CHECK ((`num_guests` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservation`
--

LOCK TABLES `reservation` WRITE;
/*!40000 ALTER TABLE `reservation` DISABLE KEYS */;
INSERT INTO `reservation` VALUES (1,1,3,'2026-07-10','2026-07-13','Overnight',4,'Completed'),(2,2,6,'2026-07-18','2026-07-18','Day-Use',28,'Confirmed'),(3,3,5,'2026-08-01','2026-08-04','Overnight',4,'Confirmed'),(4,4,1,'2026-08-07','2026-08-09','Overnight',3,'Pending'),(5,5,10,'2026-08-12','2026-08-12','Day-Use',15,'Confirmed'),(6,1,9,'2026-06-15','2026-06-17','Overnight',2,'Cancelled'),(7,6,3,'2026-08-14','2026-08-17','Overnight',4,'Completed'),(8,6,14,'2026-08-22','2026-08-22','Day-Use',24,'Completed'),(9,6,5,'2026-09-18','2026-09-20','Overnight',3,'Confirmed'),(10,7,15,'2026-08-20','2026-08-23','Overnight',3,'Completed'),(11,7,16,'2026-09-05','2026-09-05','Day-Use',32,'Confirmed'),(12,7,11,'2026-10-02','2026-10-04','Overnight',4,'Pending'),(13,8,19,'2026-08-25','2026-08-29','Overnight',6,'Completed'),(14,8,21,'2026-09-12','2026-09-12','Day-Use',22,'Confirmed'),(15,8,20,'2026-10-09','2026-10-12','Overnight',5,'Confirmed'),(16,9,17,'2026-09-14','2026-09-14','Day-Use',14,'Completed'),(17,10,12,'2026-09-25','2026-09-27','Overnight',3,'Cancelled'),(18,11,13,'2026-10-16','2026-10-18','Overnight',4,'Confirmed'),(19,12,18,'2026-10-23','2026-10-25','Overnight',2,'Confirmed'),(20,13,10,'2026-11-07','2026-11-07','Day-Use',18,'Confirmed');
/*!40000 ALTER TABLE `reservation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservation_extra`
--

DROP TABLE IF EXISTS `reservation_extra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservation_extra` (
  `reservation_id` int NOT NULL,
  `extra_item_id` int NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`reservation_id`,`extra_item_id`),
  KEY `fk_re_extra_item` (`extra_item_id`),
  CONSTRAINT `fk_re_extra_item` FOREIGN KEY (`extra_item_id`) REFERENCES `extra_item` (`extra_item_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_re_reservation` FOREIGN KEY (`reservation_id`) REFERENCES `reservation` (`reservation_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `reservation_extra_chk_1` CHECK ((`quantity` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservation_extra`
--

LOCK TABLES `reservation_extra` WRITE;
/*!40000 ALTER TABLE `reservation_extra` DISABLE KEYS */;
INSERT INTO `reservation_extra` VALUES (1,1,3),(1,4,2),(2,1,4),(2,3,5),(3,2,2),(5,1,2),(7,1,3),(7,4,2),(8,1,2),(8,3,5),(9,1,2),(10,1,4),(10,2,2),(11,1,3),(11,3,6),(13,1,5),(13,2,3),(14,1,2),(14,4,3),(15,1,4),(18,1,2),(19,4,2),(20,2,2);
/*!40000 ALTER TABLE `reservation_extra` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-06 15:33:15
