-- ============================================================================
-- GrowthPulse AI
-- Indexes: Campaigns Table
-- Description: Performance indexes on the campaigns table.
--
-- Note: campaigns_pkey is created automatically by the PRIMARY KEY constraint
--       on campaign_id and is not repeated here.
-- ============================================================================

-- Supports JOIN from campaigns to websites via website_id.
-- Required for per-website campaign performance dashboards and ROI views.
CREATE INDEX IF NOT EXISTS idx_campaigns_website_id
    ON campaigns (website_id);

-- Supports filtering and grouping campaigns by traffic source.
-- Used in marketing channel analysis and multi-source campaign comparisons.
CREATE INDEX IF NOT EXISTS idx_campaigns_source
    ON campaigns (source);
