-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 22, 2026 at 05:49 PM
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
-- Database: `rmtdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `CustomerID` int(11) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `Age` varchar(255) DEFAULT NULL,
  `Phone_number` varchar(255) DEFAULT NULL,
  `Email` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`CustomerID`, `Name`, `Age`, `Phone_number`, `Email`) VALUES
(1000, 'Farisya binti Mohd Noor', '19', '60183601805', 'fairysya@gmail.com'),
(1001, 'Nurul Iman binti Kasim', '19', '601169910282', 'kikilala07@gmail.com'),
(1002, 'Kamilia Maisarah binti Hidayatol Kamal', '19', '60118185196', 'kemimaisarah@gmail.com'),
(1003, 'Hassena binti Binyamin', '20', '601121390470', 'pokoksena@gmail.com'),
(1004, 'Noor Firoza binti Ibrahim', '20', '601128547389', 'flowerza@gmail.com'),
(1005, 'Nur Zulaiqa binti Muhammad Iqbal', '20', '60197854741', 'zuzupan@gmail.com'),
(1006, 'Nurul Azlina binti Sickander', '21', '60194896125', 'linaz@gmail.com'),
(1007, 'Muhammad Harits bin Ahmad Qasim', '21', '60122865384', 'hahaharits@gmail.com'),
(1008, 'Salina binti Abd Aziz', '21', '60176296922', 'salina0169@gmail.com'),
(1009, 'Ridzwan bin Dahalan', '22', '601164277705', 'ridzwandahaln25@gmail.com'),
(1010, 'Muiz Muhaimin bin Mohamad Zarulhafiz', '22', '601155036093', 'muizfh6@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `employee`
--

CREATE TABLE `employee` (
  `Employee_ID` varchar(255) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `Age` varchar(255) DEFAULT NULL,
  `DateofBirth` varchar(255) DEFAULT NULL,
  `PhoneNumber` varchar(255) DEFAULT NULL,
  `Email` varchar(255) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employee`
--

INSERT INTO `employee` (`Employee_ID`, `Name`, `Age`, `DateofBirth`, `PhoneNumber`, `Email`, `Address`) VALUES
('EMP001', 'John', '30', '12/5/1996\r\n', '012-3456789\r\n', 'john.smith@email.com\r\n', '12 Green Street, Kedah\r\n'),
('EMP002', 'Sarah Lee\r\n', '28\r\n', '20/3/1998\r\n', '013-9876543\r\n', 'sarah.lee@email.com\r\n', '45 Blue Avenue, Penang\r\n'),
('EMP003', 'Ahmad Zaki\r\n', '35\r\n', '2/11/1991\r\n', '017-2233445\r\n', 'ahmad.zaki@email.com\r\n', '88 Jalan Merdeka, KL\r\n'),
('EMP004', 'Emily Tan\r\n', '26\r\n', '15/7/2000\r\n', '019-5566778\r\n', 'emily.tan@email.com\r\n', '23 Orchid Road, Selangor\r\n'),
('EMP005', 'David Wong\r\n', '40\r\n', '30/9/1986\r\n', '016-8899001\r\n', 'david.wong@email.com\r\n', '77 Maple Lane, Johor\r\n'),
('EMP006', 'Nur Aisyah\r\n', '32\r\n', '25/1/1994\r\n', '018-3344556\r\n', 'nur.aisyah@email.com\r\n', '14 Rose Garden, Kedah\r\n'),
('EMP007', 'Michael Chan\r\n', '29\r\n', '10/12/1997\r\n', '015-7788990\r\n', 'michael.chan@email.com\r\n', '56 Palm Drive, Penang\r\n'),
('EMP008', 'Fatimah Noor\r\n', '27\r\n', '5/4/1999\r\n', '012-6677889\r\n', 'fatimah.noor@email.com\r\n', '101 Jasmine Street, KL\r\n'),
('EMP009', 'Alex Johnson\r\n', '33\r\n', '18/8/1993\r\n', '017-4455667\r\n', 'alex.johnson@email.com\r\n', '34 Sunflower Road, Selangor\r\n'),
('EMP010', 'Siti Mariam\r\n', '31', '22/2/1995\r\n', '019-2233445\r\n', 'siti.mariam@email.com\r\n', '90 Lotus Avenue, Johor\r\n');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `Order_ID` varchar(11) NOT NULL,
  `CustomerID` int(11) NOT NULL,
  `Order_date` varchar(255) DEFAULT NULL,
  `Order_time` varchar(255) DEFAULT NULL,
  `Employee_ID` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`Order_ID`, `CustomerID`, `Order_date`, `Order_time`, `Employee_ID`) VALUES
