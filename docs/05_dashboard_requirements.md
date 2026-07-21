# 05 — Dashboard Requirements

## 1. Overview

This document specifies the requirements for every dashboard within GrowthPulse-AI — including layout, KPIs, interactivity, filters, and access permissions. Each dashboard is designed for a specific persona and use case.

---

## 2. Global Dashboard Standards

These standards apply to all dashboards across the platform.

### 2.1 Layout Principles
- **Header row**: Dashboard title, last updated timestamp, data freshness indicator
- **Filter bar**: Date range, segment selector, comparison period (always visible)
- **KPI summary row**: 3–6 top-line metric cards at the top of every dashboard
- **Main content area**: Charts and tables below the KPI row
- **Insight panel** (right rail or bottom): AI-generated insights and recommendations

### 2.2 Common Components (All Dashboards)
| Component | Behavior |
|---|---|
| Date Range Picker | Rolling presets: Today, 7D, 14D, 30D, 90D, YTD, Custom |
| Segment Filter | Dropdown: All Users / Paying / Free Trial / Churned / Custom Segment |
| Comparison Toggle | vs. Previous Period / vs. Same Period Last Year |
| Metric Cards | Show current value, delta vs. comparison period, trend sparkline |
| Anomaly Badge | Red badge on any chart where an anomaly was detected |
| Share Button | Generates a shareable, permission-controlled link |
| Export Button | Exports visible data to PDF, CSV, or Excel |
| Annotations Layer | Click on any chart point to add a business event annotation |

### 2.3 Performance Requirements
| Metric | Requirement |
|---|---|
| Initial dashboard load time (p90) | < 3 seconds |
| Filter change re-render time (p90) | < 1 second |
| Data freshness | < 1 hour for most metrics; real-time for anomaly alerts |
| Mobile responsiveness | Fully responsive down to 768px viewport width |

---

## 3. Dashboard Inventory

| Dashboard ID | Name | Primary Persona | Access Level |
|---|---|---|---|
| DB-001 | Executive Overview | CEO / Board | Executive, Admin |
| DB-002 | Growth Overview | Growth Analyst | Growth, Admin |
| DB-003 | Acquisition | Marketing / Growth | Marketing, Growth, Admin |
| DB-004 | Activation & Onboarding | Product Manager | Product, Growth, Admin |
| DB-005 | Engagement | Product Manager | Product, Growth, Admin |
| DB-006 | Retention & Churn | CS / Growth | CS, Growth, Admin |
| DB-007 | Revenue | Finance / Growth | Finance, Growth, Admin |
| DB-008 | Marketing Channels | CMO / Marketing | Marketing, Admin |
| DB-009 | Product Analytics | Product Manager | Product, Admin |
| DB-010 | AI Insights Center | All | All authenticated users |

---

## 4. DB-001 — Executive Overview

**Purpose:** Single-page view of the company's most critical growth metrics for executive stakeholders and board presentations.

### KPI Cards (Top Row)
| KPI | Source |
|---|---|
| MRR (with MoM delta) | REV-001 |
| ARR | REV-002 |
| Net Revenue Retention (NRR) | REV-006 |
| New Customers This Month | ACQ-007 |
| Logo Churn Rate | RET-001 |
| DAU / MAU (Stickiness) | ENG-003 |

### Charts
| Chart | Type | Description |
|---|---|---|
| MRR Growth Trend | Line chart | MRR over 12 months with forecast overlay |
| MRR Waterfall | Waterfall chart | New + Expansion − Churned = Net MRR movement |
| Revenue by Plan | Donut chart | MRR breakdown by plan tier |
| Churn Rate Trend | Line chart | Logo and revenue churn over 12 months |
| NRR Benchmark | Gauge | Current NRR vs. industry benchmark (110%+) |

### Filters
- Date range (default: rolling 12 months)
- Comparison period toggle

### Permissions
- Read: Executive, Admin
- No editing or annotation for Executive role

---

## 5. DB-002 — Growth Overview

**Purpose:** Unified growth health dashboard combining acquisition, activation, and revenue signals for the growth team.

### KPI Cards (Top Row)
| KPI | Source |
|---|---|
| Trial Signups (WoW) | ACQ-007 |
| Trial-to-Paid Conversion Rate | ACQ-005 |
| Activation Rate | ACT-001 |
| MRR (current) | REV-001 |
| Logo Churn Rate | RET-001 |
| LTV:CAC Ratio | ACQ-002 |

### Charts
| Chart | Type | Description |
|---|---|---|
| Growth Funnel | Funnel chart | Signups → Activated → Trial → Paid |
| Weekly Signups Trend | Bar chart | New signups per week for 90 days |
| Conversion Rate Trends | Multi-line chart | Lead→Trial and Trial→Paid over 90 days |
| Cohort Retention Grid | Heatmap | Weekly acquisition cohorts × retention by week |
| AI Growth Recommendations | Card list | Top 3 AI-generated growth action items |

