-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: achillesclinic
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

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
-- Table structure for table `appointment_materials`
--

DROP TABLE IF EXISTS `appointment_materials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointment_materials` (
  `AppMaterialID` int(11) NOT NULL AUTO_INCREMENT,
  `AppointmentID` int(11) NOT NULL,
  `MaterialID` int(11) NOT NULL,
  `Quantity` decimal(10,2) NOT NULL,
  `Price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`AppMaterialID`),
  KEY `AppointmentID` (`AppointmentID`),
  KEY `MaterialID` (`MaterialID`),
  CONSTRAINT `appointment_materials_ibfk_1` FOREIGN KEY (`AppointmentID`) REFERENCES `appointments` (`AppointmentID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `appointment_materials_ibfk_2` FOREIGN KEY (`MaterialID`) REFERENCES `materials` (`MaterialID`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointment_materials`
--

LOCK TABLES `appointment_materials` WRITE;
/*!40000 ALTER TABLE `appointment_materials` DISABLE KEYS */;
INSERT INTO `appointment_materials` VALUES (1,1,1,1.00,1200.00),(2,1,2,1.00,15.00),(3,1,3,1.00,45.00),(4,2,3,1.00,45.00);
/*!40000 ALTER TABLE `appointment_materials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `appointment_services`
--

DROP TABLE IF EXISTS `appointment_services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointment_services` (
  `AppServiceID` int(11) NOT NULL AUTO_INCREMENT,
  `AppointmentID` int(11) NOT NULL,
  `ServiceID` int(11) NOT NULL,
  `Quantity` int(11) NOT NULL DEFAULT 1,
  `Price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`AppServiceID`),
  KEY `AppointmentID` (`AppointmentID`),
  KEY `ServiceID` (`ServiceID`),
  CONSTRAINT `appointment_services_ibfk_1` FOREIGN KEY (`AppointmentID`) REFERENCES `appointments` (`AppointmentID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `appointment_services_ibfk_2` FOREIGN KEY (`ServiceID`) REFERENCES `services` (`ServiceID`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointment_services`
--

LOCK TABLES `appointment_services` WRITE;
/*!40000 ALTER TABLE `appointment_services` DISABLE KEYS */;
INSERT INTO `appointment_services` VALUES (1,1,2,1,800.00),(2,2,1,1,1500.00),(3,2,3,1,2500.00),(4,3,1,1,1500.00),(5,1,2,1,800.00);
/*!40000 ALTER TABLE `appointment_services` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `appointments`
--

DROP TABLE IF EXISTS `appointments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointments` (
  `AppointmentID` int(11) NOT NULL AUTO_INCREMENT,
  `EmployeeID` int(11) NOT NULL,
  `PatientID` int(11) NOT NULL,
  `AppointmentDate` datetime NOT NULL,
  `Diagnosis` text DEFAULT NULL,
  `TotalCost` decimal(10,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`AppointmentID`),
  KEY `EmployeeID` (`EmployeeID`),
  KEY `PatientID` (`PatientID`),
  CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`EmployeeID`) REFERENCES `employees` (`EmployeeID`) ON UPDATE CASCADE,
  CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`PatientID`) REFERENCES `patients` (`PatientID`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointments`
--

LOCK TABLES `appointments` WRITE;
/*!40000 ALTER TABLE `appointments` DISABLE KEYS */;
INSERT INTO `appointments` VALUES (1,2,1,'2023-10-25 10:00:00','Клинически здоров. Проведена плановая вакцинация.',2860.00),(2,2,2,'2023-10-25 11:30:00','Подозрение на гастрит. Назначено УЗИ.',4045.00),(3,2,3,'2023-10-26 09:00:00','Травма крыла. Наложена фиксирующая повязка.',1500.00),(4,2,1,'2026-05-15 14:00:00','Первичный осмотр',0.00);
/*!40000 ALTER TABLE `appointments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `EmployeeID` int(11) NOT NULL AUTO_INCREMENT,
  `RoleID` int(11) NOT NULL,
  `FullName` varchar(150) NOT NULL,
  `Login` varchar(50) NOT NULL,
  `PasswordHash` char(64) NOT NULL,
  `Salt` char(32) NOT NULL,
  PRIMARY KEY (`EmployeeID`),
  UNIQUE KEY `Login` (`Login`),
  KEY `RoleID` (`RoleID`),
  CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`RoleID`) REFERENCES `roles` (`RoleID`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees`
--

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES (1,1,'Александров Александр Александрович','admin_boss','5513d6e8f07832e2d2e2bdc00f17c3bde93f68925c5e97874f6b7a95d30ae838','a1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6'),(2,2,'Петрова Мария Игоревна','vet_petrova','656db3aea7867920a5c4aa5dd9b311bc17ed620f2173ef58208aa1c623387f10','q1w2e3r4t5y6u7i8o9p0a1s2d3f4g5h6'),(3,3,'Васильева Елена Сергеевна','reception_1','3c643484ccd67384f865aadfe7f8269b14164a5d888fc8176d3cf591e2f0bcd4','z1x2c3v4b5n6m7q8w9e0r1t2y3u4i5o6');
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `materials`
--

DROP TABLE IF EXISTS `materials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `materials` (
  `MaterialID` int(11) NOT NULL AUTO_INCREMENT,
  `MaterialName` varchar(200) NOT NULL,
  `StockQuantity` decimal(10,2) NOT NULL DEFAULT 0.00,
  `UnitPrice` decimal(10,2) NOT NULL,
  PRIMARY KEY (`MaterialID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `materials`
--

LOCK TABLES `materials` WRITE;
/*!40000 ALTER TABLE `materials` DISABLE KEYS */;
INSERT INTO `materials` VALUES (1,'Вакцина \"Нобивак DHPPi\"',50.00,1200.00),(2,'Шприц инъекционный 2 мл',500.00,15.00),(3,'Пеленка впитывающая 60х90',200.00,45.00);
/*!40000 ALTER TABLE `materials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients`
--

DROP TABLE IF EXISTS `patients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients` (
  `PatientID` int(11) NOT NULL AUTO_INCREMENT,
  `OwnerName` varchar(150) NOT NULL,
  `PetName` varchar(50) NOT NULL,
  `Species` varchar(50) NOT NULL,
  `Breed` varchar(100) DEFAULT NULL,
  `BirthDate` date DEFAULT NULL,
  PRIMARY KEY (`PatientID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients`
--

LOCK TABLES `patients` WRITE;
/*!40000 ALTER TABLE `patients` DISABLE KEYS */;
INSERT INTO `patients` VALUES (1,'Иванов Иван Иванович','Барсик','Кошка','Мейн-кун','2020-05-12'),(2,'Смирнова Анна Петровна','Рекс','Собака','Немецкая овчарка','2018-11-03'),(3,'Сидоров Алексей Ильич','Кеша','Птица','Волнистый попугай','2022-01-15'),(5,'Штефан Георгий Игоревич','Киберг','Кошка','Сфинкс','2022-06-16');
/*!40000 ALTER TABLE `patients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `RoleID` int(11) NOT NULL AUTO_INCREMENT,
  `RoleName` varchar(50) NOT NULL,
  PRIMARY KEY (`RoleID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Главный врач'),(2,'Ветеринарный врач'),(3,'Администратор');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `services`
--

DROP TABLE IF EXISTS `services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `services` (
  `ServiceID` int(11) NOT NULL AUTO_INCREMENT,
  `ServiceName` varchar(200) NOT NULL,
  `Price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`ServiceID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `services`
--

LOCK TABLES `services` WRITE;
/*!40000 ALTER TABLE `services` DISABLE KEYS */;
INSERT INTO `services` VALUES (1,'Первичный клинический осмотр',1500.00),(2,'Комплексная вакцинация (без стоимости вакцины)',800.00),(3,'УЗИ брюшной полости',2500.00);
/*!40000 ALTER TABLE `services` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_appointments_full`
--

DROP TABLE IF EXISTS `v_appointments_full`;
/*!50001 DROP VIEW IF EXISTS `v_appointments_full`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_appointments_full` AS SELECT 
 1 AS `AppointmentID`,
 1 AS `AppointmentDate`,
 1 AS `OwnerName`,
 1 AS `PetName`,
 1 AS `DoctorName`,
 1 AS `RoleName`,
 1 AS `Diagnosis`,
 1 AS `TotalCost`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_doctor_stats`
--

DROP TABLE IF EXISTS `v_doctor_stats`;
/*!50001 DROP VIEW IF EXISTS `v_doctor_stats`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_doctor_stats` AS SELECT 
 1 AS `EmployeeID`,
 1 AS `DoctorName`,
 1 AS `AppointmentsCount`,
 1 AS `TotalRevenue`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `v_appointments_full`
--

/*!50001 DROP VIEW IF EXISTS `v_appointments_full`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_appointments_full` AS select `a`.`AppointmentID` AS `AppointmentID`,`a`.`AppointmentDate` AS `AppointmentDate`,`p`.`OwnerName` AS `OwnerName`,`p`.`PetName` AS `PetName`,`e`.`FullName` AS `DoctorName`,`r`.`RoleName` AS `RoleName`,`a`.`Diagnosis` AS `Diagnosis`,`a`.`TotalCost` AS `TotalCost` from (((`appointments` `a` join `patients` `p` on(`a`.`PatientID` = `p`.`PatientID`)) join `employees` `e` on(`a`.`EmployeeID` = `e`.`EmployeeID`)) join `roles` `r` on(`e`.`RoleID` = `r`.`RoleID`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_doctor_stats`
--

/*!50001 DROP VIEW IF EXISTS `v_doctor_stats`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_doctor_stats` AS select `e`.`EmployeeID` AS `EmployeeID`,`e`.`FullName` AS `DoctorName`,count(`a`.`AppointmentID`) AS `AppointmentsCount`,coalesce(sum(`a`.`TotalCost`),0.00) AS `TotalRevenue` from (`employees` `e` left join `appointments` `a` on(`e`.`EmployeeID` = `a`.`EmployeeID`)) group by `e`.`EmployeeID`,`e`.`FullName` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-18  1:49:02
