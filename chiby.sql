-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 14, 2025 at 05:27 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `chiby`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_info`
--

CREATE TABLE `admin_info` (
  `admin_id` int(10) NOT NULL,
  `username` varchar(100) DEFAULT NULL,
  `password` varchar(500) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `full_name` varchar(250) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `phone_num` varchar(250) DEFAULT NULL,
  `address` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_info`
--

INSERT INTO `admin_info` (`admin_id`, `username`, `password`, `email`, `full_name`, `gender`, `phone_num`, `address`) VALUES
(1, 'admin', 'admin123', 'admin@gmail.com', 'admin', 'admin', 'admin', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `buyer_info`
--

CREATE TABLE `buyer_info` (
  `buyer_id` int(11) NOT NULL,
  `fullname` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `birthdate` date NOT NULL,
  `gender` varchar(255) NOT NULL,
  `phone_num` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `profile` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `buyer_info`
--

INSERT INTO `buyer_info` (`buyer_id`, `fullname`, `address`, `birthdate`, `gender`, `phone_num`, `email`, `username`, `password`, `profile`) VALUES
(2, 'renzo  viar', 'Brgy. Santo Angel Norte, Santa Cruz, Laguna, Region IV-A, 4009', '2003-02-05', 'Male', '09691966458', 'renzorossv@gmail.com', 'renzo', 'renzoross123', 'chiby/static/uploads/rr.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `cart_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `item_variant` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`cart_id`, `user_id`, `product_id`, `quantity`, `item_variant`) VALUES
(18, 2, 4, 1, 'random');

-- --------------------------------------------------------

--
-- Table structure for table `chat`
--

CREATE TABLE `chat` (
  `sender_id` int(11) NOT NULL,
  `receiver_id` int(11) NOT NULL,
  `message` varchar(1000) NOT NULL,
  `datentime` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `buyer_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `order_quantity` int(11) NOT NULL,
  `order_variant` varchar(255) NOT NULL,
  `shipping_fee` float NOT NULL,
  `order_price` float NOT NULL,
  `to_pay` float NOT NULL,
  `order_date` datetime NOT NULL DEFAULT current_timestamp(),
  `order_status` varchar(255) NOT NULL,
  `applied_voucher` varchar(255) NOT NULL,
  `rating_status` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `buyer_id`, `product_id`, `order_quantity`, `order_variant`, `shipping_fee`, `order_price`, `to_pay`, `order_date`, `order_status`, `applied_voucher`, `rating_status`) VALUES
(36, 2, 5, 5, '3', 40, 3350, 3390, '2025-02-14 00:14:56', 'Cancelled', 'none', ''),
(37, 2, 7, 7, '1', 40, 4753, 4793, '2025-02-14 00:16:05', 'Pending', 'none', '');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_price` float NOT NULL,
  `product_stock` varchar(255) NOT NULL,
  `product_description` varchar(255) NOT NULL,
  `product_img` varchar(255) NOT NULL,
  `res_img1` varchar(255) NOT NULL,
  `res_img2` varchar(255) NOT NULL,
  `variant1` varchar(255) NOT NULL,
  `variant2` varchar(255) NOT NULL,
  `variant3` varchar(255) NOT NULL,
  `seller_id` int(11) NOT NULL,
  `product_category` varchar(255) NOT NULL,
  `keyword` varchar(255) NOT NULL,
  `reviews_count` int(11) NOT NULL,
  `average_reviews` float NOT NULL,
  `product_sold` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `product_name`, `product_price`, `product_stock`, `product_description`, `product_img`, `res_img1`, `res_img2`, `variant1`, `variant2`, `variant3`, `seller_id`, `product_category`, `keyword`, `reviews_count`, `average_reviews`, `product_sold`) VALUES
(4, 'Piece Set Mittens Blue Thunder', 600, '10', 'Newborn Baby Mittens\r\n\r\n Can be worn by newborn \r\n\r\n Good quality\r\n\r\n Soft and Comfortable\r\n\r\n Color: White\r\n\r\n Material : Polycotton', 'chiby/static/uploads/1-1-2-Piece-Set-Mittens-Blue-Thunder.png', 'chiby/static/uploads/1-2-2-Piece-Set-Mittens-Blue-Thunder.png', 'chiby/static/uploads/1-3-2-Piece-Set-Mittens-Blue-Thunder.png', '0-3 months', '3-6 Months', '6-9Months', 3, 'Baby Clothes', 'piece, mittens,gloves', 0, 0, 0),
(5, 'Enfant 3 Pack of Booties', 670, '5', 'Enfant Booties were carefully sewn to ensure no irritating spots for baby\'s sensitive skin. All stitches are made consistent and strong to extend product life\r\n\r\n\r\n\r\nMaterial:\r\n\r\n100% Cotton USA Fabric\r\nLead free\r\nNon-AZO certified - free from harmful che', 'chiby/static/uploads/2-1-Enfant-3-Pack-of-Booties.png', 'chiby/static/uploads/2-2-Enfant-3-Pack-of-Booties.png', 'chiby/static/uploads/2-3-Enfant-3-Pack-of-Booties.png', '0-3 months', '3-6 Months', '6-9Months', 3, 'Baby Clothes', 'pants, booties, socks ', 0, 0, 0),
(6, '1 Enfant Pack Set of Mittens, Booties and Bonnet', 730, '10', 'Enfant Sets were carefully sewn to ensure no irritating spots for the baby\'s sensitive skin. All stitches are made consistent and strong to extend product life\r\n\r\n\r\n\r\nINCLUDES:\r\n\r\n1 pair of Booties (Socks)\r\n\r\n1 pair of Bonnet\r\n\r\n1 pair of Mittens', 'chiby/static/uploads/3-1-Enfant-Pack-Set-of-Mittens-Booties-and-Bonnet.png', 'chiby/static/uploads/3-2-Enfant-Pack-Set-of-Mittens-Booties-and-Bonnet.png', 'chiby/static/uploads/3-3-Enfant-Pack-Set-of-Mittens-Booties-and-Bonnet.png', 'pink', 'white', 'blue', 3, 'Baby Clothes', 'booties, bonnets, gloves, sets', 0, 0, 0),
(7, ' Mother\'s Choice 2pc Romper', 679, '3', 'Features:\r\n\r\nElegant design, can be mixed and matched with the other styles in the range\r\nSnap closure bottom for speedy diaper changes\r\nPlease refer to size chart for measurement\r\n \r\n\r\nMaterial:\r\n\r\n100% pure cotton\r\n\r\n \r\n\r\nDesign:\r\n\r\n Blue Polka, Ghost', 'chiby/static/uploads/4-1-Mother_s-Choice-2pc-Romper.png', 'chiby/static/uploads/4-2-Mother_s-Choice-2pc-Romper.png', 'chiby/static/uploads/4-3-Mother_s-Choice-2pc-Romper.png', '0-3 months', '3-6 Months', '6-9 Months', 3, 'Baby Clothes', 'romper, clothes, blue, white', 0, 0, 0),
(8, 'Mother\'s Choice-2 pcs Romper Set Pink Bunny', 679, '10', 'Features:\r\n\r\nElegant design, can be mixed and matched with the other styles in the range\r\nSnap closure bottom for speedy diaper changes\r\nPlease refer to size chart for measurement\r\n \r\n\r\nMaterial:\r\n\r\n100% pure cotton', 'chiby/static/uploads/5-1-Mother_s-Choice-2-pcs-Romper-Set-Pink-Bunny.png', 'chiby/static/uploads/5-2-Mother_s-Choice-2-pcs-Romper-Set-Pink-Bunny.png', 'chiby/static/uploads/5-3-Mother_s-Choice-2-pcs-Romper-Set-Pink-Bunny.png', '0-3 months', '3-6 Months', '6-9 Months', 3, 'Baby Clothes', 'pink, clothes, romper', 0, 0, 0),
(9, 'Mother\'s Choice Bibs  3 Pack Bandana', 399, '10', '0-24 months. Material: 100% pure cotton. 2 nickel-free snaps provide different sizing as baby grows. Protects your baby\'s outfits from all dribble and spit ups. Protects your baby\'s skin especially around the neck from skin irritation Adjustable snaps ins', 'chiby/static/uploads/6-1-Mother_s-Choice-Bibs-3-Pack-Bandana.png', 'chiby/static/uploads/6-2-Mother_s-Choice-Bibs-3-Pack-Bandana.png', 'chiby/static/uploads/6-3-Mother_s-Choice-Bibs-3-Pack-Bandana.png', 'small', 'medium', 'large', 3, 'Baby Clothes', 'bandana, bib', 0, 0, 0),
(10, 'Mother\'s Choice 2-Piece Set Cap, Boat Sail', 259, '10', 'Stretchable fabric. Designed to coordinate with other essentials. Adjustable ribbed cuff for a perfect fit. 100% pure cotton. 0-3 MONTHS', 'chiby/static/uploads/7-1-Mother_s-Choice-2-Piece-Set-Cap-Boat-Sail.png', 'chiby/static/uploads/7-2-Mother_s-Choice-2-Piece-Set-Cap-Boat-Sail.png', 'chiby/static/uploads/7-3-Mother_s-Choice-2-Piece-Set-Cap-Boat-Sail.png', '', '', '', 3, 'Baby Clothes', 'cap, blue, white, bonnet', 0, 0, 0),
(11, 'Bloom 6- pc Bonnet and Mittens Set Boy Cars & Traffic Signs', 559, '10', 'Stretchable fabric. Designed to coordinate with other essentials. Adjustable ribbed cuff for a perfect fit. 100% pure cotton.', 'chiby/static/uploads/8-1-Bloom-6-pc-Bonnet-and-Mittens-Set-Boy-Cars--Traffic-Signs.png', 'chiby/static/uploads/8-2-Bloom-6-pc-Bonnet-and-Mittens-Set-Boy-Cars--Traffic-Signs.png', 'chiby/static/uploads/8-3-Bloom-6-pc-Bonnet-and-Mittens-Set-Boy-Cars--Traffic-Signs.png', '0-3 months', '3-6 Months', '6-9 Months', 3, 'Baby Clothes', 'bonnet and gloves', 0, 0, 0),
(12, ' Mother\'s Choice 2pc Romper', 679, '10', 'Features:\r\n\r\nElegant design, can be mixed and matched with the other styles in the range\r\nSnap closure bottom for speedy diaper changes\r\nPlease refer to size chart for measurement\r\n \r\n\r\nMaterial:\r\n\r\n100% pure cotton\r\n\r\n \r\n\r\nDesign:\r\n\r\n Blue Polka, Ghost', 'chiby/static/uploads/9-1-Enfant-Pants-blue.png', 'chiby/static/uploads/9-2-Enfant-Pants-blue.png', 'chiby/static/uploads/9-3-Enfant-Pants-blue.png', '0-3 months', '3-6 Months', '6-9 Months', 3, 'Baby Clothes', 'romper, clothes, blue, white', 0, 0, 0),
(13, 'Enfant Pants pink', 679, '10', 'Enfant Pants were carefully sewn to ensure no irritating spots for baby\'s sensitive skin. All stitches are made consistent and strong to extend product life. It also has the widest space in the bottom for diapers!\r\n\r\nMaterial: 100% Cotton USA Fabric\r\nLead', 'chiby/static/uploads/10-1-Enfant-Pants-pink.png', 'chiby/static/uploads/10-2-Enfant-Pants-pink.png', 'chiby/static/uploads/10-3-Enfant-Pants-pink.png', '0-3 months', '3-6 Months', '6-9 Months', 3, 'Baby Clothes', 'romper, pants, pajama, pink', 0, 0, 0),
(14, 'Mother\'s Choice 3Pcs Bodysuit Set, No Speed Limit', 449, '10', 'Size: 0-3 months/ 3-6 months/ 6-9 months\r\nSet includes : 3  Onesies and hanger\r\nMaterial: 100% pure cotton\r\nSnap closure bottom for speedy diaper changes\r\nLap shoulder neckline design for ease of dressing', 'chiby/static/uploads/11-1-Mother_s-Choice-3Pcs-Bodysuit-Set-No-Speed-Limit.png', 'chiby/static/uploads/11-2-Mother_s-Choice-3Pcs-Bodysuit-Set-No-Speed-Limit.png', 'chiby/static/uploads/11-3-Mother_s-Choice-3Pcs-Bodysuit-Set-No-Speed-Limit.png', '0-3 months', '3-6 Months', '6-9 Months', 3, 'Baby Clothes', 'clothes set, clothes, grey', 0, 0, 0),
(15, 'Mother\'s Choice Big Hit Bodysuit, Shorts and Shoes Set', 449, '10', 'Size: 0-3 months/ 3-6 months/ 6-9 months\r\nSet includes : 3 Onesies and hanger\r\nMaterial: 100% pure cotton', 'chiby/static/uploads/12-1-Mother_s-Choice-Big-Hit-Bodysuit-Shorts-and-Shoes-Set.png', 'chiby/static/uploads/12-2-Mother_s-Choice-Big-Hit-Bodysuit-Shorts-and-Shoes-Set.png', 'chiby/static/uploads/12-3-Mother_s-Choice-Big-Hit-Bodysuit-Shorts-and-Shoes-Set.png', '0-3 months', '3-6 Months', '6-9 Months', 3, 'Baby Clothes', 'clothes, short, shoes, set', 0, 0, 0),
(16, 'Mother\'s Choice Bibs 2 Pack', 279, '10', '0-24 months.\r\nMaterial: 60% cotton, 40% polyester\r\nBPA-free\r\nWith interlock at the front and terry at the back.\r\nProtects your baby\'s outfits from all dribble and spit-ups.\r\nProtects your baby\'s skin, especially around the neck, from skin irritation.\r\nTwo', 'chiby/static/uploads/13-1-Mother_s-Choice-Bibs-3-Pack-Bandana.png', 'chiby/static/uploads/13-2-Mother_s-Choice-Bibs-3-Pack-Bandana.png', 'chiby/static/uploads/13-3-Mother_s-Choice-Bibs-3-Pack-Bandana.png', '', '', '', 3, 'Baby Clothes', 'bandana, bib, pink', 0, 0, 0),
(17, 'Bloom 6 pc Bonnet and Mittens Set Girl Sun & Cactus', 800, '10', 'MATERIAL:\r\n\r\n100% Cotton USA Fabric Lead free. Non-AZO certified (products free from harmful chemical). All color dye used by Enfant are free from chemicals causing Cancers.', 'chiby/static/uploads/14-1-Bloom-6-pc-Bonnet-and-Mittens-Set-Girl-Sun--Cactus.png', 'chiby/static/uploads/14-2-Bloom-6-pc-Bonnet-and-Mittens-Set-Girl-Sun--Cactus.png', 'chiby/static/uploads/14-3-Bloom-6-pc-Bonnet-and-Mittens-Set-Girl-Sun--Cactus.png', '', '', '', 3, 'Baby Clothes', 'bonnet and miitter, bloom', 0, 0, 0),
(18, 'Enfant 2-Pack of Mittens', 475, '10', 'Enfant Mittens were carefully sewn to ensure no irritating spots for the baby\'s sensitive skin. All stitches are made consistent and strong to extend product life\r\n\r\n \r\n\r\nMaterial: 100% Cotton USA Fabric\r\n\r\n \r\n\r\nProduct specification: Lead-free. Non-Azo-c', 'chiby/static/uploads/15-1-Enfant-2-Pack-of-Mittens.png', 'chiby/static/uploads/15-2-Enfant-2-Pack-of-Mittens.png', 'chiby/static/uploads/15-3-Enfant-2-Pack-of-Mittens.png', 'blue', 'pink', 'white', 3, 'Baby Clothes', 'enfant , set. blue', 0, 0, 0),
(19, 'Debon By Enfant Newborn Baby Tie-Side Sleeveless Kimono Shirt', 269, '10', ' Debon by Enfant is our high quality more affordable line. Difference with Enfant is it uses a thinner cotton material vs Enfant Thick cotton material, making it ideal for daily use in a tropical climate.\r\n\r\nMade from 100% Cotton USA\r\n\r\nPlain color with t', 'chiby/static/uploads/16-1-Debon-By-Enfant-Newborn-Baby-Tie-Side-Sleeveless-Kimono-Shirt.png', 'chiby/static/uploads/16-2-Debon-By-Enfant-Newborn-Baby-Tie-Side-Sleeveless-Kimono-Shirt.png', 'chiby/static/uploads/16-3-Debon-By-Enfant-Newborn-Baby-Tie-Side-Sleeveless-Kimono-Shirt.png', 'pink', 'blue ', 'white', 3, 'Baby Clothes', 'debon, shirt, sando', 0, 0, 0),
(20, 'Debon By Enfant Newborn Baby Tie Side Kimono Shirt with Sleeves', 269, '10', 'Debon by Enfant is our high quality more affordable line. Difference with Enfant is it uses a thinner cotton material vs Enfant Thick cotton material, making it ideal for daily use in a tropical climate.', 'chiby/static/uploads/17-1-Debon-By-Enfant-Newborn-Baby-Tie-Side-Kimono-Shirt-with-Sleeves.png', 'chiby/static/uploads/17-2-Debon-By-Enfant-Newborn-Baby-Tie-Side-Kimono-Shirt-with-Sleeves.png', 'chiby/static/uploads/17-3-Debon-By-Enfant-Newborn-Baby-Tie-Side-Kimono-Shirt-with-Sleeves.png', 'pink', 'blue ', 'white', 3, 'Baby Clothes', 'debon, shirt,', 0, 0, 0),
(21, 'Mother’s Choice Body Suit 5-Pack', 649, '10', 'Sizes: 0-3 months/ 3-6 months/ 6-12 months / 12-18 months / 18-24\r\n\r\n**NOTE:  Please refer to size chart for estimated measurement\r\n\r\n \r\nSet includes : 3 Onesies\r\n\r\n\r\nMaterial: 100% pure cotton\r\n\r\n\r\nFeatures:\r\n\r\nSnap closure bottom for speedy diaper chang', 'chiby/static/uploads/18-1-Mother_s-Choice-Body-Suit-5-Pack-Captain-Awesome.png', 'chiby/static/uploads/18-2-Mother_s-Choice-Body-Suit-5-Pack-Captain-Awesome.png', 'chiby/static/uploads/18-3-Mother_s-Choice-Body-Suit-5-Pack-Captain-Awesome.png', '0-3 months', '3-6 Months', '6-9 Months', 3, 'Baby Clothes', 'mother\'s choice, body suit, ', 0, 0, 0),
(22, 'Mother\'s Choice 5-Pack White Series Multi Set', 599, '10', 'Material:\r\n\r\nMade of 100% lightweight cotton\r\n\r\n\r\nRecommended Age:\r\n\r\n0 to 9 months\r\n\r\n\r\nColor: \r\n\r\nWhite Collection', 'chiby/static/uploads/19-1-Mother_s-Choice-5-Pack-White-Series-Multi-Set.png', 'chiby/static/uploads/19-2-Mother_s-Choice-5-Pack-White-Series-Multi-Set.png', 'chiby/static/uploads/19-3-Mother_s-Choice-5-Pack-White-Series-Multi-Set.png', '0-3 months', '3-6 Months', '6-9 Months', 3, 'Baby Clothes', 'mother\'s choice, body suit, set', 0, 0, 0),
(23, 'Debon By Enfant Baby Toddler 100% Cotton Shorts', 249, '10', ' Debon by Enfant is our high quality more affordable line. Difference with Enfant is it uses a thinner cotton material vs Enfant Thick cotton material, making it ideal for daily use in a tropical climate.\r\n\r\nMade from 100% Cotton USA\r\n\r\nPlain color cotton', 'chiby/static/uploads/20-1-Debon-By-Enfant-Baby-Toddler-100_Cotton-Shorts.png', 'chiby/static/uploads/20-2-Debon-By-Enfant-Baby-Toddler-100_Cotton-Shorts.png', 'chiby/static/uploads/20-3-Debon-By-Enfant-Baby-Toddler-100_Cotton-Shorts.png', 'pink', 'white ', 'blue', 3, 'Baby Clothes', 'shorts, debon', 0, 0, 0),
(24, 'Joolz Aer+ Buggy Stroller - Lovely Taupe', 15000, '10', 'Introducing the Aer+ from Joolz, the next generation of the highly-loved Aer stroller. With a 4.8 average rating and 98% satisfaction rate, the Aer has won the Red Dot award in 2022 and set the standard for premium strollers. Crafted with precision and ca', 'chiby/static/uploads/1-1-Joolz-AerBuggy-Stroller-Lovely-Taupee.png', 'chiby/static/uploads/1-2-Joolz-AerBuggy-Stroller-Lovely-Taupee.png', 'chiby/static/uploads/1-3-Joolz-AerBuggy-Stroller-Lovely-Taupee.png', '', '', '', 4, 'Accessories', 'joolz aer+buggy stroller, stroller, brown', 0, 0, 0),
(25, 'Aprica Kioko Stroller Cup Holder', 800, '10', 'Has a built-in rubber grip to hold your drinks.\r\nCan be used on the stroller handle for parents or on the stroller arm bar for children.', 'chiby/static/uploads/2-1-Aprica-Kioko-Stroller-Cup-Holder.png', 'chiby/static/uploads/2-2-Aprica-Kioko-Stroller-Cup-Holder.png', 'chiby/static/uploads/2-3-Aprica-Kioko-Stroller-Cup-Holder.png', '', '', '', 4, 'Accessories', 'aprica, black, cup holder', 0, 0, 0),
(26, ' Backpack New Design Dinosaur', 999, '10', ' perfect toddler-size backpack with a removable safety rein to give parents control in busy places while encouraging kids to gain independence.\r\n\r\n\r\n2L capacity with internal pocket\r\nName & address tag inside the bag\r\nTop-grab handle with removable parent', 'chiby/static/uploads/3-1-chiby-Backpack-New-Design-Dinosaur.png', 'chiby/static/uploads/3-2-chiby-Backpack-New-Design-Dinosaur.png', 'chiby/static/uploads/3-3-chiby-Backpack-New-Design-Dinosaur.png', '', '', '', 4, 'Accessories', 'bag, backpack, dinasaur', 0, 0, 0),
(27, ' Jumping Activity Center', 1000, '10', '• Music & lights when baby jumps\r\n\r\n• Develops baby\'s sensory, gross motor, curiosity & wonder\r\n\r\n• Over 10 animal friends to play with\r\n\r\n• Spinning seat let baby easily explore toys all around\r\n\r\n• Recommended weight of use: 11.3kgs/25lbs', 'chiby/static/uploads/4-1-Jumping-Activity-Center.png', 'chiby/static/uploads/4-2-Jumping-Activity-Center.png', 'chiby/static/uploads/4-3-Jumping-Activity-Center.png', '', '', '', 4, 'Accessories', 'jumping activity ', 0, 0, 0),
(28, ' Kids II Baby Einstein Stack & Teethe  Textured Teether', 500, '10', 'BPA-free materials help soothe baby’s sore gums during teething, and 6 colorful rings are easy for baby to grasp. The three-bead chaser engages and promotes development of fine motor skills like dexterity\r\n\r\n●Bright colors, unique textures, and a hidden r', 'chiby/static/uploads/5-1-Kids-II-Baby-Einstein-Stack--Teethe-Textured-Teether.png', 'chiby/static/uploads/5-2-Kids-II-Baby-Einstein-Stack--Teethe-Textured-Teether.png', 'chiby/static/uploads/5-3-Kids-II-Baby-Einstein-Stack--Teethe-Textured-Teether.png', '', '', '', 4, 'Accessories', 'kids ii', 0, 0, 0),
(29, 'Looney Tunes Glow in the Dark Covered Pacifier with Holder', 183, '10', 'Looney Tunes Glow in the Dark Covered Pacifier with Holder\r\n\r\nNever lose your baby’s pacifier again! This BPA-Free Covered Pacifier with Holder is an adorable way to keep your pacifier right where you want it. This works securely to your baby’s clothes or', 'chiby/static/uploads/6-1-Looney-Tunes-Glow-in-the-Dark-Covered-Pacifier-with-Holder.png', 'chiby/static/uploads/6-1-Looney-Tunes-Glow-in-the-Dark-Covered-Pacifier-with-Holder.png', 'chiby/static/uploads/6-3-Looney-Tunes-Glow-in-the-Dark-Covered-Pacifier-with-Holder.png', '', '', '', 4, 'Accessories', 'teether ', 0, 0, 0),
(30, ' Mombella Snail Rattle Teether', 300, '10', 'Product Specifications:\r\n\r\nCarefully made to the highest safety standards\r\nBPA-Free\r\nDesigned with bright, fun colors that encourage babies to grasp and interact with.\r\nMaterials:\r\n\r\nThe product has been made of durable and sturdy materials and has underg', 'chiby/static/uploads/7-1-Mombella-Snail-Rattle-Teether.png', 'chiby/static/uploads/7-2-Mombella-Snail-Rattle-Teether.png', 'chiby/static/uploads/7-3-Mombella-Snail-Rattle-Teether.png', '', '', '', 4, 'Accessories', 'mombella snail, teether', 0, 0, 0),
(31, 'Akeeva Group 0/1/2 CS806 High Impact Car Seat', 3000, '10', 'Group 0/1/2 Car Seat.\r\nAdjustable head rest and recline positions allow your baby to be comfortable while on-the-go\r\n\r\n \r\n\r\nEquipped with EGG SHELL head protection and Air Protect side impact cushions for safety\r\n\r\n \r\n\r\nInstalled with 3-point vehicle belt', 'chiby/static/uploads/9-1-Akeeva-Group-0_1_2-CS806-High-Impact-Car-Seatt.png', 'chiby/static/uploads/9-2-Akeeva-Group-0_1_2-CS806-High-Impact-Car-Seatt.png', 'chiby/static/uploads/9-3-Akeeva-Group-0_1_2-CS806-High-Impact-Car-Seatt.png', '', '', '', 4, 'Accessories', 'akeeva group, car seat', 0, 0, 0),
(32, 'Babyzen YOYO Handlebar', 710, '10', 'The design of this section of the arm is curved design, very hommization\r\n \r\n Material:nylon+Leather\r\n Color: As the picture show\r\n Length: 43cm', 'chiby/static/uploads/10-1-Babyzen-YOYO-Handlebarr.png', 'chiby/static/uploads/10-2-Babyzen-YOYO-Handlebarr.png', 'chiby/static/uploads/10-3-Babyzen-YOYO-Handlebarr.png', '', '', '', 4, 'Accessories', 'babyzen, handlebar, black', 0, 0, 0),
(33, 'Joolz Aer1+Leg Rest For Aer1+Strollerr', 1200, '10', ' Crafted from quality plastic and metal, this office chair adjustable headrest features a cloth surface with sponge filling, ensuring durability and long time use', 'chiby/static/uploads/11-1-Joolz-Aer1Leg-Rest-For-Aer1Strollerr.png', 'chiby/static/uploads/11-2-Joolz-Aer1Leg-Rest-For-Aer1Strollerr.png', 'chiby/static/uploads/11-3-Joolz-Aer1Leg-Rest-For-Aer1Strollerr.png', '', '', '', 4, 'Accessories', 'joolz aer+leg rest, ', 0, 0, 0),
(34, 'Akeeva Group 0/1/2/3 Fullphases x Emoji Car Seat', 3000, '10', 'Group 0+/1/2/3 car seat. Adjustable head rest and recline positions allow your baby to be comfortable while on-the-go\r\n\r\nEquipped with EGG SHELL head protection and thick padding to absorb impact and energy, keeping your child safe and secure\r\nInstalled w', 'chiby/static/uploads/12-1-Akeeva-Group-0_1_2_3-Fullphases-Emoji-Car-Seatt.png', 'chiby/static/uploads/12-2-Akeeva-Group-0_1_2_3-Fullphases-Emoji-Car-Seatt.png', 'chiby/static/uploads/12-3-Akeeva-Group-0_1_2_3-Fullphases-Emoji-Car-Seatt.png', '', '', '', 4, 'Accessories', 'akeeva group, car seat', 0, 0, 0),
(35, ' Silicone Shampoo Repellant Cap For Kids - Aqua', 499, '10', 'Make bath time more fun by keeping water and shampoo from dripping into your baby’s sensitive eyes and ears. No more tears! The Bbluv Käp is soft and lightweight for a perfect fit. Made of silicone, it safely adapts to your baby\'s head for maximum comfort', 'chiby/static/uploads/13-1-BBLUV-Kap_-Silicone-Shampoo-Repellant-Cap-For-Kids-Aqua.png', 'chiby/static/uploads/13-2-BBLUV-Kap_-Silicone-Shampoo-Repellant-Cap-For-Kids-Aqua.png', 'chiby/static/uploads/13-3-BBLUV-Kap_-Silicone-Shampoo-Repellant-Cap-For-Kids-Aqua.png', '', '', '', 4, 'Accessories', 'silicone, shampoo blue', 0, 0, 0),
(36, 'Silicone Shampoo Repellant Cap For Kids ', 499, '10', 'Make bath time more fun by keeping water and shampoo from dripping into your baby’s sensitive eyes and ears. No more tears! The Bbluv Käp is soft and lightweight for a perfect fit. Made of silicone, it safely adapts to your baby\'s head for maximum comfort', 'chiby/static/uploads/14-1-BBLUV-Kap_-Silicone-Shampoo-Repellant-Cap-For-Kids-neon-yellow.png', 'chiby/static/uploads/14-2-BBLUV-Kap_-Silicone-Shampoo-Repellant-Cap-For-Kids-neon-yellow.png', 'chiby/static/uploads/14-3-BBLUV-Kap_-Silicone-Shampoo-Repellant-Cap-For-Kids-neon-yellow.png', '', '', '', 4, 'Accessories', 'silicone, shampoo ', 0, 0, 0),
(37, 'Mom & Baby Step Stool Two Layers Green Mom & Baby Step Stool Two Layers Green', 899, '10', 'offers encouraging sounds and tunes that help make potty training fun for your little one. Designed to look like a royal throne, the potty seat includes a removable potty ring and an easy-to-clean bucket. ', 'chiby/static/uploads/15-1-Mom--Baby-Step-Stool-Two-Layers-Green.png', 'chiby/static/uploads/15-2-Mom--Baby-Step-Stool-Two-Layers-Green.png', 'chiby/static/uploads/15-3-Mom--Baby-Step-Stool-Two-Layers-Green.png', '', '', '', 4, 'Accessories', 'mom & baby, step stool, bowl', 0, 0, 0),
(38, 'Comotomo Silicone Teether Blue', 400, '10', 'Free from BPS, BPA and BPF - Safe for your child and for yourself\r\nPatterned surface that massages the itchy gum\r\nA cooling device that helps the baby\'s development\r\nExtra light and easy to hold\r\nSuitable for children 2 months and up\r\nDishwasher-safe - Pu', 'chiby/static/uploads/16-1-Comotomo-Silicone-Teether-Blue.png', 'chiby/static/uploads/16-2-Comotomo-Silicone-Teether-Blue.png', 'chiby/static/uploads/16-3-Comotomo-Silicone-Teether-Blue.png', '', '', '', 4, 'Accessories', 'comoto silicone, teether', 0, 0, 0),
(39, 'Playsmart Silicone Teething Ring - Dolphin', 199, '10', 'Made from soft, food-grade silicone, it\'s a baby teething toy that combines relief with endless fun, providing comfort and entertainment\r\n\r\nRecommended for ages 3+ months up\r\n\r\nMaterial/s: SILICONE\r\nEasy for baby to hold\r\nTextured on the front and back\r\n1', 'chiby/static/uploads/17-1-Playsmart-Silicone-Teething-Ring-Dolphin-Blue.png', 'chiby/static/uploads/17-2-Playsmart-Silicone-Teething-Ring-Dolphin-Blue.png', 'chiby/static/uploads/17-3-Playsmart-Silicone-Teething-Ring-Dolphin-Blue.png', '', '', '', 4, 'Accessories', 'playsamart, silicone, dolphin', 0, 0, 0),
(40, 'Boon Nursh Silicone Sippy Spout (3-Pack)', 1100, '10', 'PRESTO CHANGO! Smoothly switch from a bottle to a sippy cup with the NURSH Transitional Sippy Lid. Designed to fit perfectly on NURSH bottles, the silicone spout turns your existing NURSH bottle into a sippy cup. Made with 1% silicone, these tops are dish', 'chiby/static/uploads/19-1-Boon-Nursh-Silicone-Sippy-Spout-3-Pack.png', 'chiby/static/uploads/19-2-Boon-Nursh-Silicone-Sippy-Spout-3-Pack.png', 'chiby/static/uploads/19-3-Boon-Nursh-Silicone-Sippy-Spout-3-Pack.png', '', '', '', 4, 'Accessories', 'boon, nursh, silicone, spout', 0, 0, 0),
(41, 'Hegen Breastmilk Storage Lid - Pink', 400, '10', 'Hegen\'s revolutionary, practical, and multi-functional designs represent a quantum leap in baby feeding. Simply swap lids to feed and store in a single container with no wasteful transfer of milk necessary, making every drop count!\r\n\r\nOur ergonomic, space', 'chiby/static/uploads/20-1-Hegen-Breastmilk-Storage-Lid-Pink.png', 'chiby/static/uploads/20-2-Hegen-Breastmilk-Storage-Lid-Pink.png', 'chiby/static/uploads/20-3-Hegen-Breastmilk-Storage-Lid-Pink.png', '', '', '', 4, 'Accessories', 'hegen, breast milk, storage, pink', 0, 0, 0),
(42, 'Kids II Baby Einstein Take-Along Tune Musical Toy', 699, '10', '●Recommended for ages 3 months and up\r\n\r\n●Material(s): Plastic parts\r\n\r\n●Inspires a lifelong love of music\r\n\r\n●Baby can switch between 10 total melodies\r\n\r\n●Volume control is music to mom & dad’s ears\r\n\r\n●Easy to wipe down and clean\r\n\r\n●Measures approxima', 'chiby/static/uploads/1-1-Kids-II-Baby-Einstein-Take-Along-Tune-Musical-Toy.png', 'chiby/static/uploads/1-2-Kids-II-Baby-Einstein-Take-Along-Tune-Musical-Toy.png', 'chiby/static/uploads/1-3-Kids-II-Baby-Einstein-Take-Along-Tune-Musical-Toy.png', '', '', '', 5, 'Educational Materials', 'kids ii, musical toy', 0, 0, 0),
(43, 'VTech Push & Play Elephant', 1200, '10', 'EDUCATIONAL TOY: Multi-feature baby toy that includes 3 easy-to-press buttons that introduce animals to your baby while creating a visual and educational experience for your child\r\nMUSICAL TOY: Your little one can trigger two sing-along songs and 10 diffe', 'chiby/static/uploads/10-1-VTech-Push--Play-Elephantt.png', 'chiby/static/uploads/10-2-VTech-Push--Play-Elephantt.png', 'chiby/static/uploads/10-3-VTech-Push--Play-Elephantt.png', '', '', '', 5, 'Educational Materials', 'elephant, toy, violet', 0, 0, 0),
(44, 'Fisher-Price Wooden Clock Blocks', 999, '10', 'Curiosity and Discovery\r\nImprove Motor Skills\r\nImprove cognition skills and learn how to tell time with shapes through playing\r\nincludes 18 removable wooden blocks.\r\nRecommended for 3 years and above.', 'chiby/static/uploads/11-1-Fisher-Price-Wooden-Clock-Blocks.png', 'chiby/static/uploads/11-2-Fisher-Price-Wooden-Clock-Blocks.png', 'chiby/static/uploads/11-1-Fisher-Price-Wooden-Clock-Blocks.png', '', '', '', 5, 'Educational Materials', 'clock, fisher price, educational', 0, 0, 0),
(45, 'Playsmart 8pc Stacking Toy Round', 500, '10', 'Material: HDPE+ABS\r\nSize:17.2x12cm\r\nBPA free', 'chiby/static/uploads/12-1-Playsmart-8pc-Stacking-Toy-Round-AA.png', 'chiby/static/uploads/12-2-Playsmart-8pc-Stacking-Toy-Round-AA.png', 'chiby/static/uploads/12-3-Playsmart-8pc-Stacking-Toy-Round-AA.png', '', '', '', 5, 'Educational Materials', 'playsamart, silicone, stacking toy', 0, 0, 0),
(46, 'Mombella Reusable Coloring Placemat Happy Sea Life', 508, '10', 'Recommended Age: 0 months and above\r\nMaterial: 100% FDA food grade Silicone\r\nReusable and Creative\r\nEasy to Fold and Carry\r\nContains no known Heavy Metal', 'chiby/static/uploads/13-1-Mombella-Reusable-Coloring-Placemat-Happy-Sea-Life.png', 'chiby/static/uploads/13-2-Mombella-Reusable-Coloring-Placemat-Happy-Sea-Life.png', 'chiby/static/uploads/13-3-Mombella-Reusable-Coloring-Placemat-Happy-Sea-Life.png', '', '', '', 5, 'Educational Materials', 'mombella, coloring, reusable', 0, 0, 0),
(47, 'VTech Sort & Discover Drum', 1000, '10', 'Drum and learn with the Sort & Discover Drum! Drop the shape blocks into the magic shape sorter to hear 50+ songs and phrases about animals, shapes, and numbers as the drum recognizes each block. Open up the top to dump out the blocks and play again.', 'chiby/static/uploads/14-1-VTech-Sort--Discover-Drum.png', 'chiby/static/uploads/14-2-VTech-Sort--Discover-Drum.png', 'chiby/static/uploads/14-3-VTech-Sort--Discover-Drum.png', '', '', '', 5, 'Educational Materials', 'drum, vtech', 0, 0, 0),
(48, 'VTech Nursery Rhyme Book', 1000, '10', 'Fun sound effects, phrases, and light-up buttons encourage babies to interact. Develops early language skills, manual dexterity, and promotes early reading concepts. Hard plastic pages are designed to be durable and easy to clean, so babies can play over ', 'chiby/static/uploads/15-1-VTech-Nursery-Rhyme-Book.png', 'chiby/static/uploads/15-2-VTech-Nursery-Rhyme-Book.png', 'chiby/static/uploads/15-3-VTech-Nursery-Rhyme-Book.png', '', '', '', 5, 'Educational Materials', 'vtech, book, nursery rhyme', 0, 0, 0),
(49, ' Activity Triangle Shape Sorter', 999, '10', 'Discover the world in a playful way with ABC. ABC awakens the curiosity of babies and toddlers and supports development in the first years of life. \r\n\r\n \r\n\r\nThe ABC baby playset contains three great toys:\r\n\r\nThe ABC colourful sorting bucket features cute ', 'chiby/static/uploads/16-1-Kids-Il-ABC-Activity-Triangle-Shape-Sorter.png', 'chiby/static/uploads/16-2-Kids-Il-ABC-Activity-Triangle-Shape-Sorter.png', 'chiby/static/uploads/16-3-Kids-Il-ABC-Activity-Triangle-Shape-Sorter.png', '', '', '', 5, 'Educational Materials', 'activity, shape, sorter, triangle', 0, 0, 0),
(50, 'Leapfrog Touch & Twist Learning Tablet', 1000, '10', 'Enjoy a new twist on learning with the 2-in-1 Touch and Learn Tablet ! This two-sided, screen-free, pretend tablet comes with six double-sided pages with 14+ touch-sensitive interactive learning areas on each page. The innovative design encourages motor s', 'chiby/static/uploads/17-1-Leapfrog-Touch--Twist-Learning-Tablet.png', 'chiby/static/uploads/17-2-Leapfrog-Touch--Twist-Learning-Tablet.png', 'chiby/static/uploads/17-3-Leapfrog-Touch--Twist-Learning-Tablet.png', '', '', '', 5, 'Educational Materials', 'leapfrog, tablet ', 0, 0, 0),
(51, 'Leapfrog 100 Animals Book Bilingual', 2000, '10', 'old 200+ words in your hands with the touch-sensitive pages of the 100 Words and 100 Animals Book Set! Kids have a natural curiosity about the world, and these books provide lots of opportunities for exploration with illustrations and photographs of anima', 'chiby/static/uploads/18-1-Leapfrog-100-Animals-Book-Bilingual.png', 'chiby/static/uploads/18-2-Leapfrog-100-Animals-Book-Bilingual.png', 'chiby/static/uploads/18-3-Leapfrog-100-Animals-Book-Bilingual.png', '', '', '', 5, 'Educational Materials', 'leapfrog, tablet, animal, book', 0, 0, 0),
(52, ' 3-Piece Manicure Set - Blue', 169, '10', 'The Mom & Baby 3-Piece Manicure Set is shaped for little nails.\r\n\r\nThe nail clipper has a specially designed rounded tip for added safety when cutting baby\'s nails on the fingers and toes. Try cutting the baby\'s nails when they are sleeping to prevent the', 'chiby/static/uploads/1-1-Baby-3-Piece-Manicure-Set-Blue.png', 'chiby/static/uploads/1-2-Baby-3-Piece-Manicure-Set-Blue.png', 'chiby/static/uploads/1-3-Baby-3-Piece-Manicure-Set-Blue.png', '', '', '', 6, 'Safety Health', '3 piece, manicure set, blue', 0, 0, 0),
(53, 'Chicco Liquid For Sterilsystem 1L', 349, '10', 'It is multi-purpose in nature and used for microbial decontamination of feeding bottles, teats, soothers, toys, tableware, gum massagers, etc., as well as for fruits and vegetables.\r\nIt is anti-fungal and anti-bacterial.\r\n\r\n\r\nIt is a highly sanitizing dis', 'chiby/static/uploads/2-1-Chicco-Liquid-For-Sterilsystem-1L.png', 'chiby/static/uploads/2-2-Chicco-Liquid-For-Sterilsystem-1L.png', 'chiby/static/uploads/2-3-Chicco-Liquid-For-Sterilsystem-1L.png', '', '', '', 6, 'Safety Health', 'chico, liquid, steril', 0, 0, 0),
(54, 'Cocomelon Multi-purpose Cotton Buds', 180, '10', '100% Biodegradable\r\nEnvironmentally friendly\r\n\r\nMulti-use cotton buds, for beauty, baby, and home.\r\nWhether it is to remove beauty products on your face or removing wax in your ear.\r\nSoft and hygienic, this is just perfect to treat small narrow areas, gen', 'chiby/static/uploads/3-1-Cocomelon-Multi-purpose-Cotton-Buds.png', 'chiby/static/uploads/3-2-Cocomelon-Multi-purpose-Cotton-Buds.png', 'chiby/static/uploads/3-3-Cocomelon-Multi-purpose-Cotton-Buds.png', '', '', '', 6, 'Safety Health', 'cotton buds, cocomelon', 0, 0, 0),
(55, 'Cocomelon Multi-purpose Wipes - 108 sheets', 100, '10', '99% Pure Water\r\nAlcohol Free \r\nHypoallergenic \r\nParaben Free \r\nAloe Vera extract\r\nSafe for children\r\nSuitable for Multiple Surfaces ', 'chiby/static/uploads/4-1-Cocomelon-Multi-purpose-Wipes-108-sheets.png', 'chiby/static/uploads/4-2-Cocomelon-Multi-purpose-Wipes-108-sheets.png', 'chiby/static/uploads/4-3-Cocomelon-Multi-purpose-Wipes-108-sheets.png', '', '', '', 6, 'Safety Health', 'wipes, cocomelon', 0, 0, 0),
(56, 'Nuby Lil Shark Massaging Toothbrush', 489, '10', 'Nuby\'s Lil Shark Massaging Toothbrush is made of 100% super-soft silicone. The soft bristles massage and clean the baby\'s sore gums and new teeth. The textured base allows the baby or parent to get a firm grip while using the toothbrush. The massaging too', 'chiby/static/uploads/5-1-Lil-Shark-Massaging-toothbrush.png', 'chiby/static/uploads/5-2-Lil-Shark-Massaging-toothbrush.png', 'chiby/static/uploads/5-3-Lil-Shark-Massaging-toothbrush.png', '', '', '', 6, 'Safety Health', 'lil toothbrush', 0, 0, 0),
(57, 'Looney Tunes Infant Training Toothbrush', 350, '10', 'he Mom & Baby Silicone Teething Toothbrush massages and effectively cleans the baby\'s gums and teeth. It is made from safe materials that are BPA-free, soft, flexible, and durable. This toothbrush set also encourages your child to brush independently, rin', 'chiby/static/uploads/6-1-Looney-Tunes-Infant-Training-Toothbrush.png', 'chiby/static/uploads/6-2-Looney-Tunes-Infant-Training-Toothbrush.png', 'chiby/static/uploads/6-3-Looney-Tunes-Infant-Training-Toothbrush.png', '', '', '', 6, 'Safety Health', 'looney, toothbrush', 0, 0, 0),
(58, 'Mom & Baby Silicone Pacifier - Pink Heart', 100, '10', 'This Mom & Baby pacifier is made of food-grade, durable silicone material. The pacifier\'s bulb resembles the mother\'s nipple and does not cause confusion for breastfeeding babies.\r\n\r\n\r\n\r\nIncludes a pacifier cover to keep it clean and away from bacteria.', 'chiby/static/uploads/7-1-Mom--Baby-Silicone-Pacifier-Pink-Heart.png', 'chiby/static/uploads/7-2-Mom--Baby-Silicone-Pacifier-Pink-Heart.png', 'chiby/static/uploads/7-3-Mom--Baby-Silicone-Pacifier-Pink-Heart.png', '', '', '', 6, 'Safety Health', 'pacifier', 0, 0, 0),
(59, 'Silicone Sensory Bib Blue', 1200, '10', ' The built-in neck ties, curved edges, and deep food pocket of the bib will ensure a clean and comfortable meal wherever you are! Once the meal is finished, all you need to do is put the spoon in and roll everything back up. The secure clasp button of the', 'chiby/static/uploads/8-1-Mom--Baby-Silicone-Sensory-Bib-Blue.png', 'chiby/static/uploads/8-2-Mom--Baby-Silicone-Sensory-Bib-Blue.png', 'chiby/static/uploads/8-3-Mom--Baby-Silicone-Sensory-Bib-Blue.png', '', '', '', 6, 'Safety Health', 'silicone, bib, blue', 0, 0, 0),
(60, 'Syringe Medicine Feeder with Case', 169, '10', 'The Mom & Baby Syringe Medicine Feeder with Case is BPA-free and has an anti-choking design that makes liquid come out on two sides to avoid touching the throat directly. Made of food-grade silicone and PP material, it is soft, fits comfortably into the m', 'chiby/static/uploads/9-1-Mom--Baby-Syringe-Medicine-Feeder-with-Case.png', 'chiby/static/uploads/9-2-Mom--Baby-Syringe-Medicine-Feeder-with-Case.png', 'chiby/static/uploads/9-3-Mom--Baby-Syringe-Medicine-Feeder-with-Case.png', '', '', '', 6, 'Safety Health', 'syringe, feeder', 0, 0, 0),
(61, 'Tiny Buds Newborn Baby Powder Rice ', 285, '10', 'Tiny Buds Baby Powder Rice is made of 100% real rice grains, a first in the market. It is hypoallergenic and keeps baby\'s delicate skin fresh and dry all day . It does not contain any harmful preservatives, no talcum powder and has a mild scent. Safe for ', 'chiby/static/uploads/10-1-New-Born-Rice-Baby-Powder.png', 'chiby/static/uploads/10-2-New-Born-Rice-Baby-Powder.png', 'chiby/static/uploads/10-3-New-Born-Rice-Baby-Powder.png', '', '', '', 6, 'Safety Health', 'tiny, tiny buds, baby powder, newborn', 0, 0, 0),
(62, 'Pigeon Liquid Cleanser', 700, '10', 'Antibacterial and the only food grade cleanser with very natural scent, less chemicalsPractical- Dilution is 2.5 ml -1liter of water', 'chiby/static/uploads/11-1-Pigeon-Liquid-Baby-Bottles-and-Accessories-Cleanser.png', 'chiby/static/uploads/11-2-Pigeon-Liquid-Baby-Bottles-and-Accessories-Cleanser.png', 'chiby/static/uploads/11-3-Pigeon-Liquid-Baby-Bottles-and-Accessories-Cleanser.png', '', '', '', 6, 'Safety Health', 'pigeon, cleanser', 0, 0, 0),
(63, 'Tiny Buds Deep Clean Laundry Soak', 185, '10', 'The Deep Clean Laundry Soak can wash away stains, smells, dirt, grime, and residue on you favorite clothes and fabrics, giving them a new finish.\r\n\r\n ', 'chiby/static/uploads/12-1-Tiny-Buds-Deep-Clean-Laundry-Soak.png', 'chiby/static/uploads/12-2-Tiny-Buds-Deep-Clean-Laundry-Soak.png', 'chiby/static/uploads/12-3-Tiny-Buds-Deep-Clean-Laundry-Soak.png', '', '', '', 6, 'Safety Health', 'tiny, buds, deep cleanser, laundry', 0, 0, 0),
(64, 'Tiny Remedies BuuBuu Cooling Strips', 50, '10', 'absorb heat quickly. \r\n\r\n\r\n\r\nCan be use cool down: Forehead, Neck, Underarm and Inner Thighs.						\r\n\r\n\r\n\r\nDirection for Use: Remove protective film & apply the gel surface of the strip on forehead.', 'chiby/static/uploads/13-1-Tiny-Remedies-Cooling-Strips.png', 'chiby/static/uploads/13-2-Tiny-Remedies-Cooling-Strips.png', 'chiby/static/uploads/13-3-Tiny-Remedies-Cooling-Strips.png', '', '', '', 6, 'Safety Health', 'tiny, remedies, cooling strips', 0, 0, 0),
(65, 'Kleenfant Anti-Bacterial Baby Laundry Detergent ', 129, '10', 'Kleenfant Anti-Bacterial Baby Laundry Detergent made sure to provide the MOST NATURAL and SAFEST detergent that cares for our babies. This prevents rashes and irritation to their most sensitive skin. It effectively removes milk stains and dirt while provi', 'chiby/static/uploads/14-1-Kleenfant-Anti-Bacterial-Baby-Laundry-Detergent-1100ml.png', 'chiby/static/uploads/14-2-Kleenfant-Anti-Bacterial-Baby-Laundry-Detergent-1100ml.png', 'chiby/static/uploads/14-3-Kleenfant-Anti-Bacterial-Baby-Laundry-Detergent-1100ml.png', '', '', '', 6, 'Safety Health', 'anti bacterial, laundry, kleenfant', 0, 0, 0),
(66, 'Cetaphil Baby Gentle Wash & Shampoo', 445, '10', 'Cetaphil Baby Gentle Wash & Shampoo is a gentle, tear-free moisturizing wash that blends into a rich lather and rinses clean, leaving your baby\'s skin and hair with a soft, fresh fragrance.\r\n\r\nIt is specially formulated with soothing organic calendula ext', 'chiby/static/uploads/15-1-cetaphil-gentle-wash-and-shampoo-230ml.png', 'chiby/static/uploads/15-2-cetaphil-gentle-wash-and-shampoo-230ml.png', 'chiby/static/uploads/15-3-cetaphil-gentle-wash-and-shampoo-230ml.png', '', '', '', 6, 'Safety Health', 'cetaphil,shampoo', 0, 0, 0),
(67, 'Microwave Sterilizer and Starter Kit with Free 4 Layer Milk Powder Container', 1100, '10', 'Completely free from toxic Bisphenol-A!\r\n\r\n- Kills all bacteria under intense heat!\r\n\r\n- Sterilize 6 bottles & accessories in approximately 7 minutes!\r\n\r\n- Shuts-off automatically when the cycle is finished\r\n\r\n- Comes with polypropylene bottle tong\r\n\r\n- F', 'chiby/static/uploads/16-1-Sesame-Beginnings-Microwave-Sterilizer-and-Starter-Kit-with-Free-4-Layer-Milk-Powder-Container.png', 'chiby/static/uploads/16-2-Sesame-Beginnings-Microwave-Sterilizer-and-Starter-Kit-with-Free-4-Layer-Milk-Powder-Container.png', 'chiby/static/uploads/16-3-Sesame-Beginnings-Microwave-Sterilizer-and-Starter-Kit-with-Free-4-Layer-Milk-Powder-Container.png', '', '', '', 6, 'Safety Health', 'microwave, sterilizer', 0, 0, 0),
(68, 'Tiny Buds Tiny Guardian Stick Ons Gentle Citronella and Lemon Scent', 120, '10', 'Tiny Buds Gone Away Stick Ons are an essential for parents seeking a natural way to protect their little ones from pesky insects.\r\n\r\nThese gentle, lemon-scented stickers are made from 100% cotton, ensuring safety and comfort for babies of all ages.\r\n\r\nPer', 'chiby/static/uploads/17-1-Tiny-Buds-Gone-Away-Stick-Ons-Gentle-Citronella-and-Lemon-Scent-12-Sticker.png', 'chiby/static/uploads/17-2-Tiny-Buds-Gone-Away-Stick-Ons-Gentle-Citronella-and-Lemon-Scent-12-Sticker.png', 'chiby/static/uploads/17-3-Tiny-Buds-Gone-Away-Stick-Ons-Gentle-Citronella-and-Lemon-Scent-12-Sticker.png', '', '', '', 6, 'Safety Health', 'tiny buds, sticker, guardian', 0, 0, 0),
(69, 'Tiny Buds Tiny Scoopers Baby Cotton Buds', 150, '10', 'Tiny Scoopers Baby Cotton Buds\r\n\r\n\r\n\r\nThese baby cotton buds feature a regular round tip and a NEW Scooper Tip (ear pick) that is custom-sized for:\r\n\r\n- stubborn ear wax, mucous, and dirt\r\n\r\n- can hold more amount than other tips\r\n\r\n- precise shape for ma', 'chiby/static/uploads/18-1-Tiny-Scoopers-Baby-Cotton-Buds-400-Tips.png', 'chiby/static/uploads/18-2-Tiny-Scoopers-Baby-Cotton-Buds-400-Tips.png', 'chiby/static/uploads/18-3-Tiny-Scoopers-Baby-Cotton-Buds-400-Tips.png', '', '', '', 6, 'Safety Health', 'cotton buds, tiny buds,', 0, 0, 0),
(70, 'Tiny Buds Natural Baby Bottle Wash', 279, '10', 'Tiny Buds Natural Baby Bottle Wash 700ml is a baby bottle cleaner specially formulated with natural extracts. \r\n\r\n100% Food Safe and trusted by pediatricians. \r\nMommies love it because it easily removes bacteria & foul odor from left over milk or food res', 'chiby/static/uploads/19-1-tiny-buds-natural-baby-bottle-wash-700ml.png', 'chiby/static/uploads/19-2-tiny-buds-natural-baby-bottle-wash-700ml.png', 'chiby/static/uploads/19-3-tiny-buds-natural-baby-bottle-wash-700ml.png', '', '', '', 6, 'Safety Health', 'tinu buds, baby bottle', 0, 0, 0),
(71, 'iny Buds Cute As Candy Gentle Baby Cologne', 150, '10', 'Tiny Buds Cute As Candy Gentle Baby Cologne is a delightful addition to your baby\'s grooming routine.\r\n\r\nFormulated with gentle ingredients, it ensures a safe and pleasant scent for your little one.\r\n\r\nIdeal for parents seeking a refreshing touch for thei', 'chiby/static/uploads/20-1-Tiny-buds-cute-as-candy-gentle-baby-cologne.png', 'chiby/static/uploads/20-2-Tiny-buds-cute-as-candy-gentle-baby-cologne.png', 'chiby/static/uploads/20-3-Tiny-buds-cute-as-candy-gentle-baby-cologne.png', '', '', '', 6, 'Safety Health', 'tiny buds,cologne', 0, 0, 0),
(72, 'Bloom 4 Piece 28x52 Crib Bedding Set Dinosaur', 1000, '10', 'Babies deserve all the comfort they need from the moment they are born until they grow up. The Quilted Giraffe Comforter Set is your much-needed comfort for your little ones. Keep your child comfy during bedtime.', 'chiby/static/uploads/1-1-Bloom-4-Piece-28x52-Crib-Bedding-Set-Dinosaur.png', 'chiby/static/uploads/1-2-Bloom-4-Piece-28x52-Crib-Beddin-Set-Dinosaur.png', 'chiby/static/uploads/1-3-Bloom-4-Piece-28x52-Crib-Bedding-Set-Dinosaur.png', '', '', '', 7, 'Nursery Furniture', 'bloom, 4 piece', 0, 0, 0),
(73, 'Akeeva B-Side Me Co- Sleeper', 4000, '10', 'The Akeeva B-Side Me Co- Sleeper has the following features:\r\n\r\nMaterial: Metal, Polyester\r\nMesh Cover Canopy with Mosquito Net\r\nWith Dropside for co-sleeping                                                                           \r\nWith Side & Game Ent', 'chiby/static/uploads/2-1-Akeeva-B-Side-Me-Co-Sleeper.png', 'chiby/static/uploads/2-2-Akeeva-B-Side-Me-Co-Sleeper.png', 'chiby/static/uploads/2-3-Akeeva-B-Side-Me-Co-Sleeper.png', '', '', '', 7, 'Nursery Furniture', 'akeeva, sleeper, b side', 0, 0, 0),
(74, 'Akeeva Newborn to Toddler Reclinable Automatic Snoozer Swing', 4000, '10', 'Side to Side swing ,locked into place as a stationary seat•5 swing angles•3 timer setting•USB plugged or battery •Battery and USB plugged (not included)•Provide full-body recline position •15 melodies and volume control•Remote Control•Bluetooth connectivi', 'chiby/static/uploads/3-1-Akeeva-Newborn-to-Toddler-Reclinable-Automatic-Snoozer-Swing-Light-Grey.png', 'chiby/static/uploads/3-2-Akeeva-Newborn-to-Toddler-Reclinable-Automatic-Snoozer-Swing-Light-Grey.png', 'chiby/static/uploads/3-3-Akeeva-Newborn-to-Toddler-Reclinable-Automatic-Snoozer-Swing-Light-Grey.png', '', '', '', 7, 'Nursery Furniture', 'akeeva, snoozer, newborn, toddler', 0, 0, 0),
(75, 'Baby Martel Bath Towel Ms. Moo - Powder Pink', 529, '10', 'BABY MARTEL\r\nFace and Bath Set\r\nAfter all the splashing and giggling, baby needs the snugness of a cushy and cozy set of towels. Pat baby dry with our soft and naturally absorbent towels.\r\nMade from 100% cotton to protect your babys delicate skin\r\nEmbelli', 'chiby/static/uploads/6-1-Baby-Martel-Bath-Towel-Ms-Moo-Powder-Pink.png', 'chiby/static/uploads/6-2-Baby-Martel-Bath-Towel-Ms-Moo-Powder-Pink.png', 'chiby/static/uploads/6-3-Baby-Martel-Bath-Towel-Ms-Moo-Powder-Pink.png', '', '', '', 7, 'Nursery Furniture', 'baby martel, bath towel ,pink', 0, 0, 0),
(76, 'Bloom 4-Piece 28x52 Comforter Set ', 899, '10', 'Sleeping or napping with your baby? Do not worry about comfort, this Bloom Bear and the Moon Crib Set will ensure your little one\'s good sleep!\r\n\r\nSize: 28x52 inches\r\n\r\nSpecially made for newborn babies up to 6 months\r\nMade exclusively for Baby Company', 'chiby/static/uploads/7-1-Bloom-4-Piece-28x52-Comforter-Set-Tiger.jpg', 'chiby/static/uploads/7-2-Bloom-4-Piece-28x52-Comforter-Set-Tiger.png', 'chiby/static/uploads/7-3-Bloom-4-Piece-28x52-Comforter-Set-Tiger.png', '', '', '', 7, 'Nursery Furniture', 'blom 4 piece, bloom comforter', 0, 0, 0),
(77, 'Swaddle Me Easy Change, Small', 999, '10', 'We know that when a baby sleeps better, you sleep better, and our full line of wearable sleep products has been designed and tested to keep babies snug, safe, and comfy every night throughout their first year.\r\n\r\nThe SwaddleMe Original Luxe Swaddle has ex', 'chiby/static/uploads/9-1-Swaddle-Me-Easy-Change-Small-Shooting-Star.png', 'chiby/static/uploads/9-2-Swaddle-Me-Easy-Change-Small-Shooting-Star.png', 'chiby/static/uploads/9-3-Swaddle-Me-Easy-Change-Small-Shooting-Star.png', '', '', '', 7, 'Nursery Furniture', 'swaddle', 0, 0, 0),
(78, 'Swaddle Pack of 3 Small', 2500, '10', 'The SwaddleMe Original Luxe Swaddle has extra soft, adjustable wings to provide a perfect snug fit for even the wriggliest babies. The secure design creates a cozy, womb-like feeling for baby and prevents the startle reflex that can wake up little ones.\r\n', 'chiby/static/uploads/10-1-Swaddle-Me-Original-Pack-of-3-Small.png', 'chiby/static/uploads/10-2-Swaddle-Me-Original-Pack-of-3-Small.png', 'chiby/static/uploads/10-3-Swaddle-Me-Original-Pack-of-3-Small.png', '', '', '', 7, 'Nursery Furniture', 'swaddle, pack of 3, small', 0, 0, 0),
(79, 'Uratex Kiddie Sit and Sleep Sofa Bed Whale', 1100, '10', 'Material: Uratex foam and velvet Fabric (Durable Materials)\r\nMini- sofa serves as a chair and a bed', 'chiby/static/uploads/11-1-Uratex-Kiddie-Sit-and-Sleep-Sofa-Bed-Whale.png', 'chiby/static/uploads/11-2-Uratex-Kiddie-Sit-and-Sleep-Sofa-Bed-Whale.png', 'chiby/static/uploads/11-3-Uratex-Kiddie-Sit-and-Sleep-Sofa-Bed-Whale.png', '', '', '', 7, 'Nursery Furniture', 'uratex, sofa bed', 0, 0, 0),
(80, 'Beaba Silicone Multiportions', 1049, '10', 'Designed for freezing and storing foods\r\nHolds up to 6 servings\r\nMade of silicone material\r\nFridge, freezer, microwave, dishwasher and oven safe\r\nBPA, Lead & Phthalate free', 'chiby/static/uploads/12-1-Beaba-Silicone-Multiportions-6X90ml.png', 'chiby/static/uploads/12-2-Beaba-Silicone-Multiportions-6X90ml.png', 'chiby/static/uploads/12-3-Beaba-Silicone-Multiportions-6X90ml.png', '', '', '', 7, 'Nursery Furniture', 'multi portions, beaba, silicone', 0, 0, 0),
(81, 'Philips Avent Double Electric Breast Pump', 1000, '10', '• Express without leaning forward\r\n• Personalized experience, 8 + 16 setting levels\r\n• Quiet motor for a discreet experience anywhere (corded use)\r\n• Minimal parts and intuitive setup\r\n• Memory to save your favourite settings, and pause/play function\r\n• D', 'chiby/static/uploads/13-1-Philips-Avent-Manual-Breast-Pump.png', 'chiby/static/uploads/13-2-Philips-Avent-Manual-Breast-Pump.png', 'chiby/static/uploads/13-3-Philips-Avent-Manual-Breast-Pump.png', '', '', '', 7, 'Nursery Furniture', 'philips avent, electric brest pump', 0, 0, 0),
(82, 'Wood Crib - Bear', 4000, '10', 'Fixed front rail\r\nWith solid wood bed base\r\nBed base has three adjustable position\r\nWith junior rail and wheels\r\n\r\nRecommended Age: 3 to 6 months', 'chiby/static/uploads/14-1-chiby-28x52-Wood-Crib-Bear.png', 'chiby/static/uploads/14-2-chiby-28x52-Wood-Crib-Bear.png', 'chiby/static/uploads/14-3-chiby-28x52-Wood-Crib-Bear.png', '', '', '', 7, 'Nursery Furniture', 'wood crib, wood, crib', 0, 0, 0),
(83, 'Philips Avent Anti Colic', 1100, '10', 'Clinically proven to reduce colic\r\nAnti Colic Valve\r\nBPA Free\r\nWide neck for easy filling and cleaning\r\nDesigned to prevent leakage whilst feeding', 'chiby/static/uploads/15-1-Philips-Avent-Natural-Christmas-4-Pack-Baby-Bottle-9oz-Blue.png', 'chiby/static/uploads/15-2-Philips-Avent-Natural-Christmas-4-Pack-Baby-Bottle-9oz-Blue.png', 'chiby/static/uploads/15-3-Philips-Avent-Natural-Christmas-4-Pack-Baby-Bottle-9oz-Blue.png', '', '', '', 7, 'Nursery Furniture', 'bottle, philips avent', 0, 0, 0),
(84, 'Boon Nursh Silicone Pouch Bottle ', 1800, '10', 'Innovation. Suck ON THAT. It\'s the best thing to happen to feeding since nipples. The revolutionary air-free feeding design of our NURSH Silicone Pouch Bottle features a 100% silicone pouch that collapses as your little one drinks, squeezing out the nasty', 'chiby/static/uploads/17-1-Boon-Nursh-Silicone-Pouch-Bottle-8oz-236ml-3-Pack-Multicolor-Set.png', 'chiby/static/uploads/17-2-Boon-Nursh-Silicone-Pouch-Bottle-8oz-236ml-3-Pack-Multicolor-Set.png', 'chiby/static/uploads/17-3-Boon-Nursh-Silicone-Pouch-Bottle-8oz-236ml-3-Pack-Multicolor-Set.png', '', '', '', 7, 'Nursery Furniture', 'boon nursh, silicone pouch, bottle', 0, 0, 0),
(85, 'Cocomelon Baby Sport Sipper Cup ', 259, '10', 'Design for easy to hold\r\nFlip straw lid\r\nBPA Free\r\n18 Months +', 'chiby/static/uploads/18-1-Cocomelon-Baby-Sport-Sipper-Cup-12oz-Blue.png', 'chiby/static/uploads/18-2-Cocomelon-Baby-Sport-Sipper-Cup-12oz-Blue.png', 'chiby/static/uploads/18-3-Cocomelon-Baby-Sport-Sipper-Cup-12oz-Blue.png', '', '', '', 7, 'Nursery Furniture', 'cocomelon, bottle, sports sipper', 0, 0, 0),
(86, 'Bandana Drool Bib Pack of 3 Strawberries', 300, '10', 'Infant to Toddler Cotton Triangle Baby Bib is a great way to get your basics covered at an affordable price.\r\nMaterials: Cotton\r\nIdeal for ages 0 months to 9 months.\r\nStylish, comfortable and fun.', 'chiby/static/uploads/20-1-Mom--Baby-Bandana-Drool-Bib-Pack-of-3-Strawberries.png', 'chiby/static/uploads/20-2-Mom--Baby-Bandana-Drool-Bib-Pack-of-3-Strawberries.png', 'chiby/static/uploads/20-3-Mom--Baby-Bandana-Drool-Bib-Pack-of-3-Strawberries.png', '', '', '', 7, 'Nursery Furniture', 'bandana, drool bib,', 0, 0, 0),
(87, ' 6Way Hipseat Carrier Fuchsia', 1000, '10', 'Wide waist Belt\r\nExtremely Comfortable and Padded seat for your baby\r\nBreathable fabric lining and straps allow air to circulate well.\r\nWide padded shoulder strap with sturdy adjustable buckle.\r\nSuperior design ensures ideal weight distribution.\r\nEasily c', 'chiby/static/uploads/1-1-ChiBy-6Way-Hipseat-Carrier-Fuchsia.png', 'chiby/static/uploads/1-2-ChiBy-6Way-Hipseat-Carrier-Fuchsia.png', 'chiby/static/uploads/1-3-ChiBy-6Way-Hipseat-Carrier-Fuchsia.png', '', '', '', 8, 'Strollers & Gears', '6way, hipseat carrier, ', 0, 0, 0);
INSERT INTO `products` (`product_id`, `product_name`, `product_price`, `product_stock`, `product_description`, `product_img`, `res_img1`, `res_img2`, `variant1`, `variant2`, `variant3`, `seller_id`, `product_category`, `keyword`, `reviews_count`, `average_reviews`, `product_sold`) VALUES
(88, '6Way Hipseat Carrier', 1000, '10', 'Wide waist Belt\r\nExtremely Comfortable and Padded seat for your baby\r\nBreathable fabric lining and straps allow air to circulate well.\r\nWide padded shoulder strap with sturdy adjustable buckle.\r\nSuperior design ensures ideal weight distribution.\r\nEasily c', 'chiby/static/uploads/2-1-ChiBy-6Way-Hipseat-Carrier.png', 'chiby/static/uploads/2-2-ChiBy-6Way-Hipseat-Carrier.png', 'chiby/static/uploads/2-3-ChiBy-6Way-Hipseat-Carrier.png', '', '', '', 8, 'Strollers & Gears', '6way, hipseat carrier, ', 0, 0, 0),
(89, 'Apruva Aller Reversible Stroller - Violet', 3000, '10', 'provides complete product lines from Infant accessories to Infant furniture. It offers quality yet affordable products that will surely be appreciated by the parents as well as their baby for its striking design. ', 'chiby/static/uploads/3-1-ChiBy-Adie-Autofold-Stroller-Violet.png', 'chiby/static/uploads/3-2-ChiBy-Adie-Autofold-Stroller-Violet.png', 'chiby/static/uploads/3-3-ChiBy-Adie-Autofold-Stroller-Violet.png', '', '', '', 8, 'Strollers & Gears', 'apruva aller, reversible stroller', 0, 0, 0),
(90, 'Joie Muze LX Stroller', 4000, '10', 'The Joie Muze LX Stroller is pushchair tested beyond the standard weight capacity to hold up to 17.5kgs. This sleek and sporty, yet safe and cozy pair make travelling a cinch. Auto gravity fold does all the work – just activate, rotate, and it folds – all', 'chiby/static/uploads/4-1-ChiBy-Alix-Reversible-Stroller-Light-Pink.png', 'chiby/static/uploads/4-2-ChiBy-Alix-Reversible-Stroller-Light-Pink.png', 'chiby/static/uploads/4-3-ChiBy-Alix-Reversible-Stroller-Light-Pink.png', '', '', '', 8, 'Strollers & Gears', 'joie muze, strollers', 0, 0, 0),
(91, 'Apruva Ahti Compact Reversible Stroller ', 4000, '10', 'APRUVA provides complete product lines from Infant accessories to Infant furniture. It offers quality yet affordable products that will surely be appreciated by the parents as well as their baby for its striking design. \r\n', 'chiby/static/uploads/5-1-ChiBy-Amelie-Reversible-Stroller-Blue-Monster.png', 'chiby/static/uploads/5-2-ChiBy-Amelie-Reversible-Stroller-Blue-Monster.png', 'chiby/static/uploads/5-3-ChiBy-Amelie-Reversible-Stroller-Blue-Monster.png', '', '', '', 8, 'Strollers & Gears', 'apruva ahti, reversible stroller', 0, 0, 0),
(92, 'Joolz Aer+ Footboard For Aer+ Stroller', 5000, '10', 'Ready for a family adventure? The Joolz Aer+ footboard has you covered! It is the perfect accessory for parents who head out with two little ones. Add it with one click to your Joolz Aer+, and your toddler is ready to ride, whether standing or sitting. Ha', 'chiby/static/uploads/6-1-Joolz-AerFootboard-For-AerStroller.png', 'chiby/static/uploads/6-2-Joolz-AerFootboard-For-AerStroller.png', 'chiby/static/uploads/6-3-Joolz-AerFootboard-For-AerStroller.png', '', '', '', 8, 'Strollers & Gears', 'joolz aer+lfootboard, strollers, long', 0, 0, 0),
(93, 'Joolz Aer1/+ Buggy Comfort Cover For Aer1/+ Stroller', 3000, '10', 'We designed the Joolz comfort cover to give your little one a peaceful and sheltered space for those moments where there’s just too much of everything going on. The cover filters out light and sun while leaving the sides open to provide plenty of ventilat', 'chiby/static/uploads/7-1-Joolz-Aer1Buggy-Comfort-Cover-For-Aer1Stroller.png', 'chiby/static/uploads/7-2-Joolz-Aer1Buggy-Comfort-Cover-For-Aer1Stroller.png', 'chiby/static/uploads/7-3-Joolz-Aer1Buggy-Comfort-Cover-For-Aer1Stroller.png', '', '', '', 8, 'Strollers & Gears', 'joolz aer+buggy stroller, stroller, brown', 0, 0, 0),
(94, 'Joolz Aer1+Leg Rest For Aer1+Strollerr', 1200, '10', ' Crafted from quality plastic and metal, this office chair adjustable headrest features a cloth surface with sponge filling, ensuring durability and long time use', 'chiby/static/uploads/8-1-Joolz-Aer1Leg-Rest-For-Aer1Stroller.png', 'chiby/static/uploads/8-2-Joolz-Aer1Leg-Rest-For-Aer1Stroller.png', 'chiby/static/uploads/8-3-Joolz-Aer1Leg-Rest-For-Aer1Stroller.png', '', '', '', 8, 'Strollers & Gears', 'joolz aer+leg rest, ', 0, 0, 0),
(95, 'Magic Stroller - Black Galaxy', 1000, '10', '• for newborns until toddler (22 kgs)\r\n• easy fold: one hand, one second fold, self-standing fold package, with automatic transport lock\r\n• lightweight (only 6 kg) with carry strap\r\n• airplane compatible, IATA compliant (fits overhead cabin), includes com', 'chiby/static/uploads/9-1-Magic-Stroller-Black-Galaxy.png', 'chiby/static/uploads/9-2-Magic-Stroller-Black-Galaxy.png', 'chiby/static/uploads/9-3-Magic-Stroller-Black-Galaxy.png', '', '', '', 8, 'Strollers & Gears', 'magic stroller, black galaxy', 0, 0, 0),
(96, 'Safety 1st Baby Bath Cradle for Bath Tub', 900, '10', 'Recommended for 0-6 months\r\n\r\nCradle is machine washable\r\nCompact size makes it ideal for traveling\r\nMildew resistant', 'chiby/static/uploads/10-1-Safety-1st-Bath-Cradle-Assorted-Blue.png', 'chiby/static/uploads/10-2-Safety-1st-Bath-Cradle-Assorted-Blue.png', 'chiby/static/uploads/10-3-Safety-1st-Bath-Cradle-Assorted-Blue.png', '', '', '', 8, 'Strollers & Gears', 'safety, bath, cradle ', 0, 0, 0),
(97, 'Akeeva Group 0/1/2 CS806 High Impact Car Seat', 3000, '10', 'Group 0/1/2 Car Seat.\r\nAdjustable head rest and recline positions allow your baby to be comfortable while on-the-go', 'chiby/static/uploads/11-1-Akeeva-Group-0_1_2-CS806-High-Impact-Car-Seat.png', 'chiby/static/uploads/11-2-Akeeva-Group-0_1_2-CS806-High-Impact-Car-Seat.png', 'chiby/static/uploads/11-3-Akeeva-Group-0_1_2-CS806-High-Impact-Car-Seat.png', '', '', '', 8, 'Strollers & Gears', 'akeeva group, car seat', 0, 0, 0),
(98, ' Foldable Stroller - Blue', 999, '10', 'Features:\r\n\r\n* Carbon steel raw material makes the body strong\r\n* Stable four-wheel structure\r\n* Stable and not easy to shake\r\n* Two-step design at the front and back\r\n* Anti-slip and comfortable grip handle design\r\n* Two-way implementation, convenient ch', 'chiby/static/uploads/12-1-Foldable-Stroller-blue.png', 'chiby/static/uploads/12-2-Foldable-Stroller-blue.png', 'chiby/static/uploads/12-3-Foldable-Stroller-blue.png', '', '', '', 8, 'Strollers & Gears', 'foldable strollers', 0, 0, 0),
(99, 'Baby Company Foldable Stroller - Green', 999, '10', 'Features:\r\n\r\n* Carbon steel raw material makes the body strong\r\n* Stable four-wheel structure\r\n* Stable and not easy to shake\r\n* Two-step design at the front and back\r\n* Anti-slip and comfortable grip handle design\r\n* Two-way implementation, convenient ch', 'chiby/static/uploads/13-1-Foldable-Stroller-green.png', 'chiby/static/uploads/13-2-Foldable-Stroller-green.png', 'chiby/static/uploads/13-3-Foldable-Stroller-green.png', '', '', '', 8, 'Strollers & Gears', 'foldable strollers', 0, 0, 0),
(100, 'Baby Company Foldable Stroller- Pink', 999, '10', 'Features:\r\n\r\n* Carbon steel raw material makes the body strong\r\n* Stable four-wheel structure\r\n* Stable and not easy to shake\r\n* Two-step design at the front and back\r\n* Anti-slip and comfortable grip handle design\r\n* Two-way implementation, convenient ch', 'chiby/static/uploads/14-1-Foldable-Stroller-pink.png', 'chiby/static/uploads/14-2-Foldable-Stroller-pink.png', 'chiby/static/uploads/14-3-Foldable-Stroller-pink.png', '', '', '', 8, 'Strollers & Gears', 'foldable strollers', 0, 0, 0),
(101, 'Akeeva Group 0/1/2/3 Fullphases x Emoji Car Seat', 3000, '10', 'Group 0+/1/2/3 car seat. Adjustable head rest and recline positions allow your baby to be comfortable while on-the-go\r\n\r\nEquipped with EGG SHELL head protection and thick padding to absorb impact and energy, keeping your child safe and secure', 'chiby/static/uploads/15-1-Akeeva-Group-0_1_2_3-Fullphases-Emoji-Car-Seat.png', 'chiby/static/uploads/15-2-Akeeva-Group-0_1_2_3-Fullphases-Emoji-Car-Seat.png', 'chiby/static/uploads/15-3-Akeeva-Group-0_1_2_3-Fullphases-Emoji-Car-Seat.png', '', '', '', 8, 'Strollers & Gears', 'akeeva group, car seat', 0, 0, 0),
(102, 'Umbrella Stroller - Pink Rainbow', 1499, '10', 'Recommended Age: 6 to 36 months\r\nCan hold up to 15kgs\r\n\r\nPlastic handle\r\nOne fold canopy\r\n3 point harness', 'chiby/static/uploads/16-1-Umbrella-Stroller-Pink-Rainbow.png', 'chiby/static/uploads/16-2-Umbrella-Stroller-Pink-Rainbow.png', 'chiby/static/uploads/16-3-Umbrella-Stroller-Pink-Rainbow.png', '', '', '', 8, 'Strollers & Gears', 'strollers, pink, umbrella strollers', 0, 0, 0),
(103, 'Umbrella Stroller Turquoise Lion', 1499, '10', 'Recommended Age: 6 to 36 months\r\nCan hold up to 15kgs\r\n\r\nPlastic handle\r\nOne fold canopy\r\n3 point harness', 'chiby/static/uploads/17-1-Umbrella-Stroller-Turquoise-Lion.png', 'chiby/static/uploads/17-3-Umbrella-Stroller-Turquoise-Lion.png', 'chiby/static/uploads/17-2-Umbrella-Stroller-Turquoise-Lion.png', '', '', '', 8, 'Strollers & Gears', '1499', 0, 0, 0),
(104, 'Looping All in One Pack and Play Co-Sleeper, Crib, and Playpen - Black', 6000, '10', 'Features and Benefits\r\n● Co-sleeper function: allows parents to co-sleep with their babies safely while providing a secure and independent sleeping space\r\n● Newborn Bassinet (zip-on) suitable for babies up to 9kg, soft padded\r\n● Extra Comfort Padded Botto', 'chiby/static/uploads/18-1-Looping-All-in-One-Pack-and-Play-Co-Sleeper-Crib-and-Playpen.png', 'chiby/static/uploads/18-2-Looping-All-in-One-Pack-and-Play-Co-Sleeper-Crib-and-Playpen.png', 'chiby/static/uploads/18-3-Looping-All-in-One-Pack-and-Play-Co-Sleeper-Crib-and-Playpen.png', '', '', '', 8, 'Strollers & Gears', 'looping all in one, looping, crib ', 0, 0, 0),
(105, 'Joolz Aer+ Buggy Stroller - Lovely Taupe', 15000, '10', 'Introducing the Aer+ from Joolz, the next generation of the highly-loved Aer stroller. With a 4.8 average rating and 98% satisfaction rate, the Aer has won the Red Dot award in 2022 and set the standard for premium strollers. Crafted with precision and ca', 'chiby/static/uploads/19-1-Joolz-AerBuggy-Stroller-Lovely-Taupe-AA.png', 'chiby/static/uploads/19-2-Joolz-AerBuggy-Stroller-Lovely-Taupe-AA.png', 'chiby/static/uploads/19-3-Joolz-AerBuggy-Stroller-Lovely-Taupe-AA.png', '', '', '', 8, 'Strollers & Gears', 'joolz aer+buggy stroller, stroller, brown', 0, 0, 0),
(106, 'Babyzen YOYO Handlebar', 710, '10', 'The design of this section of the arm is curved design, very hommization\r\n \r\n Material:nylon+Leather\r\n Color: As the picture show\r\n Length: 43cm', 'chiby/static/uploads/20-1-Babyzen-YOYO-Handlebar.png', 'chiby/static/uploads/20-2-Babyzen-YOYO-Handlebar.png', 'chiby/static/uploads/20-3-Babyzen-YOYO-Handlebar.png', '', '', '', 8, 'Strollers & Gears', 'handle bar, strollers', 0, 0, 0),
(107, 'Bright Starts Safari Beats Toy', 900, '10', 'Make memories as baby make melodies\r\n\r\n●2 modes of play for an all-day dance party\r\n\r\n●3 colorful drums activate songs, sounds and lights\r\n\r\n●Easy to take on-the-go\r\n\r\n●3 AAA batteries required\r\n\r\n●Suitable for 3 months–3 years', 'chiby/static/uploads/1-1-Bright-Starts-Safari-Beats-Toy.png', 'chiby/static/uploads/1-2-Bright-Starts-Safari-Beats-Toy.png', 'chiby/static/uploads/1-3-Bright-Starts-Safari-Beats-Toy.png', '', '', '', 9, 'Toys & Games', 'bright starts, beat, drum', 0, 0, 0),
(108, 'Bright Starts Soothers and Shakers 5-Piece Gift Set', 900, '10', 'Leave no toy behind with the Soothers & Shakers gift set from Bright Starts! Stash on-the-go favorites wherever you need them most. With this 5-piece gift set, you\'ll get a whole bundle of goodies to soothe and entertain your child wherever you go. This b', 'chiby/static/uploads/2-1-Bright-Starts-Soothers-and-Shakers-5-Piece-Gift-Set.png', 'chiby/static/uploads/2-2-Bright-Starts-Soothers-and-Shakers-5-Piece-Gift-Set.png', 'chiby/static/uploads/2-3-Bright-Starts-Soothers-and-Shakers-5-Piece-Gift-Set.png', '', '', '', 9, 'Toys & Games', 'bright star, shaker', 0, 0, 0),
(109, 'Fisher Price 5 in 1 Multifunctional Assembly Set', 599, '10', '●Easy to squeeze to make a squeezing sound for babies to play\r\n●Encourage babies\' reaching and grasping\r\n●Helps to attract the baby\'s attention and is conducive to the baby\'s auditory development\r\n●Babies can match the shapes, learn the geometry later\r\n●S', 'chiby/static/uploads/3-1-Fisher-Price-5-in-1-Multifunctional-Assembly-Set.png', 'chiby/static/uploads/3-2-Fisher-Price-5-in-1-Multifunctional-Assembly-Set.png', 'chiby/static/uploads/3-3-Fisher-Price-5-in-1-Multifunctional-Assembly-Set.png', '', '', '', 9, 'Toys & Games', 'fisher price, multi functional, assembly', 0, 0, 0),
(110, 'Fisher Price Baby Musical Mobile', 900, '10', 'Swipe up for learning fun with the Laugh & Learn® 2-in-1 Slide to Learn Smartphone toy from Fisher-Price®. This interactive toy phone looks like the real thing and features your baby’s Laugh & Learn® friends, ', 'chiby/static/uploads/5-1-Fisher-Price-Laugh-n-Learn-Game-On-The-Go.png', 'chiby/static/uploads/5-2-Fisher-Price-Laugh-n-Learn-Game-On-The-Go.png', 'chiby/static/uploads/5-3-Fisher-Price-Laugh-n-Learn-Game-On-The-Go.png', '', '', '', 9, 'Toys & Games', 'fisher price ', 0, 0, 0),
(111, 'Kids II Baby Einstein Take-Along Tune Musical Toy', 699, '10', 'Recommended for ages 3 months and up\r\n\r\n●Material(s): Plastic parts\r\n\r\n●Inspires a lifelong love of music\r\n\r\n●Baby can switch between 10 total melodies\r\n\r\n●Volume control is music to mom & dad’s ears\r\n\r\n●Easy to wipe down and clean', 'chiby/static/uploads/6-1-Kids-II-Baby-Einstein-Take-Along-Tune-Musical-Toy.png', 'chiby/static/uploads/6-2-Kids-II-Baby-Einstein-Take-Along-Tune-Musical-Toy.png', 'chiby/static/uploads/6-3-Kids-II-Baby-Einstein-Take-Along-Tune-Musical-Toy.png', '', '', '', 9, 'Toys & Games', 'kids ii, musical toy', 0, 0, 0),
(112, 'VTech Baby\'s Toy Laptop', 1500, '10', 'The VTech Baby’s Laptop introduces animals, shapes, colors, and letter sounds to your baby. Features three happy songs and 20 uplifting melodies.\r\n\r\nLift the lid and start learning with the VTech Baby’s Laptop! The nine chunky press buttons introduce much', 'chiby/static/uploads/8-1-VTech-Baby_s-Toy-Laptop.png', 'chiby/static/uploads/8-2-VTech-Baby_s-Toy-Laptop.png', 'chiby/static/uploads/8-3-VTech-Baby_s-Toy-Laptop.png', '', '', '', 9, 'Toys & Games', 'vtech,  laptop', 0, 0, 0),
(113, 'VTech Call & Chat Learning Phone™', 1000, '10', 'Learning’s on the line with the Call & Chat Learning Phone™ by VTech®. Play and talk just like mom and dad on your very first smart phone. Make a real phone book by entering up to 5 phone numbers. Learn with 10 games and apps that feature letters, numbers', 'chiby/static/uploads/9-1-Vtech-Call--Chat-learning-Phone.png', 'chiby/static/uploads/9-3-Vtech-Call--Chat-learning-Phone.png', 'chiby/static/uploads/9-2-Vtech-Call--Chat-learning-Phone.png', '', '', '', 9, 'Toys & Games', 'vtech,  phone', 0, 0, 0),
(114, 'VTech Push & Play Elephant', 1200, '10', ' Multi-feature baby toy that includes 3 easy-to-press buttons that introduce animals to your baby while creating a visual and educational experience for your child\r\nMUSICAL TOY: Your little one can trigger two sing-along songs and 10 diffe', 'chiby/static/uploads/10-1-VTech-Push--Play-Elephant.png', 'chiby/static/uploads/10-2-VTech-Push--Play-Elephant.png', 'chiby/static/uploads/10-3-VTech-Push--Play-Elephant.png', '', '', '', 9, 'Toys & Games', 'vtech,  phone, elephant', 0, 0, 0),
(115, 'Stacking cup', 299, '10', 'Encourage reaching out and grasping, and its lovely noise helps attract the baby\'s attention\r\n\r\nRecommended for ages 9+ months up\r\n', 'chiby/static/uploads/12-1-Kids-I-ABC-Stacking-Cup.png', 'chiby/static/uploads/12-2-Kids-I-ABC-Stacking-Cup.png', 'chiby/static/uploads/12-3-Kids-I-ABC-Stacking-Cup.png', '', '', '', 9, 'Toys & Games', 'stacking cup', 0, 0, 0),
(116, 'Disney Infants Bedtime Buddies Plush - Pooh', 600, '10', 'Recommended for ages 1 year old and up\r\n\r\n\r\nWe could use a new Disney plush toy or two in our lives right about now!\r\nSuper-huggable and make us feel happy by just being around!​\r\nComes in fun collectible size.\r\nPerfect for play and display.\r\nEach plush i', 'chiby/static/uploads/13-1-Disney-Infants-Bedtime-Buddies-Plush-Pooh.png', 'chiby/static/uploads/13-2-Disney-Infants-Bedtime-Buddies-Plush-Pooh.png', 'chiby/static/uploads/13-3-Disney-Infants-Bedtime-Buddies-Plush-Pooh.png', '', '', '', 9, 'Toys & Games', 'pooh, disney', 0, 0, 0),
(117, 'Playsmart Silicone Stacking Toy - Heart', 299, '10', 'Encourage reaching out and grasping, and its lovely noise helps attract the baby\'s attention\r\n\r\nRecommended for ages 9+ months up\r\n', 'chiby/static/uploads/14-1-Playsmart-Silicone-Stacking-Toy-Heart.png', 'chiby/static/uploads/14-2-Playsmart-Silicone-Stacking-Toy-Heart.png', 'chiby/static/uploads/14-3-Playsmart-Silicone-Stacking-Toy-Heart.png', '', '', '', 9, 'Toys & Games', 'playsamart, silicone,  heart', 0, 0, 0),
(118, 'Disney Goofy Plush', 459, '10', 'goofy plush  plush toys are on the way to fill your hearts with love and affection.', 'chiby/static/uploads/15-1-Disney-Infants-12-Inches-Little-Dreamers-Plush-Goofy.png', 'chiby/static/uploads/15-2-Disney-Infants-12-Inches-Little-Dreamers-Plush-Goofy.png', 'chiby/static/uploads/15-3-Disney-Infants-12-Inches-Little-Dreamers-Plush-Goofy.png', '', '', '', 9, 'Toys & Games', 'disney, goofy, toys, plush', 0, 0, 0),
(119, 'VTech Squishy Lights Learning Tablet', 1500, '10', 'Explore textures, colors, sights and sounds with the Squishy Lights Learning Tablet™! \r\n\r\nThis lil\' tablet toy teaches first words for animals, colors and shapes along with music and songs. \r\n\r\nBaby will love the soft, squishable keys that invite little o', 'chiby/static/uploads/16-1-VTech-Squishy-Lights-Learning-Tablet.png', 'chiby/static/uploads/16-2-Kids-II-Baby-Einstein-Take-Along-Tune-Musical-Toy.png', 'chiby/static/uploads/16-3-Kids-II-Baby-Einstein-Take-Along-Tune-Musical-Toy.png', '', '', '', 9, 'Toys & Games', 'vtech,  phone', 0, 0, 0),
(120, 'Chicco Toy Rainbow Bear - Pink', 1299, '10', 'LIGHT PROJECTOR WITH MUSIC: Chicco\'s Rainbow Bear is the bear with 2 light projection modes and relaxing music. It creates a magical atmosphere in the room to help newborn babies fall asleep.\r\nSTATIONARY PROJECTION MODE: The Rainbow Bear projects a statio', 'chiby/static/uploads/17-1-Chico-toy-rainbow-bear-Pink.png', 'chiby/static/uploads/17-2-Chico-toy-rainbow-bear-Pink.png', 'chiby/static/uploads/17-3-Chico-toy-rainbow-bear-Pink.png', '', '', '', 9, 'Toys & Games', 'chicco toy, rainbow, bear pink', 0, 0, 0),
(121, 'Chicco Toy Rainbow Bear Blue', 1299, '10', 'LIGHT PROJECTOR WITH MUSIC: Chicco\'s Rainbow Bear is the bear with 2 light projection modes and relaxing music. It creates a magical atmosphere in the room to help newborn babies fall asleep.\r\nSTATIONARY PROJECTION MODE: The Rainbow Bear projects a statio', 'chiby/static/uploads/18-2-Chico-toy-rainbow-bear-blue.png', 'chiby/static/uploads/18-1-Chico-toy-rainbow-bear-blue.png', 'chiby/static/uploads/18-3-Chico-toy-rainbow-bear-Blue.png', '', '', '', 9, 'Toys & Games', 'chicco toy, rainbow, bear pink', 0, 0, 0),
(122, 'Leapfrog Toy Alphapup', 1000, '10', 'Pull along to hear the ABC song—learn the alphabet and letter sounds for children aged 1-3. Playful pup makes a sweet pal with velvet-soft floppy ears that are fun to pet.\r\nColorful stripes on alphapup\'s sweater double as buttons that trigger letter sound', 'chiby/static/uploads/19-1-Leapfrog-Toy-Alphapup.png', 'chiby/static/uploads/19-2-Leapfrog-Toy-Alphapup.png', 'chiby/static/uploads/19-3-Leapfrog-Toy-Alphapup.png', '', '', '', 9, 'Toys & Games', 'leapfrog toy, alphapup', 0, 0, 0),
(123, 'Playsmart Silicone Stacking Toy - Pig', 299, '10', '\r\nRecommended for ages 9+ months up\r\n\r\nMaterial/s: SILICONE\r\nComes with 6 different colored and sized circles. Including a pastel yellow, pink, green, blue, and purple that is comfortable for kids to watch, identify colors, and sort by size. \r\nThese kids ', 'chiby/static/uploads/20-1-Playsmart-Silicone-Stacking-Toy-pig.png', 'chiby/static/uploads/20-2-Playsmart-Silicone-Stacking-Toy-pig.png', 'chiby/static/uploads/20-3-Playsmart-Silicone-Stacking-Toy-pig.png', '', '', '', 9, 'Toys & Games', 'pig, silicone, stacking toy', 0, 0, 0),
(124, 'Stacking cup', 299, '10', 'Encourage reaching out and grasping, and its lovely noise helps attract the baby\'s attention\r\n\r\nRecommended for ages 9+ months up', 'chiby/static/uploads/2-1-Kids-I__ABC-Stacking-Cup.png', 'chiby/static/uploads/2-2-Kids-I__ABC-Stacking-Cup.png', 'chiby/static/uploads/2-3-Kids-I__ABC-Stacking-Cup.png', '', '', '', 5, 'Educational Materials', 'stacking cup, colorful, color', 0, 0, 0),
(125, 'Leapfrog Toy Alphapup', 1000, '10', 'Pull along to hear the ABC song—learn the alphabet and letter sounds for children aged 1-3. Playful pup makes a sweet pal with velvet-soft floppy ears that are fun to pet.\r\nColorful stripes on alphapup\'s sweater double as buttons that trigger letter sound', 'chiby/static/uploads/3-1-Leapfrog-Toy-Alphapup.png', 'chiby/static/uploads/3-2-Leapfrog-Toy-Alphapup.png', 'chiby/static/uploads/3-3-Leapfrog-Toy-Alphapup.png', '', '', '', 5, 'Educational Materials', 'lapfrog toy, dog, alphabet', 0, 0, 0),
(126, 'Playsmart Silicone Stacking Toy - Pig', 299, '10', '\r\nRecommended for ages 9+ months up\r\n\r\nMaterial/s: SILICONE\r\nComes with 6 different colored and sized circles. Including a pastel yellow, pink, green, blue, and purple that is comfortable for kids to watch, identify colors, and sort by size. \r\nThese kids ', 'chiby/static/uploads/4-1-Playsmart-Silicone-Stacking-Toy-pig.png', 'chiby/static/uploads/4-2-Playsmart-Silicone-Stacking-Toy-pig.png', 'chiby/static/uploads/4-3-Playsmart-Silicone-Stacking-Toy-pig.png', '', '', '', 5, 'Educational Materials', 'playsamart, silicone, pig', 0, 0, 0),
(127, 'Leapfrog Toy Alphapup', 1000, '10', 'Pull along to hear the ABC song—learn the alphabet and letter sounds for children aged 1-3. Playful pup makes a sweet pal with velvet-soft floppy ears that are fun to pet.\r\nColorful stripes on alphapup\'s sweater double as buttons that trigger letter sound', 'chiby/static/uploads/5-1-Leapfrog-Toy-Alphapupp_1.png', 'chiby/static/uploads/5-2-Leapfrog-Toy-Alphapupp.png', 'chiby/static/uploads/5-3-Leapfrog-Toy-Alphapupp.png', '', '', '', 5, 'Educational Materials', 'leapfrog, toy, alphapup, dog', 0, 0, 0),
(128, 'Baobab Shape Sorter', 999, '10', 'Discover the world in a playful way with ABC. ABC awakens the curiosity of babies and toddlers and supports development in the first years of life.\r\n', 'chiby/static/uploads/6-1-Chicco-Baobab-Shape-Sorter.png', 'chiby/static/uploads/6-2-Chicco-Baobab-Shape-Sorter.png', 'chiby/static/uploads/6-3-Chicco-Baobab-Shape-Sorter.png', '', '', '', 5, 'Educational Materials', 'baobab, shapes, sorte, shape sorter', 0, 0, 0),
(129, 'Fisher Price Infant Shapes and Sounds Vehicle Puzzle', 1499, '10', 'The Shapes & Sounds Vehicle Puzzle from Fisher-Price combines shape sorting and puzzle play for double the skill-building fun. \r\n\r\nWhen baby places a puzzle piece or animal-themed shape in the correct spot they’ll be rewarded with fun vehicle & animal sou', 'chiby/static/uploads/7-1-Fisher-Price-Infant-Shapes-and-Sounds-Vehicle-Puzzle.png', 'chiby/static/uploads/7-2-Fisher-Price-Infant-Shapes-and-Sounds-Vehicle-Puzzle.png', 'chiby/static/uploads/7-3-Fisher-Price-Infant-Shapes-and-Sounds-Vehicle-Puzzle.png', '', '', '', 5, 'Educational Materials', 'fisher prce, infant , shapes and sounds,  vehicle , puzzle', 0, 0, 0),
(130, 'VTech Baby\'s Toy Laptop', 1501, '10', 'The VTech Baby’s Laptop introduces animals, shapes, colors, and letter sounds to your baby. Features three happy songs and 20 uplifting melodies.\r\n\r\nLift the lid and start learning with the VTech Baby’s Laptop! The nine chunky press buttons introduce much', 'chiby/static/uploads/8-1-VTech-Baby_s-Toy-Laptopp.png', 'chiby/static/uploads/8-2-VTech-Baby_s-Toy-Laptopp.png', 'chiby/static/uploads/8-3-VTech-Baby_s-Toy-Laptopp.png', '', '', '', 5, 'Educational Materials', 'vtech, laptop', 0, 0, 0),
(131, 'VTech Call & Chat Learning Phone™', 1000, '10', 'Learning’s on the line with the Call & Chat Learning Phone™ by VTech®. Play and talk just like mom and dad on your very first smart phone. Make a real phone book by entering up to 5 phone numbers. Learn with 10 games and apps that feature letters, numbers', 'chiby/static/uploads/9-2-Vtech-Call--Chat-learning-Phonee.png', 'chiby/static/uploads/9-3-Vtech-Call--Chat-learning-Phonee.png', 'chiby/static/uploads/9-2-Vtech-Call--Chat-learning-Phonee.png', '', '', '', 5, 'Educational Materials', 'vtech,  phone', 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `review_id` int(11) NOT NULL,
  `buyer_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `rated_stars` int(11) NOT NULL,
  `comment` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `seller_info`
--

CREATE TABLE `seller_info` (
  `seller_id` int(11) NOT NULL,
  `fullname` varchar(255) NOT NULL,
  `birthdate` date NOT NULL,
  `address` varchar(255) NOT NULL,
  `gender` varchar(255) NOT NULL,
  `shopname` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `contact` varchar(255) NOT NULL,
  `shop_image` varchar(255) NOT NULL,
  `valid_id` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `seller_info`
--

INSERT INTO `seller_info` (`seller_id`, `fullname`, `birthdate`, `address`, `gender`, `shopname`, `email`, `contact`, `shop_image`, `valid_id`, `username`, `password`, `status`) VALUES
(3, 'angel  aguilar', '2000-10-30', 'Brgy. Santo Angel Norte, Santa Cruz, Laguna, Region IV-A, 4009', 'Female', 'Angel Shop', 'angel@gmail.com', '09265047157', 'chiby/static/uploads/1.jpg', 'chiby/static/uploads/id.jpg', 'Angel31', 'angelviar123', 'approved'),
(4, 'fritz  borda', '1999-10-10', 'Brgy. Forbes Park, Makati City, Metro Manila, NCR, 1200', 'Rather not say', 'Baby Bliss', 'fritz@gmail.com', '09568745877', 'chiby/static/uploads/2.jpg', 'chiby/static/uploads/2.jpg', 'fritz', 'fritzborda123', 'approved'),
(5, 'jessica  elbo', '1998-02-01', 'Brgy. Pineda, Pasig City, Metro Manila, NCR, 1600', 'Rather not say', 'The Baby Boutique', 'jessica@gmail.com', '09692557998', 'chiby/static/uploads/3.avif', 'chiby/static/uploads/id.jpg', 'jessica', 'jessica123', 'approved'),
(6, 'mary  rose', '1970-04-08', 'Brgy. Cabaritan, Dumalneg, Ilocos Norte, Region I, 2009', 'Rather not say', 'Sweet Pea Baby', 'mary@gmail.com', '09875488822', 'chiby/static/uploads/4.jpg', 'chiby/static/uploads/id.jpg', 'mary', 'maryrose123', 'approved'),
(7, 'ervin  jara', '2001-09-12', 'Brgy. Bahay Toro, Quezon City, Metro Manila, NCR, 1008', 'Rather not say', 'Baby Bloom', 'ervin@gmail.com', '09691966458', 'chiby/static/uploads/5.jpg', 'chiby/static/uploads/id.jpg', 'ervin', 'ervinjara123', 'approved'),
(8, 'ashiana  tocmo', '2003-12-01', 'Brgy. Cantuba, Buenavista, Bohol, Region VII, 6339', 'Female', 'Little Dreamers', 'ashiana@gmail.com', '09654419009', 'chiby/static/uploads/6.jpg', 'chiby/static/uploads/id.jpg', 'ashiana', 'ashiana123', 'approved'),
(9, 'cindee  rivera', '1983-02-05', 'Brgy. San Isidro, Carmen, Davao del Norte, Region XI, 8120', 'Female', 'Tiny Toes & Tots', 'cindee@gmail.com', '09894455509', 'chiby/static/uploads/7.jpg', 'chiby/static/uploads/id.jpg', 'cindee', 'cindee123', 'approved');

-- --------------------------------------------------------

--
-- Table structure for table `user_vouchers`
--

CREATE TABLE `user_vouchers` (
  `voucher_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `voucher_code` varchar(255) NOT NULL,
  `discount_amount` decimal(10,0) NOT NULL,
  `application_date` datetime NOT NULL,
  `status` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_vouchers`
--

INSERT INTO `user_vouchers` (`voucher_id`, `user_id`, `voucher_code`, `discount_amount`, `application_date`, `status`) VALUES
(0, 1, 'TEST', 3000, '2025-02-09 21:41:34', 'expired'),
(0, 1, 'TEST', 3000, '2025-02-09 21:42:00', 'expired'),
(0, 1, 'TEST', 3000, '2025-02-09 21:44:14', 'expired'),
(0, 1, 'TEST', 1000, '2025-02-10 20:18:19', 'expired'),
(0, 1, 'TEST', 1000, '2025-02-10 20:23:37', 'expired');

-- --------------------------------------------------------

--
-- Table structure for table `voucher`
--

CREATE TABLE `voucher` (
  `voucher_id` int(11) NOT NULL,
  `seller_id` int(11) NOT NULL,
  `vname` varchar(255) NOT NULL,
  `vcode` varchar(255) NOT NULL,
  `discount` float NOT NULL,
  `validity_start` date NOT NULL,
  `validity_end` date NOT NULL,
  `min_order_value` float NOT NULL,
  `status` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `voucher`
--

INSERT INTO `voucher` (`voucher_id`, `seller_id`, `vname`, `vcode`, `discount`, `validity_start`, `validity_end`, `min_order_value`, `status`) VALUES
(1, 1, 'test', 'TEST', 10, '2025-02-09', '2025-02-11', 100, 'active'),
(0, 1, 'test', 'test', 10, '2025-02-11', '2025-02-18', 1000, 'Active'),
(0, 1, 'mura', 'kwekwkek', 10, '2025-02-11', '2025-02-18', 1, 'Active');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_info`
--
ALTER TABLE `admin_info`
  ADD PRIMARY KEY (`admin_id`);

--
-- Indexes for table `buyer_info`
--
ALTER TABLE `buyer_info`
  ADD PRIMARY KEY (`buyer_id`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`cart_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`review_id`);

--
-- Indexes for table `seller_info`
--
ALTER TABLE `seller_info`
  ADD PRIMARY KEY (`seller_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_info`
--
ALTER TABLE `admin_info`
  MODIFY `admin_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `buyer_info`
--
ALTER TABLE `buyer_info`
  MODIFY `buyer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `cart_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=132;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `seller_info`
--
ALTER TABLE `seller_info`
  MODIFY `seller_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
