CREATE TABLE `admin_audit_logs` (
	`id` varchar(36) NOT NULL,
	`actor_user_id` varchar(36) NOT NULL,
	`action` varchar(100) NOT NULL,
	`target_type` varchar(80),
	`target_id` varchar(100),
	`details` json,
	`ip_address` varchar(45),
	`created_at` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `admin_audit_logs_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `board_documents` (
	`id` varchar(36) NOT NULL,
	`owner_user_id` varchar(36) NOT NULL,
	`title` varchar(160) NOT NULL,
	`stage` enum('prep_1','prep_2','prep_3','sec_1','sec_2','sec_3') NOT NULL,
	`subject_id` varchar(36),
	`video_id` varchar(36),
	`visibility` enum('private','stage') NOT NULL DEFAULT 'private',
	`content` json NOT NULL,
	`created_at` timestamp NOT NULL DEFAULT (now()),
	`updated_at` timestamp NOT NULL DEFAULT (now()) ON UPDATE CURRENT_TIMESTAMP,
	CONSTRAINT `board_documents_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `config` (
	`key` varchar(100) NOT NULL,
	`value` text NOT NULL,
	`updated_at` timestamp NOT NULL DEFAULT (now()) ON UPDATE CURRENT_TIMESTAMP,
	CONSTRAINT `config_key` PRIMARY KEY(`key`)
);
--> statement-breakpoint
CREATE TABLE `devices` (
	`id` varchar(36) NOT NULL,
	`user_id` varchar(36) NOT NULL,
	`device_id` varchar(100) NOT NULL,
	`user_agent` varchar(300),
	`status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
	`created_at` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `devices_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `edit_requests` (
	`id` varchar(36) NOT NULL,
	`user_id` varchar(36) NOT NULL,
	`field` varchar(100) NOT NULL,
	`reason` text,
	`status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
	`created_at` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `edit_requests_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `exam_attempts` (
	`id` varchar(36) NOT NULL,
	`user_id` varchar(36) NOT NULL,
	`exam_id` varchar(36) NOT NULL,
	`attempt_no` int NOT NULL,
	`score` int NOT NULL,
	`total_pts` int NOT NULL,
	`pct` float NOT NULL,
	`passed` boolean NOT NULL,
	`answers` json,
	`exam_snapshot` json,
	`taken_at` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `exam_attempts_id` PRIMARY KEY(`id`),
	CONSTRAINT `attempts_user_exam_no_unique` UNIQUE(`user_id`,`exam_id`,`attempt_no`)
);
--> statement-breakpoint
CREATE TABLE `exam_results` (
	`id` varchar(36) NOT NULL,
	`user_id` varchar(36) NOT NULL,
	`exam_id` varchar(36) NOT NULL,
	`score` int NOT NULL,
	`total_pts` int NOT NULL,
	`pct` float NOT NULL,
	`passed` boolean NOT NULL,
	`answers` json,
	`taken_at` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `exam_results_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `exam_sessions` (
	`id` varchar(36) NOT NULL,
	`user_id` varchar(36) NOT NULL,
	`exam_id` varchar(36) NOT NULL,
	`status` enum('active','submitted','expired') NOT NULL DEFAULT 'active',
	`started_at` timestamp NOT NULL DEFAULT (now()),
	`expires_at` timestamp NOT NULL,
	`submitted_at` timestamp,
	`created_at` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `exam_sessions_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `exams` (
	`id` varchar(36) NOT NULL,
	`title` varchar(200) NOT NULL,
	`stage` enum('prep_1','prep_2','prep_3','sec_1','sec_2','sec_3') NOT NULL,
	`time_min` int NOT NULL DEFAULT 30,
	`linked_video` varchar(36),
	`subject_id` varchar(36),
	`section` varchar(7),
	`order` int NOT NULL DEFAULT 0,
	`total_pts` int NOT NULL DEFAULT 0,
	`questions` json NOT NULL,
	`created_at` timestamp NOT NULL DEFAULT (now()),
	`updated_at` timestamp NOT NULL DEFAULT (now()) ON UPDATE CURRENT_TIMESTAMP,
	CONSTRAINT `exams_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `library_resources` (
	`id` varchar(36) NOT NULL,
	`title` varchar(180) NOT NULL,
	`description` text,
	`stage` enum('prep_1','prep_2','prep_3','sec_1','sec_2','sec_3') NOT NULL,
	`subject_id` varchar(36),
	`section` varchar(7),
	`order` int NOT NULL DEFAULT 0,
	`file_url` varchar(700) NOT NULL,
	`file_name` varchar(255) NOT NULL,
	`file_size` int NOT NULL DEFAULT 0,
	`mime_type` varchar(100) NOT NULL DEFAULT 'application/pdf',
	`active` boolean NOT NULL DEFAULT true,
	`created_at` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `library_resources_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `notification_reads` (
	`id` varchar(36) NOT NULL,
	`notification_id` varchar(36) NOT NULL,
	`user_id` varchar(36) NOT NULL,
	`read_at` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `notification_reads_id` PRIMARY KEY(`id`),
	CONSTRAINT `notification_read_user_unique` UNIQUE(`user_id`,`notification_id`)
);
--> statement-breakpoint
CREATE TABLE `notifications` (
	`id` varchar(36) NOT NULL,
	`user_id` varchar(36),
	`stage` enum('prep_1','prep_2','prep_3','sec_1','sec_2','sec_3'),
	`title` varchar(180) NOT NULL,
	`body` text NOT NULL,
	`kind` enum('info','success','warning','payment','lesson') NOT NULL DEFAULT 'info',
	`read_at` timestamp,
	`created_at` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `notifications_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `offers` (
	`id` varchar(36) NOT NULL,
	`title` varchar(200) NOT NULL,
	`details` text,
	`discount` int DEFAULT 0,
	`valid_until` varchar(20),
	`active` boolean NOT NULL DEFAULT true,
	`created_at` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `offers_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `payments` (
	`id` varchar(36) NOT NULL,
	`user_id` varchar(36) NOT NULL,
	`month` varchar(7) NOT NULL,
	`amount` float NOT NULL,
	`phone` varchar(20),
	`receipt_url` varchar(500),
	`receipt_hash` varchar(64),
	`status` enum('pending','accepted','rejected') NOT NULL DEFAULT 'pending',
	`admin_note` varchar(300),
	`created_at` timestamp NOT NULL DEFAULT (now()),
	`updated_at` timestamp NOT NULL DEFAULT (now()) ON UPDATE CURRENT_TIMESTAMP,
	CONSTRAINT `payments_id` PRIMARY KEY(`id`),
	CONSTRAINT `payments_receipt_hash_unique` UNIQUE(`receipt_hash`)
);
--> statement-breakpoint
CREATE TABLE `qa_messages` (
	`id` varchar(36) NOT NULL,
	`question_id` varchar(36) NOT NULL,
	`sender_id` varchar(36) NOT NULL,
	`sender_role` enum('student','admin') NOT NULL,
	`body` text,
	`attachment_url` varchar(500),
	`attachment_type` enum('image','pdf','audio') DEFAULT 'image',
	`read_at` timestamp,
	`created_at` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `qa_messages_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `questions` (
	`id` varchar(36) NOT NULL,
	`user_id` varchar(36) NOT NULL,
	`video_id` varchar(36),
	`text` text,
	`image_url` varchar(500),
	`audio_url` varchar(500),
	`status` enum('pending','answered') NOT NULL DEFAULT 'pending',
	`admin_reply` text,
	`reply_audio` varchar(500),
	`reply_image` varchar(500),
	`created_at` timestamp NOT NULL DEFAULT (now()),
	`replied_at` timestamp,
	CONSTRAINT `questions_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `staff_user_permissions` (
	`id` varchar(36) NOT NULL,
	`user_id` varchar(36) NOT NULL,
	`permission` varchar(80) NOT NULL,
	`granted_by` varchar(36) NOT NULL,
	`created_at` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `staff_user_permissions_id` PRIMARY KEY(`id`),
	CONSTRAINT `staff_user_permission_unique` UNIQUE(`user_id`,`permission`)
);
--> statement-breakpoint
CREATE TABLE `student_activity_events` (
	`id` varchar(36) NOT NULL,
	`user_id` varchar(36) NOT NULL,
	`event_type` enum('login','logout','video_started','video_completed','exam_started','exam_submitted') NOT NULL,
	`entity_id` varchar(36),
	`entity_title` varchar(200),
	`metadata` json,
	`occurred_at` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `student_activity_events_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `student_parents` (
	`id` varchar(36) NOT NULL,
	`student_id` varchar(36) NOT NULL,
	`parent_id` varchar(36) NOT NULL,
	`relation` varchar(30),
	`created_at` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `student_parents_id` PRIMARY KEY(`id`),
	CONSTRAINT `student_parent_unique` UNIQUE(`student_id`,`parent_id`)
);
--> statement-breakpoint
CREATE TABLE `subjects` (
	`id` varchar(36) NOT NULL,
	`stage` enum('prep_1','prep_2','prep_3','sec_1','sec_2','sec_3') NOT NULL,
	`name` varchar(100) NOT NULL,
	`active` boolean NOT NULL DEFAULT true,
	`created_at` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `subjects_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `subscriptions` (
	`id` varchar(36) NOT NULL,
	`user_id` varchar(36) NOT NULL,
	`month` varchar(7) NOT NULL,
	`status` enum('pending','active','expired','cancelled') NOT NULL DEFAULT 'pending',
	`payment_id` varchar(36),
	`starts_at` timestamp,
	`ends_at` timestamp,
	`created_at` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `subscriptions_id` PRIMARY KEY(`id`),
	CONSTRAINT `subscription_user_month_unique` UNIQUE(`user_id`,`month`)
);
--> statement-breakpoint
CREATE TABLE `users` (
	`id` varchar(36) NOT NULL,
	`name` varchar(100) NOT NULL,
	`email` varchar(150) NOT NULL,
	`password` varchar(255) NOT NULL,
	`phone` varchar(20),
	`guardian_phone` varchar(20),
	`stage` enum('prep_1','prep_2','prep_3','sec_1','sec_2','sec_3') NOT NULL,
	`legacy_stage` varchar(20),
	`guardian_name` varchar(100),
	`section` varchar(10),
	`verified` boolean NOT NULL DEFAULT false,
	`session_version` int NOT NULL DEFAULT 0,
	`verify_code` varchar(64),
	`verify_code_expires_at` timestamp,
	`verify_code_attempts` int NOT NULL DEFAULT 0,
	`password_reset_code` varchar(64),
	`password_reset_expires_at` timestamp,
	`password_reset_attempts` int NOT NULL DEFAULT 0,
	`verify_locked_until` timestamp,
	`password_reset_locked_until` timestamp,
	`login_failed_attempts` int NOT NULL DEFAULT 0,
	`login_locked_until` timestamp,
	`paid_month` varchar(7),
	`role` enum('student','parent','admin') NOT NULL DEFAULT 'student',
	`avatar_url` varchar(500),
	`joined_at` timestamp NOT NULL DEFAULT (now()),
	`updated_at` timestamp NOT NULL DEFAULT (now()) ON UPDATE CURRENT_TIMESTAMP,
	CONSTRAINT `users_id` PRIMARY KEY(`id`),
	CONSTRAINT `email_idx` UNIQUE(`email`)
);
--> statement-breakpoint
CREATE TABLE `video_views` (
	`id` varchar(36) NOT NULL,
	`user_id` varchar(36) NOT NULL,
	`video_id` varchar(36) NOT NULL,
	`watched_secs` int NOT NULL DEFAULT 0,
	`completed` boolean NOT NULL DEFAULT false,
	`last_watch_at` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `video_views_id` PRIMARY KEY(`id`),
	CONSTRAINT `user_video_idx` UNIQUE(`user_id`,`video_id`)
);
--> statement-breakpoint
CREATE TABLE `video_watch_sessions` (
	`id` varchar(36) NOT NULL,
	`user_id` varchar(36) NOT NULL,
	`video_id` varchar(36) NOT NULL,
	`started_at` timestamp NOT NULL DEFAULT (now()),
	`last_heartbeat_at` timestamp NOT NULL DEFAULT (now()),
	`ended_at` timestamp,
	`watched_secs` int NOT NULL DEFAULT 0,
	CONSTRAINT `video_watch_sessions_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `videos` (
	`id` varchar(36) NOT NULL,
	`title` varchar(200) NOT NULL,
	`description` text,
	`stage` enum('prep_1','prep_2','prep_3','sec_1','sec_2','sec_3') NOT NULL,
	`section` varchar(10),
	`subject_id` varchar(36),
	`order` int NOT NULL DEFAULT 0,
	`bunny_id` varchar(200),
	`bunny_url` varchar(500),
	`thumbnail` varchar(500),
	`duration` int DEFAULT 0,
	`file_size` varchar(30),
	`status` enum('uploading','processing','ready','error') NOT NULL DEFAULT 'uploading',
	`is_paid` boolean NOT NULL DEFAULT true,
	`created_at` timestamp NOT NULL DEFAULT (now()),
	`updated_at` timestamp NOT NULL DEFAULT (now()) ON UPDATE CURRENT_TIMESTAMP,
	CONSTRAINT `videos_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE INDEX `admin_audit_actor_idx` ON `admin_audit_logs` (`actor_user_id`,`created_at`);--> statement-breakpoint
CREATE INDEX `admin_audit_target_idx` ON `admin_audit_logs` (`target_type`,`target_id`);--> statement-breakpoint
CREATE INDEX `admin_audit_created_idx` ON `admin_audit_logs` (`created_at`);--> statement-breakpoint
CREATE INDEX `board_owner_idx` ON `board_documents` (`owner_user_id`);--> statement-breakpoint
CREATE INDEX `board_stage_idx` ON `board_documents` (`stage`);--> statement-breakpoint
CREATE INDEX `devices_user_idx` ON `devices` (`user_id`);--> statement-breakpoint
CREATE INDEX `attempts_user_exam_idx` ON `exam_attempts` (`user_id`,`exam_id`);--> statement-breakpoint
CREATE INDEX `attempts_exam_idx` ON `exam_attempts` (`exam_id`);--> statement-breakpoint
CREATE INDEX `attempts_user_taken_idx` ON `exam_attempts` (`user_id`,`taken_at`);--> statement-breakpoint
CREATE INDEX `attempts_exam_taken_idx` ON `exam_attempts` (`exam_id`,`taken_at`);--> statement-breakpoint
CREATE INDEX `results_user_idx` ON `exam_results` (`user_id`);--> statement-breakpoint
CREATE INDEX `results_exam_idx` ON `exam_results` (`exam_id`);--> statement-breakpoint
CREATE INDEX `exam_sessions_user_exam_idx` ON `exam_sessions` (`user_id`,`exam_id`);--> statement-breakpoint
CREATE INDEX `exam_sessions_expiry_idx` ON `exam_sessions` (`status`,`expires_at`);--> statement-breakpoint
CREATE INDEX `exams_stage_idx` ON `exams` (`stage`);--> statement-breakpoint
CREATE INDEX `exams_subject_month_order_idx` ON `exams` (`subject_id`,`section`,`order`);--> statement-breakpoint
CREATE INDEX `library_stage_idx` ON `library_resources` (`stage`);--> statement-breakpoint
CREATE INDEX `library_subject_idx` ON `library_resources` (`subject_id`);--> statement-breakpoint
CREATE INDEX `library_subject_month_order_idx` ON `library_resources` (`subject_id`,`section`,`order`);--> statement-breakpoint
CREATE INDEX `notification_read_notification_idx` ON `notification_reads` (`notification_id`);--> statement-breakpoint
CREATE INDEX `notification_read_user_read_idx` ON `notification_reads` (`user_id`,`read_at`);--> statement-breakpoint
CREATE INDEX `notifications_user_idx` ON `notifications` (`user_id`);--> statement-breakpoint
CREATE INDEX `notifications_stage_idx` ON `notifications` (`stage`);--> statement-breakpoint
CREATE INDEX `notifications_created_idx` ON `notifications` (`created_at`);--> statement-breakpoint
CREATE INDEX `payments_user_idx` ON `payments` (`user_id`);--> statement-breakpoint
CREATE INDEX `payments_month_idx` ON `payments` (`month`);--> statement-breakpoint
CREATE INDEX `qa_messages_conversation_idx` ON `qa_messages` (`question_id`,`created_at`);--> statement-breakpoint
CREATE INDEX `qa_messages_sender_idx` ON `qa_messages` (`sender_id`);--> statement-breakpoint
CREATE INDEX `qa_user_idx` ON `questions` (`user_id`);--> statement-breakpoint
CREATE INDEX `qa_status_idx` ON `questions` (`status`);--> statement-breakpoint
CREATE INDEX `staff_permission_user_idx` ON `staff_user_permissions` (`user_id`);--> statement-breakpoint
CREATE INDEX `activity_user_time_idx` ON `student_activity_events` (`user_id`,`occurred_at`);--> statement-breakpoint
CREATE INDEX `activity_type_time_idx` ON `student_activity_events` (`event_type`,`occurred_at`);--> statement-breakpoint
CREATE INDEX `student_parents_student_idx` ON `student_parents` (`student_id`);--> statement-breakpoint
CREATE INDEX `student_parents_parent_idx` ON `student_parents` (`parent_id`);--> statement-breakpoint
CREATE INDEX `subjects_stage_idx` ON `subjects` (`stage`);--> statement-breakpoint
CREATE INDEX `subscription_status_idx` ON `subscriptions` (`status`);--> statement-breakpoint
CREATE INDEX `stage_idx` ON `users` (`stage`);--> statement-breakpoint
CREATE INDEX `video_views_user_activity_idx` ON `video_views` (`user_id`,`last_watch_at`);--> statement-breakpoint
CREATE INDEX `video_views_video_completed_idx` ON `video_views` (`video_id`,`completed`);--> statement-breakpoint
CREATE INDEX `video_session_user_started_idx` ON `video_watch_sessions` (`user_id`,`started_at`);--> statement-breakpoint
CREATE INDEX `video_session_video_started_idx` ON `video_watch_sessions` (`video_id`,`started_at`);--> statement-breakpoint
CREATE INDEX `videos_stage_idx` ON `videos` (`stage`);--> statement-breakpoint
CREATE INDEX `videos_order_idx` ON `videos` (`order`);