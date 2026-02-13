-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: car_dealership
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
-- Table structure for table `brands`
--

DROP TABLE IF EXISTS brands;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE brands (
  brand_id int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (brand_id)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `brands`
--

LOCK TABLES brands WRITE;
/*!40000 ALTER TABLE brands DISABLE KEYS */;
INSERT INTO brands VALUES (1,'Toyota'),(2,'Honda'),(3,'Ford'),(4,'BMW'),(5,'Mercedes');
/*!40000 ALTER TABLE brands ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `car_features`
--

DROP TABLE IF EXISTS car_features;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE car_features (
  car_id int NOT NULL,
  feature_id int NOT NULL,
  PRIMARY KEY (car_id,feature_id),
  KEY feature_id (feature_id),
  CONSTRAINT car_features_ibfk_1 FOREIGN KEY (car_id) REFERENCES cars (car_id),
  CONSTRAINT car_features_ibfk_2 FOREIGN KEY (feature_id) REFERENCES features (feature_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `car_features`
--

LOCK TABLES car_features WRITE;
/*!40000 ALTER TABLE car_features DISABLE KEYS */;
INSERT INTO car_features VALUES (1,1),(4,1),(6,1),(9,1),(2,2),(4,2),(7,2),(9,2),(1,3),(3,3),(6,3),(8,3),(9,3),(2,4),(5,4),(7,4),(10,4),(3,5),(5,5),(6,5),(8,5),(10,5);
/*!40000 ALTER TABLE car_features ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cars`
--

DROP TABLE IF EXISTS cars;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE cars (
  car_id int NOT NULL AUTO_INCREMENT,
  model_id int DEFAULT NULL,
  `year` int DEFAULT NULL,
  price decimal(10,2) DEFAULT NULL,
  color varchar(30) DEFAULT NULL,
  PRIMARY KEY (car_id),
  KEY model_id (model_id),
  CONSTRAINT cars_ibfk_1 FOREIGN KEY (model_id) REFERENCES models (model_id)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cars`
--

LOCK TABLES cars WRITE;
/*!40000 ALTER TABLE cars DISABLE KEYS */;
INSERT INTO cars VALUES (1,1,2022,20000.00,'Red'),(2,2,2023,25000.00,'Blue'),(3,3,2021,18000.00,'Black'),(4,4,2023,27000.00,'White'),(5,5,2022,35000.00,'Yellow'),(6,6,2023,40000.00,'Silver'),(7,7,2021,60000.00,'Black'),(8,8,2023,45000.00,'White'),(9,9,2022,50000.00,'Blue'),(10,10,2023,55000.00,'Gray');
/*!40000 ALTER TABLE cars ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clients`
--

DROP TABLE IF EXISTS clients;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE clients (
  client_id int NOT NULL AUTO_INCREMENT,
  full_name varchar(100) DEFAULT NULL,
  phone varchar(30) DEFAULT NULL,
  PRIMARY KEY (client_id)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clients`
--

LOCK TABLES clients WRITE;
/*!40000 ALTER TABLE clients DISABLE KEYS */;
INSERT INTO clients VALUES (1,'Alice Johnson','555-1234'),(2,'Bob Smith','555-5678'),(3,'Carol Davis','555-8765'),(4,'David Lee','555-4321'),(5,'Eva Brown','555-1111');
/*!40000 ALTER TABLE clients ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `features`
--

DROP TABLE IF EXISTS features;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE features (
  feature_id int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (feature_id)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `features`
--

LOCK TABLES features WRITE;
/*!40000 ALTER TABLE features DISABLE KEYS */;
INSERT INTO features VALUES (1,'Sunroof'),(2,'Leather seats'),(3,'Bluetooth'),(4,'Backup camera'),(5,'Navigation system');
/*!40000 ALTER TABLE features ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `models`
--

DROP TABLE IF EXISTS models;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE models (
  model_id int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  brand_id int DEFAULT NULL,
  PRIMARY KEY (model_id),
  KEY brand_id (brand_id),
  CONSTRAINT models_ibfk_1 FOREIGN KEY (brand_id) REFERENCES brands (brand_id)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `models`
--

LOCK TABLES models WRITE;
/*!40000 ALTER TABLE models DISABLE KEYS */;
INSERT INTO models VALUES (1,'Corolla',1),(2,'Camry',1),(3,'Civic',2),(4,'Accord',2),(5,'Mustang',3),(6,'F-150',3),(7,'X5',4),(8,'3 Series',4),(9,'C-Class',5),(10,'E-Class',5);
/*!40000 ALTER TABLE models ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales`
--

DROP TABLE IF EXISTS sales;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE sales (
  sale_id int NOT NULL AUTO_INCREMENT,
  car_id int DEFAULT NULL,
  client_id int DEFAULT NULL,
  sale_date date DEFAULT NULL,
  PRIMARY KEY (sale_id),
  KEY car_id (car_id),
  KEY client_id (client_id),
  CONSTRAINT sales_ibfk_1 FOREIGN KEY (car_id) REFERENCES cars (car_id),
  CONSTRAINT sales_ibfk_2 FOREIGN KEY (client_id) REFERENCES clients (client_id)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales`
--

LOCK TABLES sales WRITE;
/*!40000 ALTER TABLE sales DISABLE KEYS */;
INSERT INTO sales VALUES (1,1,1,'2023-01-15'),(2,3,2,'2023-02-20'),(3,5,3,'2023-03-10'),(4,7,4,'2023-04-05'),(5,9,5,'2023-05-22');
/*!40000 ALTER TABLE sales ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-18  9:54:02
