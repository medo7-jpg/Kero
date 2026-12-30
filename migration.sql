-- AlMubda3 phase 2 foundation migration
-- IMPORTANT: Back up the database before running this migration.
-- Legacy stage mapping is explicit and reversible: first/second/third -> sec_1/sec_2/sec_3.
-- Original values are preserved in legacy_stage for manual correction if historical data
-- used those values for a different school stage.

ALTER TABLE users ADD COLUMN guardian_name VARCHAR(100) NULL AFTER guardian_phone;
ALTER TABLE users ADD COLUMN legacy_stage VARCHAR(20) NULL AFTER stage;
UPDATE users SET legacy_stage = CAST(stage AS CHAR) WHERE legacy_stage IS NULL;
ALTER TABLE users MODIFY COLUMN stage ENUM('first','second','third','prep_1','prep_2','prep_3','sec_1','sec_2','sec_3') NOT NULL;
UPDATE users SET stage = CASE stage
  WHEN 'first' THEN 'sec_1'
  WHEN 'second' THEN 'sec_2'
  WHEN 'third' THEN 'sec_3'
  ELSE stage END;
ALTER TABLE users MODIFY COLUMN stage ENUM('prep_1','prep_2','prep_3','sec_1','sec_2','sec_3') NOT NULL;
ALTER TABLE users MODIFY COLUMN role ENUM('student','parent','admin') NOT NULL DEFAULT 'student';

ALTER TABLE videos ADD COLUMN legacy_stage VARCHAR(20) NULL AFTER stage;
UPDATE videos SET legacy_stage = CAST(stage AS CHAR) WHERE legacy_stage IS NULL;
ALTER TABLE videos MODIFY COLUMN stage ENUM('first','second','third','prep_1','prep_2','prep_3','sec_1','sec_2','sec_3') NOT NULL;
UPDATE videos SET stage = CASE stage
  WHEN 'first' THEN 'sec_1'
  WHEN 'second' THEN 'sec_2'
  WHEN 'third' THEN 'sec_3'
  ELSE stage END;
ALTER TABLE videos MODIFY COLUMN stage ENUM('prep_1','prep_2','prep_3','sec_1','sec_2','sec_3') NOT NULL;
ALTER TABLE videos ADD COLUMN subject_id VARCHAR(36) NULL AFTER section;

ALTER TABLE exams ADD COLUMN legacy_stage VARCHAR(20) NULL AFTER stage;
UPDATE exams SET legacy_stage = CAST(stage AS CHAR) WHERE legacy_stage IS NULL;
ALTER TABLE exams MODIFY COLUMN stage ENUM('first','second','third','prep_1','prep_2','prep_3','sec_1','sec_2','sec_3') NOT NULL;
UPDATE exams SET stage = CASE stage
  WHEN 'first' THEN 'sec_1'
  WHEN 'second' THEN 'sec_2'
  WHEN 'third' THEN 'sec_3'
  ELSE stage END;
ALTER TABLE exams MODIFY COLUMN stage ENUM('prep_1','prep_2','prep_3','sec_1','sec_2','sec_3') NOT NULL;
ALTER TABLE exams ADD COLUMN subject_id VARCHAR(36) NULL AFTER linked_video;

CREATE TABLE subjects (
  id VARCHAR(36) NOT NULL PRIMARY KEY,
  stage ENUM('prep_1','prep_2','prep_3','sec_1','sec_2','sec_3') NOT NULL,
  name VARCHAR(100) NOT NULL,
  active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  KEY subjects_stage_idx (stage)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE student_parents (
  id VARCHAR(36) NOT NULL PRIMARY KEY,
  student_id VARCHAR(36) NOT NULL,
  parent_id VARCHAR(36) NOT NULL,
  relation VARCHAR(30) NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY student_parent_unique (student_id, parent_id),
  KEY student_parents_student_idx (student_id),
  KEY student_parents_parent_idx (parent_id),
  CONSTRAINT student_parents_student_fk FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT student_parents_parent_fk FOREIGN KEY (parent_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE subscriptions (
  id VARCHAR(36) NOT NULL PRIMARY KEY,
  user_id VARCHAR(36) NOT NULL,
  month VARCHAR(7) NOT NULL,
  status ENUM('pending','active','expired','cancelled') NOT NULL DEFAULT 'pending',
  payment_id VARCHAR(36) NULL,
  starts_at TIMESTAMP NULL,
  ends_at TIMESTAMP NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY subscription_user_month_unique (user_id, month),
  KEY subscription_status_idx (status),
  CONSTRAINT subscriptions_user_fk FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE exam_attempts (
  id VARCHAR(36) NOT NULL PRIMARY KEY,
  user_id VARCHAR(36) NOT NULL,
  exam_id VARCHAR(36) NOT NULL,
  attempt_no INT NOT NULL,
  score INT NOT NULL,
  total_pts INT NOT NULL,
  pct FLOAT NOT NULL,
  passed BOOLEAN NOT NULL,
  answers JSON NULL,
  taken_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY attempts_user_exam_no_unique (user_id, exam_id, attempt_no),
  KEY attempts_user_exam_idx (user_id, exam_id),
  KEY attempts_exam_idx (exam_id),
  CONSTRAINT exam_attempts_user_fk FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT exam_attempts_exam_fk FOREIGN KEY (exam_id) REFERENCES exams(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Preserve existing one-time results as attempt #1; subsequent submissions become #2, #3, ...
INSERT INTO exam_attempts (id, user_id, exam_id, attempt_no, score, total_pts, pct, passed, answers, taken_at)
SELECT id, user_id, exam_id, attempt_no, score, total_pts, pct, passed, answers, taken_at
FROM (
  SELECT id, user_id, exam_id, score, total_pts, pct, passed, answers, taken_at,
         ROW_NUMBER() OVER (PARTITION BY user_id, exam_id ORDER BY taken_at, id) AS attempt_no
  FROM exam_results
) legacy_attempts;

-- Convert already accepted historical payments into active monthly subscriptions.
INSERT INTO subscriptions (id, user_id, month, status, payment_id, created_at)
SELECT UUID(), user_id, month, 'active', MAX(id), MAX(created_at)
FROM payments
WHERE status = 'accepted'
GROUP BY user_id, month
ON DUPLICATE KEY UPDATE status = 'active', payment_id = VALUES(payment_id);

-- Preserve legacy paidMonth flags even if an old accepted payment row is missing.
INSERT INTO subscriptions (id, user_id, month, status, created_at)
SELECT UUID(), id, paid_month, 'active', CURRENT_TIMESTAMP
FROM users
WHERE paid_month IS NOT NULL AND paid_month <> ''
ON DUPLICATE KEY UPDATE status = 'active';
