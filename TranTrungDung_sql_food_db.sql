/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DROP TABLE IF EXISTS `food`;
CREATE TABLE `food` (
  `food_id` int NOT NULL AUTO_INCREMENT,
  `food_name` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `price` float NOT NULL DEFAULT '0',
  `desc` varchar(255) DEFAULT NULL,
  `type_id` int NOT NULL,
  `deletedBy` int NOT NULL DEFAULT '0',
  `isDeleted` tinyint(1) NOT NULL DEFAULT '0',
  `deletedAt` timestamp NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`food_id`),
  KEY `fk_food_type` (`type_id`),
  CONSTRAINT `fk_food_type` FOREIGN KEY (`type_id`) REFERENCES `food_type` (`type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `food_type`;
CREATE TABLE `food_type` (
  `type_id` int NOT NULL AUTO_INCREMENT,
  `type_name` varchar(255) NOT NULL,
  `deletedBy` int NOT NULL DEFAULT '0',
  `isDeleted` tinyint(1) NOT NULL DEFAULT '0',
  `deletedAt` timestamp NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `like_res`;
CREATE TABLE `like_res` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `res_id` int NOT NULL,
  `date_like` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deletedBy` int NOT NULL DEFAULT '0',
  `isDeleted` tinyint(1) NOT NULL DEFAULT '0',
  `deletedAt` timestamp NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_likeres_user` (`user_id`),
  KEY `fk_likeres_res` (`res_id`),
  CONSTRAINT `fk_likeres_res` FOREIGN KEY (`res_id`) REFERENCES `restaurant` (`res_id`),
  CONSTRAINT `fk_likeres_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `order`;
CREATE TABLE `order` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `food_id` int NOT NULL,
  `amount` int NOT NULL DEFAULT '1',
  `code` varchar(255) DEFAULT NULL,
  `arr_sub_id` varchar(255) DEFAULT NULL,
  `deletedBy` int NOT NULL DEFAULT '0',
  `isDeleted` tinyint(1) NOT NULL DEFAULT '0',
  `deletedAt` timestamp NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_order_user` (`user_id`),
  KEY `fk_order_food` (`food_id`),
  CONSTRAINT `fk_order_food` FOREIGN KEY (`food_id`) REFERENCES `food` (`food_id`),
  CONSTRAINT `fk_order_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `rate_res`;
CREATE TABLE `rate_res` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `res_id` int NOT NULL,
  `amount` int NOT NULL DEFAULT '0',
  `date_rate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deletedBy` int NOT NULL DEFAULT '0',
  `isDeleted` tinyint(1) NOT NULL DEFAULT '0',
  `deletedAt` timestamp NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_rateres_user` (`user_id`),
  KEY `fk_rateres_res` (`res_id`),
  CONSTRAINT `fk_rateres_res` FOREIGN KEY (`res_id`) REFERENCES `restaurant` (`res_id`),
  CONSTRAINT `fk_rateres_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `restaurant`;
CREATE TABLE `restaurant` (
  `res_id` int NOT NULL AUTO_INCREMENT,
  `res_name` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `desc` varchar(255) DEFAULT NULL,
  `deletedBy` int NOT NULL DEFAULT '0',
  `isDeleted` tinyint(1) NOT NULL DEFAULT '0',
  `deletedAt` timestamp NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`res_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `sub_food`;
CREATE TABLE `sub_food` (
  `sub_id` int NOT NULL AUTO_INCREMENT,
  `sub_name` varchar(255) NOT NULL,
  `sub_price` float NOT NULL DEFAULT '0',
  `food_id` int NOT NULL,
  `deletedBy` int NOT NULL DEFAULT '0',
  `isDeleted` tinyint(1) NOT NULL DEFAULT '0',
  `deletedAt` timestamp NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`sub_id`),
  KEY `fk_subfood_food` (`food_id`),
  CONSTRAINT `fk_subfood_food` FOREIGN KEY (`food_id`) REFERENCES `food` (`food_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `deletedBy` int NOT NULL DEFAULT '0',
  `isDeleted` tinyint(1) NOT NULL DEFAULT '0',
  `deletedAt` timestamp NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `food` (`food_id`, `food_name`, `image`, `price`, `desc`, `type_id`, `deletedBy`, `isDeleted`, `deletedAt`, `createdAt`, `updatedAt`) VALUES
(1, 'Cơm tấm sườn bì chả', 'com_tam.jpg', 55000, 'Cơm tấm đặc biệt đầy đủ', 1, 0, 0, NULL, '2026-05-12 08:05:01', '2026-05-12 08:05:01'),
(2, 'Cơm gà xối mỡ', 'com_ga.jpg', 50000, 'Gà chiên giòn, cơm dẻo', 1, 0, 0, NULL, '2026-05-12 08:05:01', '2026-05-12 08:05:01'),
(3, 'Phở bò tái chín', 'pho_bo.jpg', 60000, 'Phở bò truyền thống', 2, 0, 0, NULL, '2026-05-12 08:05:01', '2026-05-12 08:05:01'),
(4, 'Bún bò Huế', 'bun_bo.jpg', 55000, 'Bún bò cay đặc trưng', 2, 0, 0, NULL, '2026-05-12 08:05:01', '2026-05-12 08:05:01'),
(5, 'Bánh mì thập cẩm', 'banh_mi.jpg', 30000, 'Bánh mì đầy đủ nhân', 3, 0, 0, NULL, '2026-05-12 08:05:01', '2026-05-12 08:05:01'),
(6, 'Lẩu Thái hải sản', 'lau_thai.jpg', 320000, 'Lẩu cho 2 người', 5, 0, 0, NULL, '2026-05-12 08:05:01', '2026-05-12 08:05:01'),
(7, 'Gà rán 2 miếng', 'ga_ran.jpg', 65000, 'Gà rán giòn kèm khoai tây', 7, 0, 0, NULL, '2026-05-12 08:05:01', '2026-05-12 08:05:01'),
(8, 'Pizza hải sản', 'pizza.jpg', 180000, 'Pizza size M hải sản', 8, 0, 0, NULL, '2026-05-12 08:05:01', '2026-05-12 08:05:01'),
(9, 'Trà sữa trân châu', 'tra_sua.jpg', 35000, 'Trà sữa size L', 4, 0, 0, NULL, '2026-05-12 08:05:01', '2026-05-12 08:05:01'),
(10, 'Bánh tiramisu', 'tiramisu.jpg', 45000, 'Bánh tiramisu Ý', 6, 0, 0, NULL, '2026-05-12 08:05:01', '2026-05-12 08:05:01');
INSERT INTO `food_type` (`type_id`, `type_name`, `deletedBy`, `isDeleted`, `deletedAt`, `createdAt`, `updatedAt`) VALUES
(1, 'Cơm', 0, 0, NULL, '2026-05-12 08:04:08', '2026-05-12 08:04:08'),
(2, 'Bún - Phở', 0, 0, NULL, '2026-05-12 08:04:08', '2026-05-12 08:04:08'),
(3, 'Bánh mì', 0, 0, NULL, '2026-05-12 08:04:08', '2026-05-12 08:04:08'),
(4, 'Đồ uống', 0, 0, NULL, '2026-05-12 08:04:08', '2026-05-12 08:04:08'),
(5, 'Lẩu', 0, 0, NULL, '2026-05-12 08:04:08', '2026-05-12 08:04:08'),
(6, 'Bánh ngọt', 0, 0, NULL, '2026-05-12 08:04:08', '2026-05-12 08:04:08'),
(7, 'Gà rán', 0, 0, NULL, '2026-05-12 08:04:08', '2026-05-12 08:04:08'),
(8, 'Pizza', 0, 0, NULL, '2026-05-12 08:04:08', '2026-05-12 08:04:08');
INSERT INTO `like_res` (`id`, `user_id`, `res_id`, `date_like`, `deletedBy`, `isDeleted`, `deletedAt`, `createdAt`, `updatedAt`) VALUES
(1, 1, 1, '2026-01-10 08:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(2, 1, 2, '2026-01-15 09:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(3, 1, 3, '2026-02-01 10:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(4, 1, 5, '2026-02-20 11:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(5, 1, 7, '2026-03-05 12:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(6, 2, 2, '2026-01-12 08:30:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(7, 2, 4, '2026-01-20 09:30:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(8, 2, 6, '2026-02-10 10:30:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(9, 2, 8, '2026-03-01 11:30:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(10, 3, 1, '2026-01-18 07:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(11, 3, 5, '2026-02-05 08:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(12, 3, 7, '2026-02-25 09:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(13, 3, 3, '2026-03-10 10:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(14, 4, 2, '2026-01-22 08:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(15, 4, 6, '2026-02-15 09:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(16, 4, 8, '2026-03-12 10:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(17, 5, 1, '2026-01-25 07:30:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(18, 5, 3, '2026-02-18 08:30:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(19, 5, 4, '2026-03-15 09:30:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(20, 6, 2, '2026-02-01 08:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(21, 6, 5, '2026-03-20 09:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(22, 7, 7, '2026-02-08 08:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(23, 7, 1, '2026-03-22 09:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(24, 8, 3, '2026-02-12 07:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(25, 8, 6, '2026-03-25 08:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(26, 9, 2, '2026-03-01 10:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(27, 10, 4, '2026-03-05 11:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(28, 11, 8, '2026-03-10 12:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28'),
(29, 12, 5, '2026-03-15 13:00:00', 0, 0, NULL, '2026-05-12 08:07:28', '2026-05-12 08:07:28');
INSERT INTO `order` (`id`, `user_id`, `food_id`, `amount`, `code`, `arr_sub_id`, `deletedBy`, `isDeleted`, `deletedAt`, `createdAt`, `updatedAt`) VALUES
(1, 1, 1, 2, 'ORD001', '1', 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(2, 1, 3, 1, 'ORD002', '5', 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(3, 1, 5, 3, 'ORD003', NULL, 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(4, 1, 7, 2, 'ORD004', NULL, 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(5, 1, 9, 2, 'ORD005', '7', 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(6, 1, 2, 1, 'ORD006', '4', 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(7, 1, 8, 1, 'ORD007', '9', 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(8, 2, 3, 1, 'ORD008', '6', 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(9, 2, 4, 2, 'ORD009', NULL, 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(10, 2, 9, 1, 'ORD010', '8', 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(11, 2, 5, 1, 'ORD011', NULL, 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(12, 2, 6, 1, 'ORD012', NULL, 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(13, 3, 7, 3, 'ORD013', NULL, 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(14, 3, 8, 1, 'ORD014', '10', 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(15, 3, 1, 1, 'ORD015', '2', 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(16, 3, 9, 2, 'ORD016', '7', 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(17, 3, 2, 1, 'ORD017', NULL, 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(18, 4, 5, 2, 'ORD018', NULL, 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(19, 4, 6, 1, 'ORD019', NULL, 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(20, 4, 3, 1, 'ORD020', '5', 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(21, 4, 10, 2, 'ORD021', NULL, 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(22, 5, 1, 1, 'ORD022', '3', 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(23, 5, 4, 1, 'ORD023', NULL, 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(24, 5, 9, 3, 'ORD024', '8', 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(25, 6, 2, 2, 'ORD025', '4', 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(26, 6, 7, 1, 'ORD026', NULL, 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(27, 6, 10, 1, 'ORD027', NULL, 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(28, 7, 3, 2, 'ORD028', '6', 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(29, 7, 5, 1, 'ORD029', NULL, 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(30, 8, 6, 1, 'ORD030', NULL, 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(31, 8, 8, 1, 'ORD031', '9', 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(32, 9, 9, 2, 'ORD032', '7', 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(33, 9, 1, 1, 'ORD033', '1', 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(34, 10, 4, 1, 'ORD034', NULL, 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(35, 10, 7, 1, 'ORD035', NULL, 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(36, 11, 5, 2, 'ORD036', NULL, 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26'),
(37, 12, 10, 1, 'ORD037', NULL, 0, 0, NULL, '2026-05-12 08:05:26', '2026-05-12 08:05:26');
INSERT INTO `rate_res` (`id`, `user_id`, `res_id`, `amount`, `date_rate`, `deletedBy`, `isDeleted`, `deletedAt`, `createdAt`, `updatedAt`) VALUES
(1, 1, 1, 5, '2026-01-11 09:00:00', 0, 0, NULL, '2026-05-12 08:08:34', '2026-05-12 08:08:34'),
(2, 1, 2, 4, '2026-01-16 10:00:00', 0, 0, NULL, '2026-05-12 08:08:34', '2026-05-12 08:08:34'),
(3, 2, 2, 5, '2026-01-13 08:00:00', 0, 0, NULL, '2026-05-12 08:08:34', '2026-05-12 08:08:34'),
(4, 2, 4, 4, '2026-01-21 09:00:00', 0, 0, NULL, '2026-05-12 08:08:34', '2026-05-12 08:08:34'),
(5, 3, 1, 4, '2026-01-19 07:30:00', 0, 0, NULL, '2026-05-12 08:08:34', '2026-05-12 08:08:34'),
(6, 3, 5, 5, '2026-02-06 08:30:00', 0, 0, NULL, '2026-05-12 08:08:34', '2026-05-12 08:08:34'),
(7, 4, 6, 3, '2026-02-16 09:00:00', 0, 0, NULL, '2026-05-12 08:08:34', '2026-05-12 08:08:34'),
(8, 5, 1, 5, '2026-01-26 08:00:00', 0, 0, NULL, '2026-05-12 08:08:34', '2026-05-12 08:08:34'),
(9, 5, 3, 4, '2026-02-19 09:00:00', 0, 0, NULL, '2026-05-12 08:08:34', '2026-05-12 08:08:34'),
(10, 6, 2, 4, '2026-02-02 08:30:00', 0, 0, NULL, '2026-05-12 08:08:34', '2026-05-12 08:08:34'),
(11, 7, 7, 5, '2026-02-09 09:00:00', 0, 0, NULL, '2026-05-12 08:08:34', '2026-05-12 08:08:34'),
(12, 8, 3, 3, '2026-02-13 07:30:00', 0, 0, NULL, '2026-05-12 08:08:34', '2026-05-12 08:08:34'),
(13, 9, 2, 4, '2026-03-02 10:30:00', 0, 0, NULL, '2026-05-12 08:08:34', '2026-05-12 08:08:34'),
(14, 10, 4, 5, '2026-03-06 11:30:00', 0, 0, NULL, '2026-05-12 08:08:34', '2026-05-12 08:08:34'),
(15, 11, 8, 4, '2026-03-11 12:30:00', 0, 0, NULL, '2026-05-12 08:08:34', '2026-05-12 08:08:34'),
(16, 12, 5, 5, '2026-03-16 13:30:00', 0, 0, NULL, '2026-05-12 08:08:34', '2026-05-12 08:08:34');
INSERT INTO `restaurant` (`res_id`, `res_name`, `image`, `desc`, `deletedBy`, `isDeleted`, `deletedAt`, `createdAt`, `updatedAt`) VALUES
(1, 'Cơm Tấm Thuận Kiều', 'com_tam_thuan_kieu.jpg', 'Cơm tấm sườn bì chả ngon nhất Sài Gòn', 0, 0, NULL, '2026-05-12 08:04:20', '2026-05-12 08:04:20'),
(2, 'Phở Hà Nội Bắc Kỳ', 'pho_ha_noi.jpg', 'Phở bò truyền thống, nước dùng ninh 12 tiếng', 0, 0, NULL, '2026-05-12 08:04:20', '2026-05-12 08:04:20'),
(3, 'Bánh Mì Huỳnh Hoa', 'banh_mi_huynh_hoa.jpg', 'Bánh mì thập cẩm nổi tiếng quận 1', 0, 0, NULL, '2026-05-12 08:04:20', '2026-05-12 08:04:20'),
(4, 'Lẩu Thái Sống Động', 'lau_thai.jpg', 'Lẩu Thái chua cay đúng vị, hải sản tươi', 0, 0, NULL, '2026-05-12 08:04:20', '2026-05-12 08:04:20'),
(5, 'Gà Rán Góc Phố', 'ga_ran_goc_pho.jpg', 'Gà rán giòn rụm, sốt đặc biệt', 0, 0, NULL, '2026-05-12 08:04:20', '2026-05-12 08:04:20'),
(6, 'Pizza Bờ Hồ', 'pizza_bo_ho.jpg', 'Pizza lò củi kiểu Ý, topping phong phú', 0, 0, NULL, '2026-05-12 08:04:20', '2026-05-12 08:04:20'),
(7, 'Bún Bò Huế Mệ Liên', 'bun_bo_hue.jpg', 'Bún bò Huế cay đúng chất miền Trung', 0, 0, NULL, '2026-05-12 08:04:20', '2026-05-12 08:04:20'),
(8, 'Trà Sữa Ông Bà Già', 'tra_sua.jpg', 'Trà sữa truyền thống, topping đa dạng', 0, 0, NULL, '2026-05-12 08:04:20', '2026-05-12 08:04:20');
INSERT INTO `sub_food` (`sub_id`, `sub_name`, `sub_price`, `food_id`, `deletedBy`, `isDeleted`, `deletedAt`, `createdAt`, `updatedAt`) VALUES
(1, 'Thêm sườn', 20000, 1, 0, 0, NULL, '2026-05-12 08:05:12', '2026-05-12 08:05:12'),
(2, 'Thêm bì', 15000, 1, 0, 0, NULL, '2026-05-12 08:05:12', '2026-05-12 08:05:12'),
(3, 'Thêm chả', 15000, 1, 0, 0, NULL, '2026-05-12 08:05:12', '2026-05-12 08:05:12'),
(4, 'Thêm trứng', 10000, 2, 0, 0, NULL, '2026-05-12 08:05:12', '2026-05-12 08:05:12'),
(5, 'Tái không chín', 0, 3, 0, 0, NULL, '2026-05-12 08:05:12', '2026-05-12 08:05:12'),
(6, 'Chín không tái', 0, 3, 0, 0, NULL, '2026-05-12 08:05:12', '2026-05-12 08:05:12'),
(7, 'Size nhỏ', 0, 9, 0, 0, NULL, '2026-05-12 08:05:12', '2026-05-12 08:05:12'),
(8, 'Size vừa', 5000, 9, 0, 0, NULL, '2026-05-12 08:05:12', '2026-05-12 08:05:12'),
(9, 'Thêm phô mai', 15000, 8, 0, 0, NULL, '2026-05-12 08:05:12', '2026-05-12 08:05:12'),
(10, 'Đế dày', 0, 8, 0, 0, NULL, '2026-05-12 08:05:12', '2026-05-12 08:05:12');
INSERT INTO `user` (`user_id`, `full_name`, `email`, `password`, `deletedBy`, `isDeleted`, `deletedAt`, `createdAt`, `updatedAt`) VALUES
(1, 'Nguyễn Văn An', 'an.nguyen@gmail.com', 'hashed_pw_001', 0, 0, NULL, '2026-05-12 08:04:42', '2026-05-12 08:04:42'),
(2, 'Trần Thị Bích', 'bich.tran@gmail.com', 'hashed_pw_002', 0, 0, NULL, '2026-05-12 08:04:42', '2026-05-12 08:04:42'),
(3, 'Lê Hoàng Cường', 'cuong.le@gmail.com', 'hashed_pw_003', 0, 0, NULL, '2026-05-12 08:04:42', '2026-05-12 08:04:42'),
(4, 'Phạm Thị Dung', 'dung.pham@gmail.com', 'hashed_pw_004', 0, 0, NULL, '2026-05-12 08:04:42', '2026-05-12 08:04:42'),
(5, 'Hoàng Minh Đức', 'duc.hoang@gmail.com', 'hashed_pw_005', 0, 0, NULL, '2026-05-12 08:04:42', '2026-05-12 08:04:42'),
(6, 'Vũ Thị Hoa', 'hoa.vu@gmail.com', 'hashed_pw_006', 0, 0, NULL, '2026-05-12 08:04:42', '2026-05-12 08:04:42'),
(7, 'Đặng Văn Hùng', 'hung.dang@gmail.com', 'hashed_pw_007', 0, 0, NULL, '2026-05-12 08:04:42', '2026-05-12 08:04:42'),
(8, 'Bùi Thị Lan', 'lan.bui@gmail.com', 'hashed_pw_008', 0, 0, NULL, '2026-05-12 08:04:42', '2026-05-12 08:04:42'),
(9, 'Ngô Văn Lâm', 'lam.ngo@gmail.com', 'hashed_pw_009', 0, 0, NULL, '2026-05-12 08:04:42', '2026-05-12 08:04:42'),
(10, 'Đinh Thị Mai', 'mai.dinh@gmail.com', 'hashed_pw_010', 0, 0, NULL, '2026-05-12 08:04:42', '2026-05-12 08:04:42'),
(11, 'Trịnh Văn Nam', 'nam.trinh@gmail.com', 'hashed_pw_011', 0, 0, NULL, '2026-05-12 08:04:42', '2026-05-12 08:04:42'),
(12, 'Lý Thị Nga', 'nga.ly@gmail.com', 'hashed_pw_012', 0, 0, NULL, '2026-05-12 08:04:42', '2026-05-12 08:04:42'),
(13, 'Phan Văn Phúc', 'phuc.phan@gmail.com', 'hashed_pw_013', 0, 0, NULL, '2026-05-12 08:04:42', '2026-05-12 08:04:42'),
(14, 'Đỗ Thị Quỳnh', 'quynh.do@gmail.com', 'hashed_pw_014', 0, 0, NULL, '2026-05-12 08:04:42', '2026-05-12 08:04:42'),
(15, 'Cao Văn Sơn', 'son.cao@gmail.com', 'hashed_pw_015', 0, 0, NULL, '2026-05-12 08:04:42', '2026-05-12 08:04:42');


/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Bài tập SQL yêu cầu
-- Câu 1: Tìm 5 người đã like nhà hàng nhiều nhất.
SELECT u.user_id, u.full_name, u.email, COUNT(lr.res_id) AS total_likes
FROM user u
JOIN like_res lr ON u.user_id = lr.user_id
WHERE u.isDeleted = 0
GROUP BY u.user_id, u.full_name, u.email
ORDER BY total_likes DESC
LIMIT 5;

-- Câu 2: Tìm 2 nhà hàng có lượt like nhiều nhất.
SELECT r.res_id, r.res_name, COUNT(lr.user_id) AS total_likes
FROM restaurant r
JOIN like_res lr ON r.res_id = lr.res_id
WHERE r.isDeleted = 0
GROUP BY r.res_id, r.res_name
ORDER BY total_likes DESC
LIMIT 2;

--Câu 3: Tìm người đã đặt hàng nhiều nhất.
SELECT u.user_id, u.full_name, u.email, COUNT(o.food_id) AS total_orders
FROM user u
JOIN `order` o ON u.user_id = o.user_id
WHERE u.isDeleted = 0 AND o.isDeleted = 0
GROUP BY u.user_id, u.full_name, u.email
ORDER BY total_orders DESC
LIMIT 1;

-- Câu 4: Tìm người dùng không hoạt động trong hệ thống (không đặt hàng, không like, không đánh giá nhà hàng).
SELECT u.user_id, u.full_name, u.email
FROM user u
WHERE u.isDeleted = 0 AND u.user_id NOT IN (SELECT DISTINCT user_id 
											FROM `order`    
											WHERE isDeleted = 0)
					  AND u.user_id NOT IN (SELECT DISTINCT user_id 
											FROM like_res   
											WHERE isDeleted = 0)
					  AND u.user_id NOT IN (SELECT DISTINCT user_id 
											FROM rate_res   
											WHERE isDeleted = 0);
