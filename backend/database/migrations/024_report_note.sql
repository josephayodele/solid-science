-- 024_report_note.sql — per-school custom note printed below the report card.
--   schools.report_note_title : optional heading/subject for the note (e.g.
--       "Resumption Date", "Principal's Note").
--   schools.report_note_body  : the note itself (about a sentence) shown beneath
--       the signatures on every printed report sheet. Blank = nothing is printed.
--
-- NOTE: Bluehost runs MySQL, which does NOT support `ADD COLUMN IF NOT EXISTS`.
-- Each column is added conditionally via information_schema, so this file is safe
-- to run more than once on both MySQL and MariaDB. The backend is also tolerant of
-- these columns being absent (reads/writes wrapped in try/catch).

SET @c := (SELECT COUNT(*) FROM information_schema.COLUMNS
           WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'schools' AND COLUMN_NAME = 'report_note_title');
SET @s := IF(@c = 0, 'ALTER TABLE `schools` ADD COLUMN `report_note_title` VARCHAR(150) NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @c2 := (SELECT COUNT(*) FROM information_schema.COLUMNS
            WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'schools' AND COLUMN_NAME = 'report_note_body');
SET @s2 := IF(@c2 = 0, 'ALTER TABLE `schools` ADD COLUMN `report_note_body` VARCHAR(500) NULL', 'DO 0');
PREPARE st2 FROM @s2; EXECUTE st2; DEALLOCATE PREPARE st2;