### Filters
- Date range (default: 90D)
- Acquisition channel filter
- Plan type filter

---

## 6. DB-003 — Acquisition Dashboard

**Purpose:** Detailed view of all user acquisition channels, spend efficiency, and lead pipeline health.

### KPI Cards (Top Row)
| KPI | Source |
|---|---|
| Total New Signups | ACQ-007 |
| CAC (blended) | ACQ-001 |
| LTV:CAC Ratio | ACQ-002 |
| Cost Per Lead | MKT-001 |
| Lead-to-Trial Rate | ACQ-004 |
| Trial-to-Paid Rate | ACQ-005 |

### Charts
| Chart | Type | Description |
|---|---|---|
| Signups by Channel | Stacked bar | Daily/weekly signups segmented by source channel |
| CAC by Channel | Bar chart | Acquisition cost per channel for selected period |
| Conversion Funnel by Channel | Side-by-side funnel | Lead→Paid conversion per channel |
| ROAS by Campaign | Sortable table | Campaign-level ad spend vs. revenue attributed |
| Traffic Sources Breakdown | Donut chart | Organic / Paid / Referral / Direct split |
| Geographic Acquisition Map | Choropleth map | Signups by country/region |

### Filters
- Date range
- Channel (organic / google ads / meta / linkedin / referral / direct)
- Campaign filter
- Country/region filter

---

## 7. DB-004 — Activation & Onboarding Dashboard

**Purpose:** Track how quickly and effectively new users reach the first value moment within the product.

### KPI Cards (Top Row)
| KPI | Source |
|---|---|
| Activation Rate | ACT-001 |
| Median Time-to-Activation | ACT-002 |
| Onboarding Completion Rate | ACT-003 |
| Setup Completion Rate | ACT-004 |
| Day 1 Retention Rate | RET-003 |
| First Value Moment Rate | ACT-005 |

### Charts
| Chart | Type | Description |
|---|---|---|
| Onboarding Funnel | Step funnel | Drop-off % at each onboarding step |
| Time-to-Activation Distribution | Histogram | Distribution of TTA in hours (Day 0–7) |
| Activation Rate Trend | Line chart | Weekly activation rate over 90 days |
| Onboarding Step Drop-off Table | Sortable table | Step name, completion rate, avg. time, drop-off % |
| Activation by Signup Channel | Bar chart | Activation rate segmented by acquisition channel |

### Filters
- Date range (default: 30D)
- Signup channel
- Plan type (free / trial / paid)

---

## 8. DB-005 — Engagement Dashboard

**Purpose:** Understand depth and breadth of product usage across active users.

### KPI Cards (Top Row)
| KPI | Source |
|---|---|
| DAU | ENG-001 |
| MAU | ENG-002 |
| Stickiness (DAU/MAU) | ENG-003 |
| Avg. Session Duration | ENG-005 |
| Avg. Sessions per User/Week | ENG-004 |
| Breadth of Use | ENG-007 |

### Charts
| Chart | Type | Description |
|---|---|---|
| DAU/MAU Trend | Dual-axis line | DAU and MAU over 90 days |
| Session Frequency Distribution | Histogram | Sessions per user per week |
| Feature Adoption Grid | Heatmap | Feature × user segment adoption matrix |
| Top 10 Features by Usage | Horizontal bar | Feature name vs. % of active users |
| Engagement Segments | Donut | Power users / Regular / At-risk / Dormant breakdown |

### Filters
- Date range
- User segment (all / paid / free / trial)
- Feature category filter

---

## 9. DB-006 — Retention & Churn Dashboard

**Purpose:** Monitor customer retention health and identify at-risk accounts before they churn.

### KPI Cards (Top Row)
| KPI | Source |
|---|---|
| Logo Churn Rate | RET-001 |
| Revenue Churn Rate | RET-002 |
| NRR | REV-006 |
| At-Risk Accounts | RET-005 |
| D30 Retention | RET-003 |
| Avg. Customer Lifetime | RET-006 |

### Charts
| Chart | Type | Description |
|---|---|---|
| Churn Rate Trend | Line chart | Logo and revenue churn over 12 months |
| Cohort Retention Heatmap | Heatmap | Monthly acquisition cohorts × retention by month |
| At-Risk Accounts List | Table | Account name, churn score, MRR, last active, owner |
| Churn Reason Breakdown | Donut chart | Cancellation reason categories |
| Retention by Plan | Multi-line chart | D30 retention segmented by plan tier |

### Filters
- Date range
- Plan tier
- Churn score threshold (slider)
- Account owner filter

---

## 10. DB-007 — Revenue Dashboard

**Purpose:** Full picture of subscription revenue health, including MRR movements, forecasting, and plan-level breakdown.

