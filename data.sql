-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: ecommerce037
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminid` binary(16) NOT NULL,
  `admin_username` varchar(50) NOT NULL,
  `admin_useremail` varchar(50) NOT NULL,
  `admin_userpassword` varbinary(255) NOT NULL,
  `admin_useraddress` tinytext NOT NULL,
  `admin_profile_image` varchar(20) DEFAULT NULL,
  `admin_phone_no` varchar(12) DEFAULT NULL,
  `otp` char(6) DEFAULT NULL,
  `otp_expiry_time` datetime DEFAULT NULL,
  `account_status` enum('active','inactive') DEFAULT NULL,
  PRIMARY KEY (`adminid`),
  UNIQUE KEY `admin_useremail` (`admin_useremail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES (_binary '±˙\Î\Â\ÒÖ*\ÿCÆ\–\0á','siri','atlurisiri005@gmail.com',_binary '$2b$12$m4rFEpKbUaLohu/HZpd/JO2JlO7dzWd1vlyRHreI.csMA6iOqnC.q','ABC Hyderabad',NULL,NULL,NULL,NULL,'active');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `cart_id` binary(16) NOT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  PRIMARY KEY (`cart_id`),
  KEY `itemid` (`itemid`),
  KEY `userid` (`userid`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `itemname` varchar(255) NOT NULL,
  `item_description` longtext,
  `item_about` longtext,
  `item_price` decimal(20,4) NOT NULL,
  `item_stock` int unsigned DEFAULT '1',
  `item_imagename` varchar(20) NOT NULL,
  `item_category` enum('home_applications','fashion','toys','Electronics','sports') DEFAULT NULL,
  `added_by` binary(16) NOT NULL,
  PRIMARY KEY (`itemid`),
  UNIQUE KEY `item_imagename` (`item_imagename`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary 'V≠\Á\“\Ò°¶\ÿCÆ\–\0á','Amisha Gift Gallery Diecast Plastic Toy Car 1:36 Scale | Pull Back Action | Openable Doors | Made in India | SUV Model Car | Mini Collectible Toy for Kids & Boys | Kia Style | Seltos Inspired Design','Cars and race cars are thrilling toys that capture the imagination of children and adults alike. Whether you are looking for a sleek model car to display on your shelf or a high-speed race car to zoom across the floor, there is something for every enthusiast. These toys come in a wide variety of styles, sizes, and designs, from classic vintage models to modern Formula-style racers. Many feature realistic detailing, vibrant colours, and smooth rolling wheels that make them a joy to play with or collect. Race cars are especially popular for track sets, where you can set up exciting circuits and compete with friends and family. Perfect as a gift for birthdays or festive occasions, cars and race cars provide hours of entertainment and help develop hand-eye coordination and i','\r\nBrand	Amisha Gift Gallery\r\nAge Range Description	3 Years And Above\r\nModel Name	Cars & Race Cars\r\nBatteries are Included	No\r\nIncluded Components	Car\r\nNumber of Items	1\r\nCountry of Origin	India\r\nModel Number	Rc-car-001\r\nModel Year	2026\r\nCustomer Package Type	Standard Packaging\r\nUnit Count	1 Count\r\nNumber of Packs	1\r\nItem Type Name	Seltos Car\r\nManufacturer	Amisha Gift Gallery\r\nManufacturer Part Number	Seltos Car\r\nPacker Contact Information	Amisha Gift Gallery\r\nBest Sellers Rank	\r\n#144 in Toys & Games (See Top 100 in Toys & Games)\r\n#11 in Kids\' Play Cars & Race Cars\r\nASIN	B0HBML4WHY\r\nCustomer Reviews	3.9 3.9 out of 5 stars   (1,410)\r\n3.9 out of 5 stars\r\nManufacturer recommended age	18 months and up',2325.0000,4,'D2xV3t.webp','toys',_binary '±˙\Î\Â\ÒÖ*\ÿCÆ\–\0á'),(_binary '#äã\\\Á\—\Ò°¶\ÿCÆ\–\0á','saree','About this item\r\nMaterial : Soft silk\r\nDesign : silk saree\r\nFeatures : Saree With Blouse Piece\r\nStyle : The Texture And Weight Of The Saree Brings Image Prints One Step Closer To The Originals And Invites Attention\r\nOccasion : Sarees for women, festive, traditional saree. Best birth-day gift for your loved ones. Each piece is elegantly crafted and will surely add to your wardrobe\r\nBy SWORNOF women\'s Lakhanowi style cotton saree from SWORNOF on amazon','Top highlights\r\nMaterial compositionSILK\r\nWeave typeChanderi\r\nOccasion typeFestival, Evening, Work, Casual, Ceremony\r\nIncluded componentsWith blouse piece\r\nCare instructionsDry Clean Only\r\nCountry of OriginIndia',674.0000,5,'F9xC6y.jpg','fashion',_binary '±˙\Î\Â\ÒÖ*\ÿCÆ\–\0á'),(_binary '¡îê\r\Á\“\Ò°¶\ÿCÆ\–\0á','iQOO Z11 L','Non-Stop, Lag Free Performance: Powered by the MediaTek Dimensity 6300 5G Processor with a 579K+ AnTuTu Score* for smooth everyday performance. The upgraded 2.4GHz CPU enables faster app launches and seamless multitasking. AI SuperLink boosts signal strength by 10%* for more reliable connectivity.\r\nNon-Stop Intelligence: Stay productive with AI Creation*, AI Captions*, and OriginOS 6.0, featuring Private Space, Office Kit, 2 years of Android updates*, and 4 years of security updates*. AI Creation helps summarize PDFs, brainstorm ideas, rewrite text, and enhance notes. AI Captions transcribes videos and speech with real-time translation.\r\nNon-Stop Power: 6500mAh Battery keeps you going longer with fewer charging breaks. 44W FlashCharge* delivers quick top-ups whenever you need them. Enjoy reliable long-term performance with 5-Year Battery Health*.\r\n50MP Sony Main Sensor Camera: Capture sharp and detailed photos with the 50MP Sony Main Sensor Camera. AI Photo Enhance improves clarity of blurry and old images. Document Mode keeps documents straight, bright and easy to read.\r\nSegment‚Äôs Brightest Display*: Enjoy immersive visuals on the 6.74-inch (17.13cm) display. With 1200 nits peak brightness*, content stays clear even under bright sunlight.','Non-Stop Power: 6500mAh Battery keeps you going longer with fewer charging breaks. 44W FlashCharge* delivers quick top-ups whenever you need them. Enjoy reliable long-term performance with 5-Year Battery Health.',5000.0000,0,'U4eT3g.jpg','Electronics',_binary '±˙\Î\Â\ÒÖ*\ÿCÆ\–\0á');
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `order_details_id` int NOT NULL AUTO_INCREMENT,
  `orderid` int unsigned DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `itemname` longtext,
  `itemprice` decimal(10,2) DEFAULT NULL,
  `itemquantity` int DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `itemcategory` enum('home_appliences','fashion','toys','Electronics','sports','grocery') DEFAULT NULL,
  `itemimage` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`order_details_id`),
  KEY `orderid` (`orderid`),
  KEY `itemid` (`itemid`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`orderid`) REFERENCES `orders` (`orderid`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,2,_binary 'V≠\Á\“\Ò°¶\ÿCÆ\–\0á','Amisha Gift Gallery Diecast Plastic Toy Car 1:36 Scale | Pull Back Action | Openable Doors | Made in India | SUV Model Car | Mini Collectible Toy for Kids & Boys | Kia Style | Seltos Inspired Design',2325.00,2,4650.00,'toys','D2xV3t.webp'),(2,2,_binary '¡îê\r\Á\“\Ò°¶\ÿCÆ\–\0á','iQOO Z11 L',5000.00,1,5000.00,'Electronics','U4eT3g.jpg');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `orderid` int unsigned NOT NULL AUTO_INCREMENT,
  `razorpay_ordid` varchar(255) DEFAULT NULL,
  `razorpay_paymentid` varchar(255) DEFAULT NULL,
  `grand_total` decimal(20,4) DEFAULT NULL,
  `delivery` int DEFAULT NULL,
  `tax` decimal(10,2) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  `sub_total` decimal(20,4) DEFAULT NULL,
  `status` varchar(10) DEFAULT 'paid',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`orderid`),
  KEY `userid` (`userid`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (2,'order_U75S9MBTjJwzYn','pay_U75SnERhcoH2lI',10172.5000,40,482.50,_binary ',zó\Èh\Ò°¶\ÿCÆ\–\0á',9650.0000,'paid','2026-12-02 12:27:32');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdata`
--

DROP TABLE IF EXISTS `userdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdata` (
  `userid` binary(16) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `useremail` varchar(50) DEFAULT NULL,
  `userpassword` varbinary(255) DEFAULT NULL,
  `useraddress` text,
  `userphone` varchar(20) DEFAULT NULL,
  `usergender` enum('male','female','others') DEFAULT NULL,
  `otp` char(6) DEFAULT NULL,
  `otp_exipry_time` datetime DEFAULT NULL,
  `account_status` enum('active','inactive') DEFAULT NULL,
  `otp_expiry_time` datetime DEFAULT NULL,
  PRIMARY KEY (`userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdata`
--

LOCK TABLES `userdata` WRITE;
/*!40000 ALTER TABLE `userdata` DISABLE KEYS */;
INSERT INTO `userdata` VALUES (_binary ',zó\Èh\Ò°¶\ÿCÆ\–\0á','Siri','atlurisiri005@gmail.com',_binary '$2b$12$K5MMCiktpJqTuV8a.aL1he9StZdNQlJUa.Okd1xKC7W80lsxdNtWi','ABC Hyderabad','7382425061','female',NULL,NULL,'active',NULL);
/*!40000 ALTER TABLE `userdata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 13:09:11
