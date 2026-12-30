-- Phase 13: indexes for paginated student history and exam reporting.
-- Apply after taking a database backup. If these indexes already exist,
-- inspect information_schema.statistics before re-running this migration.
CREATE INDEX attempts_user_taken_idx ON exam_attempts (user_id, taken_at);
CREATE INDEX attempts_exam_taken_idx ON exam_attempts (exam_id, taken_at);
