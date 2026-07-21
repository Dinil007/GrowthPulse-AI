-- ============================================================================
-- GrowthPulse AI
-- Indexes: Experiments Table
-- Description: Performance indexes on the experiments table.
--
-- Note: experiments_pkey is created automatically by the PRIMARY KEY constraint
--       on experiment_id and is not repeated here.
-- ============================================================================

-- Supports JOIN from experiments to websites via website_id.
-- Required for per-website A/B test listings, experiment dashboards,
-- and variant performance comparisons.
CREATE INDEX IF NOT EXISTS idx_experiments_website_id
    ON experiments (website_id);
