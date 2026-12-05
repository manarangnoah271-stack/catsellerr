CREATE DATABASE IF NOT EXISTS `cat_seller_space`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `cat_seller_space`;

CREATE TABLE IF NOT EXISTS `memories` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(180) NOT NULL,
  `description` TEXT NOT NULL,
  `image_path` VARCHAR(255) NOT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_memories_id_desc` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `music_settings` (
  `id` INT UNSIGNED NOT NULL,
  `title` VARCHAR(180) NOT NULL,
  `artist` VARCHAR(180) NOT NULL,
  `youtube_url` VARCHAR(500) NOT NULL,
  `youtube_id` VARCHAR(32) NOT NULL,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT IGNORE INTO `music_settings` (`id`, `title`, `artist`, `youtube_url`, `youtube_id`)
VALUES (
  1,
  'Count on Me',
  'Bruno Mars',
  'https://www.youtube.com/watch?v=6k8cpUkKK4c',
  '6k8cpUkKK4c'
);

INSERT INTO `memories` (`title`, `description`, `image_path`)
SELECT * FROM (
  SELECT
    'Little Moments' AS `title`,
    'The quiet, effortless conversations that turn an ordinary day into a good one.' AS `description`,
    'images/memory1.jpg' AS `image_path`
  UNION ALL
  SELECT
    'Good Times',
    'The moments that bring an instant smile whenever they cross my mind.',
    'images/memory2.jpg'
  UNION ALL
  SELECT
    'Unforgettable',
    'Little things worth keeping—thank you for making every memory brighter.',
    'images/memory3.jpg'
) AS `seed_rows`
WHERE NOT EXISTS (SELECT 1 FROM `memories` LIMIT 1);