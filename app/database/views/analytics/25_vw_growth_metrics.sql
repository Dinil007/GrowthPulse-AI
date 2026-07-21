-- ============================================================================
-- GrowthPulse AI
-- View: Growth Metrics Executive Dashboard
-- Description: Aggregates website-level activity including total users, sessions,
--              page views, events, conversions, revenue, and calculated KPIs.
-- Source of Truth: PostgreSQL growthpulse_db (vw_growth_metrics)
-- ============================================================================

CREATE OR REPLACE VIEW vw_growth_metrics AS
SELECT
    w.website_id,
    w.website_name,
    w.domain,

    COUNT(DISTINCT u.user_id) AS total_users,
    COUNT(DISTINCT s.session_id) AS total_sessions,
    COUNT(DISTINCT pv.page_view_id) AS total_page_views,
    COUNT(DISTINCT e.event_id) AS total_events,
    COUNT(DISTINCT c.conversion_id) AS total_conversions,

    COALESCE(SUM(c.conversion_value), 0) AS total_revenue,

    ROUND(
        COUNT(DISTINCT s.session_id)::NUMERIC /
        NULLIF(COUNT(DISTINCT u.user_id), 0),
        2
    ) AS sessions_per_user,

    ROUND(
        COUNT(DISTINCT pv.page_view_id)::NUMERIC /
        NULLIF(COUNT(DISTINCT s.session_id), 0),
        2
    ) AS pages_per_session,

    ROUND(
        COUNT(DISTINCT c.conversion_id)::NUMERIC * 100 /
        NULLIF(COUNT(DISTINCT s.session_id), 0),
        2
    ) AS conversion_rate

FROM websites w

LEFT JOIN sessions s
    ON w.website_id = s.website_id

LEFT JOIN users u
    ON s.visitor_id = u.visitor_id

LEFT JOIN page_views pv
    ON s.session_id = pv.session_id

LEFT JOIN events e
    ON s.session_id = e.session_id

LEFT JOIN conversions c
    ON s.session_id = c.session_id

GROUP BY
    w.website_id,
    w.website_name,
    w.domain

ORDER BY
    w.website_id;

COMMENT ON VIEW vw_growth_metrics IS
'Aggregates high-level growth metrics and engagement rates per website.';