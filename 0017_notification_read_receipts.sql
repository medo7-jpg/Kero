-- Phase 30: shared notifications need independent read state per recipient.
CREATE TABLE `notification_reads` (
  `id` VARCHAR(36) NOT NULL,
  `notification_id` VARCHAR(36) NOT NULL,
  `user_id` VARCHAR(36) NOT NULL,
  `read_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `notification_read_user_unique` (`user_id`, `notification_id`),
  KEY `notification_read_notification_idx` (`notification_id`),
  KEY `notification_read_user_read_idx` (`user_id`, `read_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- A shared notification's legacy read_at may have been set by a different user.
-- Clear that ambiguous shared state; new reads are stored per user in notification_reads.
UPDATE `notifications` SET `read_at` = NULL WHERE `user_id` IS NULL;
