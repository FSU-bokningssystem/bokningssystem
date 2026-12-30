CREATE DATABASE  IF NOT EXISTS "Bokningssystem" /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `Bokningssystem`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: mysql-1866fdd7-staffan-02f6.j.aivencloud.com    Database: Bokningssystem
-- ------------------------------------------------------
-- Server version	8.4.11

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

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '07f59d86-cbca-11f1-8bb3-0ee2bd0e6b8a:1-43,
4ea8635e-ce09-11f1-be25-9afcbef4c583:1-34,
c3cb18c9-cf17-11f1-924a-f6a890e15c27:1-384';

--
-- Table structure for table `bookings`
--

DROP TABLE IF EXISTS `bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bookings` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(45) NOT NULL,
  `description` tinytext,
  `start_time` timestamp NOT NULL,
  `room_id` bigint NOT NULL,
  `duration` int NOT NULL COMMENT 'In minutes.',
  `owner` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `fk_bookings_rooms1_idx` (`room_id`),
  KEY `fk_bookings_users1_idx` (`owner`),
  CONSTRAINT `fk_bookings_rooms1` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_bookings_users1` FOREIGN KEY (`owner`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=192 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bookings`
--

LOCK TABLES `bookings` WRITE;
/*!40000 ALTER TABLE `bookings` DISABLE KEYS */;
INSERT INTO `bookings` VALUES (1,'Sprint Planning','Genomgång av nästa tvåveckorssprint.','2026-05-10 09:00:00',1,120,2),(2,'Kundmöte - Projekt X','Statusmöte med nyckelzon','2026-05-10 13:00:00',2,60,1),(3,'Idéworkshop','Brainstorming kring nya funktioner.','2026-05-11 10:00:00',4,180,3),(4,'Test','Testmöte utan kund','2026-11-10 09:00:00',6,120,1),(6,'Test 3','Testmöte','2026-11-04 11:00:00',6,25,1),(7,'Test 4','Test 4','2026-11-04 08:30:00',6,65,1),(8,'Test 5','Test 5','2026-11-04 12:00:00',6,45,1),(101,'Månadsmöte – Projektgrupp','Genomgång av projektstatus och nästa milstolpe.','2026-11-25 08:00:00',1,60,1),(102,'Budgetuppföljning Q4','Följ upp budget för årets sista kvartal.','2026-11-25 11:00:00',1,120,2),(103,'Säkerhetsgenomgång','Genomgång av nya säkerhetsrutiner på kontoret.','2026-11-25 10:00:00',3,60,3),(104,'Designworkshop','Idegenerering för den nya app-interfacet.','2026-11-26 13:30:00',4,120,4),(105,'Kundmöte – Företag X','Demonstration av systemet för nyckelklient.','2026-11-27 14:00:00',3,60,1),(106,'Utbildning i nya verktyg','Workshop för teamet om interna programvaror.','2026-11-27 09:30:00',8,90,5),(107,'Styrelsemöte','Kvartalsvis avstämning med styrelsen.','2026-11-28 10:00:00',7,120,2),(109,'Marknadsföringsstrategi 2027','Planering av nästa års marknadsplaner.','2026-12-01 09:00:00',6,90,7),(110,'Sprint Planning','Planering inför kommande två veckors sprint.','2026-12-01 11:00:00',9,60,4),(111,'Inventering av lokaler','Kolla utrustning i konferensrummen.','2026-12-02 08:30:00',17,45,8),(112,'Rekryteringsintervju','Intervju för rollen som Backend-utvecklare.','2026-12-02 13:00:00',5,60,1),(114,'HR-information','Information om nya personalförmåner.','2026-12-03 14:00:00',7,45,9),(115,'Produktlansering – Status','Sista förberedelser inför release.','2026-12-04 09:30:00',2,90,2),(118,'Kvalitetssäkring (QA) möte','Testrapporter inför nästa version.','2026-12-07 13:30:00',21,45,5),(122,'Utvecklarforum','Öppen diskussion om teknisk skuld.','2026-12-09 15:00:00',7,90,3),(123,'Kreativ workshop','Brainstorming kring nya funktioner.','2026-12-10 10:00:00',4,120,1),(124,'Projektavslut','Avstämning för slutfört projekt.','2026-12-10 13:00:00',19,60,2),(125,'Ledningsgrupp','Strategiskt möte för nästa år.','2026-12-11 09:00:00',7,180,8),(127,'Support och kundtjänst','Hantering av ärendeflöden inför högtiderna.','2026-12-14 10:00:00',17,60,9),(129,'Framtidsspaning AI','Hur vi kan implementera AI i våra system.','2026-12-15 11:00:00',3,60,4),(130,'Årskrönika & Fika','Gemene avstämning och avslutning innan jul.','2026-12-15 15:00:00',7,90,1),(131,'Test Möte Johan','testar att boka rum ','2026-11-25 11:00:00',9,90,1),(132,'test med mergat','test med merg','2026-11-11 11:40:00',4,70,1),(134,'Nytt test','Nytt test','2026-11-04 13:00:00',6,5,1),(135,'Test5','Testbokning','2026-11-05 10:00:00',6,60,1),(136,'Kollisionstest','Kontrollerar om olika system kolliderar med varandra.','2026-11-05 11:00:00',21,60,1),(137,'Träning i krishantering','Kommer gå igenom grunderna för hur man använder ett skyddsrum i nödfall.','2026-11-11 09:30:00',8,60,5),(141,'Avkoppling','Du måste fylla i en beskrivning.','2026-11-13 13:20:00',26,20,4),(142,'Q3-genomgång','Går igenom företagets lönsamhet.','2026-11-19 13:00:00',8,60,7),(143,'Testmöte','Test','2026-11-16 10:00:00',6,60,2),(144,'Lönesamtal','Lönesamtal med anställd','2026-11-18 09:15:00',19,20,16),(161,'Avkoppling ','Vilopaus','2026-11-27 10:20:00',26,20,52),(163,'Möte med sprintteam','Review av Sprint 2','2026-11-24 12:15:00',5,60,52),(170,'Anställningsintervju','','2026-11-24 10:00:00',5,30,9),(171,'Test av swagger','swag','2026-11-25 09:00:01',5,20,9),(181,'Meditation','Avslappnande möte i början av dagen','2026-11-30 08:00:00',6,60,1),(182,'Meditation','Avslappning som start på dagen','2026-12-01 08:00:00',6,60,1),(183,'Infomöte med praktikanter','Introduktion till arbetsplatsen.','2026-12-02 12:30:00',36,60,16),(186,'Möte med samarbetspartners','Försöker fördjupa våra samarbeten ','2026-12-09 09:00:00',17,60,16),(187,'Preliminär undersökning','Träff med ny potentiell kund','2026-12-01 10:15:00',5,60,4),(188,'Teambuilding','Två timmar där vi testar och utvecklar våra samarbetsfärdigheter.','2026-12-15 09:00:00',19,120,16),(189,'Kundmöte','Möte med IKEA','2026-12-09 09:00:00',6,120,7),(190,'Kundmöte','Möte med ny kund','2026-12-10 09:00:00',37,60,7),(191,'Test','Test','2026-12-04 08:40:00',39,60,9);
/*!40000 ALTER TABLE `bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `credentials`
--

DROP TABLE IF EXISTS `credentials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `credentials` (
  `user_id` bigint NOT NULL,
  `password` varchar(72) NOT NULL,
  `role` varchar(45) NOT NULL,
  PRIMARY KEY (`user_id`),
  CONSTRAINT `fk_credentials_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `credentials`
--

LOCK TABLES `credentials` WRITE;
/*!40000 ALTER TABLE `credentials` DISABLE KEYS */;
INSERT INTO `credentials` VALUES (1,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','ADMIN'),(2,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(3,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(4,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(5,'$2a$10$K9xpaqTYoNqO.BviGBCwwe9OfXJLrQ15PFJhQgLMJ9AJtLREczKNC','USER'),(6,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(7,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(8,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(9,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(10,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(11,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(13,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(14,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(15,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(16,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(44,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(45,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(47,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(48,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(49,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(50,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(51,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(52,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(53,'$2a$12$hfisxF19UdcBdxtSQsUcGechCsct9K.5fHVPqfiA4SjkHOB2TQtOG','USER'),(56,'$2a$10$Ez2EDDF4SBkibZXPsoJzbu5P3NLDYgp3q8TRuyRB9aBuF7MEwssEG','USER');
/*!40000 ALTER TABLE `credentials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `houseowners`
--

DROP TABLE IF EXISTS `houseowners`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `houseowners` (
  `user_id` bigint NOT NULL,
  `house_id` bigint NOT NULL,
  PRIMARY KEY (`user_id`,`house_id`),
  KEY `fk_users_has_houses_houses1_idx` (`house_id`),
  KEY `fk_users_has_houses_users1_idx` (`user_id`),
  CONSTRAINT `fk_users_has_houses_houses1` FOREIGN KEY (`house_id`) REFERENCES `houses` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_users_has_houses_users1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `houseowners`
--

LOCK TABLES `houseowners` WRITE;
/*!40000 ALTER TABLE `houseowners` DISABLE KEYS */;
INSERT INTO `houseowners` VALUES (1,1),(1,2),(4,3),(56,15),(9,17),(56,17),(4,18),(52,18),(56,19),(9,20),(15,20);
/*!40000 ALTER TABLE `houseowners` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `houses`
--

DROP TABLE IF EXISTS `houses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `houses` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  `street` varchar(45) NOT NULL,
  `street_number` varchar(10) NOT NULL,
  `zipcode` varchar(10) NOT NULL,
  `city` varchar(45) NOT NULL,
  `state` varchar(45) DEFAULT NULL,
  `country` varchar(45) NOT NULL,
  `organization_id` bigint NOT NULL,
  `time_zone` varchar(64) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `fk_houses_organizations1_idx` (`organization_id`),
  CONSTRAINT `fk_houses_organizations1` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `houses`
--

LOCK TABLES `houses` WRITE;
/*!40000 ALTER TABLE `houses` DISABLE KEYS */;
INSERT INTO `houses` VALUES (1,'Huvudkontoret','Storgatan','12A','11122','Stockholm',NULL,'Sverige',1,'Europe/Stockholm'),(2,'Innovationshubben','Teknikvägen','45','22363','Lund',NULL,'Sverige',1,'Europe/Stockholm'),(3,'Kontorshotellet','Avenyn','100','41136','Göteborg',NULL,'Sverige',2,'Europe/Stockholm'),(15,'Scripterskrapan','Brogatan','5A','24554','Kungsta',NULL,'Sverige',18,'Europe/Stockholm'),(16,'Kupolen','Knegargatan','12B','23012','Stortorp',NULL,'Sverige',6,'Europe/Stockholm'),(17,'Utbildningshuset','Visgatan','1','12345','Stockholm',NULL,'Sverige',2,'Europe/Stockholm'),(18,'Akvariet','Vattengatan','23','23232','Vattenstad',NULL,'Sverige',2,'Europe/Stockholm'),(19,'Amerikafilialen','Sesame Street','29','11111','New York','New York','USA',2,'America/New_York'),(20,'Skateboardparken','Väggatan','13','12345','Stockholm',NULL,'Sverige',2,'Europe/Stockholm');
/*!40000 ALTER TABLE `houses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `memberships`
--

DROP TABLE IF EXISTS `memberships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `memberships` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `organization_id` bigint NOT NULL,
  `member_role` enum('MEMBER','ADMIN','OWNER') NOT NULL DEFAULT 'MEMBER',
  PRIMARY KEY (`id`,`user_id`,`organization_id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  UNIQUE KEY `uk_user_organization` (`user_id`,`organization_id`),
  KEY `fk_memberships_users1_idx` (`user_id`),
  KEY `fk_memberships_organizations1_idx` (`organization_id`),
  CONSTRAINT `fk_memberships_organizations1` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_memberships_users1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=98 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `memberships`
--

LOCK TABLES `memberships` WRITE;
/*!40000 ALTER TABLE `memberships` DISABLE KEYS */;
INSERT INTO `memberships` VALUES (1,1,1,'OWNER'),(2,2,1,'ADMIN'),(3,3,1,'MEMBER'),(4,4,2,'OWNER'),(7,7,2,'MEMBER'),(8,8,1,'MEMBER'),(9,9,2,'ADMIN'),(10,7,1,'MEMBER'),(21,4,6,'MEMBER'),(22,6,6,'MEMBER'),(23,8,6,'MEMBER'),(71,44,16,'OWNER'),(73,45,16,'ADMIN'),(74,51,16,'ADMIN'),(76,47,16,'MEMBER'),(77,48,16,'MEMBER'),(78,49,16,'MEMBER'),(79,50,16,'MEMBER'),(81,52,2,'MEMBER'),(82,53,16,'MEMBER'),(90,15,2,'MEMBER'),(91,56,2,'MEMBER'),(92,16,1,'MEMBER'),(93,15,18,'OWNER'),(94,56,18,'MEMBER'),(95,4,18,'MEMBER'),(96,1,2,'MEMBER'),(97,47,2,'MEMBER');
/*!40000 ALTER TABLE `memberships` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `organizations`
--

DROP TABLE IF EXISTS `organizations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `organizations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `organizations`
--

LOCK TABLES `organizations` WRITE;
/*!40000 ALTER TABLE `organizations` DISABLE KEYS */;
INSERT INTO `organizations` VALUES (1,'Tech Solutions AB'),(2,'Konsultgruppen'),(6,'BRF Vårvinden'),(16,'Testorg Anonymisering'),(18,'ClearStack');
/*!40000 ALTER TABLE `organizations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `participants`
--

DROP TABLE IF EXISTS `participants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `participants` (
  `user_id` bigint NOT NULL,
  `booking_id` bigint NOT NULL,
  PRIMARY KEY (`user_id`,`booking_id`),
  KEY `fk_users_has_bookings_bookings1_idx` (`booking_id`),
  KEY `fk_users_has_bookings_users1_idx` (`user_id`),
  CONSTRAINT `fk_users_has_bookings_bookings1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_users_has_bookings_users1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `participants`
--

LOCK TABLES `participants` WRITE;
/*!40000 ALTER TABLE `participants` DISABLE KEYS */;
INSERT INTO `participants` VALUES (1,1),(2,1),(3,1),(1,2),(2,2),(3,3),(4,3),(1,101),(2,101),(7,101),(2,102),(4,102),(5,102),(3,103),(6,103),(7,103),(1,104),(4,104),(8,104),(1,105),(9,105),(2,106),(5,106),(2,107),(8,107),(10,107),(11,107),(1,109),(7,109),(9,109),(5,110),(6,110),(1,111),(8,111),(1,112),(2,112),(10,112),(1,114),(2,114),(3,114),(4,114),(9,114),(2,115),(7,115),(8,115),(2,118),(5,118),(1,122),(3,122),(5,122),(6,122),(1,123),(4,123),(10,123),(2,124),(5,124),(1,125),(2,125),(7,125),(8,125),(3,127),(9,127),(4,129),(6,129),(7,129),(1,130),(2,130),(3,130),(4,130),(5,130),(6,130),(7,130),(8,130),(9,130),(10,130),(11,130),(7,163),(56,163),(3,182),(7,182),(8,182),(3,183),(7,183),(2,186),(3,186),(7,186),(7,187),(15,187),(1,188),(2,188),(3,188),(7,188),(8,188),(3,189),(8,189),(2,190),(8,190),(56,191);
/*!40000 ALTER TABLE `participants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rooms`
--

DROP TABLE IF EXISTS `rooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rooms` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `room_number` varchar(10) NOT NULL,
  `floor` int NOT NULL,
  `name` varchar(45) NOT NULL,
  `description` tinytext,
  `house_id` bigint NOT NULL,
  `is_available` tinyint NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  UNIQUE KEY `room_number_house_id_UNIQUE` (`room_number`,`house_id`),
  KEY `fk_rooms_houses1_idx` (`house_id`),
  CONSTRAINT `fk_rooms_houses1` FOREIGN KEY (`house_id`) REFERENCES `houses` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rooms`
--

LOCK TABLES `rooms` WRITE;
/*!40000 ALTER TABLE `rooms` DISABLE KEYS */;
INSERT INTO `rooms` VALUES (1,'101',1,'Stora konferensrummet','Utrustat med projektor och whiteboard för upp till 12 personer.',1,1),(2,'102',1,'Styrelserummet','Exklusivt rum för styrelsemöten.',1,0),(3,'201',2,'Tyst 1','Mindre rum för enskilt arbete eller digitala möten.',1,1),(4,'A1',1,'Ideation Lab','Kreativ miljö med whiteboards på väggarna.',2,1),(5,'B5',2,'Klassiskt mötesrum','Standardmötesrum med skärm.',3,1),(6,'202',3,'Lilla Mötesrummet','Mötesrum för mindre möten',1,1),(7,'Aulan',3,'301','Stort rum med många platser fokuserade mot en talare',1,1),(8,'K1',-1,'Skyddsrum','Rum i källaren för säkerhetsbehov. Utrustad med första hjälpen-kit.',3,1),(9,'K2',-2,'Bunkern','Högsäkerhetsrum',3,1),(17,'103',1,'Slöjd','slöjdrum bredvid ideation Lab',2,1),(19,'2',3,'Filmrum','Rum med projektor och filmduk för t.ex. presentationer.',2,1),(21,'32',0,'Eventrum','Rum utrustat för sammankomst vid event.',1,1),(26,'K3',1,'Vilan','Litet rum för avkoppling.',3,1),(34,'Test av PR',3,'Evenemangsrum','Detta rum passar bra för evenemang för företag.',3,1),(36,'111',4,'Penthouse','Testar om backenden stoppar detta',1,1),(37,'1333',3,'möte','fint rum med fin utsikt ',1,1),(38,'10',3,'Kuben','Detta rum innehåller det mesta.',1,1),(39,'03',-1,'Källaren','Källarlokal för ökad säkerhet.',20,1);
/*!40000 ALTER TABLE `rooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(45) DEFAULT NULL,
  `time_zone` varchar(64) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  UNIQUE KEY `username_UNIQUE` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Anna','Andersson','anna.andersson@example.com','070-1234567','Europe/Stockholm'),(2,'Johan','Johansson','johan.johansson@example.com','070-2345678','Europe/Stockholm'),(3,'Elin','Karlsson','elin.karlsson@example.com','070-3456789','Europe/Stockholm'),(4,'Erik','Svensson','erik.svensson@example.com','070-4567890','Europe/Stockholm'),(5,'anton','dorestee','textmeil4@gmail.com',NULL,'Sverige'),(6,'anton','doreste','textmeil123@gmail.com','21312','awdadwa'),(7,'Rune','Nilsson','blabla@hotmail.com','','Europe/Stockholm'),(8,'Bengt','Berntsson','Oledole@gmai.com','0704829123','Finland'),(9,'Bert','Larsson','bert@larsson.com','0705321374','Europa'),(10,'awd','awda','wdsdaw@gmail.com','','Europa'),(11,'asdasd','asdasd','testavmodal@gmail.com','','Stockholm'),(13,'Axel','Andersson','axel01@hotmail.se',NULL,'Europe/Stockholm'),(14,'Anton','Doreste','antonstest@gmail.com',NULL,'Europe/Stockholm'),(15,'Jonathan','Brandt','jonathantest@gmail.com','0704280618','Europe/Stockholm'),(16,'Jonathan','Brandtare','jonathantest2@gmail.com',NULL,'Europe/Stockholm'),(44,'Olle','Owner','olle@anon-test.se','070-0000001','Europe/Mariehamn'),(45,'Adam','Admin','adam@anon-test.se','070-0000002','Europe/Mariehamn'),(46,'Borttagen','Användare','borttagen46@anvandare.invalid',NULL,'Europe/Mariehamn'),(47,'Pelle','Deltagare','pelle@anon-test.se','070-0000004','Europe/Mariehamn'),(48,'Bo','Bokare','bo@anon-test.se','070-0000005','Europe/Mariehamn'),(49,'Hanna','Historia','hanna@anon-test.se','070-0000006','Europe/Mariehamn'),(50,'Dora','Dubbel','dora@anon-test.se','070-0000007','Europe/Mariehamn'),(51,'Alva','Admin','alva@anon-test.se','070-0000008','Europe/Mariehamn'),(52,'Niklas ','Sjölin','nicke2@gmail.com','0734829016','Europe/Stockholm'),(53,'Pelle','Jöns','pelle3@hotmail.com','0737208910','Europe/Stockholm'),(56,'Ricky','Gervais','jalla@msn.com','0732801192','Europe/Stockholm');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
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

-- Dump completed on 2026-12-17 20:09:49
