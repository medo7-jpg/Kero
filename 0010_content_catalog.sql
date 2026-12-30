-- Phase 14: normalize the content catalog ordering by subject and month.
-- Existing rows remain valid: section is nullable and order defaults to zero.
ALTER TABLE exams
  ADD COLUMN section VARCHAR(7) NULL AFTER subject_id,
  ADD COLUMN `order` INT NOT NULL DEFAULT 0 AFTER section,
  ADD INDEX exams_subject_month_order_idx (subject_id, section, `order`);

ALTER TABLE library_resources
  ADD COLUMN section VARCHAR(7) NULL AFTER subject_id,
  ADD COLUMN `order` INT NOT NULL DEFAULT 0 AFTER section,
  ADD INDEX library_subject_month_order_idx (subject_id, section, `order`);
