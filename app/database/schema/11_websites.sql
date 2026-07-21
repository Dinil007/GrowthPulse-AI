-- ============================================================================
-- GrowthPulse AI
-- Schema: Websites
-- Description: Stores websites and applications tracked by GrowthPulse.
-- ============================================================================

CREATE TABLE IF NOT EXISTS websites (
    website_id SERIAL PRIMARY KEY,

    website_name VARCHAR(150) NOT NULL,

    domain VARCHAR(255) NOT NULL UNIQUE,

    industry VARCHAR(100),

    country VARCHAR(100),

    timezone VARCHAR(100) NOT NULL DEFAULT 'UTC',

    currency VARCHAR(10) NOT NULL DEFAULT 'USD',

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE websites IS
'Stores websites and applications tracked by GrowthPulse.';

COMMENT ON COLUMN websites.website_id IS
'Primary key.';

COMMENT ON COLUMN websites.website_name IS
'Website or application name.';

COMMENT ON COLUMN websites.domain IS
'Unique domain name.';

COMMENT ON COLUMN websites.industry IS
'Business industry/category.';

COMMENT ON COLUMN websites.country IS
'Primary operating country.';

COMMENT ON COLUMN websites.timezone IS
'Reporting timezone.';

COMMENT ON COLUMN websites.currency IS
'Default reporting currency.';

COMMENT ON COLUMN websites.created_at IS
'Timestamp when the record was created.';