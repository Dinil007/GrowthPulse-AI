-- ============================================================================
-- GrowthPulse AI
-- Schema: Sessions
-- Description: Stores individual user visits/sessions across tracked websites.
-- ============================================================================

CREATE TABLE IF NOT EXISTS sessions (
    session_id UUID PRIMARY KEY,

    visitor_id UUID NOT NULL,

    website_id INTEGER NOT NULL,

    session_start TIMESTAMP NOT NULL,
    session_end TIMESTAMP,

    source VARCHAR(100),
    medium VARCHAR(100),
    campaign VARCHAR(150),

    landing_page VARCHAR(500),
    exit_page VARCHAR(500),

    device_type VARCHAR(50),
    browser VARCHAR(100),
    operating_system VARCHAR(100),

    country VARCHAR(100),
    city VARCHAR(100),

    page_views INTEGER NOT NULL DEFAULT 0,
    session_duration_seconds INTEGER NOT NULL DEFAULT 0,

    bounced BOOLEAN NOT NULL DEFAULT FALSE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_sessions_visitor
        FOREIGN KEY (visitor_id)
        REFERENCES users(visitor_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_sessions_website
        FOREIGN KEY (website_id)
        REFERENCES websites(website_id)
        ON DELETE CASCADE
);

COMMENT ON TABLE sessions IS
'Stores individual user visits/sessions across tracked websites.';

COMMENT ON COLUMN sessions.session_id IS
'Primary key UUID for the session.';

COMMENT ON COLUMN sessions.visitor_id IS
'Foreign key linking to users(visitor_id).';

COMMENT ON COLUMN sessions.website_id IS
'Foreign key linking to websites(website_id).';

COMMENT ON COLUMN sessions.session_start IS
'Start timestamp of the session.';

COMMENT ON COLUMN sessions.session_end IS
'End timestamp of the session.';

COMMENT ON COLUMN sessions.source IS
'UTM source or referrer domain.';

COMMENT ON COLUMN sessions.medium IS
'UTM medium (e.g., cpc, email, organic).';

COMMENT ON COLUMN sessions.campaign IS
'UTM campaign name.';

COMMENT ON COLUMN sessions.landing_page IS
'URL path where the session started.';

COMMENT ON COLUMN sessions.exit_page IS
'URL path where the session ended.';

COMMENT ON COLUMN sessions.device_type IS
'Device type (desktop, mobile, tablet).';

COMMENT ON COLUMN sessions.browser IS
'Web browser used.';

COMMENT ON COLUMN sessions.operating_system IS
'Operating system used.';

COMMENT ON COLUMN sessions.country IS
'Country derived from IP address.';

COMMENT ON COLUMN sessions.city IS
'City derived from IP address.';

COMMENT ON COLUMN sessions.page_views IS
'Total number of pages viewed during session.';

COMMENT ON COLUMN sessions.session_duration_seconds IS
'Total session duration in seconds.';

COMMENT ON COLUMN sessions.bounced IS
'Flag indicating if session was a single page view bounce.';

COMMENT ON COLUMN sessions.created_at IS
'Record creation timestamp.';
