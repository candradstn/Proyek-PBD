-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: uts
-- ------------------------------------------------------
-- Server version	8.0.30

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
-- Table structure for table `barang`
--

DROP TABLE IF EXISTS `barang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `barang` (
  `idbarang` int NOT NULL AUTO_INCREMENT,
  `jenis` char(1) DEFAULT NULL,
  `nama` varchar(45) DEFAULT NULL,
  `idsatuan` int NOT NULL,
  `status` tinyint DEFAULT NULL,
  `harga` int DEFAULT NULL,
  PRIMARY KEY (`idbarang`),
  KEY `fk_barang_satuan` (`idsatuan`),
  CONSTRAINT `fk_barang_satuan` FOREIGN KEY (`idsatuan`) REFERENCES `satuan` (`idsatuan`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `barang`
--

LOCK TABLES `barang` WRITE;
/*!40000 ALTER TABLE `barang` DISABLE KEYS */;
INSERT INTO `barang` VALUES (1,'M','Teh Celup',3,1,8000),(2,'P','Meja Bundar',1,0,200000),(3,'O','Paracetamol',2,1,30000),(5,'A','Pensil',3,1,30000),(6,'M','Coca Cola',1,1,9000),(7,'O','Tolak Angin',1,1,5000),(8,'A','Bolpoin',3,1,20000),(9,'P','Kursi Lipat',1,1,120000),(10,'A','Pensil Warna',3,1,15000);
/*!40000 ALTER TABLE `barang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detail_penerimaan`
--

DROP TABLE IF EXISTS `detail_penerimaan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detail_penerimaan` (
  `iddetail_penerimaan` bigint NOT NULL AUTO_INCREMENT,
  `idpenerimaan` bigint NOT NULL,
  `barang_idbarang` int NOT NULL,
  `jumlah_terima` int DEFAULT NULL,
  `harga_satuan_terima` int DEFAULT NULL,
  `sub_total_terima` int DEFAULT NULL,
  PRIMARY KEY (`iddetail_penerimaan`),
  KEY `fk_detail_penerimaan_barang` (`barang_idbarang`),
  KEY `fk_detail_penerimaan_penerimaan` (`idpenerimaan`),
  CONSTRAINT `fk_detail_penerimaan_barang` FOREIGN KEY (`barang_idbarang`) REFERENCES `barang` (`idbarang`),
  CONSTRAINT `fk_detail_penerimaan_penerimaan` FOREIGN KEY (`idpenerimaan`) REFERENCES `penerimaan` (`idpenerimaan`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_penerimaan`
--

