-- ============================================================================
-- GrowthPulse AI
-- Indexes: Conversions Table
-- Description: Performance indexes on the conversions table.
--
-- Note: conversions_pkey is created automatically by the PRIMARY KEY constraint
--       on conversion_id and is not repeated here.
-- ============================================================================

-- Supports JOIN from conversions to websites via website_id.
-- Required for per-website conversion rate and revenue aggregations.
CREATE INDEX IF NOT EXISTS idx_conversions_website_id
    ON conversions (website_id);

-- Supports JOIN from conversions to sessions via session_id.
-- Required for session-level conversion attribution and funnel analysis.
CREATE INDEX IF NOT EXISTS idx_conversions_session_id
    ON conversions (session_id);

-- Supports time-based filtering and ordering of conversion records.
-- Used in daily/weekly/monthly conversion trend reports and ROI calculations.
CREATE INDEX IF NOT EXISTS idx_conversions_timestamp
    ON conversions (conversion_timestamp);