('ORD0307', 1007, '1/6/2026', '10:30 AM\r\n', 'EMP001'),
('ORD0805', 1003, '1/6/2026', '11:15 AM', 'EMP002'),
('ORD1206', 1002, '2/6/2026', '14:45 PM', 'EMP003'),
('ORD1907', 1000, '3/6/2026', '09:30 AM', 'EMP004'),
('ORD2105', 1008, '3/6/2026', '16:20 PM', 'EMP005'),
('ORD2207', 1010, '4/6/2026', '17:21 PM', 'EMP006'),
('ORD2401', 1004, '5/6/2026', '18:32 PM', 'EMP007'),
('ORD2510', 1009, '6/6/2026', '19:10 PM', 'EMP008'),
('ORD2811', 1001, '6/6/2026', '19:47 PM', 'EMP009'),
('ORD2912', 1005, '7/6/2026', '20:00 PM', 'EMP010');

-- --------------------------------------------------------

--
-- Table structure for table `receipt`
--

CREATE TABLE `receipt` (
  `ReceiptID` varchar(255) NOT NULL,
  `Date` varchar(255) NOT NULL,
  `Time` varchar(255) DEFAULT NULL,
  `Status` varchar(255) DEFAULT NULL,
  `TotalBill` varchar(255) DEFAULT NULL,
  `Employee_ID` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `receipt`
--

INSERT INTO `receipt` (`ReceiptID`, `Date`, `Time`, `Status`, `TotalBill`, `Employee_ID`) VALUES
('R01', '1/6/2026', '10:30 AM', 'Completed', 'RM50.37', 'EMP001'),
('R02', '1/6/2026', '11:15 AM', 'Completed', 'RM24.67', 'EMP002'),
('R03', '2/6/2026\r\n', '14:45 PM\r\n', 'Completed', 'RM17.60\r\n', 'EMP003'),
('R04', '3/6/2026\r\n', '09:30 AM\r\n', 'Completed\r\n', 'RM4.60\r\n', 'EMP004'),
('R05', '3/6/2026\r\n', '16:20 PM\r\n', 'Completed', 'RM15.50\r\n', 'EMP005'),
('R06', '4/6/2026', '17:21 PM', 'Completed', 'RM21.00', 'EMP006'),
('R07', '5/6/2026', '18:32 PM', 'Completed', 'RM19.90', 'EMP007'),
('R08', '6/6/2026', '19:10 PM', 'Completed', 'RM14.58', 'EMP008'),
('R09', '6/6/2026', '19:47 PM', 'Completed', 'RM12.20', 'EMP009'),
('R10', '7/6/2026', '20:00 PM', 'Completed', 'RM11.20', 'EMP010');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`CustomerID`);

--
-- Indexes for table `employee`
--
ALTER TABLE `employee`
  ADD PRIMARY KEY (`Employee_ID`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`Order_ID`),
  ADD KEY `CustomerID` (`CustomerID`),
  ADD KEY `Employee_ID` (`Employee_ID`);

--
-- Indexes for table `receipt`
--
ALTER TABLE `receipt`
  ADD PRIMARY KEY (`ReceiptID`),
  ADD KEY `Employee_ID` (`Employee_ID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`CustomerID`) REFERENCES `customers` (`CustomerID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`Employee_ID`) REFERENCES `employee` (`Employee_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `receipt`
--
ALTER TABLE `receipt`
  ADD CONSTRAINT `receipt_ibfk_1` FOREIGN KEY (`Employee_ID`) REFERENCES `employee` (`Employee_ID`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
