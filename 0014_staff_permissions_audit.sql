-- Phase 25: staff permissions and immutable-style administrative audit history
CREATE TABLE IF NOT EXISTS staff_user_permissions (
  id VARCHAR(36) NOT NULL PRIMARY KEY,
  user_id VARCHAR(36) NOT NULL,
  permission VARCHAR(80) NOT NULL,
  granted_by VARCHAR(36) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY staff_user_permission_unique (user_id, permission),
  KEY staff_permission_user_idx (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS admin_audit_logs (
  id VARCHAR(36) NOT NULL PRIMARY KEY,
  actor_user_id VARCHAR(36) NOT NULL,
  action VARCHAR(100) NOT NULL,
  target_type VARCHAR(80) NULL,
  target_id VARCHAR(100) NULL,
  details JSON NULL,
  ip_address VARCHAR(45) NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  KEY admin_audit_actor_idx (actor_user_id, created_at),
  KEY admin_audit_target_idx (target_type, target_id),
  KEY admin_audit_created_idx (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
