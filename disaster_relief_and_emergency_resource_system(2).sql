-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 12, 2026 at 09:44 PM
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
-- Database: `disaster_relief_and_emergency_resource_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `damage_assessment`
--

CREATE TABLE `damage_assessment` (
  `Assessment_ID` int(11) NOT NULL,
  `Disaster_ID` int(11) NOT NULL,
  `Area_ID` int(11) NOT NULL,
  `Damaged_Houses` int(11) DEFAULT NULL,
  `Damaged_Roads` int(11) DEFAULT NULL,
  `Estimated_Loss` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `damage_assessment`
--

INSERT INTO `damage_assessment` (`Assessment_ID`, `Disaster_ID`, `Area_ID`, `Damaged_Houses`, `Damaged_Roads`, `Estimated_Loss`) VALUES
(1, 201, 101, 120, 15, 4500000.00),
(2, 202, 102, 350, 25, 12500000.00),
(3, 202, 103, 280, 20, 9800000.00),
(4, 203, 104, 95, 8, 3200000.00),
(5, 204, 105, 10, 2, 1500000.00),
(6, 205, 106, 150, 12, 6000000.00),
(7, 206, 107, 45, 3, 25000000.00);

-- --------------------------------------------------------

--
-- Table structure for table `disaster`
--

CREATE TABLE `disaster` (
  `Disaster_ID` int(11) NOT NULL,
  `Disaster_Name` varchar(50) DEFAULT NULL,
  `Disaster_Type` varchar(50) NOT NULL,
  `Severity` varchar(50) DEFAULT NULL,
  `Start_Date` date NOT NULL,
  `End_Date` date DEFAULT NULL,
  `Status` varchar(20) NOT NULL,
  `Description` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `disaster`
--

INSERT INTO `disaster` (`Disaster_ID`, `Disaster_Name`, `Disaster_Type`, `Severity`, `Start_Date`, `End_Date`, `Status`, `Description`) VALUES
(201, 'Cyclone Remal', 'Cyclone', 'Low', '2025-05-20', '2025-05-25', 'Active', 'Severe cyclone affecting coastal regions.'),
(202, 'Sylhet Flood', 'Flood', 'Critical', '2026-06-10', '2026-06-20', 'Active', 'Heavy flooding due to excessive rainfall.'),
(203, 'Chattogram Landslide', 'Landslide', 'Medium', '2025-07-05', '2025-07-08', 'Resolved', 'Hill collapse after heavy rain.'),
(204, 'Rajshahi Heatwave', 'Heatwave', 'High', '2025-04-12', '2025-04-18', 'Resolved', 'Extreme temperatures across the region.'),
(205, 'Khulna River Erosion', 'River Erosion', 'Medium', '2026-03-01', NULL, 'Monitoring', 'Riverbank erosion affecting villages.'),
(206, 'Dhaka Building Fire', 'Fire', 'Critical', '2025-08-01', '2025-08-02', 'Resolved', 'Commercial building fire.'),
(207, 'Tangail Tornado', 'Tornado', 'High', '2025-05-14', '2025-05-15', 'Resolved', 'Strong tornado causing infrastructure damage.'),
(208, 'Noakhali Storm Surge', 'Storm Surge', 'Critical', '2026-07-01', NULL, 'Active', 'Coastal flooding due to storm surge.'),
(209, 'Dinajpur Cold Wave', 'Cold Wave', 'Low', '2025-01-05', '2025-01-12', 'Resolved', 'Seasonal cold wave.'),
(210, 'Bandarban Earthquake', 'Earthquake', 'High', '2026-07-18', '2026-07-18', 'Emergency', 'Moderate earthquake causing structural damage.'),
(211, 'Dhaka earthquake', 'Earthquake', 'Medium', '2026-05-25', NULL, 'Closed', 'Strong earthquake causing widespread tremors and structural damage across Dhaka');

-- --------------------------------------------------------

--
-- Table structure for table `disaster_area`
--

CREATE TABLE `disaster_area` (
  `Area_ID` int(11) NOT NULL,
  `Disaster_ID` int(11) DEFAULT NULL,
  `District` varchar(50) NOT NULL,
  `Upazilla` varchar(50) NOT NULL,
  `Village` varchar(50) DEFAULT NULL,
  `Population_Affected` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `disaster_area`
--

INSERT INTO `disaster_area` (`Area_ID`, `Disaster_ID`, `District`, `Upazilla`, `Village`, `Population_Affected`) VALUES
(101, 201, 'Barguna', 'Patharghata', 'Kalmegha', 1000),
(102, 202, 'Moulovibazar', 'Moulovibazar', 'Amtoli', 2000),
(103, 202, 'Sylhet', 'Companiganj', 'Islampur', 1800),
(104, 203, 'Chattogram', 'Rangunia', 'Hosnabad', 1500),
(105, 204, 'Rajshahi', 'Godagari', 'Rishikul', 2500),
(106, 205, 'Khulna', 'Dacope', 'Banishanta', 900),
(107, 206, 'Dhaka', 'Mirpur', 'Kazipara', 100),
(108, 207, 'Tangail', 'Sadar', 'Kagmari', 1200);

-- --------------------------------------------------------

--
-- Table structure for table `donation`
--

CREATE TABLE `donation` (
  `Donation_ID` int(11) NOT NULL,
  `Donor_ID` int(11) NOT NULL,
  `Disaster_ID` int(11) NOT NULL,
  `Donation_Type` varchar(50) DEFAULT NULL,
  `Amount` int(11) NOT NULL,
  `Donation_Date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `donation`
