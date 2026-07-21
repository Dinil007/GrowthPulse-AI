-- ============================================================================
-- GrowthPulse AI
-- Schema: Conversions
-- Description: Stores conversion events attributed to user sessions.
-- ============================================================================

CREATE TABLE IF NOT EXISTS conversions (
    conversion_id SERIAL PRIMARY KEY,

    website_id INTEGER NOT NULL,

    session_id UUID NOT NULL,

    conversion_name VARCHAR(150) NOT NULL,

    conversion_type VARCHAR(100),

    conversion_value NUMERIC DEFAULT 0,

    currency VARCHAR(10) DEFAULT 'USD',

    conversion_timestamp TIMESTAMP NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_conversions_website
        FOREIGN KEY (website_id)
        REFERENCES websites(website_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_conversions_session
        FOREIGN KEY (session_id)
        REFERENCES sessions(session_id)
        ON DELETE CASCADE
);

COMMENT ON TABLE conversions IS
'Stores conversion events attributed to user sessions.';

COMMENT ON COLUMN conversions.conversion_id IS
'Primary key, auto-incremented.';

COMMENT ON COLUMN conversions.website_id IS
'Foreign key linking to websites(website_id).';

COMMENT ON COLUMN conversions.session_id IS
'Foreign key linking to sessions(session_id).';

COMMENT ON COLUMN conversions.conversion_name IS
'Name of the conversion goal (e.g., Purchase, Signup, Lead).';

COMMENT ON COLUMN conversions.conversion_type IS
'Category of conversion (e.g., Revenue, Micro, Macro).';

COMMENT ON COLUMN conversions.conversion_value IS
'Monetary value attributed to the conversion.';

COMMENT ON COLUMN conversions.currency IS
'Currency code for the conversion value (ISO 4217).';

COMMENT ON COLUMN conversions.conversion_timestamp IS
'Exact timestamp when the conversion occurred.';

COMMENT ON COLUMN conversions.created_at IS
'Record creation timestamp.';
