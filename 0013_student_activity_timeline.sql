-- Phase 20: automatic student activity timeline (no manual attendance feature).
CREATE TABLE student_activity_events (
  id VARCHAR(36) NOT NULL PRIMARY KEY,
  user_id VARCHAR(36) NOT NULL,
  event_type ENUM('login','logout','video_started','video_completed','exam_started','exam_submitted') NOT NULL,
  entity_id VARCHAR(36) NULL,
  entity_title VARCHAR(200) NULL,
  metadata JSON NULL,
  occurred_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX activity_user_time_idx (user_id, occurred_at),
  INDEX activity_type_time_idx (event_type, occurred_at)
);

CREATE TABLE video_watch_sessions (
  id VARCHAR(36) NOT NULL PRIMARY KEY,
  user_id VARCHAR(36) NOT NULL,
  video_id VARCHAR(36) NOT NULL,
  started_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  last_heartbeat_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  ended_at TIMESTAMP NULL,
  watched_secs INT NOT NULL DEFAULT 0,
  INDEX video_session_user_started_idx (user_id, started_at),
  INDEX video_session_video_started_idx (video_id, started_at)
);
