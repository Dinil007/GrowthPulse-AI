# 04 — Event Tracking Plan

## 1. Overview

This document defines the complete event taxonomy for GrowthPulse-AI. It specifies every user action to be tracked, the associated properties, the triggering conditions, and the owning team. This plan is the contract between Product, Engineering, and Data.

---

## 2. Event Naming Convention

All events follow the **Object-Action** naming pattern in `snake_case`:

```
<object>_<action>
```

**Examples:**
- `user_signed_up`
- `dashboard_viewed`
- `report_exported`
- `integration_connected`

**Rules:**
- Always lowercase with underscores
- Past tense for completed actions
- Avoid abbreviations
- Be specific — `campaign_filter_applied` not `filter_used`

---

## 3. Global Properties (All Events)

These properties are automatically attached to every event.

| Property | Type | Description | Example |
|---|---|---|---|
| `event_id` | String (UUID) | Unique identifier for the event | `"evt_01j2k3l4m5"` |
| `user_id` | String | Internal user identifier | `"usr_abc123"` |
| `account_id` | String | Organization/tenant identifier | `"acc_xyz789"` |
| `session_id` | String | Browser/app session identifier | `"ses_def456"` |
| `timestamp` | ISO 8601 | UTC timestamp of the event | `"2026-07-18T09:00:00Z"` |
| `platform` | String | web / mobile / api | `"web"` |
| `app_version` | String | Application version | `"1.4.2"` |
| `environment` | String | production / staging | `"production"` |

---

## 4. Authentication Events

| Event Name | Trigger | Key Properties |
|---|---|---|
| `user_signed_up` | User completes registration | `signup_method` (email / google / microsoft), `plan_at_signup`, `referral_source` |
| `user_logged_in` | Successful login | `login_method`, `is_first_login` |
| `user_logged_out` | User clicks logout | `session_duration_seconds` |
| `password_reset_requested` | User submits password reset | — |
| `invitation_accepted` | Invited user completes signup | `inviter_user_id`, `invited_role` |
| `session_expired` | Session times out | `session_duration_seconds` |

---

## 5. Onboarding Events

| Event Name | Trigger | Key Properties |
|---|---|---|
| `onboarding_started` | User enters onboarding flow | `step_count` |
| `onboarding_step_completed` | User completes a single step | `step_number`, `step_name`, `time_on_step_seconds` |
| `onboarding_step_skipped` | User skips a step | `step_number`, `step_name` |
| `onboarding_completed` | User completes all steps | `total_duration_seconds`, `steps_skipped` |
| `onboarding_abandoned` | User exits flow before completion | `last_step_reached`, `time_spent_seconds` |
| `first_value_moment_reached` | User triggers the "aha moment" event | `moment_name` (e.g., `first_insight_viewed`) |

---

## 6. Integration & Data Source Events

| Event Name | Trigger | Key Properties |
|---|---|---|
| `integration_initiated` | User starts connecting a data source | `integration_type` (stripe / hubspot / google_ads / etc.) |
| `integration_connected` | OAuth or API key connection succeeds | `integration_type`, `time_to_connect_seconds` |
| `integration_failed` | Connection attempt fails | `integration_type`, `error_code`, `error_message` |
| `integration_disconnected` | User removes a data source | `integration_type`, `reason` |
| `data_sync_triggered` | Manual or scheduled sync starts | `integration_type`, `sync_type` (manual / scheduled) |
| `data_sync_completed` | Sync finishes successfully | `integration_type`, `records_synced`, `duration_seconds` |
| `data_sync_failed` | Sync fails | `integration_type`, `error_code`, `records_failed` |

---

## 7. Dashboard & Navigation Events

| Event Name | Trigger | Key Properties |
|---|---|---|
| `dashboard_viewed` | User lands on a dashboard page | `dashboard_name`, `dashboard_id`, `load_time_ms` |
| `dashboard_filter_applied` | User changes a date range or filter | `filter_type` (date / segment / channel), `filter_value` |
| `dashboard_filter_cleared` | User resets filters | `filter_type` |
| `dashboard_pinned` | User pins a dashboard to favorites | `dashboard_name` |
| `dashboard_unpinned` | User unpins a dashboard | `dashboard_name` |
| `dashboard_shared` | User generates a share link | `dashboard_name`, `share_type` (view-only / edit), `recipient_count` |
| `chart_drilled_down` | User clicks into a chart for detail | `chart_id`, `chart_type`, `dimension_selected` |
| `chart_type_changed` | User switches chart visualization type | `chart_id`, `from_type`, `to_type` |

