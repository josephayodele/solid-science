-- 023_notifications_broadcast.sql — in-app notifications + report-card broadcasts.
--   communications.sent_in_app : count of in-app notifications delivered by a
--       broadcast (alongside the existing sent_email / sent_whatsapp counters).
--   notifications index (user_id, is_read) : speeds up the bell's unread count and
--       per-user listing now that rows are actually written on every broadcast.
--
-- NOTE: Bluehost runs MySQL, which does NOT support `ADD COLUMN IF NOT EXISTS`.
-- Each change is applied conditionally via information_schema, so this file is safe
-- to run more than once on both MySQL and MariaDB. The backend is also tolerant of
-- the sent_in_app column being absent (its UPDATE is wrapped in try/catch), so
-- in-app delivery works even before this migration is run.

SET @c := (SELECT COUNT(*) FROM information_schema.COLUMNS
           WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'communications' AND COLUMN_NAME = 'sent_in_app');
SET @s := IF(@c = 0, 'ALTER TABLE `communications` ADD COLUMN `sent_in_app` INT NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @i := (SELECT COUNT(*) FROM information_schema.STATISTICS
           WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'notifications' AND INDEX_NAME = 'idx_notifications_user_read');
SET @si := IF(@i = 0, 'ALTER TABLE `notifications` ADD INDEX `idx_notifications_user_read` (`user_id`, `is_read`)', 'DO 0');
PREPARE sti FROM @si; EXECUTE sti; DEALLOCATE PREPARE sti;
