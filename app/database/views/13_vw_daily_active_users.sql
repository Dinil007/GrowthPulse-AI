-- ============================================================================
-- GrowthPulse AI
-- View: Daily Active Users (DAU)
-- Description: Aggregates unique active users and total session count per day
--              grouped by website.
-- Source of Truth: PostgreSQL growthpulse_db (vw_daily_active_users)
-- ============================================================================

CREATE OR REPLACE VIEW vw_daily_active_users AS
SELECT
    DATE(session_start) AS activity_date,
    website_id,
    COUNT(DISTINCT visitor_id) AS daily_active_users,
    COUNT(session_id) AS total_sessions
FROM sessions
GROUP BY DATE(session_start), website_id
ORDER BY DATE(session_start), website_id;

COMMENT ON VIEW vw_daily_active_users IS
'Aggregates unique daily active visitors (DAU) and session counts per website.';
