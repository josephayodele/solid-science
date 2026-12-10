-- 025_report_note_class.sql — per-CLASS override for the custom report-card note.
--   classes.report_note_title : optional heading for this class's note.
--   classes.report_note_body  : the note itself (about a sentence) printed beneath
--       the signatures on this class's report sheets.
--
-- When a class has a non-empty body it overrides the school-wide note (migration
-- 024); otherwise the school-wide note is used. Blank on both = nothing is printed.
--
-- NOTE: Bluehost runs MySQL, which does NOT support `ADD COLUMN IF NOT EXISTS`.
-- Each column is added conditionally via information_schema, so this file is safe
-- to run more than once on both MySQL and MariaDB. The backend is also tolerant of
-- these columns being absent (reads/writes wrapped in try/catch).

SET @c := (SELECT COUNT(*) FROM information_schema.COLUMNS
           WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'classes' AND COLUMN_NAME = 'report_note_title');
SET @s := IF(@c = 0, 'ALTER TABLE `classes` ADD COLUMN `report_note_title` VARCHAR(150) NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @c2 := (SELECT COUNT(*) FROM information_schema.COLUMNS
            WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'classes' AND COLUMN_NAME = 'report_note_body');
SET @s2 := IF(@c2 = 0, 'ALTER TABLE `classes` ADD COLUMN `report_note_body` VARCHAR(500) NULL', 'DO 0');
PREPARE st2 FROM @s2; EXECUTE st2; DEALLOCATE PREPARE st2;
