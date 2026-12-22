-- How long a person's desktop-tool session lasts (pgAdmin, DBeaver, psql: internal/database/dbdesktop),
-- set by an administrator in the console (Database -> Settings). NULL: the install's default
-- (DB_DESKTOP_SESSION_MAX_HOURS, 8 h; DB_DESKTOP_SESSION_IDLE_MINUTES, 30 min).
--   desktop_session_max_hours     the session ends this long after it starts: 1 h to a year
--   desktop_session_idle_minutes  ... or after this long without a login; 0 = no idle limit
ALTER TABLE did.database_access_settings
    ADD COLUMN IF NOT EXISTS desktop_session_max_hours integer
        CONSTRAINT database_access_settings_desktop_max CHECK (desktop_session_max_hours BETWEEN 1 AND 8760),
    ADD COLUMN IF NOT EXISTS desktop_session_idle_minutes integer
        CONSTRAINT database_access_settings_desktop_idle CHECK (desktop_session_idle_minutes BETWEEN 0 AND 525600);
