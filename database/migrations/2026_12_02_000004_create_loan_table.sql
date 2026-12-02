-- Migration: create_loan_table
-- Base: financity
SET FOREIGN_KEY_CHECKS=0;

CREATE TABLE IF NOT EXISTS `loan` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `profileId` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `principal` double NOT NULL,
  `interestRate` double NOT NULL,
  `months` int NOT NULL,
  `totalOwed` double NOT NULL,
  `remaining` double NOT NULL,
  `monthlyPayment` double NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`id`),
  KEY `Loan_profileId_fkey` (`profileId`),
  CONSTRAINT `Loan_profileId_fkey` FOREIGN KEY (`profileId`) REFERENCES `playerprofile` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS=1;