LOCK TABLES `detail_penerimaan` WRITE;
/*!40000 ALTER TABLE `detail_penerimaan` DISABLE KEYS */;
INSERT INTO `detail_penerimaan` VALUES (1,1,3,3,12000,36000),(2,2,1,2,7800,15600),(3,3,3,1,30000,30000),(4,4,3,3,30000,90000),(5,5,3,1,30000,30000),(6,6,1,2,7800,15600),(7,8,1,2,8000,16000),(8,9,3,2,30000,60000),(9,10,3,2,34000,68000),(10,11,3,2,34000,68000),(11,14,3,2,30000,60000),(12,16,1,2,8000,16000),(13,16,6,1,9000,9000),(14,17,7,2,3000,6000),(15,17,3,1,30000,30000),(16,18,7,5,3000,15000),(17,20,7,5,5000,25000),(18,20,3,20,30000,600000);
/*!40000 ALTER TABLE `detail_penerimaan` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trig_penerimastok` AFTER INSERT ON `detail_penerimaan` FOR EACH ROW BEGIN
    DECLARE v_stok_lama INT;
    DECLARE v_idpengadaan BIGINT;
    DECLARE v_total_pesan INT;
    DECLARE v_total_terima INT;

    SET v_stok_lama = fn_stokbarang(NEW.barang_idbarang);

    INSERT INTO kartu_stok (jenis_transaksi, masuk, keluar, stock, created_at, idtransaksi, idbarang)
    VALUES (
        'M',
        NEW.jumlah_terima,
        0,
        v_stok_lama + NEW.jumlah_terima,
        NOW(),
        NEW.idpenerimaan,
        NEW.barang_idbarang
    );

    UPDATE barang
    SET harga = NEW.harga_satuan_terima
    WHERE idbarang = NEW.barang_idbarang;

    SELECT idpengadaan INTO v_idpengadaan
    FROM penerimaan
    WHERE idpenerimaan = NEW.idpenerimaan;

    SELECT IFNULL(SUM(jumlah), 0) INTO v_total_pesan
    FROM detail_pengadaan
    WHERE idpengadaan = v_idpengadaan;

    SELECT IFNULL(SUM(dpr.jumlah_terima), 0) INTO v_total_terima
    FROM detail_penerimaan dpr
    JOIN penerimaan pr ON dpr.idpenerimaan = pr.idpenerimaan
    WHERE pr.idpengadaan = v_idpengadaan;

    IF v_total_terima >= v_total_pesan AND v_total_pesan > 0 THEN
        UPDATE pengadaan
        SET `status` = 'S'
        WHERE idpengadaan = v_idpengadaan;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `detail_pengadaan`
--

DROP TABLE IF EXISTS `detail_pengadaan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detail_pengadaan` (
  `iddetail_pengadaan` bigint NOT NULL AUTO_INCREMENT,
  `harga_satuan` int DEFAULT NULL,
  `jumlah` int DEFAULT NULL,
  `sub_total` int DEFAULT NULL,
  `idbarang` int NOT NULL,
  `idpengadaan` bigint NOT NULL,
  PRIMARY KEY (`iddetail_pengadaan`),
  KEY `fk_detail_pengadaan_barang` (`idbarang`),
  KEY `fk_detail_pengadaan_pengadaan` (`idpengadaan`),
  CONSTRAINT `fk_detail_pengadaan_barang` FOREIGN KEY (`idbarang`) REFERENCES `barang` (`idbarang`),
  CONSTRAINT `fk_detail_pengadaan_pengadaan` FOREIGN KEY (`idpengadaan`) REFERENCES `pengadaan` (`idpengadaan`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_pengadaan`
--

LOCK TABLES `detail_pengadaan` WRITE;
/*!40000 ALTER TABLE `detail_pengadaan` DISABLE KEYS */;
INSERT INTO `detail_pengadaan` VALUES (1,7800,2,15600,1,1),(2,10000,4,40000,3,2),(3,30000,4,120000,3,3),(4,7800,4,31200,1,7),(6,30000,2,60000,3,8),(7,30000,3,90000,3,8),(9,30000,4,120000,3,11),(10,34000,2,68000,3,13),(16,8000,2,16000,1,20),(17,9000,1,9000,6,20),(18,9000,1,9000,6,20),(19,2000,2,4000,7,22),(20,30000,1,30000,3,22),(24,30000,20,600000,3,25),(25,3000,10,30000,7,25);
/*!40000 ALTER TABLE `detail_pengadaan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detail_penjualan`
--

DROP TABLE IF EXISTS `detail_penjualan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detail_penjualan` (
  `iddetail_penjualan` bigint NOT NULL AUTO_INCREMENT,
  `harga_satuan` int DEFAULT NULL,
  `jumlah` int DEFAULT NULL,
  `subtotal` int DEFAULT NULL,
  `penjualan_idpenjualan` int NOT NULL,
  `idbarang` int NOT NULL,
  PRIMARY KEY (`iddetail_penjualan`),
  KEY `fk_detail_penjualan_barang` (`idbarang`),
  KEY `fk_detail_penjualan_penjualan` (`penjualan_idpenjualan`),
  CONSTRAINT `fk_detail_penjualan_barang` FOREIGN KEY (`idbarang`) REFERENCES `barang` (`idbarang`),
  CONSTRAINT `fk_detail_penjualan_penjualan` FOREIGN KEY (`penjualan_idpenjualan`) REFERENCES `penjualan` (`idpenjualan`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_penjualan`
--

LOCK TABLES `detail_penjualan` WRITE;
/*!40000 ALTER TABLE `detail_penjualan` DISABLE KEYS */;
INSERT INTO `detail_penjualan` VALUES (1,34200,2,68400,1,3),(2,34200,1,34200,1,3),(3,34200,2,68400,2,3),(4,33600,2,67200,3,3),(5,8960,2,17920,5,1),(6,37740,1,37740,6,3),(7,8880,2,17760,8,1),(8,33300,1,33300,8,3),(9,34200,5,171000,10,3),(10,9120,1,9120,10,1);
/*!40000 ALTER TABLE `detail_penjualan` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trig_stokpenjualan` AFTER INSERT ON `detail_penjualan` FOR EACH ROW BEGIN
    DECLARE v_stok_lama INT;
    SET v_stok_lama = fn_stokbarang(NEW.idbarang);

    INSERT INTO kartu_stok (jenis_transaksi, masuk, keluar, stock, created_at, idtransaksi, idbarang)
    VALUES (
        'K',
        0,
        NEW.jumlah,
        v_stok_lama - NEW.jumlah,
        NOW(),
        NEW.penjualan_idpenjualan,
        NEW.idbarang
    );
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `detail_retur`
--

DROP TABLE IF EXISTS `detail_retur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detail_retur` (
  `iddetail_retur` int NOT NULL AUTO_INCREMENT,
  `jumlah` int DEFAULT NULL,
  `alasan` varchar(200) DEFAULT NULL,
  `idretur` int NOT NULL,
  `iddetail_penerimaan` bigint NOT NULL,
  PRIMARY KEY (`iddetail_retur`),
  KEY `fk_detail_retur_detail_penerimaan` (`iddetail_penerimaan`),
  KEY `fk_detail_retur_retur` (`idretur`),
  CONSTRAINT `fk_detail_retur_detail_penerimaan` FOREIGN KEY (`iddetail_penerimaan`) REFERENCES `detail_penerimaan` (`iddetail_penerimaan`),
  CONSTRAINT `fk_detail_retur_retur` FOREIGN KEY (`idretur`) REFERENCES `retur` (`idretur`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_retur`
--

LOCK TABLES `detail_retur` WRITE;
/*!40000 ALTER TABLE `detail_retur` DISABLE KEYS */;
INSERT INTO `detail_retur` VALUES (1,2,'ada deh',1,2),(2,1,'emoh',2,3),(3,1,'jelek',4,9),(4,1,'busuk',6,10),(5,1,'penyok',7,12);
/*!40000 ALTER TABLE `detail_retur` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trig_returstok` AFTER INSERT ON `detail_retur` FOR EACH ROW BEGIN
    DECLARE v_idbarang INT;
    DECLARE v_stok_lama INT;

    SELECT barang_idbarang INTO v_idbarang
    FROM detail_penerimaan
    WHERE iddetail_penerimaan = NEW.iddetail_penerimaan;

    SET v_stok_lama = fn_stokbarang(v_idbarang);

    INSERT INTO kartu_stok (jenis_transaksi, masuk, keluar, stock, created_at, idtransaksi, idbarang)
    VALUES (
        'R',
        0,
        NEW.jumlah,
        v_stok_lama - NEW.jumlah,
        NOW(),
        NEW.idretur,
        v_idbarang
    );
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `jenis_barang_vendor`
--

DROP TABLE IF EXISTS `jenis_barang_vendor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jenis_barang_vendor` (
  `idvendor` int NOT NULL,
  `jenis` char(1) NOT NULL,
  PRIMARY KEY (`idvendor`,`jenis`),
  CONSTRAINT `jenis_barang_vendor_ibfk_1` FOREIGN KEY (`idvendor`) REFERENCES `vendor` (`idvendor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jenis_barang_vendor`
--

LOCK TABLES `jenis_barang_vendor` WRITE;
/*!40000 ALTER TABLE `jenis_barang_vendor` DISABLE KEYS */;
INSERT INTO `jenis_barang_vendor` VALUES (1,'M'),(2,'O'),(3,'A'),(4,'P');
/*!40000 ALTER TABLE `jenis_barang_vendor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kartu_stok`
--

DROP TABLE IF EXISTS `kartu_stok`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kartu_stok` (
  `idkartu_stok` bigint NOT NULL AUTO_INCREMENT,
  `jenis_transaksi` char(1) DEFAULT NULL,
  `masuk` int DEFAULT NULL,
  `keluar` int DEFAULT NULL,
  `stock` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `idtransaksi` int DEFAULT NULL,
  `idbarang` int NOT NULL,
  PRIMARY KEY (`idkartu_stok`),
  KEY `fk_kartu_stok_barang` (`idbarang`),
  CONSTRAINT `fk_kartu_stok_barang` FOREIGN KEY (`idbarang`) REFERENCES `barang` (`idbarang`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kartu_stok`
--

LOCK TABLES `kartu_stok` WRITE;
/*!40000 ALTER TABLE `kartu_stok` DISABLE KEYS */;
INSERT INTO `kartu_stok` VALUES (1,'M',3,0,3,'2026-11-15 15:27:58',1,3),(2,'M',2,0,2,'2026-11-15 15:28:34',2,1),(3,'M',1,0,4,'2026-11-15 15:28:55',3,3),(4,'R',0,2,0,'2026-11-16 17:38:32',1,1),(5,'R',0,1,3,'2026-11-16 17:39:18',2,3),(6,'K',0,2,1,'2026-11-16 17:48:02',1,3),(7,'K',0,1,0,'2026-11-22 05:42:10',1,3),(8,'M',3,0,3,'2026-11-22 05:43:32',4,3),(9,'K',0,2,1,'2026-11-22 05:43:53',2,3),(10,'M',1,0,2,'2026-11-22 09:49:16',5,3),(11,'M',2,0,2,'2026-11-22 09:50:00',6,1),(12,'M',2,0,4,'2026-11-22 09:59:42',8,1),(13,'M',2,0,4,'2026-11-24 09:17:17',9,3),(14,'K',0,2,2,'2026-11-24 09:17:37',3,3),(15,'M',2,0,4,'2026-11-25 03:44:36',10,3),(16,'R',0,1,3,'2026-11-25 03:44:54',4,3),(17,'K',0,2,2,'2026-11-25 07:57:35',5,1),(18,'M',2,0,5,'2026-11-26 02:08:09',11,3),(19,'K',0,1,4,'2026-11-26 02:08:31',6,3),(20,'R',0,1,3,'2026-11-26 02:10:48',6,3),(21,'M',2,0,5,'2026-11-27 00:47:55',14,3),(22,'M',2,0,4,'2026-11-27 00:51:19',16,1),(23,'M',1,0,1,'2026-11-27 00:51:24',16,6),(24,'K',0,2,2,'2026-11-27 00:52:03',8,1),(25,'K',0,1,4,'2026-11-27 00:52:07',8,3),(26,'R',0,1,1,'2026-11-27 00:52:40',7,1),(27,'M',2,0,2,'2026-11-27 02:58:02',17,7),(28,'M',1,0,5,'2026-11-27 02:58:32',17,3),(29,'M',5,0,7,'2026-11-27 03:11:42',18,7),(30,'M',5,0,12,'2026-11-27 03:12:41',20,7),(31,'M',20,0,25,'2026-11-27 03:12:50',20,3),(32,'K',0,5,20,'2026-11-27 03:15:00',10,3),(33,'K',0,1,0,'2026-11-27 03:15:05',10,1);
/*!40000 ALTER TABLE `kartu_stok` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `margin_penjualan`
--

DROP TABLE IF EXISTS `margin_penjualan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `margin_penjualan` (
  `idmargin_penjualan` int NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `persen` double DEFAULT NULL,
  `status` tinyint DEFAULT NULL,
  `iduser` int NOT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`idmargin_penjualan`),
  KEY `fk_margin_penjualan_user` (`iduser`),
  CONSTRAINT `fk_margin_penjualan_user` FOREIGN KEY (`iduser`) REFERENCES `user` (`iduser`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `margin_penjualan`
--

LOCK TABLES `margin_penjualan` WRITE;
/*!40000 ALTER TABLE `margin_penjualan` DISABLE KEYS */;
INSERT INTO `margin_penjualan` VALUES (2,'2026-11-15 15:24:59',14,0,1,'2026-11-15 15:25:27'),(3,'2026-11-22 09:45:31',14,1,1,'2026-11-27 03:05:06'),(4,'2026-11-26 02:06:54',11,0,1,'2026-11-26 06:37:07'),(5,'2026-11-27 03:04:55',10,0,1,NULL);
/*!40000 ALTER TABLE `margin_penjualan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `penerimaan`
--

DROP TABLE IF EXISTS `penerimaan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `penerimaan` (
  `idpenerimaan` bigint NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `status` char(1) DEFAULT NULL,
  `idpengadaan` bigint NOT NULL,
  `iduser` int NOT NULL,
  PRIMARY KEY (`idpenerimaan`),
  KEY `fk_penerimaan_pengadaan` (`idpengadaan`),
  KEY `fk_penerimaan_user` (`iduser`),
  CONSTRAINT `fk_penerimaan_pengadaan` FOREIGN KEY (`idpengadaan`) REFERENCES `pengadaan` (`idpengadaan`),
  CONSTRAINT `fk_penerimaan_user` FOREIGN KEY (`iduser`) REFERENCES `user` (`iduser`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `penerimaan`
--

LOCK TABLES `penerimaan` WRITE;
/*!40000 ALTER TABLE `penerimaan` DISABLE KEYS */;
INSERT INTO `penerimaan` VALUES (1,'2026-11-15 15:27:45','D',2,1),(2,'2026-11-15 15:28:21','D',1,1),(3,'2026-11-15 15:28:47','D',2,1),(4,'2026-11-22 05:43:23','D',3,1),(5,'2026-11-22 09:48:56','D',3,1),(6,'2026-11-22 09:49:51','D',7,1),(8,'2026-11-22 09:59:35','D',7,1),(9,'2026-11-24 09:17:09','D',8,1),(10,'2026-11-25 03:44:29','D',11,3),(11,'2026-11-26 02:07:38','D',13,1),(14,'2026-11-27 00:47:47','D',11,1),(15,'2026-11-27 00:48:00','D',8,1),(16,'2026-11-27 00:51:06','D',20,1),(17,'2026-11-27 02:57:13','D',22,1),(18,'2026-11-27 03:11:25','D',25,1),(19,'2026-11-27 03:12:07','D',25,1),(20,'2026-11-27 03:12:31','D',25,1);
/*!40000 ALTER TABLE `penerimaan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pengadaan`
--

DROP TABLE IF EXISTS `pengadaan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pengadaan` (
  `idpengadaan` bigint NOT NULL AUTO_INCREMENT,
  `timestamp` timestamp NULL DEFAULT NULL,
  `user_iduser` int NOT NULL,
  `status` char(1) DEFAULT NULL,
  `vendor_idvendor` int NOT NULL,
  `subtotal_nilai` int DEFAULT NULL,
  `ppn` int DEFAULT NULL,
  `total_nilai` int DEFAULT NULL,
  PRIMARY KEY (`idpengadaan`),
  KEY `fk_pengadaan_vendor` (`vendor_idvendor`),
  KEY `fk_pengadaan_user` (`user_iduser`),
  CONSTRAINT `fk_pengadaan_user` FOREIGN KEY (`user_iduser`) REFERENCES `user` (`iduser`),
  CONSTRAINT `fk_pengadaan_vendor` FOREIGN KEY (`vendor_idvendor`) REFERENCES `vendor` (`idvendor`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pengadaan`
--

LOCK TABLES `pengadaan` WRITE;
/*!40000 ALTER TABLE `pengadaan` DISABLE KEYS */;
INSERT INTO `pengadaan` VALUES (1,'2026-11-15 15:27:17',1,'S',1,15600,1716,17316),(2,'2026-11-15 15:27:32',1,'S',2,40000,4400,44400),(3,'2026-11-22 05:43:05',1,'S',2,120000,13200,133200),(7,'2026-11-22 09:49:40',1,'S',1,31200,3432,34632),(8,'2026-11-24 09:15:14',1,'P',2,150000,16500,166500),(11,'2026-11-25 03:44:13',3,'S',2,120000,13200,133200),(13,'2026-11-26 02:07:21',1,'S',2,68000,7480,75480),(20,'2026-11-27 00:50:43',1,'P',1,34000,3740,37740),(22,'2026-11-27 02:56:44',1,'S',2,34000,3740,37740),(23,'2026-11-27 03:07:12',1,'P',4,0,0,0),(25,'2026-11-27 03:10:02',1,'S',2,630000,69300,699300);
/*!40000 ALTER TABLE `pengadaan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `penjualan`
--

DROP TABLE IF EXISTS `penjualan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `penjualan` (
  `idpenjualan` int NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `subtotal_nilai` int DEFAULT NULL,
  `ppn` int DEFAULT NULL,
  `total_nilai` int DEFAULT NULL,
  `iduser` int NOT NULL,
  `idmargin_penjualan` int NOT NULL,
  PRIMARY KEY (`idpenjualan`),
  KEY `fk_penjualan_margin` (`idmargin_penjualan`),
  KEY `fk_penjualan_user` (`iduser`),
  CONSTRAINT `fk_penjualan_margin` FOREIGN KEY (`idmargin_penjualan`) REFERENCES `margin_penjualan` (`idmargin_penjualan`),
  CONSTRAINT `fk_penjualan_user` FOREIGN KEY (`iduser`) REFERENCES `user` (`iduser`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `penjualan`
--

LOCK TABLES `penjualan` WRITE;
/*!40000 ALTER TABLE `penjualan` DISABLE KEYS */;
INSERT INTO `penjualan` VALUES (1,'2026-11-16 17:47:56',102600,11286,113886,1,2),(2,'2026-11-22 05:42:19',68400,7524,75924,1,2),(3,'2026-11-24 09:17:28',67200,7392,74592,1,3),(5,'2026-11-25 07:57:31',17920,1971,19891,2,3),(6,'2026-11-26 02:08:24',37740,4151,41891,1,4),(8,'2026-11-27 00:51:58',51060,5617,56677,1,4),(10,'2026-11-27 03:14:46',180120,19813,199933,1,3);
/*!40000 ALTER TABLE `penjualan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `retur`
--

DROP TABLE IF EXISTS `retur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `retur` (
  `idretur` int NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `idpenerimaan` bigint NOT NULL,
  `iduser` int NOT NULL,
  PRIMARY KEY (`idretur`),
  KEY `fk_retur_penerimaan` (`idpenerimaan`),
  KEY `fk_retur_user` (`iduser`),
  CONSTRAINT `fk_retur_penerimaan` FOREIGN KEY (`idpenerimaan`) REFERENCES `penerimaan` (`idpenerimaan`),
  CONSTRAINT `fk_retur_user` FOREIGN KEY (`iduser`) REFERENCES `user` (`iduser`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `retur`
--

LOCK TABLES `retur` WRITE;
/*!40000 ALTER TABLE `retur` DISABLE KEYS */;
INSERT INTO `retur` VALUES (1,'2026-11-16 17:38:10',2,1),(2,'2026-11-16 17:39:11',3,1),(4,'2026-11-25 03:44:48',10,3),(5,'2026-11-26 02:10:24',11,1),(6,'2026-11-26 02:10:40',11,1),(7,'2026-11-27 00:52:30',16,1);
/*!40000 ALTER TABLE `retur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `idrole` int NOT NULL AUTO_INCREMENT,
  `nama_role` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`idrole`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES (1,'Super Admin'),(2,'Kasir'),(3,'Admin Gudang');
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `satuan`
--

DROP TABLE IF EXISTS `satuan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `satuan` (
  `idsatuan` int NOT NULL AUTO_INCREMENT,
  `nama_satuan` varchar(45) DEFAULT NULL,
  `status` tinyint DEFAULT NULL,
  PRIMARY KEY (`idsatuan`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `satuan`
--

LOCK TABLES `satuan` WRITE;
/*!40000 ALTER TABLE `satuan` DISABLE KEYS */;
INSERT INTO `satuan` VALUES (1,'Pcs',1),(2,'Pack',1),(3,'Box',1);
/*!40000 ALTER TABLE `satuan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `iduser` int NOT NULL AUTO_INCREMENT,
  `username` varchar(45) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `idrole` int NOT NULL,
  PRIMARY KEY (`iduser`),
  KEY `fk_user_role` (`idrole`),
  CONSTRAINT `fk_user_role` FOREIGN KEY (`idrole`) REFERENCES `role` (`idrole`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'Aldo','Aldo123',1),(2,'Steven','Steven123',2),(3,'Agung','Agung123',3);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_barang`
--

DROP TABLE IF EXISTS `v_barang`;
/*!50001 DROP VIEW IF EXISTS `v_barang`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_barang` AS SELECT
 1 AS `idbarang`,
 1 AS `nama`,
 1 AS `jenis`,
 1 AS `status`,
 1 AS `nama_satuan`,
 1 AS `harga_dasar`,
 1 AS `harga_jual_margin`,
 1 AS `stok_tersedia`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_barang_vendor`
--

DROP TABLE IF EXISTS `v_barang_vendor`;
/*!50001 DROP VIEW IF EXISTS `v_barang_vendor`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_barang_vendor` AS SELECT
 1 AS `idvendor`,
 1 AS `idbarang`,
 1 AS `nama_barang`,
 1 AS `jenis`,
 1 AS `nama_satuan`,
 1 AS `harga_beli`,
 1 AS `status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_detail_penerimaan`
--

DROP TABLE IF EXISTS `v_detail_penerimaan`;
/*!50001 DROP VIEW IF EXISTS `v_detail_penerimaan`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_detail_penerimaan` AS SELECT
 1 AS `iddetail_penerimaan`,
 1 AS `idpenerimaan`,
 1 AS `idbarang`,
 1 AS `nama_barang`,
 1 AS `nama_satuan`,
 1 AS `jumlah_terima`,
 1 AS `harga_satuan_terima`,
 1 AS `sub_total_terima`,
 1 AS `sudah_diretur`,
 1 AS `sisa_retur`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_detail_pengadaan`
--

DROP TABLE IF EXISTS `v_detail_pengadaan`;
/*!50001 DROP VIEW IF EXISTS `v_detail_pengadaan`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_detail_pengadaan` AS SELECT
 1 AS `iddetail_pengadaan`,
 1 AS `idpengadaan`,
 1 AS `idbarang`,
 1 AS `nama_barang`,
 1 AS `nama_satuan`,
 1 AS `harga_satuan`,
 1 AS `jumlah`,
 1 AS `sub_total`,
 1 AS `sudah_diterima`,
 1 AS `sisa_terima`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_detail_penjualan`
--

DROP TABLE IF EXISTS `v_detail_penjualan`;
/*!50001 DROP VIEW IF EXISTS `v_detail_penjualan`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_detail_penjualan` AS SELECT
 1 AS `iddetail_penjualan`,
 1 AS `idpenjualan`,
 1 AS `idbarang`,
 1 AS `nama_barang`,
 1 AS `nama_satuan`,
 1 AS `harga_satuan`,
 1 AS `jumlah`,
 1 AS `subtotal`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_detail_retur`
--

DROP TABLE IF EXISTS `v_detail_retur`;
/*!50001 DROP VIEW IF EXISTS `v_detail_retur`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_detail_retur` AS SELECT
 1 AS `iddetail_retur`,
 1 AS `idretur`,
 1 AS `iddetail_penerimaan`,
 1 AS `idbarang`,
 1 AS `nama_barang`,
 1 AS `nama_satuan`,
 1 AS `jumlah`,
 1 AS `alasan`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_margin`
--

DROP TABLE IF EXISTS `v_margin`;
/*!50001 DROP VIEW IF EXISTS `v_margin`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_margin` AS SELECT
 1 AS `ID`,
 1 AS `Persen Margin`,
 1 AS `Status Margin`,
 1 AS `Waktu Dibuat`,
 1 AS `Dibuat Oleh`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_penerimaan`
--

DROP TABLE IF EXISTS `v_penerimaan`;
/*!50001 DROP VIEW IF EXISTS `v_penerimaan`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_penerimaan` AS SELECT
 1 AS `idpenerimaan`,
 1 AS `waktu_penerimaan`,
 1 AS `status`,
 1 AS `idpengadaan`,
 1 AS `nama_vendor`,
 1 AS `badan_hukum`,
 1 AS `diterima_oleh`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_pengadaan`
--

DROP TABLE IF EXISTS `v_pengadaan`;
/*!50001 DROP VIEW IF EXISTS `v_pengadaan`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_pengadaan` AS SELECT
 1 AS `idpengadaan`,
 1 AS `waktu_pengadaan`,
 1 AS `vendor_idvendor`,
 1 AS `nama_vendor`,
 1 AS `badan_hukum`,
 1 AS `dibuat_oleh`,
 1 AS `subtotal_nilai`,
 1 AS `ppn`,
 1 AS `total_nilai`,
 1 AS `status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_penjualan`
--

DROP TABLE IF EXISTS `v_penjualan`;
/*!50001 DROP VIEW IF EXISTS `v_penjualan`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_penjualan` AS SELECT
 1 AS `idpenjualan`,
 1 AS `waktu_penjualan`,
 1 AS `subtotal_nilai`,
 1 AS `ppn`,
 1 AS `total_nilai`,
 1 AS `persen_margin`,
 1 AS `kasir`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_retur`
--

DROP TABLE IF EXISTS `v_retur`;
/*!50001 DROP VIEW IF EXISTS `v_retur`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_retur` AS SELECT
 1 AS `idretur`,
 1 AS `waktu_retur`,
 1 AS `idpenerimaan`,
 1 AS `idpengadaan`,
 1 AS `nama_vendor`,
 1 AS `badan_hukum`,
 1 AS `dibuat_oleh`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_role`
--

DROP TABLE IF EXISTS `v_role`;
/*!50001 DROP VIEW IF EXISTS `v_role`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_role` AS SELECT
 1 AS `ID`,
 1 AS `Nama Role`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_satuan`
--

DROP TABLE IF EXISTS `v_satuan`;
/*!50001 DROP VIEW IF EXISTS `v_satuan`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_satuan` AS SELECT
 1 AS `ID`,
 1 AS `Nama Satuan`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_user`
--

DROP TABLE IF EXISTS `v_user`;
/*!50001 DROP VIEW IF EXISTS `v_user`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_user` AS SELECT
 1 AS `iduser`,
 1 AS `username`,
 1 AS `password`,
 1 AS `idrole`,
 1 AS `nama_role`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_vendor`
--

DROP TABLE IF EXISTS `v_vendor`;
/*!50001 DROP VIEW IF EXISTS `v_vendor`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_vendor` AS SELECT
 1 AS `ID`,
 1 AS `Nama Vendor`,
 1 AS `Badan Hukum`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `vendor`
--

DROP TABLE IF EXISTS `vendor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor` (
  `idvendor` int NOT NULL AUTO_INCREMENT,
  `nama_vendor` varchar(100) DEFAULT NULL,
  `badan_hukum` char(1) DEFAULT NULL,
  `status` char(1) DEFAULT NULL,
  PRIMARY KEY (`idvendor`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor`
--

LOCK TABLES `vendor` WRITE;
/*!40000 ALTER TABLE `vendor` DISABLE KEYS */;
INSERT INTO `vendor` VALUES (1,'PT. JAYA ABADI','P','1'),(2,'CV. MAJU MAKMUR','C','1'),(3,'PT. BUDI SANJAYA','P','1'),(4,'PT KARYA MEUBEL','P','1');
/*!40000 ALTER TABLE `vendor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'uts'
--
/*!50003 DROP FUNCTION IF EXISTS `fn_hargajual` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_hargajual`(p_idbarang INT) RETURNS int
    READS SQL DATA
BEGIN
    DECLARE v_harga_dasar INT;
    DECLARE v_persen_margin DOUBLE;
    DECLARE v_harga_jual INT;

    SELECT IFNULL(harga, 0) INTO v_harga_dasar
    FROM barang WHERE idbarang = p_idbarang;

    SELECT IFNULL(
        (SELECT persen FROM margin_penjualan
         WHERE `status` = 1
         ORDER BY idmargin_penjualan DESC LIMIT 1), 0
    ) INTO v_persen_margin;

    IF v_persen_margin > 1 THEN
        SET v_harga_jual = ROUND(v_harga_dasar + (v_harga_dasar * (v_persen_margin / 100)));
    ELSE
        SET v_harga_jual = ROUND(v_harga_dasar + (v_harga_dasar * v_persen_margin));
    END IF;

    RETURN v_harga_jual;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_stokbarang` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_stokbarang`(p_idbarang INT) RETURNS int
    READS SQL DATA
BEGIN
    DECLARE v_stok INT;
    SELECT IFNULL(
        (SELECT stock FROM kartu_stok
         WHERE idbarang = p_idbarang
         ORDER BY idkartu_stok DESC LIMIT 1), 0
    ) INTO v_stok;
    RETURN v_stok;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_detailpengadaan` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_detailpengadaan`(
    IN p_idpengadaan BIGINT,
    IN p_idbarang INT,
    IN p_jumlah INT
)
BEGIN
    DECLARE v_harga INT;
    DECLARE v_subtotal_item INT;
    DECLARE v_subtotal_header INT;
    DECLARE v_ppn INT;

    SELECT harga INTO v_harga
    FROM barang
    WHERE idbarang = p_idbarang;

    SET v_subtotal_item = v_harga * p_jumlah;

    INSERT INTO detail_pengadaan (harga_satuan, jumlah, sub_total, idbarang, idpengadaan)
    VALUES (v_harga, p_jumlah, v_subtotal_item, p_idbarang, p_idpengadaan);

    SELECT IFNULL(SUM(sub_total), 0) INTO v_subtotal_header
    FROM detail_pengadaan
    WHERE idpengadaan = p_idpengadaan;

    SET v_ppn = ROUND(v_subtotal_header * 0.11);

    UPDATE pengadaan
    SET subtotal_nilai = v_subtotal_header,
        ppn = v_ppn,
        total_nilai = v_subtotal_header + v_ppn
    WHERE idpengadaan = p_idpengadaan;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_detailpenjualan` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_detailpenjualan`(
    IN p_idpenjualan INT,
    IN p_idbarang INT,
    IN p_jumlah INT
)
BEGIN
    DECLARE v_harga_jual INT;
    DECLARE v_subtotal_item INT;
    DECLARE v_subtotal_header INT;
    DECLARE v_ppn INT;

    SET v_harga_jual = fn_hargajual(p_idbarang);
    SET v_subtotal_item = v_harga_jual * p_jumlah;

    INSERT INTO detail_penjualan (harga_satuan, jumlah, subtotal, penjualan_idpenjualan, idbarang)
    VALUES (v_harga_jual, p_jumlah, v_subtotal_item, p_idpenjualan, p_idbarang);

    SELECT IFNULL(SUM(subtotal), 0) INTO v_subtotal_header
    FROM detail_penjualan
    WHERE penjualan_idpenjualan = p_idpenjualan;

    SET v_ppn = ROUND(v_subtotal_header * 0.11);

    UPDATE penjualan
    SET subtotal_nilai = v_subtotal_header,
        ppn = v_ppn,
        total_nilai = v_subtotal_header + v_ppn
    WHERE idpenjualan = p_idpenjualan;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_tambah_margin` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_tambah_margin`(
    IN p_persen DOUBLE,
    IN p_iduser INT
)
BEGIN

    UPDATE margin_penjualan SET `status` = 0;

    INSERT INTO margin_penjualan (persen, `status`, created_at, iduser)
    VALUES (p_persen, 1, NOW(), p_iduser);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_update_margin` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_update_margin`(
    IN p_idmargin INT,
    IN p_persen DOUBLE,
    IN p_status TINYINT
)
BEGIN

    IF p_status = 1 THEN
        UPDATE margin_penjualan SET `status` = 0;
    END IF;

    UPDATE margin_penjualan
    SET persen = p_persen,
        `status` = p_status,
        updated_at = NOW()
    WHERE idmargin_penjualan = p_idmargin;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `v_barang`
--

/*!50001 DROP VIEW IF EXISTS `v_barang`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_barang` AS select `b`.`idbarang` AS `idbarang`,`b`.`nama` AS `nama`,`b`.`jenis` AS `jenis`,`b`.`status` AS `status`,`s`.`nama_satuan` AS `nama_satuan`,`b`.`harga` AS `harga_dasar`,`fn_hargajual`(`b`.`idbarang`) AS `harga_jual_margin`,`fn_stokbarang`(`b`.`idbarang`) AS `stok_tersedia` from (`barang` `b` join `satuan` `s` on((`b`.`idsatuan` = `s`.`idsatuan`))) order by `b`.`idbarang` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_barang_vendor`
--

/*!50001 DROP VIEW IF EXISTS `v_barang_vendor`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_barang_vendor` AS select `vjb`.`idvendor` AS `idvendor`,`b`.`idbarang` AS `idbarang`,`b`.`nama` AS `nama_barang`,`b`.`jenis` AS `jenis`,`s`.`nama_satuan` AS `nama_satuan`,`b`.`harga` AS `harga_beli`,`b`.`status` AS `status` from ((`jenis_barang_vendor` `vjb` join `barang` `b` on((`vjb`.`jenis` = `b`.`jenis`))) join `satuan` `s` on((`b`.`idsatuan` = `s`.`idsatuan`))) where (`b`.`status` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_detail_penerimaan`
--

/*!50001 DROP VIEW IF EXISTS `v_detail_penerimaan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_detail_penerimaan` AS select `dpr`.`iddetail_penerimaan` AS `iddetail_penerimaan`,`dpr`.`idpenerimaan` AS `idpenerimaan`,`dpr`.`barang_idbarang` AS `idbarang`,`b`.`nama` AS `nama_barang`,`s`.`nama_satuan` AS `nama_satuan`,`dpr`.`jumlah_terima` AS `jumlah_terima`,`dpr`.`harga_satuan_terima` AS `harga_satuan_terima`,`dpr`.`sub_total_terima` AS `sub_total_terima`,ifnull((select sum(`dr`.`jumlah`) from `detail_retur` `dr` where (`dr`.`iddetail_penerimaan` = `dpr`.`iddetail_penerimaan`)),0) AS `sudah_diretur`,(`dpr`.`jumlah_terima` - ifnull((select sum(`dr`.`jumlah`) from `detail_retur` `dr` where (`dr`.`iddetail_penerimaan` = `dpr`.`iddetail_penerimaan`)),0)) AS `sisa_retur` from ((`detail_penerimaan` `dpr` join `barang` `b` on((`dpr`.`barang_idbarang` = `b`.`idbarang`))) join `satuan` `s` on((`b`.`idsatuan` = `s`.`idsatuan`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_detail_pengadaan`
--

/*!50001 DROP VIEW IF EXISTS `v_detail_pengadaan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_detail_pengadaan` AS select `dp`.`iddetail_pengadaan` AS `iddetail_pengadaan`,`dp`.`idpengadaan` AS `idpengadaan`,`dp`.`idbarang` AS `idbarang`,`b`.`nama` AS `nama_barang`,`s`.`nama_satuan` AS `nama_satuan`,`dp`.`harga_satuan` AS `harga_satuan`,`dp`.`jumlah` AS `jumlah`,`dp`.`sub_total` AS `sub_total`,ifnull((select sum(`dpr`.`jumlah_terima`) from (`detail_penerimaan` `dpr` join `penerimaan` `pr` on((`dpr`.`idpenerimaan` = `pr`.`idpenerimaan`))) where ((`pr`.`idpengadaan` = `dp`.`idpengadaan`) and (`dpr`.`barang_idbarang` = `dp`.`idbarang`))),0) AS `sudah_diterima`,(`dp`.`jumlah` - ifnull((select sum(`dpr`.`jumlah_terima`) from (`detail_penerimaan` `dpr` join `penerimaan` `pr` on((`dpr`.`idpenerimaan` = `pr`.`idpenerimaan`))) where ((`pr`.`idpengadaan` = `dp`.`idpengadaan`) and (`dpr`.`barang_idbarang` = `dp`.`idbarang`))),0)) AS `sisa_terima` from ((`detail_pengadaan` `dp` join `barang` `b` on((`dp`.`idbarang` = `b`.`idbarang`))) join `satuan` `s` on((`b`.`idsatuan` = `s`.`idsatuan`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_detail_penjualan`
--

/*!50001 DROP VIEW IF EXISTS `v_detail_penjualan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_detail_penjualan` AS select `dpj`.`iddetail_penjualan` AS `iddetail_penjualan`,`dpj`.`penjualan_idpenjualan` AS `idpenjualan`,`dpj`.`idbarang` AS `idbarang`,`b`.`nama` AS `nama_barang`,`s`.`nama_satuan` AS `nama_satuan`,`dpj`.`harga_satuan` AS `harga_satuan`,`dpj`.`jumlah` AS `jumlah`,`dpj`.`subtotal` AS `subtotal` from ((`detail_penjualan` `dpj` join `barang` `b` on((`dpj`.`idbarang` = `b`.`idbarang`))) join `satuan` `s` on((`b`.`idsatuan` = `s`.`idsatuan`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_detail_retur`
--

/*!50001 DROP VIEW IF EXISTS `v_detail_retur`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_detail_retur` AS select `dr`.`iddetail_retur` AS `iddetail_retur`,`dr`.`idretur` AS `idretur`,`dr`.`iddetail_penerimaan` AS `iddetail_penerimaan`,`dpr`.`barang_idbarang` AS `idbarang`,`b`.`nama` AS `nama_barang`,`s`.`nama_satuan` AS `nama_satuan`,`dr`.`jumlah` AS `jumlah`,`dr`.`alasan` AS `alasan` from (((`detail_retur` `dr` join `detail_penerimaan` `dpr` on((`dr`.`iddetail_penerimaan` = `dpr`.`iddetail_penerimaan`))) join `barang` `b` on((`dpr`.`barang_idbarang` = `b`.`idbarang`))) join `satuan` `s` on((`b`.`idsatuan` = `s`.`idsatuan`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_margin`
--

/*!50001 DROP VIEW IF EXISTS `v_margin`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_margin` AS select `m`.`idmargin_penjualan` AS `ID`,`m`.`persen` AS `Persen Margin`,`m`.`status` AS `Status Margin`,`m`.`created_at` AS `Waktu Dibuat`,`u`.`username` AS `Dibuat Oleh` from (`margin_penjualan` `m` join `user` `u` on((`m`.`iduser` = `u`.`iduser`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_penerimaan`
--

/*!50001 DROP VIEW IF EXISTS `v_penerimaan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_penerimaan` AS select `pr`.`idpenerimaan` AS `idpenerimaan`,`pr`.`created_at` AS `waktu_penerimaan`,`pr`.`status` AS `status`,`pr`.`idpengadaan` AS `idpengadaan`,`v`.`nama_vendor` AS `nama_vendor`,`v`.`badan_hukum` AS `badan_hukum`,`u`.`username` AS `diterima_oleh` from (((`penerimaan` `pr` join `pengadaan` `p` on((`pr`.`idpengadaan` = `p`.`idpengadaan`))) join `vendor` `v` on((`p`.`vendor_idvendor` = `v`.`idvendor`))) join `user` `u` on((`pr`.`iduser` = `u`.`iduser`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_pengadaan`
--

/*!50001 DROP VIEW IF EXISTS `v_pengadaan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_pengadaan` AS select `p`.`idpengadaan` AS `idpengadaan`,`p`.`timestamp` AS `waktu_pengadaan`,`p`.`vendor_idvendor` AS `vendor_idvendor`,`v`.`nama_vendor` AS `nama_vendor`,`v`.`badan_hukum` AS `badan_hukum`,`u`.`username` AS `dibuat_oleh`,`p`.`subtotal_nilai` AS `subtotal_nilai`,`p`.`ppn` AS `ppn`,`p`.`total_nilai` AS `total_nilai`,`p`.`status` AS `status` from ((`pengadaan` `p` join `vendor` `v` on((`p`.`vendor_idvendor` = `v`.`idvendor`))) join `user` `u` on((`p`.`user_iduser` = `u`.`iduser`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_penjualan`
--

/*!50001 DROP VIEW IF EXISTS `v_penjualan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_penjualan` AS select `pj`.`idpenjualan` AS `idpenjualan`,`pj`.`created_at` AS `waktu_penjualan`,`pj`.`subtotal_nilai` AS `subtotal_nilai`,`pj`.`ppn` AS `ppn`,`pj`.`total_nilai` AS `total_nilai`,`m`.`persen` AS `persen_margin`,`u`.`username` AS `kasir` from ((`penjualan` `pj` join `margin_penjualan` `m` on((`pj`.`idmargin_penjualan` = `m`.`idmargin_penjualan`))) join `user` `u` on((`pj`.`iduser` = `u`.`iduser`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_retur`
--

/*!50001 DROP VIEW IF EXISTS `v_retur`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_retur` AS select `r`.`idretur` AS `idretur`,`r`.`created_at` AS `waktu_retur`,`r`.`idpenerimaan` AS `idpenerimaan`,`pr`.`idpengadaan` AS `idpengadaan`,`v`.`nama_vendor` AS `nama_vendor`,`v`.`badan_hukum` AS `badan_hukum`,`u`.`username` AS `dibuat_oleh` from ((((`retur` `r` join `penerimaan` `pr` on((`r`.`idpenerimaan` = `pr`.`idpenerimaan`))) join `pengadaan` `p` on((`pr`.`idpengadaan` = `p`.`idpengadaan`))) join `vendor` `v` on((`p`.`vendor_idvendor` = `v`.`idvendor`))) join `user` `u` on((`r`.`iduser` = `u`.`iduser`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_role`
--

/*!50001 DROP VIEW IF EXISTS `v_role`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_role` AS select `role`.`idrole` AS `ID`,`role`.`nama_role` AS `Nama Role` from `role` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_satuan`
--

/*!50001 DROP VIEW IF EXISTS `v_satuan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_satuan` AS select `satuan`.`idsatuan` AS `ID`,`satuan`.`nama_satuan` AS `Nama Satuan` from `satuan` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_user`
--

/*!50001 DROP VIEW IF EXISTS `v_user`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_user` AS select `u`.`iduser` AS `iduser`,`u`.`username` AS `username`,`u`.`password` AS `password`,`u`.`idrole` AS `idrole`,`r`.`nama_role` AS `nama_role` from (`user` `u` join `role` `r` on((`u`.`idrole` = `r`.`idrole`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_vendor`
--

/*!50001 DROP VIEW IF EXISTS `v_vendor`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_vendor` AS select `vendor`.`idvendor` AS `ID`,`vendor`.`nama_vendor` AS `Nama Vendor`,`vendor`.`badan_hukum` AS `Badan Hukum` from `vendor` */;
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

-- Dump completed on 2026-12-11 14:39:14