--

INSERT INTO `donation` (`Donation_ID`, `Donor_ID`, `Disaster_ID`, `Donation_Type`, `Amount`, `Donation_Date`) VALUES
(1, 1, 201, 'Financial', 500000, '2025-05-21'),
(2, 2, 202, 'Financial', 1200000, '2026-06-11'),
(3, 3, 203, 'Medical Supplies', 150000, '2025-07-06'),
(4, 4, 206, 'Food Supply', 300000, '2025-08-01'),
(5, 5, 210, 'Financial', 1000000, '2026-07-18');

-- --------------------------------------------------------

--
-- Table structure for table `donor`
--

CREATE TABLE `donor` (
  `Donor_ID` int(11) NOT NULL,
  `User_ID` int(11) NOT NULL,
  `Donor_Type` varchar(50) NOT NULL,
  `Organization_Name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `donor`
--

INSERT INTO `donor` (`Donor_ID`, `User_ID`, `Donor_Type`, `Organization_Name`) VALUES
(1, 1, 'Corporate', 'BRAC Food Program'),
(2, 5, 'Corporate', 'Pran-RFL Group'),
(3, 3, 'Individual', NULL),
(4, 7, 'NGO', 'Banladesh Red Crescent'),
(5, 6, 'Corporate', 'Beximco Pharmaceuticals Limited');

-- --------------------------------------------------------

--
-- Table structure for table `emergency_request`
--

CREATE TABLE `emergency_request` (
  `Request_ID` int(11) NOT NULL,
  `Victim_ID` int(11) NOT NULL,
  `Request_Type` varchar(50) NOT NULL,
  `Priority` varchar(20) NOT NULL,
  `Status` varchar(50) NOT NULL,
  `Request_Date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emergency_request`
--

INSERT INTO `emergency_request` (`Request_ID`, `Victim_ID`, `Request_Type`, `Priority`, `Status`, `Request_Date`) VALUES
(1, 1, 'Medical Assistance', 'High', 'Pending', '2026-06-12'),
(2, 2, 'Food Supply', 'Medium', 'In Progress', '2026-06-13'),
(3, 3, 'Shelter Support', 'Critical', 'Resolved', '2025-07-06'),
(4, 4, 'Baby Food', 'High', 'Pending', '2026-06-14'),
(5, 5, 'Drinking Water', 'Critical', 'Resolved', '2025-04-15');

-- --------------------------------------------------------

--
-- Table structure for table `missing_person`
--

CREATE TABLE `missing_person` (
  `Missing_ID` int(11) NOT NULL,
  `Disaster_ID` int(11) NOT NULL,
  `Victim_Name` varchar(50) NOT NULL,
  `Missing_Date` date NOT NULL,
  `Last_Seen_Location` varchar(100) NOT NULL,
  `Status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `missing_person`
--

INSERT INTO `missing_person` (`Missing_ID`, `Disaster_ID`, `Victim_Name`, `Missing_Date`, `Last_Seen_Location`, `Status`) VALUES
(1, 202, 'Anisur Rahman', '2026-06-12', 'Amtoli, Moulovibazar', 'Missing'),
(2, 208, 'Rokeya Begum', '2026-07-02', 'Companiganj, Noakhali', 'Searching'),
(3, 203, 'Tanvir Ahmed', '2025-07-06', 'Hosnabad, Chattogram', 'Found'),
(4, 210, 'Sultana Parvin', '2026-07-18', 'Bandarban Sadar', 'Missing'),
(5, 201, 'Rafiqul Islam', '2025-05-21', 'Kalmegha, Barguna', 'Found'),
(6, 202, 'Amin', '2026-06-15', 'Sylhet Sadar', 'Missing');

-- --------------------------------------------------------

--
-- Table structure for table `rescue_team`
--

CREATE TABLE `rescue_team` (
  `Team_ID` int(11) NOT NULL,
  `Team_Name` varchar(30) NOT NULL,
  `Leader_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rescue_team`
--

INSERT INTO `rescue_team` (`Team_ID`, `Team_Name`, `Leader_ID`) VALUES
(1, 'Alpha Rescue', 1),
(2, 'Bravo Response', 3),
(3, 'Delta Squad', 4),
(4, 'Echo Unit', 6),
(5, 'Foxtrot Team', 8),
(6, 'Beta Rescue ', 7);

-- --------------------------------------------------------

--
-- Table structure for table `resource`
--

CREATE TABLE `resource` (
  `Resource_ID` int(11) NOT NULL,
  `Resource_Name` varchar(50) NOT NULL,
  `Category` varchar(50) NOT NULL,
  `Unit` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `resource`
--

INSERT INTO `resource` (`Resource_ID`, `Resource_Name`, `Category`, `Unit`) VALUES
(401, 'Rice', 'Food', 'Kg'),
(402, 'Bottled Water', 'Water', 'Liter'),
(403, 'Blanket', 'Shelter', 'Piece'),
(404, 'Medical Kit', 'Medical', 'Box'),
(405, 'Tent', 'Shelter', 'Piece'),
(406, 'Baby Food', 'Food', 'Packet'),
(407, 'Life Jacket', 'Safety', 'Piece'),
(408, 'Generator', 'Equipment', 'Unit'),
(409, 'Mosquito Net', 'Health', 'Piece'),
(410, 'Hygiene Kit', 'Sanitation', 'Box');

-- --------------------------------------------------------

--
-- Table structure for table `resource_batch`
--

CREATE TABLE `resource_batch` (
  `Batch_ID` int(11) NOT NULL,
  `Resource_ID` int(11) DEFAULT NULL,
  `Supplier` varchar(50) DEFAULT NULL,
  `Quantity` int(11) NOT NULL,
  `Expiry_Date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `resource_batch`
--

INSERT INTO `resource_batch` (`Batch_ID`, `Resource_ID`, `Supplier`, `Quantity`, `Expiry_Date`) VALUES
(1, 401, 'BRAC Food Program', 500, NULL),
(2, 402, 'Pran-RFL Group', 700, '2028-06-01'),
(3, 403, 'DPHE Bangladesh', 400, NULL),
(4, 404, 'Beximco Pharmaceuticals Limited', 1000, '2028-12-12'),
(5, 405, 'Banladesh Red Crescent', 700, NULL),
(6, 406, 'Saave The Child BD', 800, '2028-06-06'),
(7, 407, 'Bangladesh Coast Guard Supply', 250, NULL),
(8, 410, 'Reneta Limited', 500, '2027-12-31');

-- --------------------------------------------------------

--
-- Table structure for table `resource_distribution`
--

CREATE TABLE `resource_distribution` (
  `Distribution_ID` int(11) NOT NULL,
  `Batch_ID` int(11) NOT NULL,
  `Victim_ID` int(11) NOT NULL,
  `Volunteer_ID` int(11) NOT NULL,
  `Quantity` int(11) NOT NULL,
  `Distribution_Date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `resource_distribution`
--

INSERT INTO `resource_distribution` (`Distribution_ID`, `Batch_ID`, `Victim_ID`, `Volunteer_ID`, `Quantity`, `Distribution_Date`) VALUES
(1, 1, 1, 1, 10, '2026-06-12'),
(2, 2, 2, 2, 5, '2026-06-13'),
(3, 3, 3, 3, 2, '2025-07-06'),
(4, 4, 4, 4, 1, '2026-06-14'),
(5, 5, 5, 5, 3, '2025-04-15');

-- --------------------------------------------------------

--
-- Table structure for table `role`
--

CREATE TABLE `role` (
  `Role_ID` int(11) NOT NULL,
  `Role_Name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `role`
--

INSERT INTO `role` (`Role_ID`, `Role_Name`) VALUES
(1, 'Administrator'),
(2, 'Relief Coordinator'),
(3, 'Volunteer'),
(4, 'Shelter Manager'),
(5, 'Medical Officer');

-- --------------------------------------------------------

--
-- Table structure for table `shelter`
--

CREATE TABLE `shelter` (
  `Shelter_ID` int(11) NOT NULL,
  `Shelter_Name` varchar(50) NOT NULL,
  `Location` varchar(50) NOT NULL,
  `Upazilla` varchar(50) NOT NULL,
  `Capacity` int(11) NOT NULL,
  `Current_Occupacy` int(11) NOT NULL,
  `Contact_Number` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `shelter`
--

INSERT INTO `shelter` (`Shelter_ID`, `Shelter_Name`, `Location`, `Upazilla`, `Capacity`, `Current_Occupacy`, `Contact_Number`) VALUES
(101, 'Hope Shelter', 'Cox\'s Bazar', 'Teknaf', 500, 420, '01711000001'),
(102, 'Safe Haven', 'Khulna', 'Paikgacha', 300, 250, '01711000002'),
(103, 'Unity Shelter', 'Barisal', 'Bakerganj', 450, 400, '01711000003'),
(104, 'Peace Center', 'Sylhet', 'Beanibazar', 350, 280, '01711000004'),
(105, 'Life Care Shelter', 'Rangpur', 'Mithapukur', 250, 180, '01711000005'),
(106, 'Green Valley Shelter', 'Chattogram', 'Sitakunda', 600, 550, '01711000006'),
(107, 'Sunrise Shelter', 'Dhaka', 'Savar', 400, 310, '01711000007'),
(108, 'River View Shelter', 'Rajshahi', 'Godagari', 320, 270, '01711000008'),
(109, 'New Hope Shelter', 'Mymensingh', 'Trishal', 280, 200, '01711000009'),
(110, 'Community Shelter', 'Noakhali', 'Companiganj', 550, 500, '01711000010');

-- --------------------------------------------------------

--
-- Table structure for table `skill`
--

CREATE TABLE `skill` (
  `Skill_ID` int(11) NOT NULL,
  `Skill_Name` varchar(50) NOT NULL,
  `Description` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `skill`
--

INSERT INTO `skill` (`Skill_ID`, `Skill_Name`, `Description`) VALUES
(301, 'First Aid', 'Provides emergency medical assistance.'),
(302, 'Search and Rescue', 'Rescue people from dangerous areas.'),
(303, 'Food Distribution', 'Distribute relief food efficiently.'),
(304, 'Shelter Management', 'Manage shelter operations.'),
(305, 'Water Purification', 'Ensure safe drinking water.'),
(306, 'Logistics', 'Coordinate transportation and supplies.'),
(307, 'Counseling', 'Provide psychological support.'),
(308, 'Emergency Communication', 'Maintain communication systems.'),
(309, 'Fire Fighting', 'Respond to fire emergencies.'),
(310, 'Crowd Management', 'Maintain order during relief operations.');

-- --------------------------------------------------------

--
-- Table structure for table `team_member`
--

CREATE TABLE `team_member` (
  `Team_ID` int(11) NOT NULL,
  `Volunteer_ID` int(11) NOT NULL,
  `Role_In_Team` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `team_member`
--

INSERT INTO `team_member` (`Team_ID`, `Volunteer_ID`, `Role_In_Team`) VALUES
(1, 1, 'Team Leader'),
(1, 2, 'Medical Specialist'),
(1, 3, 'Search Operative'),
(2, 4, 'Coordinator'),
(2, 5, 'Paramedic'),
(3, 6, 'Logistics Officer'),
(3, 7, 'Rescue Diver'),
(4, 8, 'Counselor'),
(4, 9, 'Communications Officer'),
(5, 10, 'Crowd Controller');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `User_ID` int(11) NOT NULL,
  `First_Name` varchar(50) NOT NULL,
  `Last_Name` varchar(50) NOT NULL,
  `Email_Address` varchar(100) NOT NULL,
  `Phone_Number` varchar(20) NOT NULL,
  `Password` varchar(100) NOT NULL,
  `Role_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`User_ID`, `First_Name`, `Last_Name`, `Email_Address`, `Phone_Number`, `Password`, `Role_ID`) VALUES
(1, 'Michael', 'Tanaka', 'michael234@gmail.com', '01819330033', 'MiChael234', 2),
(2, 'Diya', 'Anam', 'diya555@gmail.com', '01667888888', 'asjjendf', 1),
(3, 'Devid', 'Miller', 'devid.miller@gmail.com', '01344567890', 'hijfirjfi', 3),
(4, 'Prapti', 'Ahmed', 'ahmedprapti@gmail.com', '01987654321', '127653', 4),
(5, 'Priom', 'Sharkar', 'priomsharkar23@gmail.com', '01412344563', 'hfuehf', 2),
(6, 'Emma', 'Wilson', 'emma.wilson@gmail.com', '01712345678', 'qwed345', 5),
(7, 'Sarah', 'Thomson', 'sarahthomson45@gmail.com', '01598765432', 'three3', 3),
(8, 'Rubina', 'Akter', 'rubinaakter@gmail.com', '01698126753', 'jhygvd04', 5),
(9, 'Abir', 'Hasan', 'abirhasan@gmail.com', '01810232323', '123456', 3);

-- --------------------------------------------------------

--
-- Table structure for table `victim`
--

CREATE TABLE `victim` (
  `Victim_ID` int(11) NOT NULL,
  `User_ID` int(11) NOT NULL,
  `Shelter_ID` int(11) NOT NULL,
  `Disaster_ID` int(11) NOT NULL,
  `First_Name` varchar(50) NOT NULL,
  `Last_Name` varchar(50) NOT NULL,
  `BDate` date NOT NULL,
  `Gender` varchar(10) DEFAULT NULL,
  `Medical_Status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `victim`
--

INSERT INTO `victim` (`Victim_ID`, `User_ID`, `Shelter_ID`, `Disaster_ID`, `First_Name`, `Last_Name`, `BDate`, `Gender`, `Medical_Status`) VALUES
(1, 3, 104, 202, 'Rahim', 'Uddin', '1992-04-12', 'Male', 'Stable'),
(2, 7, 102, 205, 'Fatema', 'Begum', '1985-09-20', 'Female', 'Asthma - Requires Inhaler'),
(3, 4, 107, 206, 'Jabbar', 'Ali', '1978-11-05', 'Male', 'Smoke Inhalation - Mild'),
(4, 2, 104, 202, 'Salma', 'Khatun', '1995-02-14', 'Female', 'Pregnant - Requires monitoring'),
(5, 5, 108, 204, 'Nipa', 'Akter', '2001-07-30', 'Female', 'Heat Exhaustion - Recovering'),
(6, 8, 106, 203, 'Jamal', 'Hossain', '1980-12-10', 'Male', 'Minor cuts and bruises'),
(7, 1, 107, 206, 'Ayesha', 'Siddika', '2010-05-18', 'Female', 'Stable'),
(8, 6, 108, 204, 'Kamrul', 'Hasan', '1955-03-25', 'Male', 'Severe Dehydration'),
(9, 3, 104, 202, 'Rina', 'Das', '1990-08-14', 'Female', 'Fever and cold'),
(10, 7, 110, 208, 'Sumon', 'Mia', '2015-11-22', 'Male', 'Malnourished'),
(11, 2, 102, 201, 'Nasir', 'Mahmud', '1975-01-30', 'Male', 'Diabetic - Needs Insulin'),
(12, 4, 104, 202, 'Shirin', 'Banu', '1960-06-12', 'Female', 'High blood pressure'),
(13, 5, 106, 203, 'Tariq', 'Islam', '1998-09-05', 'Male', 'Broken arm - Splint applied'),
(14, 1, 108, 204, 'Mina', 'Chowdhury', '1988-12-01', 'Female', 'Stable'),
(15, 8, 107, 206, 'Habib', 'Rahman', '2005-04-17', 'Male', 'Burn injuries - Level 1'),
(16, 1, 107, 211, 'Tiasha', 'Islam', '2026-08-13', NULL, 'Injured');

-- --------------------------------------------------------

--
-- Table structure for table `volunteer`
--

CREATE TABLE `volunteer` (
  `Volunteer_ID` int(11) NOT NULL,
  `User_ID` int(11) NOT NULL,
  `Availability` varchar(100) NOT NULL,
  `Experience` varchar(255) DEFAULT NULL,
  `Registration` date NOT NULL,
  `Skill_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `volunteer`
--

INSERT INTO `volunteer` (`Volunteer_ID`, `User_ID`, `Availability`, `Experience`, `Registration`, `Skill_ID`) VALUES
(1, 3, 'Full-Time', '3 years in disaster response', '2025-04-10', 301),
(2, 7, 'Part-Time', '1 year in community outreach', '2025-05-12', 303),
(3, 3, 'Weekends', '2 years in search and rescue operations', '2025-06-01', 302),
(4, 5, 'Full-Time', '5 years managing emergency shelters', '2025-03-15', 304),
(5, 7, 'Weekdays', 'Certified paramedic with field experience', '2025-07-20', 301),
(6, 1, 'Full-Time', '4 years handling water purification systems', '2025-02-18', 305),
(7, 6, 'Part-Time', 'Logistics coordination for local NGOs', '2025-05-22', 306),
(8, 8, 'Weekends', 'Psychological counseling and support', '2025-06-14', 307),
(9, 3, 'Full-Time', 'Emergency communication equipment operator', '2025-01-30', 308),
(10, 5, 'Part-Time', 'Crowd management and safety control', '2025-04-25', 310);

-- --------------------------------------------------------

--
-- Table structure for table `volunteer_skill`
--

CREATE TABLE `volunteer_skill` (
  `Volunteer_ID` int(11) NOT NULL,
  `Skill_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `volunteer_skill`
--

INSERT INTO `volunteer_skill` (`Volunteer_ID`, `Skill_ID`) VALUES
(1, 301),
(1, 305),
(2, 303),
(3, 302),
(3, 308),
(4, 304),
(5, 301),
(6, 305),
(7, 306),
(8, 307);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `damage_assessment`
--
ALTER TABLE `damage_assessment`
  ADD PRIMARY KEY (`Assessment_ID`),
  ADD KEY `Disaster_ID` (`Disaster_ID`);

--
-- Indexes for table `disaster`
--
ALTER TABLE `disaster`
  ADD PRIMARY KEY (`Disaster_ID`);

--
-- Indexes for table `disaster_area`
--
ALTER TABLE `disaster_area`
  ADD PRIMARY KEY (`Area_ID`),
  ADD KEY `Disaster_ID` (`Disaster_ID`);

--
-- Indexes for table `donation`
--
ALTER TABLE `donation`
  ADD PRIMARY KEY (`Donation_ID`),
  ADD KEY `Donor_ID` (`Donor_ID`),
  ADD KEY `Disaster_ID` (`Disaster_ID`);

--
-- Indexes for table `donor`
--
ALTER TABLE `donor`
  ADD PRIMARY KEY (`Donor_ID`),
  ADD KEY `User_ID` (`User_ID`);

--
-- Indexes for table `emergency_request`
--
ALTER TABLE `emergency_request`
  ADD PRIMARY KEY (`Request_ID`),
  ADD KEY `Victim_ID` (`Victim_ID`);

--
-- Indexes for table `missing_person`
--
ALTER TABLE `missing_person`
  ADD PRIMARY KEY (`Missing_ID`),
  ADD KEY `Disaster_ID` (`Disaster_ID`);

--
-- Indexes for table `rescue_team`
--
ALTER TABLE `rescue_team`
  ADD PRIMARY KEY (`Team_ID`),
  ADD KEY `Leader_ID` (`Leader_ID`);

--
-- Indexes for table `resource`
--
ALTER TABLE `resource`
  ADD PRIMARY KEY (`Resource_ID`);

--
-- Indexes for table `resource_batch`
--
ALTER TABLE `resource_batch`
  ADD PRIMARY KEY (`Batch_ID`),
  ADD KEY `Resource_ID` (`Resource_ID`);

--
-- Indexes for table `resource_distribution`
--
ALTER TABLE `resource_distribution`
  ADD PRIMARY KEY (`Distribution_ID`),
  ADD KEY `Batch_ID` (`Batch_ID`),
  ADD KEY `Victim_ID` (`Victim_ID`),
  ADD KEY `Volunteer_ID` (`Volunteer_ID`);

--
-- Indexes for table `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`Role_ID`);

--
-- Indexes for table `shelter`
--
ALTER TABLE `shelter`
  ADD PRIMARY KEY (`Shelter_ID`);

--
-- Indexes for table `skill`
--
ALTER TABLE `skill`
  ADD PRIMARY KEY (`Skill_ID`);

--
-- Indexes for table `team_member`
--
ALTER TABLE `team_member`
  ADD KEY `Team_ID` (`Team_ID`),
  ADD KEY `Volunteer_ID` (`Volunteer_ID`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`User_ID`),
  ADD KEY `Role_ID` (`Role_ID`);

--
-- Indexes for table `victim`
--
ALTER TABLE `victim`
  ADD PRIMARY KEY (`Victim_ID`),
  ADD KEY `User_ID` (`User_ID`),
  ADD KEY `Shelter_ID` (`Shelter_ID`),
  ADD KEY `Disaster_ID` (`Disaster_ID`);

--
-- Indexes for table `volunteer`
--
ALTER TABLE `volunteer`
  ADD PRIMARY KEY (`Volunteer_ID`),
  ADD KEY `User_ID` (`User_ID`),
  ADD KEY `Skill_ID` (`Skill_ID`);

--
-- Indexes for table `volunteer_skill`
--
ALTER TABLE `volunteer_skill`
  ADD KEY `Volunteer_ID` (`Volunteer_ID`),
  ADD KEY `Skill_ID` (`Skill_ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `damage_assessment`
--
ALTER TABLE `damage_assessment`
  MODIFY `Assessment_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `disaster`
--
ALTER TABLE `disaster`
  MODIFY `Disaster_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=212;

--
-- AUTO_INCREMENT for table `donation`
--
ALTER TABLE `donation`
  MODIFY `Donation_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `donor`
--
ALTER TABLE `donor`
  MODIFY `Donor_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `emergency_request`
--
ALTER TABLE `emergency_request`
  MODIFY `Request_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `missing_person`
--
ALTER TABLE `missing_person`
  MODIFY `Missing_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `rescue_team`
--
ALTER TABLE `rescue_team`
  MODIFY `Team_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `resource_batch`
--
ALTER TABLE `resource_batch`
  MODIFY `Batch_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `User_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `victim`
--
ALTER TABLE `victim`
  MODIFY `Victim_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `volunteer`
--
ALTER TABLE `volunteer`
  MODIFY `Volunteer_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `damage_assessment`
--
ALTER TABLE `damage_assessment`
  ADD CONSTRAINT `damage_assessment_ibfk_1` FOREIGN KEY (`Disaster_ID`) REFERENCES `disaster` (`Disaster_ID`);

--
-- Constraints for table `disaster_area`
--
ALTER TABLE `disaster_area`
  ADD CONSTRAINT `disaster_area_ibfk_1` FOREIGN KEY (`Disaster_ID`) REFERENCES `disaster` (`Disaster_ID`);

--
-- Constraints for table `donation`
--
ALTER TABLE `donation`
  ADD CONSTRAINT `donation_ibfk_1` FOREIGN KEY (`Donor_ID`) REFERENCES `donor` (`Donor_ID`),
  ADD CONSTRAINT `donation_ibfk_2` FOREIGN KEY (`Disaster_ID`) REFERENCES `disaster` (`Disaster_ID`);

--
-- Constraints for table `donor`
--
ALTER TABLE `donor`
  ADD CONSTRAINT `donor_ibfk_1` FOREIGN KEY (`User_ID`) REFERENCES `user` (`User_ID`);

--
-- Constraints for table `emergency_request`
--
ALTER TABLE `emergency_request`
  ADD CONSTRAINT `emergency_request_ibfk_1` FOREIGN KEY (`Victim_ID`) REFERENCES `victim` (`Victim_ID`);

--
-- Constraints for table `missing_person`
--
ALTER TABLE `missing_person`
  ADD CONSTRAINT `missing_person_ibfk_1` FOREIGN KEY (`Disaster_ID`) REFERENCES `disaster` (`Disaster_ID`);

--
-- Constraints for table `rescue_team`
--
ALTER TABLE `rescue_team`
  ADD CONSTRAINT `rescue_team_ibfk_1` FOREIGN KEY (`Leader_ID`) REFERENCES `volunteer` (`Volunteer_ID`);

--
-- Constraints for table `resource_batch`
--
ALTER TABLE `resource_batch`
  ADD CONSTRAINT `resource_batch_ibfk_1` FOREIGN KEY (`Resource_ID`) REFERENCES `resource` (`Resource_ID`);

--
-- Constraints for table `resource_distribution`
--
ALTER TABLE `resource_distribution`
  ADD CONSTRAINT `resource_distribution_ibfk_1` FOREIGN KEY (`Batch_ID`) REFERENCES `resource_batch` (`Batch_ID`),
  ADD CONSTRAINT `resource_distribution_ibfk_2` FOREIGN KEY (`Victim_ID`) REFERENCES `victim` (`Victim_ID`),
  ADD CONSTRAINT `resource_distribution_ibfk_3` FOREIGN KEY (`Volunteer_ID`) REFERENCES `volunteer` (`Volunteer_ID`);

--
-- Constraints for table `team_member`
--
ALTER TABLE `team_member`
  ADD CONSTRAINT `team_member_ibfk_1` FOREIGN KEY (`Team_ID`) REFERENCES `rescue_team` (`Team_ID`),
  ADD CONSTRAINT `team_member_ibfk_2` FOREIGN KEY (`Volunteer_ID`) REFERENCES `volunteer` (`Volunteer_ID`);

--
-- Constraints for table `user`
--
ALTER TABLE `user`
  ADD CONSTRAINT `user_ibfk_1` FOREIGN KEY (`Role_ID`) REFERENCES `role` (`Role_ID`);

--
-- Constraints for table `victim`
--
ALTER TABLE `victim`
  ADD CONSTRAINT `victim_ibfk_1` FOREIGN KEY (`User_ID`) REFERENCES `user` (`User_ID`),
  ADD CONSTRAINT `victim_ibfk_2` FOREIGN KEY (`Shelter_ID`) REFERENCES `shelter` (`Shelter_ID`),
  ADD CONSTRAINT `victim_ibfk_3` FOREIGN KEY (`Disaster_ID`) REFERENCES `disaster` (`Disaster_ID`);

--
-- Constraints for table `volunteer`
--
ALTER TABLE `volunteer`
  ADD CONSTRAINT `volunteer_ibfk_1` FOREIGN KEY (`User_ID`) REFERENCES `user` (`User_ID`),
  ADD CONSTRAINT `volunteer_ibfk_2` FOREIGN KEY (`Skill_ID`) REFERENCES `skill` (`Skill_ID`);

--
-- Constraints for table `volunteer_skill`
--
ALTER TABLE `volunteer_skill`
  ADD CONSTRAINT `volunteer_skill_ibfk_1` FOREIGN KEY (`Volunteer_ID`) REFERENCES `volunteer` (`Volunteer_ID`),
  ADD CONSTRAINT `volunteer_skill_ibfk_2` FOREIGN KEY (`Skill_ID`) REFERENCES `skill` (`Skill_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
