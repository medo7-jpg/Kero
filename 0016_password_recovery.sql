-- Phase 29: persisted OTP attempt counters and password recovery fields.
ALTER TABLE `users`
  ADD COLUMN `verify_code_attempts` INT NOT NULL DEFAULT 0,
  ADD COLUMN `password_reset_code` VARCHAR(64) NULL,
  ADD COLUMN `password_reset_expires_at` TIMESTAMP NULL,
  ADD COLUMN `password_reset_attempts` INT NOT NULL DEFAULT 0;
