-- ============================================================================
-- GrowthPulse AI
-- Schema: Attribution
-- Description: Stores revenue attribution records linking sessions to campaigns.
-- ============================================================================

CREATE TABLE IF NOT EXISTS attribution (
    attribution_id SERIAL PRIMARY KEY,

    website_id INTEGER NOT NULL,

    session_id UUID NOT NULL,

    campaign_id INTEGER,

    attribution_model VARCHAR(50) NOT NULL,

    touchpoint VARCHAR(100),

    attributed_revenue NUMERIC DEFAULT 0,

    attribution_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_attribution_website
        FOREIGN KEY (website_id)
        REFERENCES websites(website_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_attribution_session
        FOREIGN KEY (session_id)
        REFERENCES sessions(session_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_attribution_campaign
        FOREIGN KEY (campaign_id)
        REFERENCES campaigns(campaign_id)
        ON DELETE SET NULL
);

COMMENT ON TABLE attribution IS
'Stores revenue attribution records linking user sessions to marketing campaigns.';

COMMENT ON COLUMN attribution.attribution_id IS
'Primary key, auto-incremented.';

COMMENT ON COLUMN attribution.website_id IS
'Foreign key linking to websites(website_id).';

COMMENT ON COLUMN attribution.session_id IS
'Foreign key linking to sessions(session_id).';

COMMENT ON COLUMN attribution.campaign_id IS
'Nullable foreign key linking to campaigns(campaign_id).';

COMMENT ON COLUMN attribution.attribution_model IS
'Attribution model applied (e.g., First Touch, Last Touch, Linear).';

COMMENT ON COLUMN attribution.touchpoint IS
'Marketing touchpoint credited by the attribution model.';

COMMENT ON COLUMN attribution.attributed_revenue IS
'Revenue amount attributed to this record.';

COMMENT ON COLUMN attribution.attribution_timestamp IS
'Timestamp when the attribution was recorded.';

COMMENT ON COLUMN attribution.created_at IS
'Record creation timestamp.';
