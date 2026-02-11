-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Apr 15, 2025 at 12:59 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `fix-my-laptop`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `a_id` int(11) NOT NULL,
  `a_name` varchar(100) NOT NULL,
  `a_email` varchar(200) NOT NULL,
  `a_password` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`a_id`, `a_name`, `a_email`, `a_password`) VALUES
(1, 'admin', 'admin@gmail.com', '827ccb0eea8a706c4c34a16891f84e7b'),
(2, 'Abhinav', 'abhinav@gmail.com', '89861fa0f78cb8382b2ac272d0945569');

-- --------------------------------------------------------

--
-- Table structure for table `booking`
--

CREATE TABLE `booking` (
  `b_id` int(11) NOT NULL,
  `service` varchar(1000) NOT NULL,
  `date` date NOT NULL,
  `message` varchar(1000) NOT NULL,
  `time` time NOT NULL,
  `location` varchar(1000) NOT NULL,
  `s_id` int(11) NOT NULL,
  `u_id` int(11) NOT NULL,
  `method` varchar(1000) DEFAULT NULL,
  `delivery` date DEFAULT NULL,
  `status` varchar(1000) NOT NULL DEFAULT 'new',
  `amount` bigint(20) DEFAULT NULL,
  `transaction` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `booking`
--

INSERT INTO `booking` (`b_id`, `service`, `date`, `message`, `time`, `location`, `s_id`, `u_id`, `method`, `delivery`, `status`, `amount`, `transaction`) VALUES
(1, 'Screen Replacement', '2025-04-14', 'My screen is broken, fix it please.', '09:00:00', 'Kankanady, Mangalore, 987983', 1, 1, 'cod', '2025-04-17', 'delivered', 10000, NULL),
(2, 'Keyboard Fix', '2025-04-14', 'Keyboard is not working, some keys are struck, some are not working.', '10:00:00', 'Kankanady, Mangalore', 1, 1, 'pay', '2025-04-18', 'payment', 2000, 12345678912345);

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `f_id` int(11) NOT NULL,
  `message` varchar(1000) NOT NULL,
  `rating` int(11) NOT NULL,
  `b_id` int(11) NOT NULL,
  `u_id` int(11) NOT NULL,
  `f_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`f_id`, `message`, `rating`, `b_id`, `u_id`, `f_date`) VALUES
(1, 'Now my laptop is as good as new.', 4, 1, 1, '2025-04-15');

-- --------------------------------------------------------

--
-- Table structure for table `service`
--

CREATE TABLE `service` (
  `se_id` int(11) NOT NULL,
  `se_name` varchar(1000) NOT NULL,
  `s_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service`
--

INSERT INTO `service` (`se_id`, `se_name`, `s_id`) VALUES
(1, 'Screen Replacement', 1),
(2, 'Keyboard Fix', 1),
(3, 'Motherboard Fix', 1),
(4, 'Software Fix', 1),
(6, 'Physical Damage Fix', 1),
(8, 'Screen Replacement', 2),
(9, 'Software Fix', 2),
(10, 'Motherboard Fix', 2),
(11, 'Keyboard Fix', 2),
(12, 'Physical Damage Fix', 2);

-- --------------------------------------------------------

--
-- Table structure for table `service_center`
--

CREATE TABLE `service_center` (
  `s_id` int(11) NOT NULL,
  `s_name` varchar(1000) NOT NULL,
  `s_email` varchar(1000) NOT NULL,
  `s_password` varchar(1000) NOT NULL,
  `s_place` varchar(1000) NOT NULL,
  `s_phonenumber` bigint(20) NOT NULL,
  `s_photo` varchar(1000) NOT NULL,
  `s_status` varchar(1000) NOT NULL DEFAULT 'new'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service_center`
--

INSERT INTO `service_center` (`s_id`, `s_name`, `s_email`, `s_password`, `s_place`, `s_phonenumber`, `s_photo`, `s_status`) VALUES
(1, 'Dell Exclusive Store', 'dell.mangalore@gmail.com', '827ccb0eea8a706c4c34a16891f84e7b', 'mangalore', 9876598765, 'upload/service1.webp', 'accepted'),
(2, 'HP World', 'hp.mangalore@gmail.com', '5d07ee4950811cf449394320bc710252', 'Kadri, Mangalore', 8765412345, 'upload/hp.avif', 'accepted');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `u_id` int(11) NOT NULL,
  `u_name` varchar(1000) NOT NULL,
  `u_email` varchar(1000) NOT NULL,
  `u_password` varchar(1000) NOT NULL,
  `u_phonenumber` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`u_id`, `u_name`, `u_email`, `u_password`, `u_phonenumber`) VALUES
(1, 'abhinav', 'abhinav@gmail.com', '12345', 9876598765);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`a_id`);

--
-- Indexes for table `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`b_id`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`f_id`);

--
-- Indexes for table `service`
--
ALTER TABLE `service`
  ADD PRIMARY KEY (`se_id`);

--
-- Indexes for table `service_center`
--
ALTER TABLE `service_center`
  ADD PRIMARY KEY (`s_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`u_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `a_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `booking`
--
ALTER TABLE `booking`
  MODIFY `b_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `f_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `service`
--
ALTER TABLE `service`
  MODIFY `se_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `service_center`
--
ALTER TABLE `service_center`
  MODIFY `s_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `u_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
