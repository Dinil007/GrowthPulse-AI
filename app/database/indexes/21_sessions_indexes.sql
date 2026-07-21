-- ============================================================================
-- GrowthPulse AI
-- Indexes: Sessions Table
-- Description: Performance indexes on the sessions table.
--
-- Note: sessions_pkey is created automatically by the PRIMARY KEY constraint
--       on session_id and is not repeated here.
-- ============================================================================

-- Supports JOIN from sessions to users via visitor_id.
-- Critical for user-level analytics and vw_growth_metrics aggregations.
CREATE INDEX IF NOT EXISTS idx_sessions_visitor_id
    ON sessions (visitor_id);

-- Supports JOIN from sessions to websites via website_id.
-- Required for all per-website analytics views and dashboards.
CREATE INDEX IF NOT EXISTS idx_sessions_website_id
    ON sessions (website_id);

-- Supports time-based filtering and date-range queries on session data.
-- Used in DAU, WAU, MAU views and retention cohort analysis.
CREATE INDEX IF NOT EXISTS idx_sessions_start
    ON sessions (session_start);
