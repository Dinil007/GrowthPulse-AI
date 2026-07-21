-- ============================================================================
-- GrowthPulse AI
-- Schema: Campaigns
-- Description: Stores marketing campaigns and their performance metrics.
-- ============================================================================

CREATE TABLE IF NOT EXISTS campaigns (
    campaign_id SERIAL PRIMARY KEY,

    website_id INTEGER NOT NULL,

    campaign_name VARCHAR(200) NOT NULL,

    source VARCHAR(100),
    medium VARCHAR(100),
    campaign VARCHAR(150),

    cost NUMERIC DEFAULT 0,
    revenue NUMERIC DEFAULT 0,

    clicks INTEGER DEFAULT 0,
    impressions INTEGER DEFAULT 0,
    conversions INTEGER DEFAULT 0,

    start_date DATE,
    end_date DATE,

    status VARCHAR(50) DEFAULT 'Active',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_campaigns_website
        FOREIGN KEY (website_id)
        REFERENCES websites(website_id)
        ON DELETE CASCADE
);

COMMENT ON TABLE campaigns IS
'Stores marketing campaigns and their aggregated performance metrics.';

COMMENT ON COLUMN campaigns.campaign_id IS
'Primary key, auto-incremented.';

COMMENT ON COLUMN campaigns.website_id IS
'Foreign key linking to websites(website_id).';

COMMENT ON COLUMN campaigns.campaign_name IS
'Descriptive name of the marketing campaign.';

COMMENT ON COLUMN campaigns.source IS
'Traffic source for the campaign (e.g., google, facebook).';

COMMENT ON COLUMN campaigns.medium IS
'Marketing medium (e.g., cpc, email, social).';

COMMENT ON COLUMN campaigns.campaign IS
'UTM campaign identifier string.';

COMMENT ON COLUMN campaigns.cost IS
'Total spend for the campaign.';

COMMENT ON COLUMN campaigns.revenue IS
'Total revenue attributed to the campaign.';

COMMENT ON COLUMN campaigns.clicks IS
'Total number of ad clicks.';

COMMENT ON COLUMN campaigns.impressions IS
'Total number of ad impressions.';

COMMENT ON COLUMN campaigns.conversions IS
'Total number of conversions attributed to the campaign.';

COMMENT ON COLUMN campaigns.start_date IS
'Date when the campaign started.';

COMMENT ON COLUMN campaigns.end_date IS
'Date when the campaign ended or is scheduled to end.';

COMMENT ON COLUMN campaigns.status IS
'Current lifecycle status (e.g., Active, Paused, Completed, Draft).';

COMMENT ON COLUMN campaigns.created_at IS
'Record creation timestamp.';
