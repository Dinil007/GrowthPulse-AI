-- ============================================================================
-- GrowthPulse AI
-- Indexes: Events Table
-- Description: Performance indexes on the events table.
--
-- Note: events_pkey is created automatically by the PRIMARY KEY constraint
--       on event_id and is not repeated here.
-- ============================================================================

-- Supports JOIN from events to websites via website_id.
-- Required for per-website event aggregations and analytics views.
CREATE INDEX IF NOT EXISTS idx_events_website_id
    ON events (website_id);

-- Supports JOIN from events to sessions via session_id.
-- Required for session-level event analysis and funnel views.
CREATE INDEX IF NOT EXISTS idx_events_session_id
    ON events (session_id);

-- Supports filtering and grouping events by event_name.
-- Used in feature adoption views and event frequency analysis.
CREATE INDEX IF NOT EXISTS idx_events_name
    ON events (event_name);

-- Supports time-based filtering and ordering of events.
-- Used in user journey analysis and time-series event tracking.
CREATE INDEX IF NOT EXISTS idx_events_timestamp
    ON events (event_timestamp);
