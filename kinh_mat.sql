-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 25, 2026 at 08:25 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `kinh_mat`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`) VALUES
(1, 'Kính cận', 'Kính dành cho người cận thị'),
(2, 'Kính viễn', 'Kính dành cho người viễn thị'),
(3, 'Kính loạn', 'Kính điều chỉnh loạn thị'),
(4, 'Kính râm', 'Kính chống tia UV, thời trang'),
(5, 'Kính áp tròng', 'Kính áp tròng các loại');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `customer_name` varchar(100) DEFAULT NULL,
  `customer_phone` varchar(20) DEFAULT NULL,
  `customer_address` text DEFAULT NULL,
  `total_amount` decimal(12,0) DEFAULT 0,
  `status` enum('pending','confirmed','shipping','done','cancelled') DEFAULT 'pending',
  `note` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `payment_method` varchar(20) DEFAULT 'cod'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `customer_id`, `customer_name`, `customer_phone`, `customer_address`, `total_amount`, `status`, `note`, `created_at`, `payment_method`) VALUES
(1, 2, 'Nguyễn Văn An', '0987654321', '12 Trần Phú, Hà Nội', 950000, 'done', NULL, '2026-04-12 17:51:06', 'cod'),
(2, 3, 'Trần Thị Bình', '0976543210', '5 Lê Lợi, TP HCM', 3380000, 'done', NULL, '2026-04-12 17:51:06', 'cod'),
(3, 4, 'Lê Văn Cường', '0965432109', '8 Đinh Tiên Hoàng, Đà Nẵng', 750000, 'done', NULL, '2026-04-12 17:51:06', 'cod'),
(4, 2, 'Nguyễn Văn An', '0987654321', '12 Trần Phú, Hà Nội', 1630000, 'done', NULL, '2026-04-12 17:51:06', 'cod'),
(6, 1, 'Khánh đẹp trai', '0912000001', 'Hà Nội', 12000000, 'done', '', '2026-05-11 01:37:56', 'cod'),
(8, 1, 'Khánh đẹp trai', '0912000001', 'Hà Nội', 2400000, 'done', '', '2026-05-11 02:30:54', 'cod'),
(9, 1, 'Khánh đẹp trai', '0912000001', 'Hà Nội', 600000, 'done', '', '2026-05-11 02:46:19', 'cod'),
(10, 1, 'Khánh đẹp trai', '0912000001', 'Hà Nội', 22500000, 'done', '', '2026-05-17 15:38:22', 'vnpay'),
(11, 1, 'Khánh đẹp trai', '0912000001', 'Hà Nội', 105000000, 'done', '', '2026-05-17 15:39:06', 'vnpay'),
(14, 2, 'Đoàn Văn Khánh', '0974501068', 'Trần Phú, TP.Hải Phòng', 1653000, 'done', '', '2026-05-20 04:34:23', 'cod'),
(15, 2, 'Đoàn Văn Khánh', '0974501068', 'Trần Phú, TP.Hải Phòng', 2815300, 'cancelled', '', '2026-05-20 04:35:35', 'vnpay'),
(16, 1, 'dvk', '1080', 'Hà Nội', 9000000, 'cancelled', '', '2026-05-22 00:40:19', 'vnpay'),
(17, 1, 'dvk', '1080', 'Hà Nội', 1050000, 'confirmed', '', '2026-05-22 00:52:15', 'cod'),
(18, 1, 'dvk', '1080', 'Hà Nội', 1584000, 'shipping', '', '2026-05-22 00:53:09', 'cod'),
(19, 1, 'dvk', '1080', 'Hà Nội', 3600000, 'confirmed', '', '2026-05-22 01:14:37', 'cod'),
(20, 1, 'dvk', '1080', 'Hà Nội', 3040000, 'pending', '', '2026-05-25 03:00:16', 'cod');

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(12,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_details`
--

INSERT INTO `order_details` (`id`, `order_id`, `product_id`, `quantity`, `unit_price`) VALUES
(1, 1, 1, 1, 950000),
(2, 2, 3, 1, 2100000),
(3, 2, 4, 1, 280000),
(4, 2, 8, 1, 3200000),
(5, 3, 6, 1, 750000),
(6, 4, 5, 1, 1650000),
(8, 6, 63, 40, 300000),
(10, 8, 63, 8, 300000),
(11, 9, 63, 2, 300000),
(12, 10, 71, 90, 250000),
(13, 11, 63, 1000, 105000),
(16, 14, 43, 10, 165300),
(17, 15, 8, 1, 1600000),
(18, 15, 3, 1, 1050000),
(19, 15, 43, 1, 165300),
(20, 16, 45, 20, 450000),
(21, 17, 3, 1, 1050000),
(22, 18, 71, 2, 450000),
(23, 18, 58, 1, 684000),
(24, 19, 71, 8, 450000),
(25, 20, 7, 1, 580000),
(26, 20, 2, 3, 820000);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `code` varchar(20) NOT NULL,
  `name` varchar(200) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `brand` varchar(100) DEFAULT NULL,
  `degree` varchar(50) DEFAULT NULL,
  `price_import` decimal(12,0) DEFAULT 0,
  `price_sell` decimal(12,0) DEFAULT 0,
  `quantity` int(11) DEFAULT 0,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `sale_percent` int(11) DEFAULT 0,
  `sale_end` datetime DEFAULT NULL,
  `rating_avg` double DEFAULT 0,
  `product_status` varchar(20) DEFAULT 'NEW'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `code`, `name`, `category_id`, `brand`, `degree`, `price_import`, `price_sell`, `quantity`, `description`, `image`, `status`, `created_at`, `sale_percent`, `sale_end`, `rating_avg`, `product_status`) VALUES
