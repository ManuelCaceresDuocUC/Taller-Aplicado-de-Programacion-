-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: tramway.proxy.rlwy.net    Database: railway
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
-- Table structure for table `pos_productos`
--

DROP TABLE IF EXISTS `pos_productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pos_productos` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(255) NOT NULL,
  `precio` double NOT NULL,
  `stock` double NOT NULL,
  `stock_critico` double DEFAULT NULL,
  `codigo_barras` varchar(255) DEFAULT NULL,
  `es_insumo` bit(1) DEFAULT NULL,
  `unidad_medida` varchar(255) DEFAULT NULL,
  `venta_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK9jareuo08cbex7vf9sn8dbnnj` (`codigo_barras`),
  KEY `FK3mcgdqqaxilnhnldil8ydok3n` (`venta_id`),
  CONSTRAINT `FK3mcgdqqaxilnhnldil8ydok3n` FOREIGN KEY (`venta_id`) REFERENCES `pos_ventas` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pos_productos`
--

LOCK TABLES `pos_productos` WRITE;
/*!40000 ALTER TABLE `pos_productos` DISABLE KEYS */;
INSERT INTO `pos_productos` VALUES (1,'maní confitado tradicional',2700,74,10,NULL,_binary '\0',NULL,NULL),(4,'Galletas frac ',750,46,15,NULL,_binary '\0',NULL,NULL),(7,'Dove men+care 150ml',2500,18,5,'7791293048000',_binary '\0',NULL,NULL),(19,'Sterimar',5990,4,-1,'10674710',_binary '\0','UN',NULL);
/*!40000 ALTER TABLE `pos_productos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pos_recetas`
--

DROP TABLE IF EXISTS `pos_recetas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pos_recetas` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cantidad_usada` double NOT NULL,
  `insumo_id` bigint DEFAULT NULL,
  `producto_id` bigint DEFAULT NULL,
  `producto_principal_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKahtiuej17e4q8dnu13ewkmuqq` (`insumo_id`),
  KEY `FK3948k630l9vfcfeb9tdqjww5g` (`producto_id`),
  KEY `FK1owab3lnqs2smiewi50k2afsd` (`producto_principal_id`),
  CONSTRAINT `FK1owab3lnqs2smiewi50k2afsd` FOREIGN KEY (`producto_principal_id`) REFERENCES `pos_productos` (`id`),
  CONSTRAINT `FK3948k630l9vfcfeb9tdqjww5g` FOREIGN KEY (`producto_id`) REFERENCES `pos_productos` (`id`),
  CONSTRAINT `FKahtiuej17e4q8dnu13ewkmuqq` FOREIGN KEY (`insumo_id`) REFERENCES `pos_productos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pos_recetas`
--

LOCK TABLES `pos_recetas` WRITE;
/*!40000 ALTER TABLE `pos_recetas` DISABLE KEYS */;
/*!40000 ALTER TABLE `pos_recetas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pos_usuarios`
--

DROP TABLE IF EXISTS `pos_usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pos_usuarios` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `contrasena` varchar(255) DEFAULT NULL,
  `usuario` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKjg05qeh564qbjmpi8rqddns5a` (`usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pos_usuarios`
--

LOCK TABLES `pos_usuarios` WRITE;
/*!40000 ALTER TABLE `pos_usuarios` DISABLE KEYS */;
INSERT INTO `pos_usuarios` VALUES (1,'1234','admin');
/*!40000 ALTER TABLE `pos_usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pos_ventas`
--

DROP TABLE IF EXISTS `pos_ventas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pos_ventas` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `fecha_hora` datetime(6) DEFAULT NULL,
  `metodo_pago` varchar(255) DEFAULT NULL,
  `total` double NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pos_ventas`
--

LOCK TABLES `pos_ventas` WRITE;
/*!40000 ALTER TABLE `pos_ventas` DISABLE KEYS */;
INSERT INTO `pos_ventas` VALUES (1,'2026-03-04 18:29:53.009794','EFECTIVO',8100),(2,'2026-03-05 23:57:33.153292','TARJETA',2700),(3,'2026-03-05 23:59:00.207607','EFECTIVO',5950),(4,'2026-03-30 23:54:46.422000','TARJETA',2700),(5,'2026-04-04 19:19:39.150726','EFECTIVO',5990);
/*!40000 ALTER TABLE `pos_ventas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pos_ventas_detalles`
--

DROP TABLE IF EXISTS `pos_ventas_detalles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pos_ventas_detalles` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cantidad` double DEFAULT NULL,
  `precio_unitario` double DEFAULT NULL,
  `producto_id` bigint DEFAULT NULL,
  `venta_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKc2pklws6i8kwugsd5moobtkhs` (`producto_id`),
  KEY `FKk8s4kdqgdkidhqaksnu72grin` (`venta_id`),
  CONSTRAINT `FKc2pklws6i8kwugsd5moobtkhs` FOREIGN KEY (`producto_id`) REFERENCES `pos_productos` (`id`),
  CONSTRAINT `FKk8s4kdqgdkidhqaksnu72grin` FOREIGN KEY (`venta_id`) REFERENCES `pos_ventas` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pos_ventas_detalles`
--

LOCK TABLES `pos_ventas_detalles` WRITE;
/*!40000 ALTER TABLE `pos_ventas_detalles` DISABLE KEYS */;
INSERT INTO `pos_ventas_detalles` VALUES (1,3,2700,1,1),(2,1,2700,1,2),(3,1,2500,7,3),(4,1,2700,1,3),(5,1,750,4,3),(6,1,2700,1,4),(7,1,5990,19,5);
/*!40000 ALTER TABLE `pos_ventas_detalles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'railway'
--

--
-- Dumping routines for database 'railway'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-13 18:39:05
