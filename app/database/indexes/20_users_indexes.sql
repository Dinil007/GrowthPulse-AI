-- ============================================================================
-- GrowthPulse AI
-- Indexes: Users Table
-- Description: Unique indexes on the users table.
--
-- Note: users_pkey is created automatically by the PRIMARY KEY constraint.
--       users_email_key and users_visitor_id_key are created automatically
--       by the UNIQUE constraints defined in the schema.
--       No additional performance indexes exist on the users table.
-- ============================================================================

-- Enforces uniqueness of visitor UUID across all users.
-- Used in JOIN operations: sessions → users via visitor_id.
CREATE UNIQUE INDEX IF NOT EXISTS users_visitor_id_key
    ON users (visitor_id);

-- Enforces uniqueness of email addresses.
-- Used for user lookup and deduplication during registration.
CREATE UNIQUE INDEX IF NOT EXISTS users_email_key
    ON users (email);
