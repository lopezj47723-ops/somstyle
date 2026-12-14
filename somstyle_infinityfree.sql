-- SOMSTYLE - base de datos para InfinityFree (importar desde phpMyAdmin dentro de TU base de datos).
-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: somstyle
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.6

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

--
-- Current Database: `somstyle`
--



--
-- Table structure for table `accesorio`
--

DROP TABLE IF EXISTS `accesorio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accesorio` (
  `id_accesorio` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `precio_extra` decimal(10,2) NOT NULL,
  `stock_actual` int NOT NULL DEFAULT '0',
  `stock_minimo` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id_accesorio`),
  CONSTRAINT `chk_accesorio_precio` CHECK ((`precio_extra` >= 0)),
  CONSTRAINT `chk_accesorio_stock` CHECK (((`stock_actual` >= 0) and (`stock_minimo` >= 0)))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accesorio`
--

LOCK TABLES `accesorio` WRITE;
/*!40000 ALTER TABLE `accesorio` DISABLE KEYS */;
INSERT INTO `accesorio` VALUES (1,'Peluche pequeño',25000.00,10,2),(2,'Corona decorativa',15000.00,8,2),(3,'Moño premium',8000.00,20,5),(4,'Tarjeta personalizada',5000.00,30,5);
/*!40000 ALTER TABLE `accesorio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `direccion` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`id_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `color`
--

DROP TABLE IF EXISTS `color`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `color` (
  `id_color` int NOT NULL AUTO_INCREMENT,
  `nombre_color` varchar(50) NOT NULL,
  PRIMARY KEY (`id_color`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `color`
--

LOCK TABLES `color` WRITE;
/*!40000 ALTER TABLE `color` DISABLE KEYS */;
INSERT INTO `color` VALUES (1,'Rojo'),(2,'Rosa'),(3,'Crema'),(4,'Lila'),(5,'Amarillo'),(6,'Blanco'),(7,'Verde');
/*!40000 ALTER TABLE `color` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `insumo`
--

DROP TABLE IF EXISTS `insumo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `insumo` (
  `id_insumo` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `categoria` varchar(50) DEFAULT NULL,
  `unidad_medida` varchar(20) DEFAULT NULL,
  `stock_actual` decimal(10,2) NOT NULL DEFAULT '0.00',
  `stock_minimo` decimal(10,2) NOT NULL DEFAULT '0.00',
  `id_color` int DEFAULT NULL,
  PRIMARY KEY (`id_insumo`),
  KEY `id_color` (`id_color`),
  CONSTRAINT `insumo_ibfk_1` FOREIGN KEY (`id_color`) REFERENCES `color` (`id_color`),
  CONSTRAINT `chk_insumo_stock` CHECK (((`stock_actual` >= 0) and (`stock_minimo` >= 0)))
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `insumo`
--

LOCK TABLES `insumo` WRITE;
/*!40000 ALTER TABLE `insumo` DISABLE KEYS */;
INSERT INTO `insumo` VALUES (1,'Tela satinada roja','Tela','metro',20.00,3.00,1),(2,'Tela satinada rosa','Tela','metro',20.00,3.00,2),(3,'Tela satinada crema','Tela','metro',15.00,3.00,3),(4,'Papel para envolver','Papel','pliego',30.00,5.00,NULL),(5,'Cinta satinada rosa','Cinta','metro',40.00,5.00,2),(6,'Follaje decorativo','Decoración','ramita',50.00,10.00,7),(7,'Perlas decorativas','Decoración','unidad',25.00,5.00,NULL);
/*!40000 ALTER TABLE `insumo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pago`
--

DROP TABLE IF EXISTS `pago`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pago` (
  `id_pago` int NOT NULL AUTO_INCREMENT,
  `id_pedido` int NOT NULL,
  `fecha_pago` date NOT NULL,
  `valor_pagado` decimal(10,2) NOT NULL,
  `metodo_pago` varchar(30) DEFAULT NULL,
  `estado_pago` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id_pago`),
  KEY `id_pedido` (`id_pedido`),
  CONSTRAINT `pago_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`),
  CONSTRAINT `chk_pago_valor` CHECK ((`valor_pagado` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pago`
--

LOCK TABLES `pago` WRITE;
/*!40000 ALTER TABLE `pago` DISABLE KEYS */;
/*!40000 ALTER TABLE `pago` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido`
--

DROP TABLE IF EXISTS `pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido` (
  `id_pedido` int NOT NULL AUTO_INCREMENT,
  `id_cliente` int NOT NULL,
  `id_producto_tamano` int NOT NULL,
  `fecha_registro` date NOT NULL,
  `fecha_entrega_solicitada` date NOT NULL,
  `tipo_pedido` varchar(30) NOT NULL DEFAULT 'Personalizado',
  `mensaje_personalizado` text,
  `estado_pedido` varchar(30) NOT NULL DEFAULT 'Registrado',
  `precio_base_aplicado` decimal(10,2) DEFAULT NULL,
  `total_pedido` decimal(10,2) DEFAULT NULL,
  `fecha_finalizacion` date DEFAULT NULL,
  `inventario_descontado` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id_pedido`),
  KEY `id_cliente` (`id_cliente`),
  KEY `id_producto_tamano` (`id_producto_tamano`),
  CONSTRAINT `pedido_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`),
  CONSTRAINT `pedido_ibfk_2` FOREIGN KEY (`id_producto_tamano`) REFERENCES `producto_tamano` (`id_producto_tamano`),
  CONSTRAINT `chk_pedido_fechas` CHECK ((`fecha_entrega_solicitada` >= `fecha_registro`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido`
--

LOCK TABLES `pedido` WRITE;
/*!40000 ALTER TABLE `pedido` DISABLE KEYS */;
/*!40000 ALTER TABLE `pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido_accesorio`
--

DROP TABLE IF EXISTS `pedido_accesorio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_accesorio` (
  `id_pedido` int NOT NULL,
  `id_accesorio` int NOT NULL,
  `cantidad` int NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id_pedido`,`id_accesorio`),
  KEY `id_accesorio` (`id_accesorio`),
  CONSTRAINT `pedido_accesorio_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`),
  CONSTRAINT `pedido_accesorio_ibfk_2` FOREIGN KEY (`id_accesorio`) REFERENCES `accesorio` (`id_accesorio`),
  CONSTRAINT `chk_pedido_acc_cantidad` CHECK ((`cantidad` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido_accesorio`
--

LOCK TABLES `pedido_accesorio` WRITE;
/*!40000 ALTER TABLE `pedido_accesorio` DISABLE KEYS */;
/*!40000 ALTER TABLE `pedido_accesorio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido_color`
--

DROP TABLE IF EXISTS `pedido_color`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_color` (
  `id_pedido` int NOT NULL,
  `id_color` int NOT NULL,
  PRIMARY KEY (`id_pedido`,`id_color`),
  KEY `id_color` (`id_color`),
  CONSTRAINT `pedido_color_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`),
  CONSTRAINT `pedido_color_ibfk_2` FOREIGN KEY (`id_color`) REFERENCES `color` (`id_color`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido_color`
--

LOCK TABLES `pedido_color` WRITE;
/*!40000 ALTER TABLE `pedido_color` DISABLE KEYS */;
/*!40000 ALTER TABLE `pedido_color` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto` (
  `id_producto` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text,
  `imagen_url` varchar(255) DEFAULT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'Activo',
  PRIMARY KEY (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES (1,'Ramo Clásico de Rosas','Rosas rojas con follaje delicado y envoltura premium.','assets/hero-rosas.jpg','Activo'),(2,'Ramo Rosa Eterna','Tonos rosa y crema para regalar un recuerdo inolvidable.','assets/ramo-pastel.jpg','Activo'),(3,'Mix Romance','Combinación romántica de flores en tonos suaves.','assets/caja-romantica.jpg','Activo'),(4,'Ramo Alegría','Girasoles llenos de luz, energía y alegría.','assets/ramo-girasoles.jpg','Activo'),(5,'Dulce Primavera','Tulipanes delicados con presentación elegante.','assets/rosa-satinada.jpg','Activo'),(6,'Caja Amor','Arreglo floral en caja decorativa, listo para sorprender.','assets/caja-lavanda.jpg','Activo'),(7,'Arreglo Especial','Diseño floral especial para celebraciones y fechas únicas.','assets/ramo-girasoles.jpg','Activo'),(8,'Mini Detalle','Un pequeño gesto con una presentación encantadora.','assets/rosa-satinada.jpg','Activo');
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto_tamano`
--

DROP TABLE IF EXISTS `producto_tamano`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto_tamano` (
  `id_producto_tamano` int NOT NULL AUTO_INCREMENT,
  `id_producto` int NOT NULL,
  `id_tamano` int NOT NULL,
  `precio_base` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_producto_tamano`),
  UNIQUE KEY `id_producto` (`id_producto`,`id_tamano`),
  KEY `id_tamano` (`id_tamano`),
  CONSTRAINT `producto_tamano_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`),
  CONSTRAINT `producto_tamano_ibfk_2` FOREIGN KEY (`id_tamano`) REFERENCES `tamano` (`id_tamano`),
  CONSTRAINT `chk_precio_base` CHECK ((`precio_base` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto_tamano`
--

LOCK TABLES `producto_tamano` WRITE;
/*!40000 ALTER TABLE `producto_tamano` DISABLE KEYS */;
INSERT INTO `producto_tamano` VALUES (1,1,1,100000.00),(2,1,2,120000.00),(3,1,3,155000.00),(4,2,1,115000.00),(5,2,2,135000.00),(6,2,3,175000.00),(7,3,1,95000.00),(8,3,2,110000.00),(9,3,3,145000.00),(10,4,1,80000.00),(11,4,2,95000.00),(12,4,3,125000.00),(13,5,1,105000.00),(14,5,2,125000.00),(15,5,3,165000.00),(16,6,1,130000.00),(17,6,2,150000.00),(18,6,3,195000.00),(19,7,1,140000.00),(20,7,2,165000.00),(21,7,3,215000.00),(22,8,1,55000.00),(23,8,2,65000.00),(24,8,3,85000.00);
/*!40000 ALTER TABLE `producto_tamano` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `receta_insumo`
--

DROP TABLE IF EXISTS `receta_insumo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `receta_insumo` (
  `id_producto_tamano` int NOT NULL,
  `id_insumo` int NOT NULL,
  `cantidad_requerida` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_producto_tamano`,`id_insumo`),
  KEY `id_insumo` (`id_insumo`),
  CONSTRAINT `receta_insumo_ibfk_1` FOREIGN KEY (`id_producto_tamano`) REFERENCES `producto_tamano` (`id_producto_tamano`),
  CONSTRAINT `receta_insumo_ibfk_2` FOREIGN KEY (`id_insumo`) REFERENCES `insumo` (`id_insumo`),
  CONSTRAINT `chk_receta_cantidad` CHECK ((`cantidad_requerida` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `receta_insumo`
--

LOCK TABLES `receta_insumo` WRITE;
/*!40000 ALTER TABLE `receta_insumo` DISABLE KEYS */;
INSERT INTO `receta_insumo` VALUES (1,1,1.50),(1,4,0.75),(1,5,0.75),(1,6,1.50),(1,7,0.75),(2,1,2.00),(2,4,1.00),(2,5,1.00),(2,6,2.00),(2,7,1.00),(3,1,3.00),(3,4,1.50),(3,5,1.50),(3,6,3.00),(3,7,1.50),(4,2,1.50),(4,3,0.75),(4,4,0.75),(4,5,0.75),(4,6,1.50),(4,7,0.75),(5,2,2.00),(5,3,1.00),(5,4,1.00),(5,5,1.00),(5,6,2.00),(5,7,1.00),(6,2,3.00),(6,3,1.50),(6,4,1.50),(6,5,1.50),(6,6,3.00),(6,7,1.50),(7,1,0.75),(7,2,0.75),(7,3,0.75),(7,4,0.75),(7,5,0.75),(7,6,2.25),(8,1,1.00),(8,2,1.00),(8,3,1.00),(8,4,1.00),(8,5,1.00),(8,6,3.00),(9,1,1.50),(9,2,1.50),(9,3,1.50),(9,4,1.50),(9,5,1.50),(9,6,4.50),(10,3,1.50),(10,4,0.75),(10,5,0.75),(10,6,1.50),(11,3,2.00),(11,4,1.00),(11,5,1.00),(11,6,2.00),(12,3,3.00),(12,4,1.50),(12,5,1.50),(12,6,3.00),(13,2,1.50),(13,4,0.75),(13,5,0.75),(13,6,1.50),(14,2,2.00),(14,4,1.00),(14,5,1.00),(14,6,2.00),(15,2,3.00),(15,4,1.50),(15,5,1.50),(15,6,3.00),(16,1,1.50),(16,2,0.75),(16,4,0.75),(16,5,0.75),(16,7,1.50),(17,1,2.00),(17,2,1.00),(17,4,1.00),(17,5,1.00),(17,7,2.00),(18,1,3.00),(18,2,1.50),(18,4,1.50),(18,5,1.50),(18,7,3.00),(19,1,0.75),(19,2,0.75),(19,3,0.75),(19,4,1.50),(19,5,1.50),(19,6,2.25),(19,7,0.75),(20,1,1.00),(20,2,1.00),(20,3,1.00),(20,4,2.00),(20,5,2.00),(20,6,3.00),(20,7,1.00),(21,1,1.50),(21,2,1.50),(21,3,1.50),(21,4,3.00),(21,5,3.00),(21,6,4.50),(21,7,1.50),(22,2,0.75),(22,4,0.75),(22,5,0.38),(22,7,0.75),(23,2,1.00),(23,4,1.00),(23,5,0.50),(23,7,1.00),(24,2,1.50),(24,4,1.50),(24,5,0.75),(24,7,1.50);
/*!40000 ALTER TABLE `receta_insumo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tamano`
--

DROP TABLE IF EXISTS `tamano`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tamano` (
  `id_tamano` int NOT NULL AUTO_INCREMENT,
  `nombre_tamano` varchar(50) NOT NULL,
  `descripcion` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`id_tamano`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tamano`
--

LOCK TABLES `tamano` WRITE;
/*!40000 ALTER TABLE `tamano` DISABLE KEYS */;
INSERT INTO `tamano` VALUES (1,'Pequeño','Ramo pequeno'),(2,'Mediano','Ramo mediano'),(3,'Grande','Ramo grande');
/*!40000 ALTER TABLE `tamano` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `temporada`
--

DROP TABLE IF EXISTS `temporada`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `temporada` (
  `id_temporada` int NOT NULL AUTO_INCREMENT,
  `nombre_temporada` varchar(80) NOT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  PRIMARY KEY (`id_temporada`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `temporada`
--

LOCK TABLES `temporada` WRITE;
/*!40000 ALTER TABLE `temporada` DISABLE KEYS */;
INSERT INTO `temporada` VALUES (1,'Navidad 2026','2026-12-01','2026-12-31'),(2,'San Valentín 2027','2027-02-01','2027-02-14'),(3,'Día de la Madre 2027','2027-05-01','2027-05-31'),(4,'Amor y Amistad 2027','2027-09-01','2027-09-30');
/*!40000 ALTER TABLE `temporada` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'Activo',
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `uq_usuario_correo` (`correo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `venta`
--

DROP TABLE IF EXISTS `venta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `venta` (
  `id_venta` int NOT NULL AUTO_INCREMENT,
  `id_pedido` int NOT NULL,
  `fecha_venta` date NOT NULL,
  `total_venta` decimal(10,2) NOT NULL,
  `id_temporada` int DEFAULT NULL,
  PRIMARY KEY (`id_venta`),
  UNIQUE KEY `id_pedido` (`id_pedido`),
  KEY `id_temporada` (`id_temporada`),
  CONSTRAINT `venta_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`),
  CONSTRAINT `venta_ibfk_2` FOREIGN KEY (`id_temporada`) REFERENCES `temporada` (`id_temporada`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `venta`
--

LOCK TABLES `venta` WRITE;
/*!40000 ALTER TABLE `venta` DISABLE KEYS */;
/*!40000 ALTER TABLE `venta` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-12 18:26:07
