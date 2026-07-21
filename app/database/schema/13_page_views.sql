-- ============================================================================
-- GrowthPulse AI
-- Schema: Page Views
-- Description: Stores individual page view events within user sessions.
-- ============================================================================

CREATE TABLE IF NOT EXISTS page_views (
    page_view_id SERIAL PRIMARY KEY,

    website_id INTEGER NOT NULL,

    session_id UUID NOT NULL,

    page_url TEXT NOT NULL,

    page_path VARCHAR(500),
    page_title VARCHAR(255),

    referrer TEXT,

    time_on_page_seconds INTEGER NOT NULL DEFAULT 0,

    is_entry_page BOOLEAN NOT NULL DEFAULT FALSE,
    is_exit_page BOOLEAN NOT NULL DEFAULT FALSE,

    view_timestamp TIMESTAMP NOT NULL,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_page_views_website
        FOREIGN KEY (website_id)
        REFERENCES websites(website_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_page_views_session
        FOREIGN KEY (session_id)
        REFERENCES sessions(session_id)
        ON DELETE CASCADE
);

COMMENT ON TABLE page_views IS
'Stores individual page view events within user sessions.';

COMMENT ON COLUMN page_views.page_view_id IS
'Primary key, auto-incremented.';

COMMENT ON COLUMN page_views.website_id IS
'Foreign key linking to websites(website_id).';

COMMENT ON COLUMN page_views.session_id IS
'Foreign key linking to sessions(session_id).';

COMMENT ON COLUMN page_views.page_url IS
'Full URL of the viewed page.';

COMMENT ON COLUMN page_views.page_path IS
'URL path component of the viewed page.';

COMMENT ON COLUMN page_views.page_title IS
'HTML title of the viewed page.';

COMMENT ON COLUMN page_views.referrer IS
'Referring URL that led to this page view.';

COMMENT ON COLUMN page_views.time_on_page_seconds IS
'Number of seconds spent on this page.';

COMMENT ON COLUMN page_views.is_entry_page IS
'Flag indicating if this was the first page of the session.';

COMMENT ON COLUMN page_views.is_exit_page IS
'Flag indicating if this was the last page of the session.';

COMMENT ON COLUMN page_views.view_timestamp IS
'Exact timestamp when the page was viewed.';

COMMENT ON COLUMN page_views.created_at IS
'Record creation timestamp.';
