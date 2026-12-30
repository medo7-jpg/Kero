-- Store OTP hashes (64 hex chars) and enforce a 10-minute expiration.
ALTER TABLE users MODIFY COLUMN verify_code VARCHAR(64) NULL;
ALTER TABLE users ADD COLUMN verify_code_expires_at TIMESTAMP NULL AFTER verify_code;
-- Existing plaintext codes cannot be verified against the new hash format.
-- Invalidate pending codes; unverified users must request a fresh code.
UPDATE users SET verify_code = NULL, verify_code_expires_at = NULL WHERE verified = 0;