### KPI Cards (Top Row)
| KPI | Source |
|---|---|
| MRR | REV-001 |
| ARR | REV-002 |
| New MRR | REV-003 |
| Expansion MRR | REV-004 |
| Churned MRR | REV-005 |
| NRR | REV-006 |

### Charts
| Chart | Type | Description |
|---|---|---|
| MRR Waterfall | Waterfall chart | Monthly MRR movements (new / expansion / churn / contraction) |
| MRR Forecast | Line chart | Actual MRR + 90-day ML forecast with confidence band |
| ARPU Trend | Line chart | Average revenue per user over 12 months |
| Revenue by Plan | Stacked bar | Monthly MRR contribution by plan tier |
| LTV by Cohort | Heatmap | Acquisition cohort × cumulative LTV by month |

### Filters
- Date range (default: 12 months)
- Plan tier
- Billing frequency (monthly / annual)

---

## 11. DB-008 — Marketing Channels Dashboard

**Purpose:** Deep-dive into multi-channel marketing performance with attribution modeling.

### KPI Cards (Top Row)
| KPI | Source |
|---|---|
| Total Ad Spend | MKT-002 |
| Blended ROAS | MKT-003 |
| CPL (Cost Per Lead) | MKT-001 |
| CPA (Cost Per Acquisition) | MKT-002 |
| Email Open Rate | MKT-004 |
| Landing Page Conversion Rate | MKT-006 |

### Charts
| Chart | Type | Description |
|---|---|---|
| Attribution Model Comparison | Side-by-side bar | Revenue credited per channel across 4 attribution models |
| Spend vs. Revenue by Channel | Scatter plot | CAC efficiency bubble chart |
| Email Campaign Performance | Table | Campaign, sent, open rate, CTR, conversions |
| Weekly Spend Trend | Area chart | Ad spend by channel over 90 days |
| Attribution Model Selector | Toggle | Switch between first-touch / last-touch / linear / data-driven |

### Filters
- Date range
- Channel
- Attribution model
- Campaign name

---

## 12. DB-009 — Product Analytics Dashboard

**Purpose:** Feature-level analytics connecting product usage to business outcomes.

### KPI Cards (Top Row)
| KPI | Source |
|---|---|
| Funnel Conversion Rate | PRD-001 |
| Feature Adoption Rate | ENG-006 |
| NPS Score | PRD-005 |
| Avg. Time in Key Workflow | PRD-003 |
| Error Rate | PRD-004 |
| Feature Retention Impact | PRD-002 |

### Charts
| Chart | Type | Description |
|---|---|---|
| Custom Funnel Builder | Interactive funnel | Select any event sequence to build a funnel |
| Feature Usage Heatmap | Heatmap | Feature × weekday × hour usage intensity |
| Workflow Duration Distribution | Box plot | P25 / P50 / P75 / P95 completion times |
| NPS Trend | Line chart | Monthly NPS with promoter / passive / detractor breakdown |
| Error Rate by Feature | Bar chart | Top features by error occurrence rate |

### Filters
- Date range
- User segment
- Plan tier
- Feature category

---

## 13. DB-010 — AI Insights Center

**Purpose:** Central hub for all AI-generated insights, anomaly alerts, and natural language analytics.

### Sections
| Section | Description |
|---|---|
| Active Anomalies | List of metrics currently outside normal range, ranked by business impact |
| Top Recommendations | AI-generated growth actions with confidence scores and expected impact |
| Natural Language Query | Free-text query interface: "Why did churn spike last month?" |
| Insight History | Archive of past insights and recommendations with resolution status |
| Insight Feedback | Thumbs up/down on each recommendation to improve AI model |

### Filters
- Metric category
- Minimum confidence score (slider)
- Date of insight

---

## 14. Role-Based Access Matrix

| Dashboard | Admin | Executive | Growth | Product | Marketing | Finance | CS |
|---|---|---|---|---|---|---|---|
| DB-001 Executive Overview | ✅ | ✅ | ✅ | — | — | ✅ | — |
| DB-002 Growth Overview | ✅ | — | ✅ | ✅ | ✅ | — | — |
| DB-003 Acquisition | ✅ | — | ✅ | — | ✅ | — | — |
| DB-004 Activation | ✅ | — | ✅ | ✅ | — | — | — |
| DB-005 Engagement | ✅ | — | ✅ | ✅ | — | — | — |
| DB-006 Retention & Churn | ✅ | — | ✅ | — | — | — | ✅ |
| DB-007 Revenue | ✅ | ✅ | ✅ | — | — | ✅ | — |
| DB-008 Marketing Channels | ✅ | — | ✅ | — | ✅ | — | — |
| DB-009 Product Analytics | ✅ | — | — | ✅ | — | — | — |
| DB-010 AI Insights | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |

---

*Document Version: 1.0 | Status: Draft | Owner: Product Manager + Head of Data*
