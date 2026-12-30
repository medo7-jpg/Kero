-- Store a SHA-256 digest so an identical receipt file cannot be submitted again.
ALTER TABLE `payments`
  ADD COLUMN `receipt_hash` varchar(64) DEFAULT NULL,
  ADD UNIQUE KEY `payments_receipt_hash_unique` (`receipt_hash`);
