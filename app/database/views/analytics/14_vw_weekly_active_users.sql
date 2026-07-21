-- ============================================================================
-- GrowthPulse AI
-- View: Weekly Active Users (WAU)
-- Description: Aggregates unique weekly active visitors (WAU) and total session
--              counts per website per ISO year and week.
-- Source of Truth: PostgreSQL growthpulse_db (vw_weekly_active_users)
-- ============================================================================

CREATE OR REPLACE VIEW vw_weekly_active_users AS
SELECT
    w.website_id,
    w.website_name,
    EXTRACT(ISOYEAR FROM s.session_start)::INTEGER AS year,
    EXTRACT(WEEK FROM s.session_start)::INTEGER AS iso_week,
    DATE_TRUNC('week', s.session_start)::DATE AS week_start_date,
    COUNT(DISTINCT s.visitor_id) AS weekly_active_users,
    COUNT(s.session_id) AS total_sessions
FROM websites w
JOIN sessions s
    ON w.website_id = s.website_id
GROUP BY
    w.website_id,
    w.website_name,
    EXTRACT(ISOYEAR FROM s.session_start),
    EXTRACT(WEEK FROM s.session_start),
    DATE_TRUNC('week', s.session_start)
ORDER BY
    w.website_id,
    year,
    iso_week;

COMMENT ON VIEW vw_weekly_active_users IS
'Aggregates unique weekly active visitors (WAU) and session counts per website per ISO week.';
