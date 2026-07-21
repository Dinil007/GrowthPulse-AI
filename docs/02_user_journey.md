# 02 — User Journey Map

## 1. Overview

This document maps the end-to-end journeys of the primary user personas interacting with GrowthPulse-AI — from initial onboarding through daily analytical workflows and executive reporting.

---

## 2. User Personas

| Persona | Role | Goals | Pain Points |
|---|---|---|---|
| **Alex** | Growth Analyst | Monitor funnel health, run experiments, attribute revenue | Spends hours in spreadsheets; data lives in 6 different tools |
| **Morgan** | Product Manager | Understand feature adoption, identify drop-off in flows | Can't connect product usage to revenue without engineering help |
| **Jamie** | CMO / Marketing Lead | Measure campaign ROI, optimize channel mix | Attribution models change every quarter; no single source of truth |
| **Taylor** | CEO / Executive | Get a weekly pulse on MRR, churn, and growth levers | Relies on manually assembled slide decks from the data team |

---

## 3. Journey 1 — Growth Analyst (Alex)

### Stage: Onboarding

| Step | Action | Touchpoint | Emotion | Opportunity |
|---|---|---|---|---|
| 1 | Receives invite link | Email | Curious | Personalized welcome email with role-based setup guide |
| 2 | Signs up and logs in | Auth page | Neutral | Streamlined SSO with Google / Microsoft |
| 3 | Connects data sources | Integration wizard | Anxious | Step-by-step wizard with pre-built connectors |
| 4 | Reviews auto-generated baseline report | Dashboard | Excited | AI surfaces top 3 insights immediately |

### Stage: Daily Workflow

| Step | Action | Touchpoint | Emotion | Opportunity |
|---|---|---|---|---|
| 5 | Opens Acquisition Dashboard | Sidebar nav | Focused | Pinnable favorite dashboards for quick access |
| 6 | Detects spike in paid traffic | Anomaly alert | Alert | Proactive notification before Alex even logs in |
| 7 | Drills down into campaign performance | Channel breakdown table | Engaged | One-click drill-down from summary to raw cohort |
| 8 | Exports cohort data for experiment analysis | Export button | Satisfied | Scheduled export to email or Slack |

### Stage: Insight-to-Action

| Step | Action | Touchpoint | Emotion | Opportunity |
|---|---|---|---|---|
| 9 | Shares dashboard link with team | Share button | Collaborative | Shareable links with permission controls |
| 10 | Creates an annotation on a metric spike | Chart annotation | Productive | Audit trail of business events linked to metric changes |

---

## 4. Journey 2 — Product Manager (Morgan)

### Stage: Feature Adoption Investigation

| Step | Action | Touchpoint | Emotion | Opportunity |
|---|---|---|---|---|
| 1 | Receives weekly digest email | Email | Curious | Automated digest with top mover metrics |
| 2 | Logs in to investigate low activation rate | Product Dashboard | Concerned | AI flags "Activation rate down 12% WoW" |
| 3 | Opens funnel analysis for onboarding flow | Funnel builder | Investigative | Visual funnel with drop-off % at each step |
| 4 | Identifies Step 3 (API key setup) as the bottleneck | Step-level breakdown | Clarity | User-level replay suggestions (link to session tool) |
| 5 | Creates a saved segment of churned users stuck at Step 3 | Segment builder | Empowered | Segment can be used to trigger lifecycle campaigns |
| 6 | Shares finding with engineering and growth team | Share / Slack integration | Collaborative | Direct Slack share with chart preview |

---

## 5. Journey 3 — CMO (Jamie)

### Stage: Campaign Performance Review

| Step | Action | Touchpoint | Emotion | Opportunity |
|---|---|---|---|---|
| 1 | Prepares for monthly marketing review | Marketing Dashboard | Pressured | Pre-built marketing executive report template |
| 2 | Reviews multi-touch attribution model | Attribution panel | Skeptical | Toggle between first-touch / last-touch / linear / data-driven |
| 3 | Compares channel CAC vs. LTV | Channel comparison table | Analytical | Automated CAC:LTV ratio with trend indicator |
| 4 | Identifies LinkedIn Ads as best-performing channel by LTV | Insight card | Satisfied | AI recommendation: "Increase LinkedIn budget by 20%" |
| 5 | Exports executive summary PDF | Export | Relieved | One-click executive PDF with key callouts |

---

## 6. Journey 4 — CEO (Taylor)

### Stage: Weekly Executive Pulse

| Step | Action | Touchpoint | Emotion | Opportunity |
|---|---|---|---|---|
| 1 | Receives automated Monday morning email digest | Email | Informed | Scheduled digest: MRR, churn rate, new ARR, NPS |
| 2 | Logs in to review executive dashboard | Executive Dashboard | Confident | Single-page view of all company-level KPIs |
| 3 | Spots MRR growth slowing vs. forecast | Forecast chart | Concerned | AI explanation: "Expansion revenue declined 8% MoM" |
| 4 | Asks AI assistant "Why did churn spike last month?" | AI Chat interface | Curious | Natural language query returns ranked root causes |
| 5 | Schedules a board-ready report | Report scheduler | Satisfied | Automated PDF sent directly to board members |

---

## 7. Cross-Persona Touchpoints

| Touchpoint | Personas Involved | Description |
|---|---|---|
| Shared Dashboards | All | Any dashboard can be shared with view-only links |
| Slack Digest | All | Daily / weekly digest alerts sent to team channels |
| Anomaly Alerts | Alex, Morgan, Jamie | Triggered when a metric deviates > 2σ from baseline |
| AI Recommendations | All | Context-aware suggestions surfaced on each dashboard |
| Segment Builder | Alex, Morgan | Create cohorts that feed into campaigns or further analysis |

---

## 8. Friction Points & Mitigation

| Friction Point | Affected Persona | Mitigation Strategy |
|---|---|---|
| Data source connection complexity | Alex, Morgan | Pre-built OAuth connectors with validation checks |
| Attribution model confusion | Jamie | In-app explainer cards for each attribution model |
| Information overload on dashboards | Taylor | Executive view shows only top-5 KPIs with trend arrows |
| Delayed data freshness | All | Real-time pipeline status indicator on every dashboard |

---

*Document Version: 1.0 | Status: Draft | Owner: Product Manager*
