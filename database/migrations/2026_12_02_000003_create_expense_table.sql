-- Migration: create_expense_table
-- Base: financity
SET FOREIGN_KEY_CHECKS=0;

CREATE TABLE IF NOT EXISTS `expense` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `profileId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` double NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`),
  KEY `Expense_profileId_fkey` (`profileId`),
  CONSTRAINT `Expense_profileId_fkey` FOREIGN KEY (`profileId`) REFERENCES `playerprofile` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS=1;
