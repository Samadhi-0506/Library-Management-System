-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 21, 2024 at 08:56 PM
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
-- Database: `librarymanagement`
--

-- --------------------------------------------------------

--
-- Table structure for table `author`
--

CREATE TABLE `author` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `author`
--

INSERT INTO `author` (`id`, `name`, `address`) VALUES
(1, 'Kathy Sierra', 'Kathy.Sierra@gmail.com'),
(2, 'Robert C. Martin ', 'Robertcmartin@gmail.com'),
(3, 'Thomas H. Cormen', 'thomas@gmail.com'),
(4, 'Andrew S. Tanenbaum', 'Andrew@gmail.com'),
(5, 'Kenneth H. Rosen', 'kenneth.hrosen@gmail.com'),
(6, 'Jeffrey D. Ullman ', 'jeffrey@gmail.com'),
(7, 'David A. Patterson', 'davidpatterson@gmail.com'),
(8, 'James F. Kurose', 'kurosea@networking.com'),
(9, 'Behrouz A. Forouzan', 'forouzanb@dcn.com'),
(10, 'Martin Kleppmann', 'kleppmannm@dataapps.com'),
(11, 'Abraham Silberschatz', 'silberschatza@osconcepts.com'),
(12, 'Andrew Hunt', 'hunta@pragprog.com'),
(13, 'Thomas H. Cormen', 'cormet@algorithms.com'),
(14, 'Robert C. Martin', 'martinr@cleancode.com'),
(15, 'Stuart Russell', 'russells@aiapproach.com'),
(16, 'Peter Norvig', 'norvigp@aiapproach.com'),
(17, 'Frederick P. Brooks', 'brooksf@mythicalman.com'),
(18, 'Steve McConnell', 'mcconnells@codecomplete.com'),
(19, 'Kathy Sierra', 'sierraj@headfirst.com'),
(20, 'Donald E. Knuth', 'knuthd@tacp.com'),
(21, 'Eric Matthes', 'matthese@pycourse.com'),
(22, 'Kyle Simpson', 'simpsonk@ydkjs.com'),
(23, 'Mike Cohn', 'cohnm@agileplanning.com'),
(24, 'Harold Abelson', 'abelsonh@sicp.com'),
(25, 'Joshua Bloch', 'blochj@effectivejava.com'),
(26, 'Abraham Silberschatz', 'silberschatza@dbconcepts.com'),
(27, 'Gene Kim', 'kimg@phoenixproject.com'),
(28, 'Kevin Behr', 'behrk@phoenixproject.com'),
(29, 'George Spafford', 'spaffordg@phoenixproject.com'),
(30, 'Gerald Jay Sussman', 'sussmang@sicp.com');

-- --------------------------------------------------------

--
-- Table structure for table `book`
--

