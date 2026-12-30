-- Phase 27: versioned JWT sessions. Run once before deploying the API.
ALTER TABLE `users`
  ADD COLUMN `session_version` INT NOT NULL DEFAULT 0;
