-- MySQL dump 10.13  Distrib 8.0.37, for Win64 (x86_64)
--
-- Host: localhost    Database: db_hotel
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.28-MariaDB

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
-- Table structure for table `adicionais`
--

DROP TABLE IF EXISTS `adicionais`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adicionais` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) NOT NULL,
  `preco` double NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adicionais`
--

LOCK TABLES `adicionais` WRITE;
/*!40000 ALTER TABLE `adicionais` DISABLE KEYS */;
INSERT INTO `adicionais` VALUES (1,'Fronha', 1.23),(4,'Café da Manha',35),(5,'Shampoo',15),(6,'Janela',75),(7,'Pessoa',60.5),(8,'teste rota',123),(9,'teste rota',123);
/*!40000 ALTER TABLE `adicionais` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cargos`
--

DROP TABLE IF EXISTS `cargos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cargos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cargos`
--

LOCK TABLES `cargos` WRITE;
/*!40000 ALTER TABLE `cargos` DISABLE KEYS */;
INSERT INTO `cargos` VALUES (1,'admin'),(2,'funcionario'),(3,'cliente');
/*!40000 ALTER TABLE `cargos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) NOT NULL,
  `cpf` varchar(255) NOT NULL,
  `telefone` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `cargo_id` int(11) NOT NULL DEFAULT 3,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`),
  KEY `cargo_id` (`cargo_id`),
  CONSTRAINT `clientes_ibfk_1` FOREIGN KEY (`cargo_id`) REFERENCES `cargos` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES (2,'Fulano','123','159999999','teste@teste.com','$2y$10$2JM98S0x6HLmAMCA0bXOxON/ERwC4l8POXPv7pTLt1h..r/vzJKjS',3),(3,'Jeff Rayner','123','159999999','jeff@g.com','$2y$10$qi1KcNQIDPLSJEAt7Uxd0uexviL2EGw4dIF1Vd.Unfx9xSR5Qk7ne',3),(4,'beltrano','123','159999999','beltrano@g.com','$2y$10$rdPisyZSXlroOz.HWpCvMOKCAmnP64ws3dBPHUOWwFDN.xZvO6/9K',3),(5,'Pamella Pereto','123456','147258','pamella@email.com','$2y$10$/Dq8eRv9RCr6hdyWsVUFpOhBYcB0cd3g4aRQIhMJNlRox.LEbCMhK',3),(6,'uira','123','123','uira@email.com','$2y$10$hUvdB6srJAFeiKuAFHF5qOqAamW1W1ZQCZPeijKV78EeycTQJDMOC',3),(7,'Matheus Possonato','123456','789456','possonato@gmail.com','$2y$10$hmzLKf8NLV7YvOFDKe7SF.pvnPPxfrHNU9dH486PWObjpmcAj..1G',3),(8,'João','123456','789456','joao@gmail.com','$2y$10$d8.IcFeP83nJFufPeo0OEu2jPtXChq3eihMMbtMKG9jl8sMUruGN2',3),(9,'Senha: mechamadelord','123456789','15987654321','lord@hihi.com','$2y$10$D2.OLXHFGhL7do4K88ov..Sss286Aw6ctNBpTI0qT8Ic1s4.7E/KW',3),(10,'Senha: mechamadelord','123456789','15987654321','lord@hihi.com','$2y$10$eVvzbJ9WcR0RMPsp5RMWce87WgQp1bNX.oDsq9fZy729osCcSNMqG',3),(11,'Senha: mechamadelord','123456789','15987654321','lord@hihi.com','$2y$10$loBUCtiBzzJ7gGdjAJxSr.3CHxAHV/x2RBFT3rKznBcHFuVsQRXi.',3),(12,'beltrano@g.com','99887766','11999999999','senha123','ahhaha',2),(13,'beltrano@g.com','99887766','11999999999','senha123','ahhaha',2),(14,'beltrano@g.com','99887766','11999999999','senha123','ahhaha',2),(15,'beltrano@g.com','99887766','11999999999','senha123','ahhaha',2),(16,'beltrano@g.com','99887766','11999999999','senha123','ahhaha',2),(17,'beltrano@g.com','99887766','11999999999','senha123','ahhaha',2),(18,'beltrano@g.com','99887766','11999999999','senha123','ahhaha',2),(19,'beltrano@g.com','99887766','11999999999','senha123','ahhaha',2),(20,'beltrano@g.com','99887766','11999999999','senha123','ahhaha',2),(21,'beltrano@g.com','99887766','11999999999','senha123','ahhaha',2),(22,'beltrano@g.com','99887766','11999999999','senha123','ahhaha',2),(23,'beltrano@g.com','99887766','11999999999','senha123','ahhaha',2),(24,'beltrano@g.com','99887766','11999999999','senha123','ahhaha',2),(25,'jujudopix@example.com','99887766','11999999999','123','ahhaha',2),(26,'jujudopix@example.com','99887766','11999999999','123','ahhaha',2),(27,'jujudopix@example.com','99887766','11999999999','123','ahhaha',2),(29,'pedro','343434','3223232','pedropedro@gmail.com','$2b$10$Ccw.oZZOm3DBphl5AVYJN.WeB5cLJTIt0dGhyHA5UJpCvPmS/llIW',2),(30,'pedro','343434','3223232','pedropedro@gmail.com','$2b$10$tdHU7hvoT7xxvLQxORm1ju1i5NteSQ94tDXH1uIu4t2Tl7E.FyMjO',2),(31,'pedro','343434','3223232','pedropedro@gmail.com','$2b$10$C1mPc6ojOnBHCZVWMtkO3uLhNfjOYWOwq6PlZ4l7kvcgAVUiI4Sxy',2),(32,'pedro','343434','3223232','pedropedro@gmail.com','$2b$10$bbMy8yU6Ho43eHNL0tAKI.9bFqgqTQpznvdICi6NIFN8CVg9gW72a',2),(33,'pedro','343434','3223232','pedropedro@gmail.com','$2b$10$szckpmNkcilp8Ex3vq7Jt.z2f643.mycD4Vidf06hKQ5oO1pNZo7O',2),(34,'pedro','343434','3223232','pedropedro@gmail.com','$2b$10$ZCYtkBKYCDAepwQvvbCKEO4PunDBCRfbvt0W1fnW8kwdKOiqJxH9G',2),(35,'pedro','343434','3223232','pedropedro@gmail.com','$2b$10$kUjpH/4kUazbMuuV9CY9Q.AQaGmnDYreP0ckbGTLhOzRUlfn9F.BK',2),(36,'pedro','343434','3223232','pedropedro@gmail.com','$2b$10$v.H.9uM6itPgsl/jePus4ODXp.PIy/NZqMb6SbnemCXMGs3Kh41vy',2),(37,'pedro','343434','3223232','pedropedro@gmail.com','$2b$10$cSLTQnxw2yQFF9di1.6m2OYs3i9hVFb/hm26i5xIc0rHdAXqElpFO',2),(38,'pedro','343434','3223232','pedropedro@gmail.com','$2b$10$WUzgOUM9GhPyej1b9VG7geJKDthCnE6qowWHVUmEXcNncZTwLMYIW',2),(39,'pedro','343434','3223232','pedropedro@gmail.com','$2b$10$xFpSG/NWyXaRR/U4WgpcKOwp540wWuMKQKiQ7GQSsf4dqj1977dwK',2),(40,'pedro','343434','3223232','pedropedro@gmail.com','$2b$10$NZhXlszuXY8uVhwI3PxMeulokrqr5sEPuku4ApV74PiykGSYRIaZ6',2),(41,'pedro','343434','3223232','pedropedro@gmail.com','$2b$10$NZPQDrAfZ/ew4aZybzDxKuusntfjalPikGp0OYl2Decx54TRGJf5y',2),(42,'pedro','343434','3223232','pedropedro@gmail.com','$2b$10$3tsazugOOiX3NiSkiLvDRufZyCbUtjq9X1JRxn8ILywYkANSvmdNe',2),(43,'pedro','343434','3223232','pedropedro@gmail.com','$2b$10$FR0.N0cWQChWYjpTrpE3Cu8CvB2UImZU6.YNNp43cty3rDLL4A8aG',2),(44,'pedro','343434','3223232','pedropedro@gmail.com','$2b$10$3.ZaWc2vN70XnrUlwVs/LOjHY9s7oV44QPzYSh3KDCZfauACxysXS',2),(45,'pedro','343434','3223232','pedropedro@gmail.com','$2b$10$dRNg2tMdKF9yW1nqgb4oa.JRRMx1zRTATm54BekzvBvEnheVWI4wW',2),(46,'pedro','343434','3223232','pedropedro@gmail.com','$2b$10$DLMXys85Eho5Fo/Stq6j7ubdSIIlSlzRhGC0n1Rm5I9fYNlDF4hLi',2),(47,'pedro','343434','3223232','pedropedro@gmail.com','$2b$10$DxdsUI/ySI5EnzDlkAKeFejvfXhmSyf1bKxhZaQnS/zaCc6GHTm8y',2),(48,'nomeTeste','123456789-55','157070-7070','teste@email.com','$2b$10$qlN.MEUWK0X1TlPwOkfxY.jKujyYF7GP73tZ7fh58Lr983IaHGqiy',3),(49,'nomeTeste','123456789-55','157070-7070','teste@email.com','$2b$10$9/6jhRHkXWmqzBbo/Jy.S.Cd2sl3.i81CmvZLAZz6FGb5qCaYgEQm',3),(50,'nomeTeste','123456789-55','157070-7070','teste@email.com','$2b$10$5xcqtRcD7rBEwMUJ3owCiujGbhG1edb30SbdxgOJWerr0Nld262qC',3),(51,'nomeTeste','123456789-55','157070-7070','teste@email.com','$2b$10$Ov7WDQDTpye7TPCXK44l8uklDGxCc0iY5EzS/SbgwLaONtM1c97kO',3),(52,'nomeTeste','123456789-55','157070-7070','teste@email.com','$2b$10$UsD8YRBc0oewz5Lo5fWTDezkbN1XB/mEUbuxmbW5fPDEFjSVat6NG',3),(53,'nomeTeste','123456789-55','157070-7070','teste@email.com','$2b$10$Ie2fFnMinG0hdMdtMwOEA.KwutjWsmMQ70FFothofWDLPS8GoLRJy',3),(54,'nomeTeste','123456789-55','157070-7070','teste@email.com','$2b$10$QlzDO1DEKuR6tR1XpRr7MOIb7mBVYnoFC18al5KbBE6sw96TbZaFq',3),(55,'nomeTeste','123456789-55','157070-7070','teste@email.com','$2b$10$NOYy6hznDSm2.EJSF2BoB.OJi61GXbTrn4vDDjbQ4Ph6R83sbqgWy',3),(56,'nomeTeste','123456789-55','157070-7070','teste@email.com','$2b$10$tJFrJb1j5ZH0dP6Bsm8CM.bkjCyHZ/NPlw1W42Ppt6j4YbNpbNsXK',3),(57,'nomeTeste','123456789-55','157070-7070','teste@email.com','$2b$10$nTljDDn0.L8bhLmGFZ2eDOYjAfEPNanNOwTSyR3a9Wj0AVvv1uPw.',3),(58,'nomeTeste','123456789-55','157070-7070','teste@email.com','$2b$10$TxHarC8k0PmaJO642tyKN.XfV3tc1PIZuxg/.EqccuOE1YLeM6hwO',3),(59,'nomeTeste','123456789-55','157070-7070','teste@email.com','$2b$10$rggyvvY7nFoUkpie1VpVtuZ6qKI9clBmIOl4Jm7e6/kGOC.5ljRWa',3),(60,'nomeTeste','123456789-55','157070-7070','teste@email.com','$2b$10$3M9fzHsq1jAZL7PDbl5Gsuh9v0ZYso8czeHjbnBch1HfPGJNkOA3K',3),(61,'nomeTeste','123456789-55','157070-7070','teste@email.com','$2b$10$VwDnaF.X8YMGU1jgfmaSwOG98aDzU/vcHlJjTEam2Kmes2TbQgHQa',3),(62,'nomeTeste','123456789-55','157070-7070','teste@email.com','$2b$10$Hx0mjMzlo6slr1pmvToMGOBqrXcF6sEU0SGLZm.Ic7qoWwGgy.Vz2',3),(63,'nomeTeste','123456789-55','157070-7070','teste@email.com','$2b$10$bbh48kBg34juUBEw4Dmko.1p/DRFxWCa1VRDHkm51LBPa9jp5BIHG',3);
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fotos`
--

DROP TABLE IF EXISTS `fotos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fotos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fotos`
--

LOCK TABLES `fotos` WRITE;
/*!40000 ALTER TABLE `fotos` DISABLE KEYS */;
INSERT INTO `fotos` VALUES (1,'254339fc5550103eaa1976394eb23140.jpg'),(2,'5b3cec015e876eb9e8b1e535c2f39676.jpg'),(3,'78106be0249fe3f16d0071959bd32550.jpg'),(4,'19d2ce994c7c4a0617bead9ca69bbe2d.jpg'),(5,'f086e2dec8f3f16d41c59bea01d12e8c.jpg'),(6,'85338a873b8aa6dbcda2b9799c8bab02.jpg'),(7,'45e67e464832c3cdc6a87d4e76170db5.jpg'),(8,'aa427f294455cfe319b5f0176b9efb38.jpg'),(9,'ef9a3f88beb957707e94211e418890d1.jpg'),(10,'5704dedb547af2843d540ecbcf750b31.jpg'),(11,'a9e3197ff80b83b28c3c430db3ca7210.jpg'),(12,'16a52b5ffa805f20dbd61c750e3eaad0.jpg'),(13,'b3eeff21287d1b86c1234721f9069a24.jpg'),(14,'738358791a27440d6557a9f7e84a67ad.jpg'),(15,'8c19cda4bdd0a9dc42f6647ffcb101bc.jpg'),(16,'7a10783f236334b1dfc8ac93597d67b2.jpg'),(17,'2a10632fde6878adeac18c29b3240968.jpg'),(18,'01959c2e044ee4a25816012e9178522d.jpg'),(19,'b3817a20c7bca1afce0022fbce04722b.jpg'),(20,'259fc29dd65dfc4f6cb0518ab0ad3fbc.jpg'),(21,'5b9b5ac100186f35df1002fc9ca62c87.jpg');
/*!40000 ALTER TABLE `fotos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidos`
--

DROP TABLE IF EXISTS `pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) DEFAULT NULL,
  `cliente_id` int(11) NOT NULL,
  `data` date NOT NULL DEFAULT (CURRENT_DATE),
  `pagamento` enum('debido','credito','pix') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`),
  KEY `cliente_id` (`cliente_id`),
  KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `pedidos_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=83 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos`
--

LOCK TABLES `pedidos` WRITE;
/*!40000 ALTER TABLE `pedidos` DISABLE KEYS */;
INSERT INTO `pedidos` VALUES (1,NULL,4,'2025-09-24','pix'),(11,NULL,3,'2025-10-15','pix'),(20,NULL,3,'2025-10-15','pix'),(34,NULL,3,'2025-10-21','pix'),(36,NULL,9,'2025-10-30','pix'),(37,NULL,5,'2025-10-31','pix'),(38,NULL,5,'2025-10-31','pix'),(39,NULL,5,'2025-10-31','pix'),(40,NULL,4,'2026-02-26','pix'),(41,NULL,4,'2026-02-26','pix'),(42,NULL,4,'2026-02-26','pix'),(43,NULL,4,'2026-02-26','pix'),(44,NULL,4,'2026-02-26','pix'),(45,NULL,4,'2026-02-26','pix'),(46,NULL,4,'2026-02-26','pix'),(47,NULL,4,'2026-02-26','pix'),(48,NULL,4,'2026-02-26','pix'),(49,NULL,4,'2026-02-26','pix'),(50,NULL,4,'2026-02-26','pix'),(51,NULL,4,'2026-02-26','pix'),(52,NULL,4,'2026-02-26','pix'),(53,NULL,4,'2026-02-26','pix'),(54,NULL,4,'2026-02-26','pix'),(55,NULL,4,'2026-02-26','pix'),(56,NULL,4,'2026-02-26','pix'),(57,NULL,4,'2026-02-26','pix'),(58,NULL,4,'2026-02-26','pix'),(59,NULL,4,'2026-02-26','pix'),(60,NULL,4,'2026-02-26','pix'),(61,NULL,4,'2026-02-26','pix'),(62,NULL,4,'2026-02-26','pix'),(63,NULL,4,'2026-02-26','pix'),(64,NULL,4,'2026-02-26','pix'),(65,NULL,4,'2026-02-26','pix'),(66,NULL,4,'2026-02-26','pix'),(67,NULL,4,'2026-02-26','pix'),(68,NULL,4,'2026-02-26','pix'),(69,NULL,4,'2026-02-26','pix'),(70,NULL,4,'2026-02-26','pix'),(71,NULL,4,'2026-02-26','pix'),(72,NULL,4,'2026-02-26','pix'),(73,NULL,4,'2026-02-26','pix'),(74,NULL,4,'2026-02-26','pix'),(75,NULL,4,'2026-02-26','pix'),(76,NULL,4,'2026-02-26','pix'),(77,NULL,4,'2026-02-26','pix'),(78,NULL,4,'2026-02-26','pix'),(79,NULL,4,'2026-02-26','pix'),(80,NULL,4,'2026-02-26','pix'),(81,NULL,4,'2026-02-26','pix'),(82,NULL,4,'2026-03-04','pix');
/*!40000 ALTER TABLE `pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quartos`
--

DROP TABLE IF EXISTS `quartos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quartos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) NOT NULL,
  `numero` int(11) NOT NULL,
  `qtd_cama_casal` int(11) NOT NULL,
  `qtd_cama_solteiro` int(11) NOT NULL,
  `preco` double NOT NULL,
  `disponivel` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quartos`
--

LOCK TABLES `quartos` WRITE;
/*!40000 ALTER TABLE `quartos` DISABLE KEYS */;
INSERT INTO `quartos` VALUES (5,'Quarto Supremo',250,3,1,350,1),(7,'Quarto Teste',99,1,1,350,1),(8,'Quarto Atualizado2',8000,1,0,1.99,1),(9,'Quarto Casal',199,1,1,654,1),(10,'Deluxe',130,1,0,39.9,1),(11,'TESTE',123,1,0,500.6,1),(12,'quarto com foto',555,2,0,899,1),(13,'quarto com foto',555,2,0,899,1),(14,'quarto com foto',555,2,0,899,1),(15,'quarto com foto',555,2,0,899,1),(16,'quarto com foto',555,2,0,899,1),(17,'quarto com foto',555,2,0,899,1),(18,'quarto com foto',555,2,0,899,1),(19,'quarto com foto',555,2,0,899,1),(20,'quarto com foto',555,2,0,899,1),(21,'quarto com foto',555,2,0,899,1),(22,'quarto com foto',555,2,0,899,1),(23,'quarto com foto',555,2,0,899,1),(24,'quarto com foto',555,2,0,899,1),(25,'quarto com foto',555,2,0,899,1),(26,'quarto com foto',555,2,0,899,1),(27,'quarto com foto',555,2,0,899,1),(28,'quarto com foto',555,2,0,899,1),(29,'quarto com foto',555,2,0,899,1),(30,'quarto com foto',555,2,0,899,1),(33,'quarto com foto',555,2,0,899,1),(34,'quarto com foto',555,2,0,899,1),(35,'teste',1,1,1,1,1),(36,'a',4,1,1,4,0),(37,'a',180,1,1,5.9,0),(38,'A',1,1,1,55,0),(39,'A',1,1,1,555,0),(40,'TESTE QUARTO COM FOTOS',11,1,1,55,0),(41,'AA',1,1,1,44,0),(42,'yrsdytytr',55,1,1,5,0),(43,'Teste upload quarto com fotos',150,1,1,55,1),(44,'Teste novo upload quarto com fotos',150,1,1,55,1),(45,'ff',1,1,1,44,1),(46,'teee',454,1,3,656,1),(47,'Teste',101,1,0,100,1),(48,'Teste',101,1,0,100,1),(49,'Teste',101,1,0,100,1);
/*!40000 ALTER TABLE `quartos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quartos_fotos`
--

DROP TABLE IF EXISTS `quartos_fotos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quartos_fotos` (
  `quarto_id` int(11) NOT NULL AUTO_INCREMENT,
  `foto_id` int(11) NOT NULL,
  PRIMARY KEY (`quarto_id`,`foto_id`),
  KEY `foto_id` (`foto_id`),
  KEY `quarto_id_2` (`quarto_id`),
  KEY `quarto_id` (`quarto_id`),
  CONSTRAINT `quartos_fotos_ibfk_1` FOREIGN KEY (`quarto_id`) REFERENCES `quartos` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `quartos_fotos_ibfk_2` FOREIGN KEY (`foto_id`) REFERENCES `fotos` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quartos_fotos`
--

LOCK TABLES `quartos_fotos` WRITE;
/*!40000 ALTER TABLE `quartos_fotos` DISABLE KEYS */;
INSERT INTO `quartos_fotos` VALUES (33,2),(34,3),(35,4),(36,5),(37,7),(38,9),(39,10),(40,11),(41,12),(42,13),(43,15),(44,16),(45,18),(46,20),(46,21);
/*!40000 ALTER TABLE `quartos_fotos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservas`
--

DROP TABLE IF EXISTS `reservas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pedido_id` int(11) NOT NULL,
  `quarto_id` int(11) NOT NULL,
  `adicional_id` int(11) DEFAULT NULL,
  `data_inicio` datetime NOT NULL,
  `data_fim` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`),
  KEY `pedido_id` (`pedido_id`),
  KEY `quarto_id` (`quarto_id`),
  KEY `adicional_id` (`adicional_id`),
  CONSTRAINT `reservas_ibfk_1` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `reservas_ibfk_2` FOREIGN KEY (`quarto_id`) REFERENCES `quartos` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `reservas_ibfk_3` FOREIGN KEY (`adicional_id`) REFERENCES `adicionais` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservas`
--

LOCK TABLES `reservas` WRITE;
/*!40000 ALTER TABLE `reservas` DISABLE KEYS */;
INSERT INTO `reservas` VALUES (1,1,9,1,'2025-09-15 14:00:00','2025-09-24 12:00:00'),(2,1,5,1,'2025-09-15 14:00:00','2025-09-24 12:00:00'),(3,1,10,1,'2025-09-15 14:00:00','2025-09-24 12:00:00'),(4,11,7,NULL,'2025-06-01 00:00:00','2025-06-05 00:00:00'),(5,11,8,NULL,'2025-06-01 00:00:00','2025-06-05 00:00:00'),(6,20,10,NULL,'2025-06-01 00:00:00','2025-06-05 00:00:00'),(7,34,5,NULL,'2026-01-01 00:00:00','2026-01-08 00:00:00'),(8,34,9,NULL,'2026-01-01 00:00:00','2026-01-08 00:00:00'),(9,34,10,NULL,'2026-01-01 00:00:00','2026-01-08 00:00:00'),(10,36,7,NULL,'2026-06-01 00:00:00','2026-06-05 00:00:00'),(11,36,8,NULL,'2026-06-01 00:00:00','2026-06-05 00:00:00'),(12,37,5,NULL,'2025-11-28 00:00:00','2025-11-30 00:00:00'),(13,38,5,NULL,'2025-10-31 00:00:00','2025-11-01 00:00:00'),(14,38,7,NULL,'2025-10-31 00:00:00','2025-11-01 00:00:00'),(15,39,9,NULL,'2025-10-31 00:00:00','2025-11-10 00:00:00'),(35,62,48,NULL,'2026-02-20 00:00:00','2026-02-25 00:00:00'),(36,63,49,NULL,'2026-02-20 00:00:00','2026-02-25 00:00:00'),(38,65,5,NULL,'2026-02-20 00:00:00','2026-02-25 00:00:00'),(39,66,5,NULL,'2026-02-20 00:00:00','2026-02-25 00:00:00'),(40,67,9,NULL,'2026-02-20 00:00:00','2026-02-25 00:00:00'),(41,68,9,NULL,'2026-02-20 00:00:00','2026-02-25 00:00:00'),(42,69,9,NULL,'2026-02-20 00:00:00','2026-02-25 00:00:00'),(43,70,9,NULL,'2026-02-20 00:00:00','2026-02-25 00:00:00'),(44,71,9,NULL,'2026-02-20 00:00:00','2026-02-25 00:00:00'),(45,72,9,NULL,'2026-02-20 00:00:00','2026-02-25 00:00:00'),(46,73,9,NULL,'2026-02-20 00:00:00','2026-02-25 00:00:00'),(47,74,9,NULL,'2026-02-20 00:00:00','2026-02-25 00:00:00'),(48,75,9,NULL,'2026-02-20 00:00:00','2026-02-25 00:00:00'),(49,76,9,NULL,'2026-02-20 00:00:00','2026-02-25 00:00:00'),(50,77,9,NULL,'2026-02-20 00:00:00','2026-02-25 00:00:00'),(51,78,9,NULL,'2026-02-20 00:00:00','2026-02-25 00:00:00'),(52,79,9,NULL,'2026-02-20 00:00:00','2026-02-25 00:00:00'),(53,80,9,NULL,'2026-02-20 00:00:00','2026-02-25 00:00:00'),(54,81,9,NULL,'2026-02-20 00:00:00','2026-02-25 00:00:00'),(55,82,9,NULL,'2026-02-20 00:00:00','2026-02-25 00:00:00');
/*!40000 ALTER TABLE `reservas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `cargo_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`),
  KEY `cargo_id` (`cargo_id`),
  CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`cargo_id`) REFERENCES `cargos` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'Administrador','admin@admin.com','@admin123',1),(2,'fulano','fulano@email.com','$2y$10$E7eFY7leQlyRPk4q0vdtiufMFd4iHwHUsVGj.RsN.WKf11ZsxvVji',2);
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-04 13:41:46
