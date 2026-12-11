
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";





CREATE TABLE IF NOT EXISTS `kysymykset` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `ottelu_nro` INT UNSIGNED NOT NULL DEFAULT 142,
  `jarjestys` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  `prompt` VARCHAR(255) NOT NULL,
  `placeholder` VARCHAR(120) NOT NULL DEFAULT 'Type your answer and press Enter...',
  `aktiivinen` TINYINT(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `vastaukset` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `kysymys_id` INT UNSIGNED NOT NULL,
  `text` VARCHAR(120) NOT NULL,
  `aliases` TEXT NOT NULL,
  `points` SMALLINT UNSIGNED NOT NULL,
  `rarity_label` VARCHAR(40) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_vastaukset_kysymys`
    FOREIGN KEY (`kysymys_id`) REFERENCES `kysymykset` (`id`)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `kysymykset` (`id`, `ottelu_nro`, `jarjestys`, `prompt`, `placeholder`, `aktiivinen`) VALUES (2,142,2,'Name a footballer who played for the Spanish men\'s national team in the 2026 World Cup.','Type a player name...',1);
INSERT INTO `kysymykset` (`id`, `ottelu_nro`, `jarjestys`, `prompt`, `placeholder`, `aktiivinen`) VALUES (3,142,3,'Name a country that has hosted the men\'s FIFA World Cup.','Type a country name...',1);
INSERT INTO `kysymykset` (`id`, `ottelu_nro`, `jarjestys`, `prompt`, `placeholder`, `aktiivinen`) VALUES (4,142,4,'Name a club that has reached the UEFA Champions League semi-finals.','Type a club name...',1);
INSERT INTO `kysymykset` (`id`, `ottelu_nro`, `jarjestys`, `prompt`, `placeholder`, `aktiivinen`) VALUES (5,142,5,'Name something you can see in a football stadion','Type an answer...',1);
INSERT INTO `kysymykset` (`id`, `ottelu_nro`, `jarjestys`, `prompt`, `placeholder`, `aktiivinen`) VALUES (7,142,7,'Name a Ballon d\'Or winner','Type a player name...',1);

INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11591,2,'David Raya','Raya',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11592,2,'Joan García','Joan Garcia',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11593,2,'Unai Simón','Unai Simon, Simon',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11594,2,'Marc Pubill','Pubill',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11595,2,'Alejandro Grimaldo','Grimaldo',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11596,2,'Eric García','Eric Garcia',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11597,2,'Marcos Llorente','Llorente',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11598,2,'Pedro Porro','Porro',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11599,2,'Aymeric Laporte','Laporte',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11600,2,'Pau Cubarsí','Pau Cubarsi',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11601,2,'Marc Cucurella','Cucurella',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11602,2,'Mikel Merino','Merino',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11603,2,'Fabián Ruiz','Fabian Ruiz',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11604,2,'Gavi','Pablo Páez, Pablo Paez',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11605,2,'Álex Baena','Alex Baena',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11606,2,'Rodri','Rodrigo Hernández, Rodrigo Hernandez',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11607,2,'Martín Zubimendi','Martin Zubimendi, Zubimendi',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11608,2,'Pedri','Pedro González, Pedro Gonzalez',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11609,2,'Ferran Torres','Ferran',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11610,2,'Dani Olmo','Olmo',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11611,2,'Yeremy Pino','Yeremy',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11612,2,'Nico Williams','Williams',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11613,2,'Lamine Yamal','Yamal',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11614,2,'Mikel Oyarzabal','Oyarzabal',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11615,2,'Víctor Muñoz','Victor Munoz',100,'FOOTBILLION');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11616,2,'Borja Iglesias','Borja',10,'TAP-IN');

INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11653,3,'Argentina','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11654,3,'Brazil','Brasilia, Brasil',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11655,3,'Chile','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11656,3,'England','United Kingdom, Great Britain',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11657,3,'Spain','España',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11658,3,'South Africa','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11659,3,'South Korea','Korea Republic',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11660,3,'Italy','Italia',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11661,3,'Japan','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11662,3,'Canada','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11663,3,'Mexico','México',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11664,3,'Qatar','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11665,3,'France','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11666,3,'Sweden','Sverige',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11667,3,'Germany','Deutschland, West Germany',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11668,3,'Switzerland','Swiss Confederation',100,'FOOTBILLION');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11669,3,'Uruguay','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11670,3,'Russia','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11671,3,'United States','USA, United States of America',10,'TAP-IN');

INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11672,4,'1. FC Köln','FC Cologne',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11673,4,'AC Milan','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11674,4,'Ajax','AFC Ajax',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11675,4,'Anderlecht','RSC Anderlecht',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11676,4,'Arsenal','Arsenal FC',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11677,4,'AS Monaco','Monaco',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11678,4,'AS Roma','Roma',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11679,4,'AS Saint-Étienne','AS Saint-Etienne, Saint Etienne',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11680,4,'Aston Villa','Villa',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11681,4,'Atlético Madrid','Atletico Madrid',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11682,4,'Austria Wien','Austria Vienna',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11683,4,'Bayer Leverkusen','Leverkusen',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11684,4,'Bayern München','Bayern Munich, Bayern Munchen',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11685,4,'Benfica','SL Benfica',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11686,4,'Bordeaux','FC Girondins de Bordeaux',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11687,4,'Borussia Dortmund','Dortmund',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11688,4,'Borussia Mönchengladbach','Borussia Monchengladbach, Gladbach',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11689,4,'Celtic','Celtic FC',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11690,4,'Chelsea','Chelsea FC',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11691,4,'Club Brugge','Club Brugge KV',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11692,4,'CSKA Sofia','CSKA Sofia FC',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11693,4,'Deportivo La Coruña','Deportivo La Coruna, Deportivo',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11694,4,'Derby County','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11695,4,'Dinamo Bukarest','Dinamo București, Dinamo Bucharest',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11696,4,'Dukla Praha','Dukla Prague',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11697,4,'Dundee FC','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11698,4,'Dundee United','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11699,4,'Dynamo Kiova','Dynamo Kyiv, Dynamo Kiev',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11700,4,'Eintracht Frankfurt','Frankfurt',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11701,4,'ETO Győr','ETO Gyor',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11702,4,'FC Barcelona','Barcelona, Barça',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11703,4,'FC Nantes','Nantes',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11704,4,'FC Porto','Porto',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11705,4,'FC Zürich','FC Zurich, Zurich',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11706,4,'Feyenoord','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11707,4,'Fiorentina','ACF Fiorentina',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11708,4,'Galatasaray','Galatasaray SK',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11709,4,'Hamburger SV','Hamburg',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11710,4,'Hibernian','Hibs',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11711,4,'IFK Göteborg','IFK Goteborg',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11712,4,'Inter Milan','Inter',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11713,4,'Juventus','Juve',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11714,4,'Leeds United','Leeds',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11715,4,'Legia Varsova','Legia Warsaw',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11716,4,'Liverpool','Liverpool FC',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11717,4,'Malmö FF','Malmo FF',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11718,4,'Manchester City','Man City',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11719,4,'Manchester United','Man United, Man Utd',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11720,4,'Nottingham Forest','Forest',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11721,4,'Olympique Lyon','Olympique Lyonnais, Lyon',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11722,4,'Olympique Marseille','Olympique de Marseille, Marseille',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11723,4,'Panathinaikos','Panathinaikos FC',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11724,4,'Paris Saint-Germain','PSG, Paris SG',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11725,4,'Partizan Belgrad','Partizan Belgrade',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11726,4,'PSV Eindhoven','PSV',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11727,4,'Punainen tähti (Crvena zvezda)','Crvena zvezda, Red Star Belgrade',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11728,4,'Rangers','Rangers FC',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11729,4,'Rapid Wien','Rapid Vienna',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11730,4,'RB Leipzig','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11731,4,'Real Madrid','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11732,4,'Real Sociedad','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11733,4,'Sampdoria','UC Sampdoria',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11734,4,'Schalke 04','Schalke',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11735,4,'Spartak Moskova','Spartak Moscow',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11736,4,'Spartak Trnava','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11737,4,'Stade de Reims','Reims',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11738,4,'Standard Liège','Standard Liege',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11739,4,'Steaua Bukarest','Steaua Bucharest',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11740,4,'Tottenham Hotspur','Tottenham, Spurs',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11741,4,'Újpest','Ujpest',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11742,4,'Valencia','Valencia CF',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11743,4,'Vasas SC','',100,'FOOTBILLION');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11744,4,'Villarreal','Villarreal CF',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11745,4,'Widzew Łódź','Widzew Lodz',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11746,4,'Young Boys','BSC Young Boys',10,'TAP-IN');

INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11747,5,'Goalpost','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11748,5,'Goal net','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11749,5,'Football','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11750,5,'Players','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11751,5,'Goalkeeper','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11752,5,'Referee','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11753,5,'Assistant referee','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11754,5,'Grass','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11755,5,'Pitch lines','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11756,5,'Corner flag','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11757,5,'Dugout','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11758,5,'Bench','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11759,5,'LED advertising board','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11760,5,'Spectators','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11761,5,'Fans','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11762,5,'Jersey','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11763,5,'Scarf','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11764,5,'Flag','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11765,5,'Banner','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11766,5,'Tifo','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11767,5,'Steward','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11768,5,'Police officer','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11769,5,'Drum','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11770,5,'Megaphone','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11771,5,'Scoreboard','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11772,5,'Giant screen','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11773,5,'Floodlight','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11774,5,'Concession stand','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11775,5,'Fan shop','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11776,5,'VIP box','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11777,5,'Press box','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11778,5,'Cameraman','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11779,5,'TV camera','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11780,5,'Stadium seat','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11781,5,'Player tunnel','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11782,5,'Locker room','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11783,5,'Stretcher','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11784,5,'Water bottle','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11785,5,'Goalkeeper gloves','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11786,5,'Shin guards','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11787,5,'Football boots','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11788,5,'Red card','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11789,5,'Yellow card','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11790,5,'Whistle','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11791,5,'Substitution board','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11792,5,'VAR monitor','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11793,5,'Safety net','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11794,5,'Ticket booth','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11795,5,'Restroom','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11796,5,'First aid station','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11797,5,'Mascot','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11798,5,'Ball boy','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11799,5,'Coach','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11800,5,'Emergency exit','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11801,5,'Loudspeaker','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11802,5,'Queue','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11803,5,'Burger','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11804,5,'Hot dog','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11805,5,'Coffee cup','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11806,5,'Beer cup','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11807,5,'Trash can','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11808,5,'Fence','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11809,5,'Gate','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11810,5,'Stairs','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11811,5,'Stadium roof','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11812,5,'Handrail','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11813,5,'Flagpole','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11814,5,'Ticket','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11815,5,'Season ticket','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11816,5,'Trophy','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11817,5,'Press backdrop','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11818,5,'Photographer','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11819,5,'Bib','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11820,5,'Training cone','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11821,5,'Lawn mower','',100,'FOOTBILLION');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11822,5,'Sprinkler','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11823,5,'Medical bag','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11824,5,'Cold spray','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11825,5,'Athletic tape','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11826,5,'Metal detector','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11827,5,'Parking lot','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11828,5,'Team bus','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11829,5,'Directional sign','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11830,5,'Ticket scanner','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11831,5,'Turnstile','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11832,5,'Wheelchair','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11833,5,'Security camera','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11834,5,'Fire extinguisher','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11835,5,'Defibrillator','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11836,5,'Match program','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11837,5,'Microphone','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11838,5,'Cables','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11839,5,'Generator','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11840,5,'Concrete pillar','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11841,5,'Steel beam','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11842,5,'Sofa','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11843,5,'Table','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11844,5,'Chair','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11845,5,'Television','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11846,5,'Ketchup packet','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11847,5,'Mustard packet','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11848,5,'French fries','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11849,5,'Popcorn box','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11850,5,'Nachos','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11851,5,'Soda bottle','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11852,5,'Plastic cup','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11853,5,'Napkin','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11854,5,'Drinking straw','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11855,5,'Cash register','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11856,5,'Payment terminal','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11857,5,'Receipt','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11858,5,'Price list','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11859,5,'Recycling bin','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11860,5,'Mop','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11861,5,'Bucket','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11862,5,'Broom','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11863,5,'Soap dispenser','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11864,5,'Paper towel','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11865,5,'Mirror','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11866,5,'Faucet','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11867,5,'Sink','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11868,5,'Toilet paper','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11869,5,'Door','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11870,5,'Window','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11871,5,'Air conditioner','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11872,5,'Clock','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11873,5,'Goal-line camera','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11874,5,'Solar panel','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11875,5,'Power outlet','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11876,5,'Extension cord','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11877,5,'Sand','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11878,5,'Rubber crumb','',10,'TAP-IN');

INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11942,7,'Flórián Albert','Florian Albert',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11943,7,'Roberto Baggio','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11944,7,'Franz Beckenbauer','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11945,7,'Igor Belanov','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11946,7,'Karim Benzema','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11947,7,'George Best','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11948,7,'Oleg Blokhin','',100,'FOOTBILLION');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11949,7,'Fabio Cannavaro','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11950,7,'Bobby Charlton','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11951,7,'Johan Cruyff','Johan Cruijff',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11952,7,'Ousmane Dembélé','Ousmane Dembele',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11953,7,'Alfredo Di Stéfano','Alfredo Di Stefano',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11954,7,'Eusébio','Eusebio',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11955,7,'Luis Figo','Luís Figo',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11956,7,'Ruud Gullit','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11957,7,'Kaká','Kaka',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11958,7,'Harry Kane','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11959,7,'Kevin Keegan','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11960,7,'Raymond Kopa','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11961,7,'Denis Law','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11962,7,'Josef Masopust','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11963,7,'Lothar Matthäus','Lothar Matthaus',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11964,7,'Stanley Matthews','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11965,7,'Lionel Messi','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11966,7,'Luka Modrić','Luka Modric',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11967,7,'Gerd Müller','Gerd Muller',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11968,7,'Pavel Nedvěd','Pavel Nedved',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11969,7,'Michael Owen','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11970,7,'Jean-Pierre Papin','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11971,7,'Michel Platini','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11972,7,'Gianni Rivera','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11973,7,'Rivaldo','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11974,7,'Rodri','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11975,7,'Ronaldinho','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11976,7,'Cristiano Ronaldo','Cristiano Ronaldo, CR7',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11977,7,'Ronaldo Nazário','Ronaldo Nazario, Ronaldo Luís Nazário de Lima, R9',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11978,7,'Paolo Rossi','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11979,7,'Karl-Heinz Rummenigge','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11980,7,'Matthias Sammer','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11981,7,'Andriy Shevchenko','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11982,7,'Allan Simonsen','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11983,7,'Omar Sívori','Omar Sivori',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11984,7,'Hristo Stoichkov','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11985,7,'Luis Suárez','Luis Suarez',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11986,7,'Marco van Basten','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11987,7,'George Weah','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11988,7,'Lev Yashin','',10,'TAP-IN');
INSERT INTO `vastaukset` (`id`, `kysymys_id`, `text`, `aliases`, `points`, `rarity_label`) VALUES (11989,7,'Zinedine Zidane','',10,'TAP-IN');

UPDATE `vastaukset`
SET `points` = 30, `rarity_label` = 'STARTER'
WHERE `id` IN (
  11625,11629,11634,11635,11642,11643,11646,11647,
  11591,11595,11597,11598,11599,11602,11609,
  11653,11657,11658,11669,11670,11671,
  11672,11677,11679,11682,11686,11688,11692,11693,11699,11700,
  11703,11705,11707,11709,11714,11715,11717,11723,11725,11734,
  11817,11818,11819,11820,11822,11823,11824,11825,11826,11827,
  11828,11829,11830,11831,11832,11833,11834,11835,11836,11837,
  11838,11839,11840,11841,11842,11843,11844,11845,11846,11847,
  11848,11849,11850,11851,11852,
  11882,11888,11894,11898,11899,11900,11901,11902,11903,11910,
  11912,11919,11922,11929,11930,11932,11936,
  11949,11950,11954,11956,11958,11963,11968,11969,11973,11978,
  11979,11981,11984,11988
);

UPDATE `vastaukset`
SET `points` = 60, `rarity_label` = 'SUPER SUB'
WHERE `id` IN (
  11617,11623,11626,11648,11650,
  11592,11596,11600,11603,11607,
  11655,11659,11666,
  11694,11695,11698,11710,11711,11729,11732,11733,11738,11741,
  11745,11746,11727,11735,
  11853,11854,11855,11856,11857,11858,11859,11860,11861,11862,
  11863,11864,11865,11866,11867,11868,11869,11870,
  11893,11895,11896,11897,11909,11911,11920,11928,11931,11933,
  11934,11935,11939,11940,
  11959,11960,11961,11962,11964,11970,11972,11980
);

UPDATE `vastaukset`
SET `points` = 85, `rarity_label` = 'CULT HERO'
WHERE `id` IN (
  11633,11651,
  11594,11605,11611,11616,
  11662,11664,
  11696,11697,11701,11736,11737,
  11871,11872,11873,11874,11875,11876,11877,11878,
  11913,11917,11918,11921,11923,11924,11925,11926,11927,11937,11938,
  11942,11945,11982,11983,11987
);

UPDATE `vastaukset`
SET `rarity_label` = 'ONE IN A FOOTBILLION'
WHERE `id` IN (11645,11615,11668,11743,11821,11941,11948);

UPDATE `vastaukset` AS v
JOIN `kysymykset` AS q ON q.`id` = v.`kysymys_id`
SET v.`rarity_label` = CASE v.`points`
  WHEN 10 THEN 'TAP-IN'
  WHEN 30 THEN 'STARTER'
  WHEN 60 THEN 'SUPER SUB'
  WHEN 85 THEN 'CULT HERO'
  WHEN 100 THEN 'ONE IN A FOOTBILLION'
  ELSE v.`rarity_label`
END
WHERE q.`ottelu_nro` = 142;

COMMIT;
