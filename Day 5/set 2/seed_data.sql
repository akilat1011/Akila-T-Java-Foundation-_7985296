-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: bankbranchaccountsdb2
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Dumping data for table `accounts`
--

LOCK TABLES `accounts` WRITE;
/*!40000 ALTER TABLE `accounts` DISABLE KEYS */;
INSERT INTO `accounts` VALUES (1,'ACC1001',1,1,1,1,50000.00,'2026-07-15'),(2,'ACC1002',2,2,2,2,90000.00,'2026-08-10'),(3,'ACC1003',3,1,3,3,25000.00,'2026-09-05'),(4,'ACC1004',4,3,1,1,100000.00,'2026-10-12');
/*!40000 ALTER TABLE `accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `accounttypes`
--

LOCK TABLES `accounttypes` WRITE;
/*!40000 ALTER TABLE `accounttypes` DISABLE KEYS */;
INSERT INTO `accounttypes` VALUES (2,'Current'),(3,'Fixed Deposit'),(1,'Savings');
/*!40000 ALTER TABLE `accounttypes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `bankbranches`
--

LOCK TABLES `bankbranches` WRITE;
/*!40000 ALTER TABLE `bankbranches` DISABLE KEYS */;
INSERT INTO `bankbranches` VALUES (1,'Coimbatore Main','RS Puram, Coimbatore'),(2,'Chennai Central','T Nagar, Chennai'),(3,'Bangalore Branch','MG Road, Bangalore');
/*!40000 ALTER TABLE `bankbranches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Arun Kumar','Coimbatore','Pending'),(2,'Priya Sharma','Chennai','Pending'),(3,'Rahul Raj','Bangalore','Pending'),(4,'Divya S','Madurai','Pending'),(5,'Karthik M','Salem','Pending');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `relationshipmanagers`
--

LOCK TABLES `relationshipmanagers` WRITE;
/*!40000 ALTER TABLE `relationshipmanagers` DISABLE KEYS */;
INSERT INTO `relationshipmanagers` VALUES (1,'Suresh',1),(2,'Meena',2),(3,'Vijay',3);
/*!40000 ALTER TABLE `relationshipmanagers` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-23 17:21:29
