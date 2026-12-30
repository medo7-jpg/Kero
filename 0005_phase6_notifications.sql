CREATE TABLE IF NOT EXISTS `notifications` (
  `id` varchar(36) NOT NULL,
  `user_id` varchar(36) DEFAULT NULL,
  `stage` enum('prep_1','prep_2','prep_3','sec_1','sec_2','sec_3') DEFAULT NULL,
  `title` varchar(180) NOT NULL,
  `body` text NOT NULL,
  `kind` enum('info','success','warning','payment','lesson') NOT NULL DEFAULT 'info',
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `notifications_user_idx` (`user_id`),
  KEY `notifications_stage_idx` (`stage`),
  KEY `notifications_created_idx` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
