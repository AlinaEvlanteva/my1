CREATE DATABASE  IF NOT EXISTS `dem_exam2026` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `dem_exam2026`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: dem_exam2026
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
-- Table structure for table `address`
--

DROP TABLE IF EXISTS `address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `address` (
  `id_address` int NOT NULL,
  `name` text NOT NULL,
  PRIMARY KEY (`id_address`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address`
--

LOCK TABLES `address` WRITE;
/*!40000 ALTER TABLE `address` DISABLE KEYS */;
INSERT INTO `address` VALUES (1,'420151, г. Лесной, ул. Вишневая, 32'),(2,'125061, г. Лесной, ул. Подгорная, 8'),(3,'630370, г. Лесной, ул. Шоссейная, 24'),(4,'400562, г. Лесной, ул. Зеленая, 32'),(5,'614510, г. Лесной, ул. Маяковского, 47'),(6,'410542, г. Лесной, ул. Светлая, 46'),(7,'620839, г. Лесной, ул. Цветочная, 8'),(8,'443890, г. Лесной, ул. Коммунистическая, 1'),(9,'603379, г. Лесной, ул. Спортивная, 46'),(10,'603721, г. Лесной, ул. Гоголя, 41'),(11,'410172, г. Лесной, ул. Северная, 13'),(12,'614611, г. Лесной, ул. Молодежная, 50'),(13,'454311, г.Лесной, ул. Новая, 19'),(14,'660007, г.Лесной, ул. Октябрьская, 19'),(15,'603036, г. Лесной, ул. Садовая, 4'),(16,'394060, г.Лесной, ул. Фрунзе, 43'),(17,'410661, г. Лесной, ул. Школьная, 50'),(18,'625590, г. Лесной, ул. Коммунистическая, 20'),(19,'625683, г. Лесной, ул. 8 Марта'),(20,'450983, г.Лесной, ул. Комсомольская, 26'),(21,'394782, г. Лесной, ул. Чехова, 3'),(22,'603002, г. Лесной, ул. Дзержинского, 28'),(23,'450558, г. Лесной, ул. Набережная, 30'),(24,'344288, г. Лесной, ул. Чехова, 1'),(25,'614164, г.Лесной,  ул. Степная, 30'),(26,'394242, г. Лесной, ул. Коммунистическая, 43'),(27,'660540, г. Лесной, ул. Солнечная, 25'),(28,'125837, г. Лесной, ул. Шоссейная, 40'),(29,'125703, г. Лесной, ул. Партизанская, 49'),(30,'625283, г. Лесной, ул. Победы, 46'),(31,'614753, г. Лесной, ул. Полевая, 35'),(32,'426030, г. Лесной, ул. Маяковского, 44'),(33,'450375, г. Лесной ул. Клубная, 44'),(34,'625560, г. Лесной, ул. Некрасова, 12'),(35,'630201, г. Лесной, ул. Комсомольская, 17'),(36,'190949, г. Лесной, ул. Мичурина, 26');
/*!40000 ALTER TABLE `address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order`
--

DROP TABLE IF EXISTS `order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order` (
  `id_order` int NOT NULL,
  `articul_order` text,
  `date_order` date NOT NULL,
  `date_delivery` date NOT NULL,
  `address_pvz` int NOT NULL,
  `fio_client` int NOT NULL,
  `kod` int NOT NULL,
  `status` text NOT NULL,
  PRIMARY KEY (`id_order`),
  KEY `fk_order_address_idx` (`address_pvz`),
  KEY `fk_order_user_idx` (`fio_client`),
  CONSTRAINT `fk_order_address` FOREIGN KEY (`address_pvz`) REFERENCES `address` (`id_address`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_order_user` FOREIGN KEY (`fio_client`) REFERENCES `user` (`id_user`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order`
--

LOCK TABLES `order` WRITE;
/*!40000 ALTER TABLE `order` DISABLE KEYS */;
INSERT INTO `order` VALUES (1,'PMEZMH, 2, BPV4MM, 2','2025-02-27','2025-04-20',1,7,901,'Завершен'),(2,'JVL42J, 1, F895RB, 1','2024-09-28','2025-04-21',11,8,902,'Завершен'),(3,'3XBOTN, 10, 3L7RCZ, 10','2025-03-21','2025-04-22',2,9,903,'Завершен'),(4,'S72AM3, 5, 2G3280, 4','2025-02-20','2025-04-23',11,10,904,'Завершен'),(5,'MIO8YV, 2, UER2QD, 2','2025-03-17','2025-04-24',2,7,905,'Завершен'),(6,'ZR70B4, 1, LPDDM4, 1','2025-03-01','2025-04-25',15,8,906,'Завершен'),(7,'LQ48MW, 10, O43COU8, 10','2025-02-20','2025-04-26',3,9,907,'Завершен'),(8,'M26EXW, 5, K0YACK, 4','2025-03-31','2025-04-27',19,10,908,'Новый '),(9,'ASPXSG, 5, ZKQ5FF, 1','2025-04-02','2025-04-28',5,9,909,'Новый '),(10,'4WZEOT, 5, 4JR1HN, 5','2025-04-03','2025-04-29',19,10,910,'Новый ');
/*!40000 ALTER TABLE `order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tovars`
--

DROP TABLE IF EXISTS `tovars`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tovars` (
  `id_tovars` int NOT NULL,
  `articul` text,
  `name_tovar` text NOT NULL,
  `ed_izm` char(5) NOT NULL,
  `cena` int NOT NULL,
  `postv` varchar(30) NOT NULL,
  `proizv` varchar(30) NOT NULL,
  `category` varchar(60) NOT NULL,
  `skidka` int DEFAULT NULL,
  `quantity` int NOT NULL,
  `description` text,
  `photo` text,
  PRIMARY KEY (`id_tovars`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tovars`
--

LOCK TABLES `tovars` WRITE;
/*!40000 ALTER TABLE `tovars` DISABLE KEYS */;
INSERT INTO `tovars` VALUES (1,'PMEZMH','Цемент','шт.',440,'М500','М500','Общестроительные материалы',8,34,'Цемент Евроцемент М500 Д0 ЦЕМ I 42,5 50 кг','PMEZMH.jpg'),(2,'BPV4MM','Пленка техническая','шт.',8,'Изостронг','Изостронг','Общестроительные материалы',8,2,'Пленка техническая полиэтиленовая Изостронг 60 мк 3 м рукав 1,5 м, пог.м','BPV4MM.jpg'),(3,'JVL42J','Пленка техническая','шт.',13,'Изостронг','Изостронг','Общестроительные материалы',4,34,'Пленка техническая полиэтиленовая Изостронг 100 мк 3 м рукав 1,5 м, пог.м','JVL42J.jpg'),(4,'F895RB','Песок строительный','шт.',102,'Knauf','Knauf','Общестроительные материалы',6,7,'Песок строительный 50 кг','F895RB.jpg'),(5,'3XBOTN','Керамзит фракция','шт.',110,'MixMaster','MixMaster','Общестроительные материалы',5,21,'Керамзит фракция 10-20 мм 0,05 куб.м','3XBOTN.jpg'),(6,'3L7RCZ','Газобетон','шт.',7400,'ЛСР','ЛСР','Стеновые и фасадные материалы',2,20,'Газобетон ЛСР 100х250х625 мм D400','3L7RCZ.jpg'),(7,'S72AM3','Пазогребневая плита ','шт.',500,'ВОЛМА','ВОЛМА','Стеновые и фасадные материалы',5,35,'Пазогребневая плита ВОЛМА Гидро 667х500х80 мм полнотелая','S72AM3.jpg'),(8,'2G3280','Угол наружный','шт.',795,'Vinylon','Vinylon','Стеновые и фасадные материалы',9,20,'Угол наружный Vinylon 3050 мм серо-голубой','2G3280.jpg'),(9,'MIO8YV','Кирпич','шт.',30,'ВОЛМА','ВОЛМА','Стеновые и фасадные материалы',9,31,'Кирпич рядовой Боровичи полнотелый М150 250х120х65 мм 1NF','MIO8YV.jpg'),(10,'UER2QD','Скоба для пазогребневой плиты','шт.',25,'Knauf','Knauf','Стеновые и фасадные материалы',8,27,'Скоба для пазогребневой плиты Knauf С1 120х100 мм','UER2QD.jpg'),(11,'ZR70B4','Кирпич','шт.',16,'Павловский завод ','Павловский завод ','Стеновые и фасадные материалы',3,0,'Кирпич рядовой силикатный Павловский завод полнотелый М200 250х120х65 мм 1NF',''),(12,'LPDDM4','Штукатурка гипсовая','шт.',500,'Knauf','Knauf','Сухие строительные смеси и гидроизоляция',6,38,'Штукатурка гипсовая Knauf Ротбанд 30 кг',''),(13,'LQ48MW','Штукатурка гипсовая','шт.',462,'Weber','Weber','Сухие строительные смеси и гидроизоляция',6,33,'Штукатурка гипсовая Knauf МП-75 машинная 30 кг',''),(14,'O43COU','Шпаклевка','шт.',750,'ВОЛМА','ВОЛМА','Сухие строительные смеси и гидроизоляция',1,16,'Шпаклевка полимерная Weber.vetonit LR + для сухих помещений белая 20 кг',''),(15,'M26EXW','Клей для плитки, керамогранита и камня','шт.',340,'Knauf','Knauf','Сухие строительные смеси и гидроизоляция',8,0,'Клей для плитки, керамогранита и камня Крепс Усиленный серый (класс С1) 25 кг',''),(16,'K0YACK','Смесь цементно-песчаная','шт.',160,'MixMaster','MixMaster','Сухие строительные смеси и гидроизоляция',8,19,'Смесь цементно-песчаная (ЦПС) 300 по ТУ MixMaster Универсал 25 кг',''),(17,'ASPXSG','Ровнитель','шт.',711,'Weber','Weber','Сухие строительные смеси и гидроизоляция',10,20,'Ровнитель (наливной пол) финишный Weber.vetonit 4100 самовыравнивающийся высокопрочный 20 кг',''),(18,'ZKQ5FF','Лезвие для ножа ','шт.',65,'Hesler','Hesler','Ручной инструмент',6,6,'Лезвие для ножа Hesler 18 мм прямое (10 шт.)',''),(19,'4WZEOT','Лезвие для ножа ','шт.',110,'Armero','Armero','Ручной инструмент',6,17,'Лезвие для ножа Armero 18 мм прямое (10 шт.)',''),(20,'4JR1HN','Шпатель','шт.',26,'Hesler','Hesler','Ручной инструмент',6,7,'Шпатель малярный 100 мм с пластиковой ручкой',''),(21,'Z3XFSP','Нож строительный ','шт.',63,'Hesler','Hesler','Ручной инструмент',8,5,'Нож строительный Hesler 18 мм с ломающимся лезвием пластиковый корпус',''),(22,'I6MH89','Валик','шт.',326,'Wenzo Roma','Wenzo Roma','Ручной инструмент',12,3,'Валик Wenzo Roma полиакрил 250 мм ворс 18 мм для красок грунтов и антисептиков на водной основе с рукояткой',''),(23,'83M5ME','Кисть','шт.',122,'Armero','Armero','Ручной инструмент',9,26,'Кисть плоская смешанная щетина 100х12 мм для красок и антисептиков на водной основе',''),(24,'61PGH3','Очки защитные','шт.',184,'KILIMGRIN','KILIMGRIN','Защита лица, глаз, головы',6,25,'Очки защитные Delta Plus KILIMANDJARO (KILIMGRIN) открытые с прозрачными линзами',''),(25,'GN6ICZ','Каска защитная ','шт.',154,'Исток','Исток','Защита лица, глаз, головы',15,8,'Каска защитная Исток (КАС001О) оранжевая',''),(26,'Z3LO0U','Очки защитные ','шт.',228,'RUIZ','RUIZ','Защита лица, глаз, головы',9,11,'Очки защитные Delta Plus RUIZ (RUIZ1VI) закрытые с прозрачными линзами',''),(27,'QHNOKR','Маска защитная','шт.',251,'Исток','Исток','Защита лица, глаз, головы',2,22,'Маска защитная Исток (ЩИТ001) ударопрочная и термостойкая',''),(28,'EQ6RKO','Подшлемник','шт.',36,'Husqvarna','Husqvarna','Защита лица, глаз, головы',17,22,'Подшлемник для каски одноразовый',''),(29,'81F1WG','Каска защитная','шт.',1500,'Delta','Delta','Защита лица, глаз, головы',2,13,'Каска защитная Delta Plus BASEBALL DIAMOND V UP (DIAM5UPBCFLBS) белая',''),(30,'0YGHZ7','Очки защитные ','шт.',700,'Husqvarna','Husqvarna','Защита лица, глаз, головы',9,36,'Очки защитные Husqvarna Clear (5449638-01) открытые с прозрачными линзами','');
/*!40000 ALTER TABLE `tovars` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id_user` int NOT NULL,
  `role` text NOT NULL,
  `fio` varchar(40) NOT NULL,
  `login` text NOT NULL,
  `password` text NOT NULL,
  PRIMARY KEY (`id_user`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'Администратор','Ворсин Петр Евгеньевич','94d5ous@gmail.com','uzWC67'),(2,'Администратор','Старикова Елена Павловна','uth4iz@mail.com','2L6KZG'),(3,'Администратор','Одинцов Серафим Артёмович','yzls62@outlook.com','JlFRCZ'),(4,'Менеджер','Степанов Михаил Артёмович','1diph5e@tutanota.com','8ntwUp'),(5,'Менеджер','Ворсин Петр Евгеньевич','tjde7c@yahoo.com','YOyhfR'),(6,'Менеджер','Старикова Елена Павловна','wpmrc3do@tutanota.com','RSbvHv'),(7,'Авторизированный клиент','Михайлюк Анна Вячеславовна','5d4zbu@tutanota.com','rwVDh9'),(8,'Авторизированный клиент','Ситдикова Елена Анатольевна','ptec8ym@yahoo.com','LdNyos'),(9,'Авторизированный клиент','Никифорова Весения Николаевна','1qz4kw@mail.com','gynQMT'),(10,'Авторизированный клиент','Сазонов Руслан Германович','4np6se@mail.com','AtnDjr');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-05 17:12:43
