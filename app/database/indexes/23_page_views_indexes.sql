-- ============================================================================
-- GrowthPulse AI
-- Indexes: Page Views Table
-- Description: Performance indexes on the page_views table.
--
-- Note: page_views_pkey is created automatically by the PRIMARY KEY constraint
--       on page_view_id and is not repeated here.
-- ============================================================================

-- Supports JOIN from page_views to websites via website_id.
-- Required for per-website page view aggregations and traffic dashboards.
CREATE INDEX IF NOT EXISTS idx_page_views_website_id
    ON page_views (website_id);

-- Supports JOIN from page_views to sessions via session_id.
-- Required for session-level page view counts and bounce rate calculations.
CREATE INDEX IF NOT EXISTS idx_page_views_session_id
    ON page_views (session_id);

-- Supports time-based filtering and ordering of page view records.
-- Used in daily/weekly/monthly traffic reports and trend analysis.
CREATE INDEX IF NOT EXISTS idx_page_views_timestamp
    ON page_views (view_timestamp);
