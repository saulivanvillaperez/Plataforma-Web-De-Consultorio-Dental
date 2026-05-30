-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: dentalcare_db
-- ------------------------------------------------------
-- Server version	9.3.0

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
-- Table structure for table `detalle_receta`
--

DROP TABLE IF EXISTS `detalle_receta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_receta` (
  `med_id` int NOT NULL,
  `rec_id` int NOT NULL,
  PRIMARY KEY (`med_id`,`rec_id`),
  KEY `FKdi1kjvvmdtg6d59mapk1b9vjk` (`rec_id`),
  CONSTRAINT `FK5698e138emjvs8b1q5xy3rsfi` FOREIGN KEY (`med_id`) REFERENCES `medicamento` (`med_id`),
  CONSTRAINT `FKdi1kjvvmdtg6d59mapk1b9vjk` FOREIGN KEY (`rec_id`) REFERENCES `receta` (`rec_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_receta`
--

LOCK TABLES `detalle_receta` WRITE;
/*!40000 ALTER TABLE `detalle_receta` DISABLE KEYS */;
INSERT INTO `detalle_receta` VALUES (2,16),(5,16),(2,18),(5,18),(2,19),(5,19),(1,20),(2,20),(5,20),(2,21),(1,22),(5,22),(6,22);
/*!40000 ALTER TABLE `detalle_receta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medicamento`
--

DROP TABLE IF EXISTS `medicamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medicamento` (
  `med_id` int NOT NULL AUTO_INCREMENT,
  `med_nombre` varchar(255) DEFAULT NULL,
  `med_instruccion` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`med_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medicamento`
--

LOCK TABLES `medicamento` WRITE;
/*!40000 ALTER TABLE `medicamento` DISABLE KEYS */;
INSERT INTO `medicamento` VALUES (1,'Clindamicina','Tomar Clindamicina en cápsulas de 300 mg, una cápsula cada 8 horas durante 5 a 8 días.'),(2,'Ibuprofeno','Tomar una tableta de 400 mg cada 8 horas después de los alimentos.'),(5,'Epinefrina','Tomar Epinefrina en cápsulas de 300 mg, una cápsula cada 8 horas durante 2 a 3 días.'),(6,'Penicilina.','Tomar Penicilina después de cada comida');
/*!40000 ALTER TABLE `medicamento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `paciente`
--

DROP TABLE IF EXISTS `paciente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `paciente` (
  `pac_id` int NOT NULL AUTO_INCREMENT,
  `pac_nombre` varchar(255) DEFAULT NULL,
  `pac_apellidos` varchar(255) DEFAULT NULL,
  `pac_telefono` varchar(255) DEFAULT NULL,
  `pac_correo` varchar(255) DEFAULT NULL,
  `pac_foto` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`pac_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `paciente`
--

LOCK TABLES `paciente` WRITE;
/*!40000 ALTER TABLE `paciente` DISABLE KEYS */;
INSERT INTO `paciente` VALUES (1,'Juan','Pérez López','4921234567','juan@gmail.com','Screenshot___Instagram.jpg'),(2,'Maria','González Ruiz','4929876543','maria@gmail.com','335b94ad388d0a1afb5f4ec5639608e3.jpg'),(11,'Francisco','Gutierrez Ledezma','01974092174','FranciscoLedezma@gmail.com','Logo_de_la_UAZ.svg.png'),(12,'Juan','Pérez Gómez','12740192741','JuanPerez@gmail.com','Logo_de_la_UAZ.svg.png'),(14,'Ricardo Alexis','López','89237894732','RicardoAlexis@uaz.edu.mx','Logo_de_la_UAZ.svg.png'),(15,'Juan','Ramírez Soto','0743204730','juanramirez@gmail.com','Logo_de_la_UAZ.svg.png');
/*!40000 ALTER TABLE `paciente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `receta`
--

DROP TABLE IF EXISTS `receta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `receta` (
  `rec_id` int NOT NULL AUTO_INCREMENT,
  `rec_fecha_emision` varchar(255) DEFAULT NULL,
  `rec_fecha_proxima_cita` varchar(255) DEFAULT NULL,
  `rec_indicaciones` varchar(255) DEFAULT NULL,
  `pac_id` int NOT NULL,
  `usu_id` int NOT NULL,
  PRIMARY KEY (`rec_id`),
  KEY `fk_receta_paciente` (`pac_id`),
  KEY `fk_receta_usuario` (`usu_id`),
  CONSTRAINT `fk_receta_paciente` FOREIGN KEY (`pac_id`) REFERENCES `paciente` (`pac_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_receta_usuario` FOREIGN KEY (`usu_id`) REFERENCES `usuario` (`usu_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `receta`
--

LOCK TABLES `receta` WRITE;
/*!40000 ALTER TABLE `receta` DISABLE KEYS */;
INSERT INTO `receta` VALUES (1,'2026-05-07','2026-05-15','Reposo y evitar alimentos duros.',1,1),(3,'2026-05-04','2026-05-29','pfasoifhasfhsopifsaf',1,1),(4,'2026-05-04','2026-05-16','Si',1,1),(5,'2026-05-13','2026-05-30','Si',1,1),(6,'2026-04-27','2026-05-27','Si',11,1),(7,'2026-05-20','2026-05-30','Si',1,1),(8,'2026-04-26','2026-05-23','Tomar los medicamentos recetados cada 4 horas',14,1),(9,'2026-05-30','2026-06-01','Si',14,1),(10,'2026-05-31','2026-06-03','zzzzzzzzzzzzzzzzzz',2,1),(11,'2026-05-06','2026-05-16','qqqqqqqqqqqqqqqqqqqqqqq',14,1),(12,'2026-05-04','2026-05-30','ioshfoihfisahfiosahfisfhasfj',2,1),(13,'2026-04-27','2026-05-29','ppppppppppppppppppp',12,1),(14,'2026-05-04','2026-05-23','uuuuuuuuu',11,1),(15,'2026-04-26','2026-05-30','mmmmmmmmmmmmmmmmmm',14,1),(16,'2026-05-04','2026-05-22','cccccccccccccc',14,1),(17,'2026-05-04','2026-05-22','cccccccccccccc',14,1),(18,'2026-04-26','2026-05-30','?',14,1),(19,'2026-04-26','2026-05-29','??',14,1),(20,'2026-05-03','2026-05-30','❌?',15,1),(21,'2026-05-29','2026-05-29','seguir las indicaciones del medicamento',1,1),(22,'2026-04-26','2026-05-22','❌❌❌❌?',14,1);
/*!40000 ALTER TABLE `receta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `usu_id` int NOT NULL AUTO_INCREMENT,
  `usu_login` varchar(255) DEFAULT NULL,
  `usu_contrasena` varchar(255) NOT NULL,
  PRIMARY KEY (`usu_id`),
  UNIQUE KEY `usu_login` (`usu_login`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'MisterX','$2a$10$B1nyFlrnXHcI8eSqR5QGlOev9uVousEwVYr5a2YQ9VJHOc.zHw5dO');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-30 14:06:02
