-- ============================================================================
-- GrowthPulse AI
-- Schema: Events
-- Description: Stores user interaction events fired within sessions.
-- ============================================================================

CREATE TABLE IF NOT EXISTS events (
    event_id SERIAL PRIMARY KEY,

    website_id INTEGER NOT NULL,

    session_id UUID NOT NULL,

    event_name VARCHAR(150) NOT NULL,

    event_category VARCHAR(100),
    event_action VARCHAR(100),
    event_label VARCHAR(255),

    page_url TEXT,

    event_value NUMERIC NOT NULL DEFAULT 0,

    event_timestamp TIMESTAMP NOT NULL,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_events_website
        FOREIGN KEY (website_id)
        REFERENCES websites(website_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_events_session
        FOREIGN KEY (session_id)
        REFERENCES sessions(session_id)
        ON DELETE CASCADE
);

COMMENT ON TABLE events IS
'Stores user interaction events fired within sessions.';

COMMENT ON COLUMN events.event_id IS
'Primary key, auto-incremented.';

COMMENT ON COLUMN events.website_id IS
'Foreign key linking to websites(website_id).';

COMMENT ON COLUMN events.session_id IS
'Foreign key linking to sessions(session_id).';

COMMENT ON COLUMN events.event_name IS
'Name of the event (e.g., button_click, form_submit).';

COMMENT ON COLUMN events.event_category IS
'High-level grouping for the event (e.g., Engagement, Commerce).';

COMMENT ON COLUMN events.event_action IS
'Specific action that triggered the event.';

COMMENT ON COLUMN events.event_label IS
'Additional label or identifier for the event.';

COMMENT ON COLUMN events.page_url IS
'Full URL of the page where the event was fired.';

COMMENT ON COLUMN events.event_value IS
'Numeric value associated with the event (e.g., purchase amount).';

COMMENT ON COLUMN events.event_timestamp IS
'Exact timestamp when the event occurred.';

COMMENT ON COLUMN events.created_at IS
'Record creation timestamp.';
