-- 131: database session recordings move to the organisation's bucket (docs/DB-SESSION-RECORDING.md,
-- "Archive to a bucket").
--
-- A recorded session's statements live in did.db_session_statements while it is recent. Once it
-- has closed and is older than the organisation's hot window, the archiver (dbvault
-- recording_archive.go) writes them to the bucket the organisation set up for SSH recordings
-- (did.recording_storage, 029) as one gzipped JSON-lines file, checks it landed, records where it
-- is on the recording -- then, and only then, deletes the statements. The recording row stays: the
-- console lists and opens it as before, reading the file from the bucket.
--
--   storage_backend / storage_bucket / storage_object   where the file is (s3 or gcs)
--   storage_sha256 / storage_bytes                      checked on every read: a changed file is refused
--   archived_at                                          when it moved
--   archive_attempts / archive_error / archive_next_at  a bucket that is down delays, never loses
--
-- did.recording_storage.db_recording_hot_days: how long statements stay in AuthNull first (default
-- 7; 0 = as soon as the session has closed).
--
-- Lives in each org's database. Numbered 131. Safe to run repeatedly.

DO $$
BEGIN
    IF to_regclass('did.db_session_recordings') IS NOT NULL THEN
        ALTER TABLE did.db_session_recordings
            ADD COLUMN IF NOT EXISTS storage_backend  text,
            ADD COLUMN IF NOT EXISTS storage_bucket   text,
            ADD COLUMN IF NOT EXISTS storage_object   text,
            ADD COLUMN IF NOT EXISTS storage_sha256   text,
            ADD COLUMN IF NOT EXISTS storage_bytes    bigint,
            ADD COLUMN IF NOT EXISTS archived_at      timestamptz,
            ADD COLUMN IF NOT EXISTS archive_attempts integer NOT NULL DEFAULT 0,
            ADD COLUMN IF NOT EXISTS archive_error    text,
            ADD COLUMN IF NOT EXISTS archive_next_at  timestamptz;
        CREATE INDEX IF NOT EXISTS db_session_recordings_to_archive
            ON did.db_session_recordings (org_id, last_at) WHERE storage_backend IS NULL;
    END IF;
    IF to_regclass('did.recording_storage') IS NOT NULL THEN
        ALTER TABLE did.recording_storage
            ADD COLUMN IF NOT EXISTS db_recording_hot_days integer NOT NULL DEFAULT 7;
        IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'recording_storage_db_hot_days') THEN
            ALTER TABLE did.recording_storage ADD CONSTRAINT recording_storage_db_hot_days
                CHECK (db_recording_hot_days BETWEEN 0 AND 365);
        END IF;
    END IF;
END $$;
