-- Migration: create_playercourse_table
-- Base: financity
SET FOREIGN_KEY_CHECKS=0;

CREATE TABLE IF NOT EXISTS `playercourse` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `profileId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `courseId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `monthsRemaining` int NOT NULL,
  `xpReward` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `PlayerCourse_profileId_fkey` (`profileId`),
  CONSTRAINT `PlayerCourse_profileId_fkey` FOREIGN KEY (`profileId`) REFERENCES `playerprofile` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS=1;
