-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: retail_sales_db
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
-- Table structure for table `lamborghini_sales`
--

DROP TABLE IF EXISTS `lamborghini_sales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lamborghini_sales` (
  `Model` text,
  `Year` int DEFAULT NULL,
  `Region` text,
  `Color` text,
  `Fuel Type` text,
  `Base Price (USD)` int DEFAULT NULL,
  `Horsepower` int DEFAULT NULL,
  `Sales Volume` int DEFAULT NULL,
  `Turbo (Yes/No)` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lamborghini_sales`
--

LOCK TABLES `lamborghini_sales` WRITE;
/*!40000 ALTER TABLE `lamborghini_sales` DISABLE KEYS */;
INSERT INTO `lamborghini_sales` VALUES ('Urus',2020,'EMEA','Black','Gasoline',230000,641,4500,'Yes'),('Urus',2020,'Americas','White','Gasoline',240000,641,4800,'Yes'),('Urus',2020,'APAC','Red','Gasoline',235000,641,2700,'Yes'),('Huraca¡n',2020,'EMEA','Yellow','Gasoline',260000,631,2500,'Yes'),('Huraca¡n',2020,'Americas','Orange','Gasoline',270000,631,2600,'Yes'),('Huraca¡n',2020,'APAC','Black','Gasoline',265000,631,1500,'Yes'),('Aventador',2020,'EMEA','Black','Gasoline',550000,769,600,'Yes'),('Aventador',2020,'Americas','White','Gasoline',560000,769,650,'Yes'),('Aventador',2020,'APAC','Red','Gasoline',555000,769,400,'Yes'),('Urus',2021,'EMEA','Silver','Gasoline',235000,641,5021,'Yes'),('Urus',2021,'Americas','Black','Gasoline',245000,641,5200,'Yes'),('Urus',2021,'APAC','White','Gasoline',240000,641,2780,'Yes'),('Huraca¡n',2021,'EMEA','Yellow','Gasoline',265000,631,2586,'Yes'),('Huraca¡n',2021,'Americas','Orange','Gasoline',275000,631,2700,'Yes'),('Huraca¡n',2021,'APAC','Black','Gasoline',270000,631,1520,'Yes'),('Aventador',2021,'EMEA','Black','Gasoline',560000,769,798,'Yes'),('Aventador',2021,'Americas','White','Gasoline',570000,769,820,'Yes'),('Aventador',2021,'APAC','Red','Gasoline',565000,769,500,'Yes'),('Urus',2022,'EMEA','Black','Gasoline',240000,641,5367,'Yes'),('Urus',2022,'Americas','White','Gasoline',250000,641,5550,'Yes'),('Urus',2022,'APAC','Red','Gasoline',245000,641,3000,'Yes'),(' Huracain',2022,'EMEA','Yellow','Gasoline',270000,631,3113,'Yes'),('Huraca¡n',2022,'Americas','Orange','Gasoline',280000,631,3300,'Yes'),('Huraca¡n',2022,'APAC','Black','Gasoline',275000,631,1900,'Yes'),('Aventador',2022,'EMEA','Black','Gasoline',570000,769,753,'Yes'),('Aventador',2022,'Americas','White','Gasoline',580000,769,780,'Yes'),('Aventador',2022,'APAC','Red','Gasoline',575000,769,480,'Yes'),('Urus',2023,'EMEA','Black','Gasoline',250000,641,6087,'Yes'),('Urus',2023,'Americas','White','Gasoline',260000,641,6200,'Yes'),('Urus',2023,'APAC','Red','Gasoline',255000,641,3100,'Yes'),('Huraca¡n',2023,'EMEA','Yellow','Gasoline',280000,631,3962,'Yes'),('Huraca¡n',2023,'Americas','Orange','Gasoline',290000,631,4000,'Yes'),('Huraca¡n',2023,'APAC','Black','Gasoline',285000,631,2300,'Yes'),('Aventador',2023,'EMEA','Black','Gasoline',580000,769,63,'Yes'),('Aventador',2023,'Americas','White','Gasoline',590000,769,63,'Yes'),('Aventador',2023,'APAC','Red','Gasoline',585000,769,63,'Yes'),('Revuelto',2024,'EMEA','Blue','Hybrid',500000,1001,1406,'Yes'),('Revuelto',2024,'Americas','White','Hybrid',520000,1001,1500,'Yes'),('Revuelto',2024,'APAC','Green','Hybrid',510000,1001,900,'Yes'),('Urus SE',2024,'EMEA','Black','Hybrid',300000,641,5662,'Yes'),('Urus SE',2024,'Americas','Silver','Hybrid',320000,641,5800,'Yes'),('Urus SE',2024,'APAC','Red','Hybrid',310000,641,3150,'Yes'),('Huraca¡n',2024,'EMEA','Yellow','Gasoline',290000,631,3600,'Yes'),('Huraca¡n',2024,'Americas','Orange','Gasoline',300000,631,3700,'Yes'),('Huraca¡n',2024,'APAC','Black','Gasoline',295000,631,2200,'Yes'),('Revuelto',2025,'EMEA','Red','Hybrid',550000,1001,1700,'Yes'),('Revuelto',2025,'Americas','Blue','Hybrid',570000,1001,1800,'Yes'),('Revuelto',2025,'APAC','Black','Hybrid',560000,1001,1650,'Yes'),('Urus SE',2025,'EMEA','White','Hybrid',330000,641,4650,'Yes'),('Urus SE',2025,'Americas','Black','Hybrid',340000,641,4800,'Yes'),('Urus SE',2025,'APAC','Silver','Hybrid',335000,641,2750,'Yes'),('Huraca¡n (Temerario)',2025,'EMEA','Grey','Hybrid',380000,850,1300,'Yes'),('Huraca¡n (Temerario)',2025,'Americas','Orange','Hybrid',390000,850,1400,'Yes'),('Huraca¡n (Temerario)',2025,'APAC','White','Hybrid',385000,850,1150,'Yes');
/*!40000 ALTER TABLE `lamborghini_sales` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-30  7:10:57
