-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 25, 2025 at 03:44 AM
-- Server version: 10.4.21-MariaDB
-- PHP Version: 8.0.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mysqldb`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `Admin_Id` int(11) NOT NULL,
  `User_Id` int(11) NOT NULL,
  `Admin_Db_Id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`Admin_Id`, `User_Id`, `Admin_Db_Id`) VALUES
(1, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `admin_snapshots`
--

CREATE TABLE `admin_snapshots` (
  `Admin_Db_Id` int(11) NOT NULL,
  `Total_Users` int(11) DEFAULT 0,
  `Temp_Id` int(11) DEFAULT NULL,
  `Humid_Id` int(11) DEFAULT NULL,
  `Gas_Id` int(11) DEFAULT NULL,
  `pH_Id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `admin_snapshots`
--

INSERT INTO `admin_snapshots` (`Admin_Db_Id`, `Total_Users`, `Temp_Id`, `Humid_Id`, `Gas_Id`, `pH_Id`) VALUES
(1, 3, 1, 1, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `bins`
--

CREATE TABLE `bins` (
  `Bin_Id` int(11) NOT NULL,
  `Location` varchar(255) DEFAULT NULL,
  `Status` varchar(50) NOT NULL,
  `Activity` text DEFAULT NULL,
  `Fill_Level` decimal(5,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bins`
--

INSERT INTO `bins` (`Bin_Id`, `Location`, `Status`, `Activity`, `Fill_Level`) VALUES
(1, 'Warehouse Bay 1', 'Online', 'Monitoring in progress', '0.15'),
(2, 'Field Sector A-4', 'Online', 'Low battery warning', '0.85'),
(3, 'Greenhouse 3', 'Maintenance', 'Sensor calibration needed', '0.00');

-- --------------------------------------------------------

--
-- Table structure for table `dashboard`
--

CREATE TABLE `dashboard` (
  `db_id` int(11) NOT NULL,
  `Weight_Id` int(11) DEFAULT NULL,
  `Temp_Id` int(11) DEFAULT NULL,
  `Humid_Id` int(11) DEFAULT NULL,
  `Gas_Id` int(11) DEFAULT NULL,
  `pH_Id` int(11) DEFAULT NULL,
  `User_Id` int(11) DEFAULT NULL,
  `Bin_Id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dashboard`
--

INSERT INTO `dashboard` (`db_id`, `Weight_Id`, `Temp_Id`, `Humid_Id`, `Gas_Id`, `pH_Id`, `User_Id`, `Bin_Id`) VALUES
(1, 1, 1, 1, 1, 1, 2, 1),
(2, 2, 2, 2, 2, 2, 2, 2),
(3, 3, 3, 3, 3, 3, 1, 3);

-- --------------------------------------------------------

--
-- Table structure for table `gas`
--

CREATE TABLE `gas` (
  `Gas_Id` int(11) NOT NULL,
  `Gas_Cap` decimal(5,2) DEFAULT NULL,
  `Gas_Lvl` decimal(5,2) NOT NULL,
  `Gas_History` text DEFAULT NULL,
  `Gas_Status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `gas`
--

INSERT INTO `gas` (`Gas_Id`, `Gas_Cap`, `Gas_Lvl`, `Gas_History`, `Gas_Status`) VALUES
(1, '100.00', '15.20', NULL, 'Safe'),
(2, '50.00', '65.00', NULL, 'Warning'),
(3, '80.00', '5.00', NULL, 'Safe');

-- --------------------------------------------------------

--
-- Table structure for table `humidity`
--

CREATE TABLE `humidity` (
  `Humid_Id` int(11) NOT NULL,
  `Humid_Cap` decimal(5,2) DEFAULT NULL,
  `Humid_Lvl` decimal(5,2) NOT NULL,
  `Humid_History` text DEFAULT NULL,
  `Humid_Status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `humidity`
--

INSERT INTO `humidity` (`Humid_Id`, `Humid_Cap`, `Humid_Lvl`, `Humid_History`, `Humid_Status`) VALUES
(1, '80.00', '65.00', NULL, 'Optimal'),
(2, '70.00', '85.50', NULL, 'High'),
(3, '90.00', '45.00', NULL, 'Optimal');

-- --------------------------------------------------------

--
-- Table structure for table `ph`
--

CREATE TABLE `ph` (
  `pH_Id` int(11) NOT NULL,
  `pH_TrendId` varchar(100) DEFAULT NULL,
  `pH_Value` decimal(4,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `ph`
--

INSERT INTO `ph` (`pH_Id`, `pH_TrendId`, `pH_Value`) VALUES
(1, 'PH-2025-01-A', '6.50'),
(2, 'PH-2025-01-B', '7.05'),
(3, 'PH-2025-01-C', '5.80');

-- --------------------------------------------------------

--
-- Table structure for table `plants`
--

CREATE TABLE `plants` (
  `Plant_Id` int(11) NOT NULL,
  `Quantity_Id` int(11) DEFAULT NULL,
  `Fertilizer_Management` text DEFAULT NULL,
  `Harvest_Guide` text DEFAULT NULL,
  `Note` text DEFAULT NULL,
  `Description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `plants`
--

INSERT INTO `plants` (`Plant_Id`, `Quantity_Id`, `Fertilizer_Management`, `Harvest_Guide`, `Note`, `Description`) VALUES
(1, 1, 'Recommended: NPK 10-10-10 monthly.', 'Harvest when fruit turns deep red (est. 15 days).', 'Tomato variety: Roma.', 'Monitoring conditions for a small Roma tomato batch.'),
(2, 2, 'Reduce watering by 20%.', 'Guide: Check soil moisture daily.', 'Chili variety: Jalapeno.', 'Jalapeno batch under controlled environment.');

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `Rep_Id` int(11) NOT NULL,
  `Query` text DEFAULT NULL,
  `Summary` text DEFAULT NULL,
  `Activity` text DEFAULT NULL,
  `Weight_Id` int(11) DEFAULT NULL,
  `Bin_Id` int(11) DEFAULT NULL,
  `Plant_Id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `reports`
--

INSERT INTO `reports` (`Rep_Id`, `Query`, `Summary`, `Activity`, `Weight_Id`, `Bin_Id`, `Plant_Id`) VALUES
(1, 'Field A-4 Temp/Humidity summary.', 'High humidity detected (85.5%), recommend ventilation.', 'System Generated Alert', 2, 2, 2),
(2, 'Weekly Bin 1 Weight Trend.', 'Weight is stable, filling rate is slow.', 'Admin review', 1, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `temperatures`
--

CREATE TABLE `temperatures` (
  `Temp_Id` int(11) NOT NULL,
  `Temp_Sensor` varchar(100) DEFAULT NULL,
  `Temp_Ave` decimal(5,2) DEFAULT NULL,
  `Temp_Range` decimal(5,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `temperatures`
--

INSERT INTO `temperatures` (`Temp_Id`, `Temp_Sensor`, `Temp_Ave`, `Temp_Range`) VALUES
(1, 'TH-B1', '25.50', '2.50'),
(2, 'TH-A4', '32.10', '1.10'),
(3, 'TH-G3', '20.00', '0.50');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `User_Id` int(11) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `Username` varchar(100) NOT NULL,
  `Role` varchar(50) NOT NULL DEFAULT 'User',
  `Status` varchar(50) DEFAULT NULL,
  `Activity` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`User_Id`, `Email`, `Username`, `Role`, `Status`, `Activity`) VALUES
(1, 'alice@example.com', 'AliceD', 'Admin', 'Active', 'Initial setup'),
(2, 'bob@example.com', 'BobM', 'User', 'Active', 'Data viewing'),
(3, 'charlie@example.com', 'CharlieR', 'User', 'Inactive', 'Left project');

-- --------------------------------------------------------

--
-- Table structure for table `weights`
--

CREATE TABLE `weights` (
  `Weight_Id` int(11) NOT NULL,
  `Weight_Capacity` decimal(8,2) DEFAULT NULL,
  `Weight_Lvl` decimal(8,2) NOT NULL,
  `Weight_T_D` datetime NOT NULL,
  `Weight_Archived` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `weights`
--

INSERT INTO `weights` (`Weight_Id`, `Weight_Capacity`, `Weight_Lvl`, `Weight_T_D`, `Weight_Archived`) VALUES
(1, '50.00', '7.50', '2025-10-25 09:19:59', 0),
(2, '100.00', '85.00', '2025-10-25 08:19:59', 0),
(3, '25.00', '1.00', '2025-10-25 07:19:59', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`Admin_Id`),
  ADD UNIQUE KEY `User_Id` (`User_Id`),
  ADD UNIQUE KEY `Admin_Db_Id` (`Admin_Db_Id`);

--
-- Indexes for table `admin_snapshots`
--
ALTER TABLE `admin_snapshots`
  ADD PRIMARY KEY (`Admin_Db_Id`),
  ADD KEY `Temp_Id` (`Temp_Id`),
  ADD KEY `Humid_Id` (`Humid_Id`),
  ADD KEY `Gas_Id` (`Gas_Id`),
  ADD KEY `pH_Id` (`pH_Id`);

--
-- Indexes for table `bins`
--
ALTER TABLE `bins`
  ADD PRIMARY KEY (`Bin_Id`);

--
-- Indexes for table `dashboard`
--
ALTER TABLE `dashboard`
  ADD PRIMARY KEY (`db_id`),
  ADD KEY `User_Id` (`User_Id`),
  ADD KEY `Weight_Id` (`Weight_Id`),
  ADD KEY `Temp_Id` (`Temp_Id`),
  ADD KEY `Humid_Id` (`Humid_Id`),
  ADD KEY `Gas_Id` (`Gas_Id`),
  ADD KEY `pH_Id` (`pH_Id`),
  ADD KEY `Bin_Id` (`Bin_Id`);

--
-- Indexes for table `gas`
--
ALTER TABLE `gas`
  ADD PRIMARY KEY (`Gas_Id`);

--
-- Indexes for table `humidity`
--
ALTER TABLE `humidity`
  ADD PRIMARY KEY (`Humid_Id`);

--
-- Indexes for table `ph`
--
ALTER TABLE `ph`
  ADD PRIMARY KEY (`pH_Id`);

--
-- Indexes for table `plants`
--
ALTER TABLE `plants`
  ADD PRIMARY KEY (`Plant_Id`),
  ADD KEY `Quantity_Id` (`Quantity_Id`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`Rep_Id`),
  ADD KEY `Weight_Id` (`Weight_Id`),
  ADD KEY `Bin_Id` (`Bin_Id`),
  ADD KEY `Plant_Id` (`Plant_Id`);

--
-- Indexes for table `temperatures`
--
ALTER TABLE `temperatures`
  ADD PRIMARY KEY (`Temp_Id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`User_Id`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- Indexes for table `weights`
--
ALTER TABLE `weights`
  ADD PRIMARY KEY (`Weight_Id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `Admin_Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `admin_snapshots`
--
ALTER TABLE `admin_snapshots`
  MODIFY `Admin_Db_Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `bins`
--
ALTER TABLE `bins`
  MODIFY `Bin_Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `dashboard`
--
ALTER TABLE `dashboard`
  MODIFY `db_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `gas`
--
ALTER TABLE `gas`
  MODIFY `Gas_Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `humidity`
--
ALTER TABLE `humidity`
  MODIFY `Humid_Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `ph`
--
ALTER TABLE `ph`
  MODIFY `pH_Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `plants`
--
ALTER TABLE `plants`
  MODIFY `Plant_Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `Rep_Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `temperatures`
--
ALTER TABLE `temperatures`
  MODIFY `Temp_Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `User_Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `weights`
--
ALTER TABLE `weights`
  MODIFY `Weight_Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admins`
--
ALTER TABLE `admins`
  ADD CONSTRAINT `admins_ibfk_1` FOREIGN KEY (`User_Id`) REFERENCES `users` (`User_Id`),
  ADD CONSTRAINT `admins_ibfk_2` FOREIGN KEY (`Admin_Db_Id`) REFERENCES `admin_snapshots` (`Admin_Db_Id`);

--
-- Constraints for table `admin_snapshots`
--
ALTER TABLE `admin_snapshots`
  ADD CONSTRAINT `admin_snapshots_ibfk_1` FOREIGN KEY (`Temp_Id`) REFERENCES `temperatures` (`Temp_Id`),
  ADD CONSTRAINT `admin_snapshots_ibfk_2` FOREIGN KEY (`Humid_Id`) REFERENCES `humidity` (`Humid_Id`),
  ADD CONSTRAINT `admin_snapshots_ibfk_3` FOREIGN KEY (`Gas_Id`) REFERENCES `gas` (`Gas_Id`),
  ADD CONSTRAINT `admin_snapshots_ibfk_4` FOREIGN KEY (`pH_Id`) REFERENCES `ph` (`pH_Id`);

--
-- Constraints for table `dashboard`
--
ALTER TABLE `dashboard`
  ADD CONSTRAINT `dashboard_ibfk_1` FOREIGN KEY (`User_Id`) REFERENCES `users` (`User_Id`),
  ADD CONSTRAINT `dashboard_ibfk_2` FOREIGN KEY (`Weight_Id`) REFERENCES `weights` (`Weight_Id`),
  ADD CONSTRAINT `dashboard_ibfk_3` FOREIGN KEY (`Temp_Id`) REFERENCES `temperatures` (`Temp_Id`),
  ADD CONSTRAINT `dashboard_ibfk_4` FOREIGN KEY (`Humid_Id`) REFERENCES `humidity` (`Humid_Id`),
  ADD CONSTRAINT `dashboard_ibfk_5` FOREIGN KEY (`Gas_Id`) REFERENCES `gas` (`Gas_Id`),
  ADD CONSTRAINT `dashboard_ibfk_6` FOREIGN KEY (`pH_Id`) REFERENCES `ph` (`pH_Id`),
  ADD CONSTRAINT `dashboard_ibfk_7` FOREIGN KEY (`Bin_Id`) REFERENCES `bins` (`Bin_Id`);

--
-- Constraints for table `plants`
--
ALTER TABLE `plants`
  ADD CONSTRAINT `plants_ibfk_1` FOREIGN KEY (`Quantity_Id`) REFERENCES `weights` (`Weight_Id`);

--
-- Constraints for table `reports`
--
ALTER TABLE `reports`
  ADD CONSTRAINT `reports_ibfk_1` FOREIGN KEY (`Weight_Id`) REFERENCES `weights` (`Weight_Id`),
  ADD CONSTRAINT `reports_ibfk_2` FOREIGN KEY (`Bin_Id`) REFERENCES `bins` (`Bin_Id`),
  ADD CONSTRAINT `reports_ibfk_3` FOREIGN KEY (`Plant_Id`) REFERENCES `plants` (`Plant_Id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
