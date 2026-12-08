-- 022_report_card_options.sql — per-school report-card display options.
--   schools.principal_signature_url : embedded Head Teacher / Principal signature
--       image (base64 data URL, like logo_url) printed above the signature line.
--   schools.show_position : 0/1 — when 0, the student's class position (overall AND
--       per-subject) is hidden from the printed report sheet. Defaults to 1 so
--       existing schools keep showing position until an admin turns it off.
--
-- NOTE: Bluehost runs MySQL, which does NOT support `ADD COLUMN IF NOT EXISTS`.
-- Each column is added conditionally via information_schema, so this file is safe
-- to run more than once on both MySQL and MariaDB.

SET @c := (SELECT COUNT(*) FROM information_schema.COLUMNS
           WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'schools' AND COLUMN_NAME = 'principal_signature_url');
SET @s := IF(@c = 0, 'ALTER TABLE `schools` ADD COLUMN `principal_signature_url` MEDIUMTEXT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @c2 := (SELECT COUNT(*) FROM information_schema.COLUMNS
            WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'schools' AND COLUMN_NAME = 'show_position');
SET @s2 := IF(@c2 = 0, 'ALTER TABLE `schools` ADD COLUMN `show_position` TINYINT(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st2 FROM @s2; EXECUTE st2; DEALLOCATE PREPARE st2;
