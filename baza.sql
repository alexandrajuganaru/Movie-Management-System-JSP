CREATE DATABASE  IF NOT EXISTS `pibd_proiect` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `pibd_proiect`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: pibd_proiect
-- ------------------------------------------------------
-- Server version	9.5.0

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '895cb3e4-cd20-11f0-b384-c4236048a9bc:1-39';

--
-- Table structure for table `filme`
--

DROP TABLE IF EXISTS `filme`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `filme` (
  `idfilme` bigint unsigned NOT NULL AUTO_INCREMENT,
  `numeFilm` varchar(255) DEFAULT NULL,
  `genFilm` varchar(255) DEFAULT NULL,
  `anFilm` int unsigned DEFAULT NULL,
  `producatorFilm` varchar(255) DEFAULT NULL,
  `limbaFilm` varchar(255) DEFAULT NULL,
  `ratingIMBD` int unsigned DEFAULT NULL,
  PRIMARY KEY (`idfilme`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `filme`
--

LOCK TABLES `filme` WRITE;
/*!40000 ALTER TABLE `filme` DISABLE KEYS */;
INSERT INTO `filme` VALUES (1,'Titantic','Dragoste',1997,'James Cameron','engleza',8),(2,'Avatar','SF',2009,'James Cameron','engleza',8),(3,'Equalizer','Actiune',2014,'Michael Sloan','engleza',7),(4,'Maze','Actiune',2015,'ss','engelza',8);
/*!40000 ALTER TABLE `filme` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `locatii`
--

DROP TABLE IF EXISTS `locatii`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `locatii` (
  `idlocatii` bigint unsigned NOT NULL AUTO_INCREMENT,
  `taraLocatie` varchar(255) DEFAULT NULL,
  `orasLocatie` varchar(255) DEFAULT NULL,
  `adresaLocatie` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`idlocatii`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `locatii`
--

LOCK TABLES `locatii` WRITE;
/*!40000 ALTER TABLE `locatii` DISABLE KEYS */;
INSERT INTO `locatii` VALUES (2,'America','New York','Street 5');
/*!40000 ALTER TABLE `locatii` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `protagonist`
--

DROP TABLE IF EXISTS `protagonist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `protagonist` (
  `idprotagonist` bigint unsigned NOT NULL AUTO_INCREMENT,
  `numeProtagonist` varchar(255) DEFAULT NULL,
  `prenumeProtagonist` varchar(255) DEFAULT NULL,
  `varstaProtagonist` int DEFAULT NULL,
  `idfilme` bigint unsigned DEFAULT NULL,
  `idlocatii` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`idprotagonist`),
  KEY `fk_protagonist_locatii_idx` (`idlocatii`),
  KEY `fk_protagonist_filme` (`idfilme`),
  CONSTRAINT `fk_protagonist_filme` FOREIGN KEY (`idfilme`) REFERENCES `filme` (`idfilme`) ON DELETE CASCADE,
  CONSTRAINT `fk_protagonist_locatii` FOREIGN KEY (`idlocatii`) REFERENCES `locatii` (`idlocatii`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `protagonist`
--

LOCK TABLES `protagonist` WRITE;
/*!40000 ALTER TABLE `protagonist` DISABLE KEYS */;
INSERT INTO `protagonist` VALUES (1,'Worthington ','Sam',48,2,2);
/*!40000 ALTER TABLE `protagonist` ENABLE KEYS */;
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

-- Dump completed on 2026-02-12 13:00:36