(1, 'KM001', 'Rayban Clubmaster RX5154', 1, 'Rayban', '-2.50', 550000, 950000, 12, 'Gọng kim loại, thiết kế cổ điển', 'images/rayban.png', 1, '2026-04-12 17:51:06', 0, NULL, 0, 'NEW'),
(2, 'KM002', 'Oakley Holbrook OX8156', 1, 'Oakley', '-1.75', 480000, 820000, 0, 'Gọng nhựa cao cấp, chống trầy', 'images/oakley.png', 1, '2026-04-12 17:51:06', 0, NULL, 0, 'NEW'),
(3, 'KM003', 'Lindberg Rimless 9700', 2, 'Lindberg', '+1.50', 1200000, 2100000, 6, 'Gọng không viền siêu nhẹ', 'images/rimless.png', 1, '2026-04-12 17:51:06', 50, NULL, 3, 'SALE'),
(4, 'KM004', 'Acuvue Oasys 1-Day', 5, 'Acuvue', '-3.00', 150000, 280000, 2, 'Kính áp tròng dùng 1 ngày', 'images/contact.png', 1, '2026-04-12 17:51:06', 0, NULL, 0, 'NEW'),
(5, 'KM005', 'Silhouette Titan 5515', 3, 'Silhouette', '-1.25x180', 900000, 1650000, 5, 'Titan siêu nhẹ, không viền', 'images/rimless.png', 1, '2026-04-12 17:51:06', 0, NULL, 0, 'NEW'),
(6, 'KM006', 'Rayban Wayfarer RB2140', 4, 'Rayban', '0.00', 400000, 750000, 9, 'Kính râm kiểu dáng thời trang', 'images/rayban.png', 1, '2026-04-12 17:51:06', 0, NULL, 0, 'NEW'),
(7, 'KM007', 'Essilor Crizal A2', 1, 'Essilor', '-4.00', 300000, 580000, 14, 'Tròng kính chống chói', 'images/contact.png', 1, '2026-04-12 17:51:06', 0, NULL, 0, 'NEW'),
(8, 'KM008', 'Tom Ford FT5584', 4, 'Tom Ford', '0.00', 1800000, 3200000, 4, 'Kính mát luxury, UV400', 'images/luxury.png', 1, '2026-04-12 17:51:06', 0, NULL, 0, 'NEW'),
(9, 'KM009', 'Nikon Seemax AS 1.67', 2, 'Nikon', '+2.00', 700000, 1350000, 6, 'Tròng siêu mỏng chỉ số 1.67', 'images/contact.png', 1, '2026-04-12 17:51:06', 0, NULL, 0, 'NEW'),
(10, 'KM010', 'Bausch Lomb ULTRA', 5, 'Bausch', '-2.00', 200000, 390000, 0, 'Kính áp tròng tháng, giữ ẩm cao', 'images/contact.png', 1, '2026-04-12 17:51:06', 0, NULL, 0, 'NEW'),
(41, 'KM011', 'Kính Mắt Anna Titan T210', 1, 'Kính Mắt Anna', 'Không độ', 150000, 350000, 50, 'Gọng kính Titan siêu nhẹ.', 'images/KM011.jpg', 1, '2026-04-13 01:42:27', 0, NULL, 0, 'NEW'),
(42, 'KM012', 'Anna Nhựa Dẻo N01', 1, 'Kính Mắt Anna', 'Không độ', 80000, 200000, 100, 'Gọng nhựa dẻo Hàn Quốc.', 'images/KM012.jpg', 1, '2026-04-13 01:42:27', 0, NULL, 0, 'NEW'),
(43, 'KM013', 'Lily Mắt Mèo', 1, 'Lily Eyewear', 'Không độ', 120000, 290000, 20, 'Phong cách mắt mèo.', 'images/KM013.jpg', 1, '2026-04-13 01:42:27', 10, NULL, 4, 'SALE'),
(45, 'KM015', 'Mắt Việt Kim Loại', 1, 'Mắt Việt', 'Không độ', 200000, 450000, 20, 'Gọng kim loại tinh tế.', 'images/KM015.jpg', 1, '2026-04-13 01:42:27', 0, NULL, 0, 'NEW'),
(48, 'KM018', 'Shady Oval Nhỏ', 1, 'Shady', 'Không độ', 95000, 240000, 40, 'Kính oval càng titan.', 'images/KM018.jpg', 1, '2026-04-13 01:42:27', 20, NULL, 3.5, 'SALE'),
(49, 'KM019', 'Anna Chống Ngang', 1, 'Kính Mắt Anna', 'Không độ', 180000, 400000, 25, 'Cấu trúc ngang độc lạ.', 'images/KM019.jpg', 1, '2026-04-13 01:42:27', 0, NULL, 0, 'NEW'),
(51, 'KM021', 'Mắt Việt Đổi Màu', 2, 'Mắt Việt', '-1.50', 300000, 600000, 100, 'Tròng tự đổi màu khi ra nắng.', 'images/KM021.jpg', 1, '2026-04-13 01:42:27', 0, NULL, 0, 'NEW'),
(58, 'KM028', 'Seeson Sun S2', 4, 'Seeson', 'Không độ', 500000, 1200000, 9, 'Dòng kính mát thiết kế.', 'images/KM028.jpg', 1, '2026-04-13 01:42:27', 40, NULL, 1, 'SALE'),
(63, 'KM033', 'Shady Lens Trong', 3, 'Shady', '-3.50', 150000, 300000, 1000, 'Kính áp tròng an toàn tiệt trùng.', 'images/KM033.PNG', 1, '2026-04-13 01:42:27', 0, '2026-05-18 11:12:00', 5, 'BEST_SELLER'),
(71, 'KM-099', 'Kính Râm mùa hè', 4, 'Gucci', '', 10000, 500000, 0, 'Vip pro', 'images/luxury.png', 1, '2026-05-17 13:45:52', 0, NULL, 0, 'NEW');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `rating` int(11) NOT NULL,
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `product_id`, `user_id`, `rating`, `comment`, `created_at`) VALUES
(4, 48, 1, 5, '', '2026-05-22 00:07:31'),
(5, 48, 1, 2, '', '2026-05-22 00:07:36'),
(6, 43, 1, 4, '', '2026-05-22 00:07:47'),
(7, 58, 1, 1, '', '2026-05-22 00:07:57'),
(8, 3, 1, 3, '', '2026-05-22 00:08:05'),
(9, 63, 1, 5, '', '2026-05-22 00:08:23'),
(10, 63, 1, 5, '', '2026-05-22 00:08:26'),
(11, 63, 1, 5, '', '2026-05-22 00:08:29'),
(12, 63, 1, 5, '', '2026-05-22 00:08:31');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `role` enum('admin','customer') DEFAULT 'customer',
  `status` tinyint(4) DEFAULT 1 COMMENT '1=active, 0=banned',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `full_name`, `email`, `phone`, `address`, `role`, `status`, `created_at`) VALUES
