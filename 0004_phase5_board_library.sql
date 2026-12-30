-- Phase 5: interactive boards and learning library
-- Take a database backup before applying this migration.
CREATE TABLE IF NOT EXISTS `board_documents` (
  `id` varchar(36) NOT NULL,
  `owner_user_id` varchar(36) NOT NULL,
  `title` varchar(160) NOT NULL,
  `stage` enum('prep_1','prep_2','prep_3','sec_1','sec_2','sec_3') NOT NULL,
  `subject_id` varchar(36) DEFAULT NULL,
  `video_id` varchar(36) DEFAULT NULL,
  `visibility` enum('private','stage') NOT NULL DEFAULT 'private',
  `content` json NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `board_owner_idx` (`owner_user_id`),
  KEY `board_stage_idx` (`stage`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `library_resources` (
  `id` varchar(36) NOT NULL,
  `title` varchar(180) NOT NULL,
  `description` text DEFAULT NULL,
  `stage` enum('prep_1','prep_2','prep_3','sec_1','sec_2','sec_3') NOT NULL,
  `subject_id` varchar(36) DEFAULT NULL,
  `file_url` varchar(700) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_size` int NOT NULL DEFAULT 0,
  `mime_type` varchar(100) NOT NULL DEFAULT 'application/pdf',
  `active` boolean NOT NULL DEFAULT TRUE,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `library_stage_idx` (`stage`),
  KEY `library_subject_idx` (`subject_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
