CREATE TABLE IF NOT EXISTS `qa_messages` (
  `id` varchar(36) NOT NULL,
  `question_id` varchar(36) NOT NULL,
  `sender_id` varchar(36) NOT NULL,
  `sender_role` enum('student','admin') NOT NULL,
  `body` text DEFAULT NULL,
  `attachment_url` varchar(500) DEFAULT NULL,
  `attachment_type` enum('image','pdf','audio') DEFAULT 'image',
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `qa_messages_conversation_idx` (`question_id`,`created_at`),
  KEY `qa_messages_sender_idx` (`sender_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