---

## 8. Report & Export Events

| Event Name | Trigger | Key Properties |
|---|---|---|
| `report_viewed` | User opens a saved or generated report | `report_type`, `report_id` |
| `report_created` | User creates a new report | `report_type`, `metric_count` |
| `report_exported` | User exports a report | `report_type`, `export_format` (pdf / csv / xlsx), `metric_count` |
| `report_scheduled` | User sets up automated report delivery | `report_type`, `frequency` (daily / weekly / monthly), `delivery_channel` (email / slack) |
| `report_schedule_cancelled` | User cancels a scheduled report | `report_id`, `report_type` |

---

## 9. Analytics Feature Events

| Event Name | Trigger | Key Properties |
|---|---|---|
| `funnel_created` | User builds a new funnel | `funnel_name`, `step_count` |
| `funnel_viewed` | User opens a saved funnel | `funnel_id`, `funnel_name` |
| `funnel_step_added` | User adds a step to a funnel | `funnel_id`, `step_name` |
| `cohort_created` | User creates a cohort definition | `cohort_type` (acquisition / behavioral / revenue), `filter_count` |
| `cohort_viewed` | User opens cohort analysis | `cohort_id`, `cohort_type` |
| `segment_created` | User defines a user segment | `segment_name`, `criteria_count` |
| `segment_applied` | User applies segment to a dashboard | `segment_id`, `dashboard_name` |
| `attribution_model_changed` | User switches attribution model | `from_model`, `to_model` (first_touch / last_touch / linear / data_driven) |

---

## 10. AI & Recommendation Events

| Event Name | Trigger | Key Properties |
|---|---|---|
| `ai_recommendation_viewed` | AI insight card is displayed to user | `recommendation_id`, `recommendation_type`, `confidence_score` |
| `ai_recommendation_clicked` | User clicks on a recommendation | `recommendation_id`, `recommendation_type` |
| `ai_recommendation_dismissed` | User dismisses a recommendation | `recommendation_id`, `dismiss_reason` |
| `ai_query_submitted` | User submits a natural language query | `query_length_chars`, `dashboard_context` |
| `ai_query_result_viewed` | AI returns a response | `query_id`, `response_time_ms`, `result_type` |
| `anomaly_alert_triggered` | System detects a metric anomaly | `metric_id`, `metric_name`, `deviation_sigma`, `direction` (up / down) |
| `anomaly_alert_acknowledged` | User marks an alert as reviewed | `alert_id`, `metric_name` |

---

## 11. User & Account Management Events

| Event Name | Trigger | Key Properties |
|---|---|---|
| `team_member_invited` | Admin sends an invite | `invited_role`, `invited_email_domain` |
| `team_member_removed` | Admin removes a user | `removed_user_id`, `removed_role` |
| `role_changed` | User role is updated | `user_id`, `from_role`, `to_role` |
| `plan_upgraded` | Account upgrades to a higher plan | `from_plan`, `to_plan`, `new_mrr` |
| `plan_downgraded` | Account downgrades plan | `from_plan`, `to_plan`, `reason` |
| `subscription_cancelled` | Account cancels subscription | `cancellation_reason`, `plan_at_cancellation`, `account_age_days` |
| `billing_payment_failed` | Payment attempt fails | `failure_reason`, `attempt_count` |

---

## 12. Governance

| Item | Detail |
|---|---|
| **Tracking Implementation** | Server-side for revenue/billing events; client-side for UI interactions |
| **Data Destination** | Events streamed to warehouse via ETL pipeline |
| **PII Handling** | No PII in event properties — use anonymized IDs only |
| **Validation** | Schema validation on ingestion; failed events routed to dead-letter queue |
| **Review Cadence** | Event plan reviewed quarterly by Data + Product |
| **Change Process** | All additions/changes require PR review and data team sign-off |

---

## 13. Event Volume Estimates

| Category | Estimated Daily Events |
|---|---|
| Authentication | ~5,000 |
| Onboarding | ~2,000 |
| Dashboard & Navigation | ~80,000 |
| Analytics Features | ~15,000 |
| AI & Recommendations | ~10,000 |
| Integrations | ~3,000 |
| Reports & Exports | ~8,000 |
| Account Management | ~500 |
| **Total** | **~123,500** |

---

*Document Version: 1.0 | Status: Draft | Owner: Data + Product Engineering*
