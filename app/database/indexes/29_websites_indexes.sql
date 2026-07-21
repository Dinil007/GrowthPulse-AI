-- ============================================================================
-- GrowthPulse AI
-- Indexes: Websites Table
-- Description: Unique indexes on the websites table.
--
-- Note: websites_pkey is created automatically by the PRIMARY KEY constraint
--       on website_id.
-- ============================================================================

-- Enforces uniqueness of domain names across all tracked websites.
CREATE UNIQUE INDEX IF NOT EXISTS websites_domain_key
    ON websites (domain);
