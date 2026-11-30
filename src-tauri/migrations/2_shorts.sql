ALTER TABLE videos ADD COLUMN shortsAspectRatio REAL;
ALTER TABLE videos ADD COLUMN archivedTimeMs INTEGER;

-- Use unix epoch for the existing archived videos
UPDATE videos
SET archivedTimeMs = 0
WHERE archived = 1;

ALTER TABLE videos DROP COLUMN archived;
