-- Phase 16: accelerate student progress and lesson completion reports.
ALTER TABLE video_views
  ADD INDEX video_views_user_activity_idx (user_id, last_watch_at),
  ADD INDEX video_views_video_completed_idx (video_id, completed);