CREATE TABLE `book` (
  `id` int(11) NOT NULL,
  `bname` varchar(255) NOT NULL,
  `category` int(11) NOT NULL,
  `author` int(11) NOT NULL,
  `pages` int(11) NOT NULL,
  `edition` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `book`
--

INSERT INTO `book` (`id`, `bname`, `category`, `author`, `pages`, `edition`) VALUES
(1, 'Head First Java', 2, 4, 200, 3),
(2, 'Clean Code', 1, 2, 150, 1),
(3, 'Introduction to Algorithms', 1, 3, 300, 3),
(4, 'Computer Networks', 1, 1, 500, 7),
(5, 'Python Crash Course', 1, 14, 600, 3),
(6, 'Design Patterns', 2, 5, 240, 5),
(7, 'Discrete Mathematics and Its Applications', 4, 12, 200, 1),
(8, 'Automata, Languages, and Machines', 6, 25, 100, 4),
(9, 'Computer Organization and Design', 7, 23, 85, 4),
(10, 'Code Complete', 1, 1, 960, 2),
(11, 'The Art of Computer Programming', 1, 21, 3168, 1),
(12, 'Python Crash Course', 1, 21, 544, 2),
(13, 'The Phoenix Project', 4, 27, 432, 1),
(14, 'Database System Concepts', 6, 26, 1376, 6),
(15, 'The Clean Coder', 5, 14, 256, 1),
(16, 'Effective Java', 1, 25, 416, 3),
(17, 'Structure and Interpretation of Computer Programs', 7, 24, 657, 2),
(18, 'Agile Estimating and Planning', 6, 23, 368, 1),
(19, 'You Don\'t Know JS: Scope & Closures', 1, 22, 98, 1),
(20, 'Python Crash Course', 1, 21, 544, 2),
(21, 'The Mythical Man-Month: Essays on Software Engineering', 5, 17, 322, 2),
(22, 'Artificial Intelligence: A Modern Approach', 4, 15, 1152, 4),
(23, 'Clean Code: A Handbook of Agile Software Craftsmanship', 7, 14, 464, 1),
(24, 'Introduction to Algorithms', 6, 13, 1312, 3),
(25, 'The Pragmatic Programmer', 4, 12, 352, 2),
(42, 'Designing Data-Intensive Applications', 8, 10, 616, 1),
(43, 'Data Communications and Networking', 5, 9, 1264, 5);

-- --------------------------------------------------------

--
-- Table structure for table `Category`
--

CREATE TABLE `Category` (
  `id` int(11) NOT NULL,
  `catname` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Category`
--

INSERT INTO `Category` (`id`, `catname`, `status`) VALUES
(1, 'Programming and Software Development ', 'Active'),
(2, 'Computer Science and Theory ', 'Active'),
(3, 'Data Science and Analytics', 'Active'),
(4, 'IT and Business', 'Active'),
(5, 'Networking and Cybersecurity', 'Active'),
(6, 'Database and Storage', 'Active'),
(7, 'Operating Systems and Hardware', 'Active'),
(8, 'Web and Mobile Technologies ', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `dvd`
--

CREATE TABLE `dvd` (
  `id` int(11) NOT NULL,
  `dtitle` varchar(255) NOT NULL,
  `category` int(11) NOT NULL,
  `duration` varchar(255) NOT NULL,
  `direction` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dvd`
--

INSERT INTO `dvd` (`id`, `dtitle`, `category`, `duration`, `direction`) VALUES
(1, 'The Social Network', 1, '2h 0m', '2h 0m'),
(2, 'Networking Basics', 4, '2 hours', 'John Smith'),
(3, 'Python for Beginners', 1, '1.5 hours', 'Jane Doe'),
(4, 'Cybersecurity 101	', 5, '2 hours', 'Alice Brown'),
(5, 'Web Dev Essentials', 7, '3 hours', 'Mark Johnson'),
(6, 'AWS Fundamentals', 3, '2.5 hours', 'Mike Carter'),
(7, 'Machine Learning Basics', 3, '4 hours', 'Sarah Lee'),
(8, 'JavaScript Advanced Concepts	', 1, '3 hours', 'Eric White'),
(9, 'SQL and Data Management	', 6, '2 hours', 'David Green'),
(10, 'Ethical Hacking Essentials', 5, '2.5 hours', 'Nina Patel'),
(11, 'Cisco Router Configurations', 5, '3 hours', 'James Anderson'),
(12, 'Agile Methodologies', 8, '2 hours', 'Karen Wilson'),
(13, 'Android App Development', 6, '3.5 hours', 'Peter Thompson'),
(14, 'Microsoft Azure Basics', 2, '2 hours', 'Lisa Brown'),
(15, 'Continuous Integration & Delivery', 1, '2.5 hours', 'Chris Davis'),
(16, 'AI and Deep Learning', 8, '3 hours', 'Robert Clark'),
(17, 'Blockchain Essentials', 2, '2 hours	', 'Emily Harris'),
(18, 'Advanced Penetration Testing', 5, '3 hours', 'Matthew Edwards'),
(19, 'VLAN Configuration Basics', 5, '2 hours', 'Oliver Scott'),
(20, 'C++ for Beginners', 1, '1.5 hours', 'Brandon Reed'),
(21, 'Scrum Master Essentials', 1, '2 hours', 'Donna Mitchell'),
(22, 'Server Management Basics', 4, '2.5 hours', 'Daniel Lee'),
(23, 'Data Analysis with Python', 3, '3 hours', 'Samuel Turner'),
(24, 'PHP and MySQL for Web Dev', 1, '2.5 hours', 'Fiona Russell'),
(25, 'Network Security Fundamentals', 5, '2 hours', 'Gavin Parker');

-- --------------------------------------------------------

--
-- Table structure for table `issuedvd`
--

CREATE TABLE `issuedvd` (
  `id` int(11) NOT NULL,
  `memberid` int(11) NOT NULL,
  `dvdid` int(11) NOT NULL,
  `issuedate` date NOT NULL,
  `returndate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `issuedvd`
--

INSERT INTO `issuedvd` (`id`, `memberid`, `dvdid`, `issuedate`, `returndate`) VALUES
(1, 2, 8, '2024-09-18', '2024-09-20'),
(2, 6, 8, '2024-09-15', '2024-09-20'),
(3, 26, 21, '2024-09-17', '2024-09-20'),
(4, 12, 33, '2024-09-09', '2024-09-25'),
(5, 16, 1, '2024-09-02', '2024-09-16');

-- --------------------------------------------------------

--
-- Table structure for table `lendbook`
--

CREATE TABLE `lendbook` (
  `id` int(11) NOT NULL,
  `memberid` int(11) NOT NULL,
  `bookid` int(11) NOT NULL,
  `issuedate` date NOT NULL,
  `returndate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lendbook`
--

INSERT INTO `lendbook` (`id`, `memberid`, `bookid`, `issuedate`, `returndate`) VALUES
(1, 5, 15, '2024-09-18', '2024-09-19'),
(2, 1, 13, '2024-09-18', '2024-09-25'),
(4, 1, 12, '2024-09-18', '2024-09-20'),
(6, 3, 13, '2024-09-09', '2024-09-15'),
(7, 4, 14, '2024-09-18', '2024-09-19'),
(8, 1, 1, '2024-09-17', '2024-09-20'),
(9, 7, 20, '2024-09-18', '2024-09-27'),
(10, 20, 20, '2024-09-17', '2024-09-29'),
(11, 16, 1, '2024-09-26', '2024-09-20'),
(12, 14, 1, '2024-09-18', '2024-10-01'),
(13, 20, 25, '2024-09-18', '2024-10-02'),
(14, 21, 25, '2024-09-11', '2024-10-01');

-- --------------------------------------------------------

--
-- Table structure for table `member`
--

CREATE TABLE `member` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `phone` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `member`
--

INSERT INTO `member` (`id`, `name`, `address`, `phone`) VALUES
(1, 'Nimal Perera', 'n.perera@gmail.com', 762345678),
(2, 'Sanduni Silva', 's.silva@gmail.com', 769876543),
(3, 'Chamika Jayawardena', 'c.jayawardana@gmail.com', 712345677),
(4, 'Harsha Senanayake', 'h.senanayake@gmail.com', 755678901),
(5, 'Iresha Abeysekara', 'ishera@gmail.com', 776543210),
(6, 'Kusal Rajapakse', 'kusaraja@gmail.com', 714567890),
(7, 'Dilini Wickramasinghe', 'd.wickramasinghe@gmail.com', 756789098),
(8, 'Upuli Gamage', 'upuligamage@gmail.com', 728906745),
(9, 'Thilini Dias', 'thilini@gmail.com', 765678908),
(10, 'Mahesh Wijesinghe', 'mashesh@gmail.com', 775672345),
(11, 'Kumari Ranatunga', 'kumari@gmail.com', 775678890),
(12, 'Asela De Silva', 'asela@gmail.com', 785645567),
(13, 'Himali Dissanayake', 'himalidissanayake@gmail.com', 785678908),
(14, 'Nuwan Peiris', 'nuwanpeiris@gmail.com', 751243567),
(15, 'Malithi Herath', 'malithi@gmail.com', 718905643),
(16, 'Pradeep Samarasingha', 'pradeep@gmail.com', 714567789),
(17, 'Shanika Bandara', 'shanika@gmail.com', 785678345),
(18, 'Lakmal Karunaratne', 'lakmal@gmail.com', 771225366),
(19, 'Dinesh Wickramarathne', 'dinesh@gamil.com', 713647567),
(20, 'Wasanthi Ekanayake', 'wasanthiekanayake@gmail.com', 756782372),
(21, 'Nishan De Silva', 'nishandesilva@gmail.com', 71293765),
(22, 'Naduni Rathnayaka', 'nadunirathnayake@gmail.com', 742634678),
(23, 'Indika Jayasekara', 'indikajayasekara@gmail.com', 764567876),
(24, 'Nalaka Frenando', 'nalakafrenando@gmail.com', 774758679),
(25, 'Kavinda Perera', 'kavindaperera@gmail.com', 789867890),
(26, 'Dinuka Rathnayake', 'dinukarathnayake@gmail.com', 765678798),
(27, 'Chamika Silva', 'chamikasilva@gamail.com', 712367890),
(28, 'Tharindi Jyasingha', 'tharindi@gmail.com', 764567890),
(29, 'Roshi Perera ', 'roshiperera@gmail.com', 786789098),
(30, 'Chamari Kariyawasam', 'chamarikariyawasam@gmail.com', 763879567);

-- --------------------------------------------------------

--
-- Table structure for table `returnbook`
--

CREATE TABLE `returnbook` (
  `id` int(11) NOT NULL,
  `mid` int(11) NOT NULL,
  `mname` varchar(255) NOT NULL,
  `bname` varchar(255) NOT NULL,
  `returndate` varchar(255) NOT NULL,
  `elp` int(11) NOT NULL,
  `fine` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `returnbook`
--

INSERT INTO `returnbook` (`id`, `mid`, `mname`, `bname`, `returndate`, `elp`, `fine`) VALUES
(7, 20, 'Malithi Herath', 'Computer Networks', '2024-09-29', 0, 0),
(8, 4, 'Harsha Senanayake', 'Database System Concepts', '2024-09-19', 0, 0),
(9, 21, 'Nishan De Silva', 'The Pragmatic Programmer', '2024-10-01', 0, 0),
(10, 21, 'Nishan De Silva', 'The Pragmatic Programmer', '2024-10-01', 0, 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `author`
--
ALTER TABLE `author`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `book`
--
ALTER TABLE `book`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `Category`
--
ALTER TABLE `Category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dvd`
--
ALTER TABLE `dvd`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `issuedvd`
--
ALTER TABLE `issuedvd`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `lendbook`
--
ALTER TABLE `lendbook`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `member`
--
ALTER TABLE `member`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `returnbook`
--
ALTER TABLE `returnbook`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `author`
--
ALTER TABLE `author`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `book`
--
ALTER TABLE `book`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `Category`
--
ALTER TABLE `Category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `dvd`
--
ALTER TABLE `dvd`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `issuedvd`
--
ALTER TABLE `issuedvd`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `lendbook`
--
ALTER TABLE `lendbook`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `member`
--
ALTER TABLE `member`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `returnbook`
--
ALTER TABLE `returnbook`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
