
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