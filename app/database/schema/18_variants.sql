-- ============================================================================
-- GrowthPulse AI
-- Schema: Variants
-- Description: Stores experiment variants (control and treatment groups).
-- ============================================================================

CREATE TABLE IF NOT EXISTS variants (
    variant_id SERIAL PRIMARY KEY,

    experiment_id INTEGER NOT NULL,

    variant_name VARCHAR(100) NOT NULL,

    traffic_percentage NUMERIC NOT NULL,

    visitors INTEGER DEFAULT 0,
    conversions INTEGER DEFAULT 0,
    conversion_rate NUMERIC DEFAULT 0,

    is_control BOOLEAN DEFAULT FALSE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_variants_experiment
        FOREIGN KEY (experiment_id)
        REFERENCES experiments(experiment_id)
        ON DELETE CASCADE,

    CONSTRAINT variants_traffic_percentage_check
        CHECK (traffic_percentage >= 0 AND traffic_percentage <= 100)
);

COMMENT ON TABLE variants IS
'Stores experiment variants (control and treatment groups) for A/B tests.';

COMMENT ON COLUMN variants.variant_id IS
'Primary key, auto-incremented.';

COMMENT ON COLUMN variants.experiment_id IS
'Foreign key linking to experiments(experiment_id).';

COMMENT ON COLUMN variants.variant_name IS
'Name of the variant (e.g., Control, Variant A, Variant B).';

COMMENT ON COLUMN variants.traffic_percentage IS
'Percentage of experiment traffic allocated to this variant (0–100).';

COMMENT ON COLUMN variants.visitors IS
'Total number of visitors assigned to this variant.';

COMMENT ON COLUMN variants.conversions IS
'Total number of conversions recorded for this variant.';

COMMENT ON COLUMN variants.conversion_rate IS
'Conversion rate percentage for this variant.';

COMMENT ON COLUMN variants.is_control IS
'Flag indicating if this is the control (baseline) group.';

COMMENT ON COLUMN variants.created_at IS
'Record creation timestamp.';
