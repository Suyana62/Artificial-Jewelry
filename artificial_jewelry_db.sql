-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 16, 2026 at 08:09 AM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `artificial_jewelry_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`id`, `customer_id`, `created_at`) VALUES
(1, 2, '2026-12-13 13:47:40');

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `id` int(11) NOT NULL,
  `cart_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart_items`
--

INSERT INTO `cart_items` (`id`, `cart_id`, `product_id`, `quantity`) VALUES
(2, 1, 6, 1);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `category_name`, `description`, `created_at`) VALUES
(1, 'Earrings', 'Beautiful artificial earrings', '2026-12-13 09:04:16'),
(2, 'Necklaces', 'Elegant artificial necklaces', '2026-12-13 09:04:16'),
(3, 'Rings', 'Beautiful artificial rings', '2026-12-13 09:04:16'),
(4, 'Bangles', 'Stylish artificial bangles', '2026-12-13 09:04:16');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `shipping_address` text NOT NULL,
  `order_status` enum('Pending','Confirmed','Shipped','Delivered','Cancelled') DEFAULT 'Pending',
  `order_date` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `customer_id`, `total_amount`, `shipping_address`, `order_status`, `order_date`) VALUES
(1, 2, 750.00, 'Bharatpur-04', 'Pending', '2026-12-13 13:48:15');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `price`) VALUES
(1, 1, 4, 1, 750.00);

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_status` enum('Pending','Paid','Failed') DEFAULT 'Pending',
  `payment_date` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `product_name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL,
  `metal_type` varchar(50) DEFAULT NULL,
  `occasion` varchar(100) DEFAULT NULL,
  `style` varchar(100) DEFAULT NULL,
  `status` enum('available','unavailable') DEFAULT 'available',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `product_name`, `description`, `price`, `stock`, `image`, `color`, `metal_type`, `occasion`, `style`, `status`, `created_at`) VALUES
(1, 1, 'Pearl Earrings', 'Beautiful golden artificial earrings with pearl design.', 850.00, 10, 'pearl-earrings.jpg', 'Gold', 'Gold Plated', 'Party Wear', 'Traditional', 'available', '2026-12-13 09:31:04'),
(2, 1, 'Gold Earring', 'Beautiful and elegant golden artificial earrings.', 950.00, 10, 'gold-earring.jpg', 'Gold', 'Gold Plated', 'Party Wear', 'Traditional', 'available', '2026-12-13 09:57:56'),
(3, 1, 'Diamond Earring', 'Beautiful sparkling diamond-style artificial earrings.', 1200.00, 10, 'diamond-earring.jpg', 'Silver', 'Silver Plated', 'Party Wear', 'Modern', 'available', '2026-12-13 10:03:21'),
(4, 1, 'Minimal Earring', 'Beautiful and simple minimal artificial earrings.', 750.00, 9, 'minimal-earring.jpg', 'Gold', 'Gold Plated', 'Casual Wear', 'Modern', 'available', '2026-12-13 10:36:20'),
(5, 1, 'Silver Earring', 'Elegant silver artificial earrings for everyday wear.', 850.00, 10, 'silver-earring.jpg', 'Silver', 'Silver Plated', 'Party Wear', 'Modern', 'available', '2026-12-13 10:36:20'),
(6, 1, 'Silver Sterling Earring', 'Beautiful sterling silver style artificial earrings.', 1100.00, 10, 'silversterling-earring.jpg', 'Silver', 'Sterling Silver', 'Party Wear', 'Elegant', 'available', '2026-12-13 10:36:20'),
(7, 1, 'Western Silver Earring', 'Stylish western design silver artificial earrings.', 950.00, 10, 'western-silver-earring.jpg', 'Silver', 'Silver Plated', 'Casual Wear', 'Western', 'available', '2026-12-13 10:36:20'),
(8, 2, 'AD Stone Flower Design', 'Beautiful artificial necklace featuring an elegant AD stone flower design.', 1500.00, 10, 'AD Stone Flower Design.avif', 'Silver', 'Silver Plated', 'Party Wear', 'Elegant', 'available', '2026-12-13 11:16:16'),
(9, 2, 'American Diamond Snowflake', 'Stylish American diamond snowflake necklace for special occasions.', 1800.00, 10, 'American Diamond Snowflake.webp', 'Silver', 'American Diamond', 'Party Wear', 'Modern', 'available', '2026-12-13 11:16:16'),
(10, 2, 'Daily Wear Necklace Design', 'Beautiful and lightweight necklace suitable for everyday wear.', 850.00, 10, 'Daily Wear Necklace Design.webp', 'Gold', 'Gold Plated', 'Daily Wear', 'Simple', 'available', '2026-12-13 11:16:16'),
(11, 2, 'Lightweight Necklace Set', 'Elegant lightweight artificial necklace set for comfortable styling.', 1200.00, 10, 'Lightweight Necklace Set.jpg', 'Gold', 'Gold Plated', 'Casual Wear', 'Elegant', 'available', '2026-12-13 11:16:16'),
(12, 2, 'Peacock & Lakshmi Nagas Necklace', 'Traditional peacock and Lakshmi Nagas inspired artificial necklace.', 2200.00, 10, 'Peacock & Lakshmi Nagas Necklace.avif', 'Gold', 'Gold Plated', 'Traditional Wear', 'Traditional', 'available', '2026-12-13 11:16:16'),
(13, 2, 'Pearl Pendant Necklace', 'Beautiful pearl pendant necklace for an elegant and graceful look.', 1100.00, 10, 'Pearl pendant Necklace.jpg', 'White', 'Pearl', 'Party Wear', 'Elegant', 'available', '2026-12-13 11:16:16'),
(14, 4, 'Gold Hand Stacks', 'Beautiful gold finish stacked artificial bangles.', 1500.00, 10, 'Gold Hand Stacks.avif', 'Gold', 'Gold Plated', 'Party Wear', 'Traditional', 'available', '2026-12-13 12:28:21'),
(15, 4, 'Gold Molten Bangle', 'Stylish molten design gold finish artificial bangle.', 1200.00, 10, 'Gold Molten Bangle.jpg', 'Gold', 'Gold Plated', 'Party Wear', 'Modern', 'available', '2026-12-13 12:28:21'),
(16, 4, 'Gold Plated Bracelet', 'Elegant gold plated bracelet for daily and party wear.', 950.00, 10, 'Gold plated Bracelet.jpg', 'Gold', 'Gold Plated', 'Casual Wear', 'Elegant', 'available', '2026-12-13 12:28:21'),
(17, 4, 'Hallie Bangles', 'Beautiful Hallie style artificial bangles.', 1400.00, 10, 'Hallie Bangles.avif', 'Gold', 'Gold Plated', 'Traditional Wear', 'Traditional', 'available', '2026-12-13 12:28:21'),
(18, 4, 'Metallic Cuff Bracelet', 'Modern metallic cuff bracelet for a stylish look.', 1100.00, 10, 'Metallic Cuff Bracelet.webp', 'Silver', 'Silver Plated', 'Casual Wear', 'Modern', 'available', '2026-12-13 12:28:21'),
(19, 3, 'Silver Leaf Design Ring', 'Elegant silver leaf design artificial ring.', 1000.00, 10, 'Silver Leaf Design.jpg', 'Silver', 'Silver Plated', 'Party Wear', 'Elegant', 'available', '2026-12-13 12:28:21'),
(20, 4, 'Sweatproof Bracelet', 'Comfortable sweatproof bracelet suitable for everyday use.', 850.00, 10, 'Sweatproof Bracelet.webp', 'Silver', 'Stainless Steel', 'Daily Wear', 'Modern', 'available', '2026-12-13 12:28:21'),
(21, 3, 'Teardrop Stone Silver Ring', 'Beautiful silver finish artificial ring with an elegant teardrop stone.', 1100.00, 10, 'Teardrop Stone Silver Ring.webp', 'Silver', 'Silver Plated', 'Party Wear', 'Elegant', 'available', '2026-12-13 12:29:44'),
(22, 3, 'Unique Design Ring', 'Stylish artificial ring featuring a unique and attractive design.', 950.00, 10, 'Unique Design Ring.avif', 'Gold', 'Gold Plated', 'Party Wear', 'Modern', 'available', '2026-12-13 12:29:44'),
(23, 3, 'Unique Leaf Wedding Ring', 'Elegant leaf design artificial wedding ring for special occasions.', 1200.00, 10, 'Unique Leaf Wedding Ring.avif', 'Silver', 'Silver Plated', 'Wedding Wear', 'Elegant', 'available', '2026-12-13 12:29:44'),
(24, 3, 'Wave Ring', 'Beautiful wave design artificial ring suitable for everyday styling.', 800.00, 10, 'Wave Ring.jpg', 'Gold', 'Gold Plated', 'Daily Wear', 'Modern', 'available', '2026-12-13 12:29:44'),
(25, 4, 'Wave Wrap Cuff', 'Stylish wave wrap cuff bracelet with a modern design.', 1100.00, 10, 'Wave Wrap Cuff.webp', 'Gold', 'Gold Plated', 'Party Wear', 'Modern', 'available', '2026-12-13 12:30:06'),
(26, 4, 'Women Trendy Bangle', 'Beautiful trendy artificial bangle for women.', 950.00, 10, 'Women Trendy Bangle.jpg', 'Gold', 'Gold Plated', 'Casual Wear', 'Traditional', 'available', '2026-12-13 12:30:06'),
(27, 3, 'Aesthetic Ring', 'Beautiful aesthetic artificial ring with a stylish design.', 850.00, 10, 'Aesthetic Ring.jpg', 'Gold', 'Gold Plated', 'Casual Wear', 'Modern', 'available', '2026-12-13 13:21:18'),
(28, 2, 'Classy Design Necklace Set', 'Elegant artificial necklace set with a classy design.', 1600.00, 10, 'Classy Design Necklace Set.webp', 'Gold', 'Gold Plated', 'Party Wear', 'Elegant', 'available', '2026-12-13 13:21:32'),
(29, 2, 'Simple Gold Necklace', 'Simple and beautiful gold finish artificial necklace.', 900.00, 10, 'Simple Gold Necklace.jpg', 'Gold', 'Gold Plated', 'Daily Wear', 'Simple', 'available', '2026-12-13 13:21:32'),
(30, 2, 'Small Pendant Necklace', 'Beautiful artificial necklace featuring a small pendant.', 750.00, 10, 'Small Pendant Necklace.jpg', 'Gold', 'Gold Plated', 'Casual Wear', 'Elegant', 'available', '2026-12-13 13:21:32'),
(31, 4, 'Daily Wear Bow Heart Layered Bracelet', 'Beautiful layered bracelet with bow and heart details.', 950.00, 10, 'Daily wear Bow Heart Layered Bracelet.webp', 'Gold', 'Gold Plated', 'Daily Wear', 'Modern', 'available', '2026-12-13 13:21:49'),
(32, 4, 'Daily Wear Gold Bracelet', 'Elegant gold finish bracelet suitable for everyday use.', 850.00, 10, 'Daily wear Gold Bracelet.webp', 'Gold', 'Gold Plated', 'Daily Wear', 'Simple', 'available', '2026-12-13 13:21:49'),
(33, 4, 'Diamond Bracelet', 'Beautiful sparkling diamond style artificial bracelet.', 1200.00, 10, 'Diamond Bracelet.jpg', 'Silver', 'Silver Plated', 'Party Wear', 'Elegant', 'available', '2026-12-13 13:21:49'),
(34, 4, 'Grand Floral Diamond Bracelet', 'Elegant floral design bracelet with diamond style detailing.', 1500.00, 10, 'Grand Floral Diamond Bracelet.avif', 'Silver', 'Silver Plated', 'Party Wear', 'Elegant', 'available', '2026-12-13 13:21:49'),
(35, 4, 'Minimal Look Bracelet', 'Simple and stylish bracelet with a minimal design.', 800.00, 10, 'Minimal Look Bracelet.jpg', 'Gold', 'Gold Plated', 'Daily Wear', 'Simple', 'available', '2026-12-13 13:21:49'),
(36, 4, 'Silver Leaf Bracelet', 'Beautiful silver finish bracelet with a leaf design.', 1000.00, 10, 'Silver Leaf Bracelet.jpg', 'Silver', 'Silver Plated', 'Party Wear', 'Elegant', 'available', '2026-12-13 13:21:49');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('customer','admin') DEFAULT 'customer',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `address`, `password`, `role`, `created_at`) VALUES
(1, 'System Administrator', 'admin@gmail.com', NULL, NULL, '$2y$12$X13PfqL4jf7ykBXuq1vEzu2Gs8/ouXvHmHsoP7juzN9Z22UBRgiQK', 'admin', '2026-12-11 17:09:03'),
(2, 'Eva sai', 'eva@gmail.com', '9876540345', 'Bharatpur-04', '$2y$12$Di1c.syR3t0wJfAwgflCMuCTqTpmlZ5uyA9vW6So4Gknoq4yWHT5i', 'customer', '2026-12-12 13:28:45');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `customer_id` (`customer_id`);

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cart_id` (`cart_id`),
  ADD KEY `product_id` (`product_id`);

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
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_ibfk_1` FOREIGN KEY (`cart_id`) REFERENCES `cart` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
