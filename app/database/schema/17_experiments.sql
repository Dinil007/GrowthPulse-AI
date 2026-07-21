-- ============================================================================
-- GrowthPulse AI
-- Schema: Experiments
-- Description: Stores A/B and multivariate experiments run across websites.
-- ============================================================================

CREATE TABLE IF NOT EXISTS experiments (
    experiment_id SERIAL PRIMARY KEY,

    website_id INTEGER NOT NULL,

    experiment_name VARCHAR(200) NOT NULL,

    hypothesis TEXT,

    objective VARCHAR(200),

    status VARCHAR(50) DEFAULT 'Running',

    start_date DATE,
    end_date DATE,

    traffic_allocation NUMERIC DEFAULT 100.00,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_experiments_website
        FOREIGN KEY (website_id)
        REFERENCES websites(website_id)
        ON DELETE CASCADE
);

COMMENT ON TABLE experiments IS
'Stores A/B and multivariate experiments run across tracked websites.';

COMMENT ON COLUMN experiments.experiment_id IS
'Primary key, auto-incremented.';

COMMENT ON COLUMN experiments.website_id IS
'Foreign key linking to websites(website_id).';

COMMENT ON COLUMN experiments.experiment_name IS
'Descriptive name of the experiment.';

COMMENT ON COLUMN experiments.hypothesis IS
'The business hypothesis being tested.';

COMMENT ON COLUMN experiments.objective IS
'Primary metric or goal the experiment is optimizing for.';

COMMENT ON COLUMN experiments.status IS
'Current lifecycle status (e.g., Running, Paused, Completed, Draft).';

COMMENT ON COLUMN experiments.start_date IS
'Date when the experiment started.';

COMMENT ON COLUMN experiments.end_date IS
'Date when the experiment ended or is scheduled to end.';

COMMENT ON COLUMN experiments.traffic_allocation IS
'Percentage of total traffic allocated to this experiment.';

COMMENT ON COLUMN experiments.created_at IS
'Record creation timestamp.';
