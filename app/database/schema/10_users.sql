-- ============================================================================
-- GrowthPulse AI
-- Schema: Users
-- Description: Stores registered users and anonymous website visitors.
-- ============================================================================

CREATE TABLE IF NOT EXISTS users (
    user_id SERIAL PRIMARY KEY,

    visitor_id UUID NOT NULL UNIQUE,

    first_name VARCHAR(100),
    last_name VARCHAR(100),

    email VARCHAR(255) UNIQUE,

    country VARCHAR(100),
    city VARCHAR(100),

    device_type VARCHAR(50),
    browser VARCHAR(100),
    os VARCHAR(100),

    traffic_source VARCHAR(100),

    signup_date TIMESTAMP,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE users IS 'Stores registered users and anonymous website visitors.';

COMMENT ON COLUMN users.user_id IS 'Primary key.';
COMMENT ON COLUMN users.visitor_id IS 'Unique visitor UUID used across sessions.';
COMMENT ON COLUMN users.email IS 'User email address.';
COMMENT ON COLUMN users.traffic_source IS 'Original acquisition channel.';
