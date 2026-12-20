-- MySQL dump 10.13  Distrib 5.7.24, for Linux (x86_64)
--
-- Host: localhost    Database: sokak_hayvanlari_agi
-- ------------------------------------------------------
-- Server version	5.7.24

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `sokak_hayvanlari_agi`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `sokak_hayvanlari_agi` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci */;

USE `sokak_hayvanlari_agi`;

--
-- Table structure for table `asi_uyarilari`
--

DROP TABLE IF EXISTS `asi_uyarilari`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `asi_uyarilari` (
  `uyari_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `hayvan_asi_id` int(10) unsigned NOT NULL,
  `uyari_tarihi` date NOT NULL,
  `uyari_turu` enum('Tarihi Gecti','Yaklasiyor') COLLATE utf8mb4_turkish_ci NOT NULL DEFAULT 'Tarihi Gecti',
  `durum` enum('Acik','Kapatildi') COLLATE utf8mb4_turkish_ci NOT NULL DEFAULT 'Acik',
  `aciklama` varchar(200) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  PRIMARY KEY (`uyari_id`),
  UNIQUE KEY `uq_asi_uyarilari_kayit` (`hayvan_asi_id`,`uyari_turu`),
  CONSTRAINT `fk_asi_uyarilari_hayvan_asi` FOREIGN KEY (`hayvan_asi_id`) REFERENCES `hayvan_asilari` (`hayvan_asi_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asi_uyarilari`
--

LOCK TABLES `asi_uyarilari` WRITE;
/*!40000 ALTER TABLE `asi_uyarilari` DISABLE KEYS */;
INSERT INTO `asi_uyarilari` VALUES (1,1,'2026-05-11','Tarihi Gecti','Acik','Kuduz asisi yenilenmeli'),(2,2,'2026-06-16','Tarihi Gecti','Acik','Karma asi yenilenmeli'),(3,3,'2026-07-21','Tarihi Gecti','Acik','Kedi karma asisi yenilenmeli'),(4,4,'2026-08-06','Tarihi Gecti','Kapatildi','Asi randevusu olusturuldu'),(5,5,'2026-09-19','Tarihi Gecti','Acik','Losemi asisi yenilenmeli'),(6,6,'2026-10-02','Tarihi Gecti','Acik','Dis parazit uygulamasi yenilenmeli'),(7,7,'2026-11-13','Tarihi Gecti','Acik','Ic parazit uygulamasi yenilenmeli'),(8,8,'2026-11-16','Tarihi Gecti','Acik','Bronsin asisi yenilenmeli'),(9,9,'2026-11-29','Tarihi Gecti','Acik','Kedi karma asisi yenilenmeli'),(10,10,'2026-12-02','Tarihi Gecti','Acik','Kopek karma asisi yenilenmeli');
/*!40000 ALTER TABLE `asi_uyarilari` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `asilar`
--

DROP TABLE IF EXISTS `asilar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `asilar` (
  `asi_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `asi_adi` varchar(100) COLLATE utf8mb4_turkish_ci NOT NULL,
  `tekrar_suresi_ay` smallint(5) unsigned DEFAULT NULL,
  `aciklama` varchar(200) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  PRIMARY KEY (`asi_id`),
  UNIQUE KEY `uq_asilar_asi_adi` (`asi_adi`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asilar`
--

LOCK TABLES `asilar` WRITE;
/*!40000 ALTER TABLE `asilar` DISABLE KEYS */;
INSERT INTO `asilar` VALUES (1,'Kuduz Asisi',12,'Kedi ve kopekler icin yillik asi'),(2,'Kedi Karma Asisi',12,'Kediler icin karma asi'),(3,'Kopek Karma Asisi',12,'Kopekler icin karma asi'),(4,'Bronşin Asisi',12,'Kopeklerde solunum yolu hastaliklarina karsi'),(5,'Losemi Asisi',12,'Kedilerde losemiye karsi'),(6,'Ic Parazit Uygulamasi',3,'Kedi ve kopekler icin periyodik uygulama'),(7,'Dis Parazit Uygulamasi',3,'Kedi ve kopekler icin periyodik uygulama'),(8,'Mantar Asisi',12,'Veteriner karariyla uygulanir'),(9,'Koronavirus Asisi',12,'Kediler icin koruyucu uygulama'),(10,'Tetanos Asisi',12,'At ve esekler icin koruyucu asi');
/*!40000 ALTER TABLE `asilar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `besleme_kayitlari`
--

DROP TABLE IF EXISTS `besleme_kayitlari`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `besleme_kayitlari` (
  `besleme_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `gonullu_id` int(10) unsigned DEFAULT NULL,
  `nokta_id` int(10) unsigned NOT NULL,
  `besleme_tarihi` datetime NOT NULL,
  `mama_miktari_kg` decimal(5,2) NOT NULL,
  `su_birakildi_mi` tinyint(1) NOT NULL DEFAULT '1',
  `aciklama` varchar(200) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  PRIMARY KEY (`besleme_id`),
  KEY `fk_besleme_gonullu` (`gonullu_id`),
  KEY `fk_besleme_nokta` (`nokta_id`),
  CONSTRAINT `fk_besleme_gonullu` FOREIGN KEY (`gonullu_id`) REFERENCES `gonulluler` (`gonullu_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_besleme_nokta` FOREIGN KEY (`nokta_id`) REFERENCES `mama_noktalari` (`nokta_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `besleme_kayitlari`
--

LOCK TABLES `besleme_kayitlari` WRITE;
/*!40000 ALTER TABLE `besleme_kayitlari` DISABLE KEYS */;
INSERT INTO `besleme_kayitlari` VALUES (1,1,1,'2026-12-12 10:00:00',3.50,1,'Kuru mama birakildi'),(2,2,2,'2026-12-11 15:30:00',2.00,1,'Kaplar temizlendi'),(3,3,3,'2026-12-10 09:15:00',1.50,1,'Mama az oldugu icin bildirim yapildi'),(4,4,4,'2026-12-12 13:10:00',4.00,1,'Iki mama kabi dolduruldu'),(5,5,5,'2026-12-11 18:00:00',2.25,0,'Su kabi hasarliydi'),(6,6,6,'2026-12-12 11:45:00',3.00,1,'Nokta temiz birakildi'),(7,7,7,'2026-12-09 16:20:00',2.50,1,'Yedek mama depoya kondu'),(8,8,8,'2026-12-12 08:40:00',3.75,1,'Sabah beslemesi tamamlandi'),(9,9,9,'2026-12-10 17:05:00',1.25,1,'Mama destegi gerekiyor'),(10,1,10,'2026-12-11 12:25:00',2.75,1,'Duzenli kontrol yapildi');
/*!40000 ALTER TABLE `besleme_kayitlari` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_besleme_bi
BEFORE INSERT ON besleme_kayitlari
FOR EACH ROW
BEGIN
    IF NEW.mama_miktari_kg <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Mama miktari sifirdan buyuk olmalidir.';
    END IF;
    IF NEW.su_birakildi_mi NOT IN (0, 1) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Su birakildi bilgisi 0 veya 1 olmalidir.';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_besleme_bd
BEFORE DELETE ON besleme_kayitlari
FOR EACH ROW
BEGIN
    IF OLD.besleme_tarihi > NOW() THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ileri tarihli besleme kaydi silinemez.';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_besleme_ad
AFTER DELETE ON besleme_kayitlari
FOR EACH ROW
BEGIN
    UPDATE mama_noktalari
    SET son_kontrol_tarihi = (
        SELECT MAX(besleme_tarihi) FROM besleme_kayitlari WHERE nokta_id = OLD.nokta_id
    )
    WHERE nokta_id = OLD.nokta_id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `gonulluler`
--

DROP TABLE IF EXISTS `gonulluler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `gonulluler` (
  `gonullu_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ad` varchar(50) COLLATE utf8mb4_turkish_ci NOT NULL,
  `soyad` varchar(50) COLLATE utf8mb4_turkish_ci NOT NULL,
  `telefon` varchar(20) COLLATE utf8mb4_turkish_ci NOT NULL,
  `eposta` varchar(120) COLLATE utf8mb4_turkish_ci NOT NULL,
  `katilim_tarihi` date NOT NULL,
  `aktif_mi` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`gonullu_id`),
  UNIQUE KEY `uq_gonulluler_telefon` (`telefon`),
  UNIQUE KEY `uq_gonulluler_eposta` (`eposta`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gonulluler`
--

LOCK TABLES `gonulluler` WRITE;
/*!40000 ALTER TABLE `gonulluler` DISABLE KEYS */;
INSERT INTO `gonulluler` VALUES (1,'Ayse','Yilmaz','05000000001','ayse.yilmaz@example.com','2025-09-01',1),(2,'Mehmet','Kaya','05000000002','mehmet.kaya@example.com','2025-09-15',1),(3,'Elif','Demir','05000000003','elif.demir@example.com','2025-10-03',1),(4,'Can','Aydin','05000000004','can.aydin@example.com','2025-10-22',1),(5,'Selin','Arslan','05000000005','selin.arslan@example.com','2025-11-08',1),(6,'Mert','Celik','05000000006','mert.celik@example.com','2025-11-19',1),(7,'Derya','Sahin','05000000007','derya.sahin@example.com','2025-12-02',1),(8,'Burak','Koc','05000000008','burak.koc@example.com','2025-12-18',1),(9,'Ece','Acar','05000000009','ece.acar@example.com','2026-01-10',1),(10,'Okan','Polat','05000000010','okan.polat@example.com','2026-01-27',0);
/*!40000 ALTER TABLE `gonulluler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hayvan_asilari`
--

DROP TABLE IF EXISTS `hayvan_asilari`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `hayvan_asilari` (
  `hayvan_asi_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `hayvan_id` int(10) unsigned NOT NULL,
  `asi_id` int(10) unsigned NOT NULL,
  `uygulama_tarihi` date NOT NULL,
  `sonraki_asi_tarihi` date NOT NULL,
  `uygulayan_klinik` varchar(120) COLLATE utf8mb4_turkish_ci NOT NULL,
  `notlar` varchar(200) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  PRIMARY KEY (`hayvan_asi_id`),
  UNIQUE KEY `uq_hayvan_asilari_kayit` (`hayvan_id`,`asi_id`,`uygulama_tarihi`),
  KEY `fk_hayvan_asilari_asi` (`asi_id`),
  KEY `idx_sonraki_asi_tarihi` (`sonraki_asi_tarihi`),
  CONSTRAINT `fk_hayvan_asilari_asi` FOREIGN KEY (`asi_id`) REFERENCES `asilar` (`asi_id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_hayvan_asilari_hayvan` FOREIGN KEY (`hayvan_id`) REFERENCES `hayvanlar` (`hayvan_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hayvan_asilari`
--

LOCK TABLES `hayvan_asilari` WRITE;
/*!40000 ALTER TABLE `hayvan_asilari` DISABLE KEYS */;
INSERT INTO `hayvan_asilari` VALUES (1,1,1,'2025-05-10','2026-05-10','Ornek Pati Klinigi','Kontrol sorunsuz'),(2,2,3,'2025-06-15','2026-06-15','Ornek Dost Klinigi','Ikinci doz tamamlandi'),(3,3,2,'2025-07-20','2026-07-20','Ornek Yasam Klinigi','Tedavi sonrasi uygulandi'),(4,4,1,'2025-08-05','2026-08-05','Ornek Pati Klinigi',NULL),(5,5,5,'2025-09-18','2026-09-18','Ornek Umut Klinigi','Tekrar tarihi verildi'),(6,6,7,'2026-07-01','2026-10-01','Ornek Dost Klinigi',NULL),(7,7,6,'2026-08-12','2026-11-12','Ornek Yasam Klinigi','Agirlik kontrolu yapildi'),(8,8,4,'2025-11-15','2026-11-15','Ornek Umut Klinigi',NULL),(9,9,2,'2025-11-28','2026-11-28','Ornek Pati Klinigi','Goz tedavisi dikkate alinacak'),(10,10,3,'2025-12-01','2026-12-01','Ornek Dost Klinigi',NULL),(11,1,6,'2026-11-20','2027-02-20','Ornek Pati Klinigi','Gelecek tarihli kontrol'),(12,2,7,'2026-11-25','2027-02-25','Ornek Dost Klinigi','Gelecek tarihli kontrol'),(13,4,3,'2026-10-10','2027-10-10','Ornek Umut Klinigi','Yillik tekrar'),(14,5,2,'2026-10-22','2027-10-22','Ornek Yasam Klinigi','Yillik tekrar'),(15,8,1,'2026-12-05','2027-12-05','Ornek Pati Klinigi','Yillik tekrar');
/*!40000 ALTER TABLE `hayvan_asilari` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_hayvan_asisi_bi
BEFORE INSERT ON hayvan_asilari
FOR EACH ROW
BEGIN
    IF NEW.sonraki_asi_tarihi < NEW.uygulama_tarihi THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Sonraki asi tarihi uygulama tarihinden once olamaz.';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_hayvan_asisi_ai
AFTER INSERT ON hayvan_asilari
FOR EACH ROW
BEGIN
    IF NEW.sonraki_asi_tarihi < CURDATE() THEN
        INSERT INTO asi_uyarilari (hayvan_asi_id, uyari_tarihi, uyari_turu, durum, aciklama)
        VALUES (NEW.hayvan_asi_id, CURDATE(), 'Tarihi Gecti', 'Acik', 'Asi tarihi gecti; yenileme gerekli.')
        ON DUPLICATE KEY UPDATE uyari_tarihi = VALUES(uyari_tarihi), durum = 'Acik', aciklama = VALUES(aciklama);
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_hayvan_asisi_bu
BEFORE UPDATE ON hayvan_asilari
FOR EACH ROW
BEGIN
    IF NEW.sonraki_asi_tarihi < NEW.uygulama_tarihi THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Sonraki asi tarihi uygulama tarihinden once olamaz.';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_hayvan_asisi_au
AFTER UPDATE ON hayvan_asilari
FOR EACH ROW
BEGIN
    IF NEW.sonraki_asi_tarihi < CURDATE() AND NEW.sonraki_asi_tarihi <> OLD.sonraki_asi_tarihi THEN
        INSERT INTO asi_uyarilari (hayvan_asi_id, uyari_tarihi, uyari_turu, durum, aciklama)
        VALUES (NEW.hayvan_asi_id, CURDATE(), 'Tarihi Gecti', 'Acik', 'Asi tarihi gecti; yenileme gerekli.')
        ON DUPLICATE KEY UPDATE uyari_tarihi = VALUES(uyari_tarihi), durum = 'Acik', aciklama = VALUES(aciklama);
    ELSEIF NEW.sonraki_asi_tarihi >= CURDATE() THEN
        UPDATE asi_uyarilari SET durum = 'Kapatildi', aciklama = 'Asi tarihi guncellendi.'
        WHERE hayvan_asi_id = NEW.hayvan_asi_id AND uyari_turu = 'Tarihi Gecti' AND durum = 'Acik';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `hayvan_turleri`
--

DROP TABLE IF EXISTS `hayvan_turleri`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `hayvan_turleri` (
  `tur_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `tur_adi` varchar(40) COLLATE utf8mb4_turkish_ci NOT NULL,
  `aciklama` varchar(200) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `kayit_zamani` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`tur_id`),
  UNIQUE KEY `uq_hayvan_turleri_tur_adi` (`tur_adi`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hayvan_turleri`
--

LOCK TABLES `hayvan_turleri` WRITE;
/*!40000 ALTER TABLE `hayvan_turleri` DISABLE KEYS */;
INSERT INTO `hayvan_turleri` VALUES (1,'Kedi','Sokakta yasayan veya gecici bakimdaki kediler','2026-12-19 13:01:09'),(2,'Kopek','Sokakta yasayan veya gecici bakimdaki kopekler','2026-12-19 13:01:09'),(3,'Kus','Yarali ya da bakima ihtiyaci olan kuslar','2026-12-19 13:01:09'),(4,'Tavsan','Terk edilmis evcil tavsanlar','2026-12-19 13:01:09'),(5,'Kirpi','Tedaviye ihtiyaci olan kirpiler','2026-12-19 13:01:09'),(6,'Kaplumbaga','Koruma altina alinan kaplumbagalar','2026-12-19 13:01:09'),(7,'Keci','Kirsal bolgede bulunan keciler','2026-12-19 13:01:09'),(8,'Esek','Bakima ihtiyaci olan esekler','2026-12-19 13:01:09'),(9,'At','Gecici bakima alinan atlar','2026-12-19 13:01:09'),(10,'Diger','Listede bulunmayan hayvan turleri','2026-12-19 13:01:09');
/*!40000 ALTER TABLE `hayvan_turleri` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hayvanlar`
--

DROP TABLE IF EXISTS `hayvanlar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `hayvanlar` (
  `hayvan_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `tur_id` int(10) unsigned NOT NULL,
  `hayvan_adi` varchar(60) COLLATE utf8mb4_turkish_ci NOT NULL,
  `cinsiyet` enum('Disi','Erkek','Bilinmiyor') COLLATE utf8mb4_turkish_ci NOT NULL DEFAULT 'Bilinmiyor',
  `tahmini_dogum_tarihi` date DEFAULT NULL,
  `renk` varchar(60) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `saglik_durumu` varchar(150) COLLATE utf8mb4_turkish_ci NOT NULL,
  `bulundugu_bolge` varchar(150) COLLATE utf8mb4_turkish_ci NOT NULL,
  `sahiplendirme_durumu` enum('Uygun','Tedavide','Basvuru Var','Sahiplendirildi') COLLATE utf8mb4_turkish_ci NOT NULL DEFAULT 'Uygun',
  `kayit_tarihi` date NOT NULL,
  PRIMARY KEY (`hayvan_id`),
  KEY `fk_hayvanlar_tur` (`tur_id`),
  KEY `idx_sahiplendirme_durumu` (`sahiplendirme_durumu`),
  CONSTRAINT `fk_hayvanlar_tur` FOREIGN KEY (`tur_id`) REFERENCES `hayvan_turleri` (`tur_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hayvanlar`
--

LOCK TABLES `hayvanlar` WRITE;
/*!40000 ALTER TABLE `hayvanlar` DISABLE KEYS */;
INSERT INTO `hayvanlar` VALUES (1,1,'Pamuk','Disi','2023-04-10','Beyaz','Genel durumu iyi','Bornova Buyukpark','Uygun','2026-01-12'),(2,2,'Karabas','Erkek','2021-06-15','Siyah','Genel durumu iyi','Buca Hasanağa Bahcesi','Uygun','2026-01-18'),(3,1,'Tekir','Erkek','2024-02-01','Tekir','Kontrol altinda','Karsiyaka Iskele','Tedavide','2026-02-05'),(4,2,'Zeytin','Disi','2022-09-20','Kahverengi','Genel durumu iyi','Konak Kulturpark','Basvuru Var','2026-02-11'),(5,1,'Boncuk','Disi','2023-11-12','Siyah beyaz','Genel durumu iyi','Bayrakli Sahil','Uygun','2026-03-02'),(6,2,'Duman','Erkek','2020-05-08','Gri','Eklem kontrolu gerekiyor','Gaziemir Sevgi Yolu','Tedavide','2026-03-16'),(7,1,'Minnos','Disi','2025-01-15','Sarman','Genel durumu iyi','Balçova Inciralti','Uygun','2026-04-07'),(8,2,'Cesur','Erkek','2022-03-23','Acik kahverengi','Genel durumu iyi','Narlidere Sahil','Uygun','2026-04-18'),(9,1,'Gece','Bilinmiyor','2024-07-01','Siyah','Goz tedavisi suruyor','Cigli Kent Hastanesi Cevresi','Tedavide','2026-05-09'),(10,2,'Tarçin','Disi','2023-08-30','Tarçin rengi','Genel durumu iyi','Guzelbahce Meydan','Sahiplendirildi','2026-05-22');
/*!40000 ALTER TABLE `hayvanlar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mama_noktalari`
--

DROP TABLE IF EXISTS `mama_noktalari`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mama_noktalari` (
  `nokta_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nokta_adi` varchar(100) COLLATE utf8mb4_turkish_ci NOT NULL,
  `ilce` varchar(60) COLLATE utf8mb4_turkish_ci NOT NULL,
  `adres` varchar(200) COLLATE utf8mb4_turkish_ci NOT NULL,
  `enlem` decimal(9,6) DEFAULT NULL,
  `boylam` decimal(9,6) DEFAULT NULL,
  `mama_durumu` enum('Yeterli','Az','Bos') COLLATE utf8mb4_turkish_ci NOT NULL DEFAULT 'Az',
  `son_kontrol_tarihi` datetime DEFAULT NULL,
  `aktif_mi` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`nokta_id`),
  UNIQUE KEY `uq_mama_noktalari_nokta_adi` (`nokta_adi`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mama_noktalari`
--

LOCK TABLES `mama_noktalari` WRITE;
/*!40000 ALTER TABLE `mama_noktalari` DISABLE KEYS */;
INSERT INTO `mama_noktalari` VALUES (1,'Buyukpark Girisi','Bornova','Kazim Dirik Mahallesi Buyukpark girisi',38.462300,27.216900,'Yeterli','2026-12-12 10:00:00',1),(2,'Hasanaga Kuzey Kapi','Buca','Adatepe Mahallesi park kuzey kapisi',38.386000,27.166800,'Az','2026-12-11 15:30:00',1),(3,'Iskele Kedi Evi','Karsiyaka','Karsiyaka Iskele arkasi',38.455300,27.120700,'Bos','2026-12-10 09:15:00',1),(4,'Kulturpark Dogu','Konak','Kulturpark dogu kapisi',38.428500,27.144100,'Yeterli','2026-12-12 13:10:00',1),(5,'Bayrakli Sahil Yolu','Bayrakli','Sahil yuruyus yolu ikinci durak',38.463600,27.166400,'Az','2026-12-11 18:00:00',1),(6,'Sevgi Yolu Noktasi','Gaziemir','Sevgi Yolu meydan girisi',38.323200,27.130600,'Yeterli','2026-12-12 11:45:00',1),(7,'Inciralti Kent Ormani','Balçova','Kent ormani bisiklet yolu basi',38.411200,27.042600,'Az','2026-12-09 16:20:00',1),(8,'Narlidere Sahil','Narlidere','Sahil parki spor alani yani',38.397800,27.009500,'Yeterli','2026-12-12 08:40:00',1),(9,'Kent Hastanesi Parki','Cigli','Hastane karsisi yesil alan',38.506900,27.049800,'Bos','2026-12-10 17:05:00',1),(10,'Guzelbahce Meydan','Guzelbahce','Merkez meydani otobus duragi arkasi',38.370600,26.889500,'Az','2026-12-11 12:25:00',1);
/*!40000 ALTER TABLE `mama_noktalari` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sahiplenme_basvurulari`
--

DROP TABLE IF EXISTS `sahiplenme_basvurulari`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sahiplenme_basvurulari` (
  `basvuru_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `hayvan_id` int(10) unsigned NOT NULL,
  `sorumlu_gonullu_id` int(10) unsigned DEFAULT NULL,
  `basvuran_ad_soyad` varchar(100) COLLATE utf8mb4_turkish_ci NOT NULL,
  `telefon` varchar(20) COLLATE utf8mb4_turkish_ci NOT NULL,
  `eposta` varchar(120) COLLATE utf8mb4_turkish_ci NOT NULL,
  `basvuru_tarihi` date NOT NULL,
  `konut_tipi` enum('Daire','Mustakil Ev','Diger') COLLATE utf8mb4_turkish_ci NOT NULL,
  `durum` enum('Beklemede','Inceleniyor','Onaylandi','Reddedildi') COLLATE utf8mb4_turkish_ci NOT NULL DEFAULT 'Beklemede',
  `aciklama` varchar(250) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  PRIMARY KEY (`basvuru_id`),
  KEY `fk_basvuru_hayvan` (`hayvan_id`),
  KEY `fk_basvuru_gonullu` (`sorumlu_gonullu_id`),
  CONSTRAINT `fk_basvuru_gonullu` FOREIGN KEY (`sorumlu_gonullu_id`) REFERENCES `gonulluler` (`gonullu_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_basvuru_hayvan` FOREIGN KEY (`hayvan_id`) REFERENCES `hayvanlar` (`hayvan_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sahiplenme_basvurulari`
--

LOCK TABLES `sahiplenme_basvurulari` WRITE;
/*!40000 ALTER TABLE `sahiplenme_basvurulari` DISABLE KEYS */;
INSERT INTO `sahiplenme_basvurulari` VALUES (1,1,1,'Deniz Aksoy','05550000001','deniz.aksoy@example.com','2026-10-02','Daire','Beklemede','Evde baska hayvan yok'),(2,2,2,'Emre Gun','05550000002','emre.gun@example.com','2026-10-08','Mustakil Ev','Inceleniyor','Bahce kosullari incelenecek'),(3,4,3,'Seda Uysal','05550000003','seda.uysal@example.com','2026-10-15','Daire','Onaylandi','On gorusme tamamlandi'),(4,5,4,'Kerem Ekin','05550000004','kerem.ekin@example.com','2026-10-23','Daire','Reddedildi','Konut kosullari uygun bulunmadi'),(5,7,5,'Ipek Tan','05550000005','ipek.tan@example.com','2026-11-01','Mustakil Ev','Beklemede','Ilk gorusme planlanacak'),(6,8,6,'Tolga Kurt','05550000006','tolga.kurt@example.com','2026-11-09','Daire','Inceleniyor','Aile gorusmesi bekleniyor'),(7,1,7,'Naz Erol','05550000007','naz.erol@example.com','2026-11-16','Diger','Reddedildi','Basvuru geri cekildi'),(8,2,8,'Arda Sezer','05550000008','arda.sezer@example.com','2026-11-24','Mustakil Ev','Beklemede','Bahce fotograflari beklenecek'),(9,5,9,'Ceren Isik','05550000009','ceren.isik@example.com','2026-12-02','Daire','Inceleniyor','Veteriner referansi kontrol edilecek'),(10,10,1,'Bora Tekin','05550000010','bora.tekin@example.com','2026-09-12','Mustakil Ev','Onaylandi','Sahiplendirme tamamlandi');
/*!40000 ALTER TABLE `sahiplenme_basvurulari` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `vw_geciken_asilar`
--

DROP TABLE IF EXISTS `vw_geciken_asilar`;
/*!50001 DROP VIEW IF EXISTS `vw_geciken_asilar`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vw_geciken_asilar` AS SELECT 
 1 AS `hayvan_adi`,
 1 AS `asi_adi`,
 1 AS `sonraki_asi_tarihi`,
 1 AS `gecikme_gun`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_sahiplendirilebilir_hayvanlar`
--

DROP TABLE IF EXISTS `vw_sahiplendirilebilir_hayvanlar`;
/*!50001 DROP VIEW IF EXISTS `vw_sahiplendirilebilir_hayvanlar`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vw_sahiplendirilebilir_hayvanlar` AS SELECT 
 1 AS `hayvan_id`,
 1 AS `hayvan_adi`,
 1 AS `tur_adi`,
 1 AS `bulundugu_bolge`,
 1 AS `sahiplendirme_durumu`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'sokak_hayvanlari_agi'
--

--
-- Dumping routines for database 'sokak_hayvanlari_agi'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_asi_uyarilarini_listele` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_asi_uyarilarini_listele`()
BEGIN
    SELECT au.uyari_id, h.hayvan_adi, a.asi_adi, ha.sonraki_asi_tarihi,
           au.uyari_turu, au.durum, au.aciklama
    FROM asi_uyarilari AS au
    INNER JOIN hayvan_asilari AS ha ON ha.hayvan_asi_id = au.hayvan_asi_id
    INNER JOIN hayvanlar AS h ON h.hayvan_id = ha.hayvan_id
    INNER JOIN asilar AS a ON a.asi_id = ha.asi_id
    ORDER BY au.durum, ha.sonraki_asi_tarihi;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_basvuru_durumunu_guncelle` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_basvuru_durumunu_guncelle`(
    IN p_basvuru_id INT UNSIGNED,
    IN p_yeni_durum VARCHAR(20)
)
BEGIN
    DECLARE v_hayvan_id INT UNSIGNED DEFAULT NULL;

    
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_yeni_durum NOT IN ('Inceleniyor', 'Onaylandi', 'Reddedildi') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Gecersiz basvuru durumu.';
    END IF;

    START TRANSACTION;

    
    SELECT hayvan_id INTO v_hayvan_id
    FROM sahiplenme_basvurulari
    WHERE basvuru_id = p_basvuru_id
      AND durum IN ('Beklemede', 'Inceleniyor')
    FOR UPDATE;

    IF v_hayvan_id IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Acik basvuru bulunamadi.';
    END IF;

    UPDATE sahiplenme_basvurulari
    SET durum = p_yeni_durum
    WHERE basvuru_id = p_basvuru_id;

    IF p_yeni_durum = 'Onaylandi' THEN
        UPDATE hayvanlar
        SET sahiplendirme_durumu = 'Sahiplendirildi'
        WHERE hayvan_id = v_hayvan_id;

        
        UPDATE sahiplenme_basvurulari
        SET durum = 'Reddedildi'
        WHERE hayvan_id = v_hayvan_id
          AND durum IN ('Beklemede', 'Inceleniyor');
    END IF;

    
    IF p_yeni_durum = 'Reddedildi' THEN
        UPDATE hayvanlar
        SET sahiplendirme_durumu = 'Uygun'
        WHERE hayvan_id = v_hayvan_id
          AND sahiplendirme_durumu = 'Basvuru Var'
          AND NOT EXISTS (
              SELECT 1 FROM sahiplenme_basvurulari
              WHERE hayvan_id = v_hayvan_id AND durum <> 'Reddedildi'
          );
    END IF;

    COMMIT;

    SELECT 'Basvuru durumu guncellendi.' AS mesaj;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_bekleyen_basvuruyu_sil` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_bekleyen_basvuruyu_sil`(IN p_basvuru_id INT UNSIGNED)
BEGIN
    DECLARE v_hayvan_id INT UNSIGNED DEFAULT NULL;
    DECLARE v_durum VARCHAR(20) DEFAULT NULL;
    SELECT hayvan_id, durum INTO v_hayvan_id, v_durum
    FROM sahiplenme_basvurulari WHERE basvuru_id = p_basvuru_id;
    IF v_hayvan_id IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Basvuru bulunamadi.';
    END IF;
    IF v_durum <> 'Beklemede' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Yalnizca bekleyen basvurular silinebilir.';
    END IF;
    DELETE FROM sahiplenme_basvurulari WHERE basvuru_id = p_basvuru_id;
    UPDATE hayvanlar SET sahiplendirme_durumu = 'Uygun'
    WHERE hayvan_id = v_hayvan_id AND sahiplendirme_durumu = 'Basvuru Var'
      AND NOT EXISTS (SELECT 1 FROM sahiplenme_basvurulari sb
                      WHERE sb.hayvan_id = v_hayvan_id AND sb.durum IN ('Beklemede', 'Inceleniyor'));
    SELECT 'Bekleyen basvuru silindi.' AS mesaj;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_besleme_kaydi_ekle` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_besleme_kaydi_ekle`(
    IN p_gonullu_id INT UNSIGNED,
    IN p_nokta_id INT UNSIGNED,
    IN p_mama_miktari_kg DECIMAL(5,2),
    IN p_su_birakildi_mi TINYINT,
    IN p_aciklama VARCHAR(200)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
    IF p_mama_miktari_kg <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Mama miktari sifirdan buyuk olmalidir.';
    END IF;
    START TRANSACTION;
    INSERT INTO besleme_kayitlari
        (gonullu_id, nokta_id, besleme_tarihi, mama_miktari_kg, su_birakildi_mi, aciklama)
    VALUES (NULLIF(p_gonullu_id, 0), p_nokta_id, NOW(), p_mama_miktari_kg,
            p_su_birakildi_mi, NULLIF(p_aciklama, ''));
    UPDATE mama_noktalari SET son_kontrol_tarihi = NOW() WHERE nokta_id = p_nokta_id;
    COMMIT;
    SELECT LAST_INSERT_ID() AS besleme_id, 'Besleme kaydi eklendi.' AS mesaj;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_gonulluleri_listele` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_gonulluleri_listele`()
BEGIN
    SELECT gonullu_id, CONCAT(ad, ' ', soyad) AS ad_soyad, telefon,
           eposta, katilim_tarihi,
           IF(aktif_mi = 1, 'Aktif', 'Pasif') AS durum
    FROM gonulluler ORDER BY aktif_mi DESC, ad, soyad;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_gonullu_besleme_ozeti` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_gonullu_besleme_ozeti`(IN p_min_toplam_kg DECIMAL(8,2))
BEGIN
    SELECT g.gonullu_id, CONCAT(g.ad, ' ', g.soyad) AS gonullu,
           COUNT(b.besleme_id) AS besleme_sayisi,
           COALESCE(SUM(b.mama_miktari_kg), 0) AS toplam_mama_kg
    FROM gonulluler g
    LEFT JOIN besleme_kayitlari b ON b.gonullu_id = g.gonullu_id
    GROUP BY g.gonullu_id, g.ad, g.soyad
    HAVING COALESCE(SUM(b.mama_miktari_kg), 0) >= COALESCE(p_min_toplam_kg, 0)
    ORDER BY toplam_mama_kg DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_hayvanlari_durumuna_gore_listele` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_hayvanlari_durumuna_gore_listele`(IN p_durum VARCHAR(30))
BEGIN
    SELECT h.hayvan_id, h.hayvan_adi, ht.tur_adi, h.sahiplendirme_durumu,
           (SELECT COUNT(*) FROM sahiplenme_basvurulari sb WHERE sb.hayvan_id = h.hayvan_id) AS basvuru_sayisi
    FROM hayvanlar h
    INNER JOIN hayvan_turleri ht ON ht.tur_id = h.tur_id
    WHERE p_durum IS NULL OR h.sahiplendirme_durumu = p_durum
    ORDER BY h.hayvan_adi;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_hayvanlari_listele` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_hayvanlari_listele`()
BEGIN
    SELECT h.hayvan_id, h.hayvan_adi, ht.tur_adi, h.cinsiyet,
           h.saglik_durumu, h.bulundugu_bolge, h.sahiplendirme_durumu
    FROM hayvanlar AS h
    INNER JOIN hayvan_turleri AS ht ON ht.tur_id = h.tur_id
    ORDER BY h.hayvan_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_mama_noktalarini_listele` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_mama_noktalarini_listele`()
BEGIN
    SELECT nokta_id, nokta_adi, ilce, adres, mama_durumu, son_kontrol_tarihi
    FROM mama_noktalari WHERE aktif_mi = 1
    ORDER BY FIELD(mama_durumu, 'Bos', 'Az', 'Yeterli'), nokta_adi;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_sahiplenme_basvurusu_ekle` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_sahiplenme_basvurusu_ekle`(
    IN p_hayvan_id INT UNSIGNED,
    IN p_sorumlu_gonullu_id INT UNSIGNED,
    IN p_basvuran_ad_soyad VARCHAR(100),
    IN p_telefon VARCHAR(20),
    IN p_eposta VARCHAR(120),
    IN p_konut_tipi VARCHAR(20),
    IN p_aciklama VARCHAR(250)
)
BEGIN
    DECLARE v_hayvan_sayisi INT DEFAULT 0;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
    SELECT COUNT(*) INTO v_hayvan_sayisi FROM hayvanlar
    WHERE hayvan_id = p_hayvan_id
      AND sahiplendirme_durumu IN ('Uygun', 'Basvuru Var');
    IF v_hayvan_sayisi = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Hayvan bulunamadi veya basvuruya uygun degil.';
    END IF;
    IF p_konut_tipi NOT IN ('Daire', 'Mustakil Ev', 'Diger') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Gecersiz konut tipi.';
    END IF;
    START TRANSACTION;
    INSERT INTO sahiplenme_basvurulari
        (hayvan_id, sorumlu_gonullu_id, basvuran_ad_soyad, telefon, eposta,
         basvuru_tarihi, konut_tipi, durum, aciklama)
    VALUES (p_hayvan_id, NULLIF(p_sorumlu_gonullu_id, 0), p_basvuran_ad_soyad,
            p_telefon, p_eposta, CURDATE(), p_konut_tipi, 'Beklemede', NULLIF(p_aciklama, ''));
    UPDATE hayvanlar SET sahiplendirme_durumu = 'Basvuru Var'
    WHERE hayvan_id = p_hayvan_id AND sahiplendirme_durumu = 'Uygun';
    COMMIT;
    SELECT LAST_INSERT_ID() AS basvuru_id, 'Basvuru basariyla kaydedildi.' AS mesaj;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `sokak_hayvanlari_agi`
--

USE `sokak_hayvanlari_agi`;

--
-- Final view structure for view `vw_geciken_asilar`
--

/*!50001 DROP VIEW IF EXISTS `vw_geciken_asilar`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_geciken_asilar` AS select `h`.`hayvan_adi` AS `hayvan_adi`,`a`.`asi_adi` AS `asi_adi`,`ha`.`sonraki_asi_tarihi` AS `sonraki_asi_tarihi`,(to_days(curdate()) - to_days(`ha`.`sonraki_asi_tarihi`)) AS `gecikme_gun` from ((`hayvan_asilari` `ha` join `hayvanlar` `h` on((`h`.`hayvan_id` = `ha`.`hayvan_id`))) join `asilar` `a` on((`a`.`asi_id` = `ha`.`asi_id`))) where (`ha`.`sonraki_asi_tarihi` < curdate()) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_sahiplendirilebilir_hayvanlar`
--

/*!50001 DROP VIEW IF EXISTS `vw_sahiplendirilebilir_hayvanlar`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_sahiplendirilebilir_hayvanlar` AS select `h`.`hayvan_id` AS `hayvan_id`,`h`.`hayvan_adi` AS `hayvan_adi`,`t`.`tur_adi` AS `tur_adi`,`h`.`bulundugu_bolge` AS `bulundugu_bolge`,`h`.`sahiplendirme_durumu` AS `sahiplendirme_durumu` from (`hayvanlar` `h` join `hayvan_turleri` `t` on((`t`.`tur_id` = `h`.`tur_id`))) where (`h`.`sahiplendirme_durumu` in ('Uygun','Basvuru Var')) */;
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

-- Dump completed on 2026-12-19 13:01:10
