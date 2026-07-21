-- ============================================================================
-- GrowthPulse AI
-- Indexes: Attribution Table
-- Description: Performance indexes on the attribution table.
--
-- Note: attribution_pkey is created automatically by the PRIMARY KEY constraint
--       on attribution_id and is not repeated here.
-- ============================================================================

-- Supports JOIN from attribution to sessions via session_id.
-- Required for session-level revenue attribution and multi-touch analysis.
CREATE INDEX IF NOT EXISTS idx_attribution_session_id
    ON attribution (session_id);

-- Supports JOIN from attribution to campaigns via campaign_id.
-- Required for campaign-level attributed revenue reporting and ROI views.
CREATE INDEX IF NOT EXISTS idx_attribution_campaign_id
    ON attribution (campaign_id);
