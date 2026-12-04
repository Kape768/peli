
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";





--Kysymys taulu





CREATE TABLE `kysymykset` (
  `kysymys_id` int NOT NULL,
  `kysymys` varchar(250) NOT NULL,
  `vastaus` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



--primary key kysymys_id

ALTER TABLE `kysymykset`
  ADD PRIMARY KEY (`kysymys_id`);