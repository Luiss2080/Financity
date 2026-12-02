-- Migration: create_playerprofile_table
-- Base: financity
SET FOREIGN_KEY_CHECKS=0;

CREATE TABLE IF NOT EXISTS `playerprofile` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `userId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `age` int NOT NULL DEFAULT '18',
  `money` double NOT NULL DEFAULT '1500',
  `income` double NOT NULL DEFAULT '0',
  `currentJobId` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `skills` json NOT NULL,
  `completedMissions` json NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `PlayerProfile_userId_key` (`userId`),
  CONSTRAINT `PlayerProfile_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `user` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS=1;
