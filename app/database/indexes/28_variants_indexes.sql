-- ============================================================================
-- GrowthPulse AI
-- Indexes: Variants Table
-- Description: Performance indexes on the variants table.
--
-- Note: variants_pkey is created automatically by the PRIMARY KEY constraint
--       on variant_id and is not repeated here.
-- ============================================================================

-- Supports JOIN from variants to experiments via experiment_id.
-- Required for experiment variant performance analysis and A/B test reporting.
CREATE INDEX IF NOT EXISTS idx_variants_experiment_id
    ON variants (experiment_id);