(1, 'admin', 'admin123', 'dvk', 'admin@opticshop.vn', '1080', 'Hà Nội', 'admin', 1, '2026-04-13 00:51:06'),
(2, 'khach01', '12345678', 'Đoàn Văn Khánh', 'khanh@gmail.com', '0974501068', 'Trần Phú, TP.Hải Phòng', 'customer', 1, '2026-04-13 00:51:06'),
(3, 'khach02', '123456', 'mmmmmmm', 'binh@gmail.com', '0976543210', '5 Lê Lợi, TP HCM', 'customer', 1, '2026-04-13 00:51:06'),
(4, 'khach03', '123456', 'Lê Văn Cường', 'cuong@gmail.com', '0965432109', '8 Đinh Tiên Hoàng, Đà Nẵng', 'customer', 1, '2026-04-13 00:51:06'),
(5, 'tanh123', 'tang123', 'Tuấn Anh', '', '', NULL, 'customer', 1, '2026-04-13 01:19:14'),
(6, 'doanvankhanh1110@gmail.com', '123456', 'KHANH DOAN', 'doanvankhanh1110@gmail.com', '0974501068', NULL, 'customer', 1, '2026-05-22 00:06:32');

-- --------------------------------------------------------

--
-- Table structure for table `wishlists`
--

CREATE TABLE `wishlists` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wishlists`
--

INSERT INTO `wishlists` (`id`, `customer_id`, `product_id`, `created_at`) VALUES
(4, 2, 63, '2026-04-17 01:38:58'),
(5, 1, 71, '2026-05-22 00:46:03');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `customer_id` (`customer_id`,`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `wishlists`
--
ALTER TABLE `wishlists`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `order_details`
--
ALTER TABLE `order_details`
  ADD CONSTRAINT `order_details_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_details_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
