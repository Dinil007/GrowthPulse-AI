# 03 — KPI Catalog

## 1. Overview

This catalog defines every Key Performance Indicator (KPI) tracked within GrowthPulse-AI. Each entry includes the business definition, calculation formula, data source, owner, and reporting cadence.

---

## 2. KPI Categories

| Category | Description |
|---|---|
| **Revenue** | Subscription and transactional revenue health |
| **Acquisition** | New user and lead generation efficiency |
| **Activation** | Speed and rate at which new users reach first value |
| **Engagement** | Depth and frequency of product usage |
| **Retention** | Ability to keep users and revenue over time |
| **Monetization** | Revenue expansion and upgrade efficiency |
| **Marketing** | Campaign and channel performance |
| **Product** | Feature adoption and user flow health |

---

## 3. Revenue KPIs

| KPI ID | KPI Name | Definition | Formula | Data Source | Owner | Cadence |
|---|---|---|---|---|---|---|
| REV-001 | Monthly Recurring Revenue (MRR) | Total predictable monthly subscription revenue | Sum of all active subscription values normalized to monthly | Billing System | Finance | Daily |
| REV-002 | Annual Recurring Revenue (ARR) | Annualized recurring revenue | MRR × 12 | Billing System | Finance | Weekly |
| REV-003 | New MRR | Revenue from new customers in a period | Sum of MRR from first-time paying customers | Billing System | Growth | Monthly |
| REV-004 | Expansion MRR | Revenue from existing customers upgrading | Sum of MRR increases from existing accounts | Billing System | Growth | Monthly |
| REV-005 | Churned MRR | Revenue lost from cancellations | Sum of MRR lost from cancelled subscriptions | Billing System | CS / Growth | Monthly |
| REV-006 | Net Revenue Retention (NRR) | Revenue retained + expanded from existing customers | (MRR Start + Expansion MRR − Churned MRR) ÷ MRR Start × 100 | Billing System | Finance | Monthly |
| REV-007 | Gross Revenue Retention (GRR) | Revenue retained excluding expansion | (MRR Start − Churned MRR) ÷ MRR Start × 100 | Billing System | Finance | Monthly |
| REV-008 | Average Revenue Per User (ARPU) | Average revenue per active account | Total MRR ÷ Number of Active Paying Accounts | Billing System | Finance | Monthly |

---

## 4. Acquisition KPIs

| KPI ID | KPI Name | Definition | Formula | Data Source | Owner | Cadence |
|---|---|---|---|---|---|---|
| ACQ-001 | Customer Acquisition Cost (CAC) | Total cost to acquire one new customer | Total Sales & Marketing Spend ÷ New Customers Acquired | Finance / Ad Platforms | Marketing | Monthly |
| ACQ-002 | LTV:CAC Ratio | Lifetime value relative to acquisition cost | LTV ÷ CAC | Computed | Growth | Monthly |
| ACQ-003 | Lead Volume | Total new leads generated | Count of new leads created in CRM | CRM | Marketing | Weekly |
| ACQ-004 | Lead-to-Trial Conversion Rate | % of leads who start a trial | (Trials Started ÷ Leads Created) × 100 | CRM + Product DB | Growth | Weekly |
| ACQ-005 | Trial-to-Paid Conversion Rate | % of trial users who become paying customers | (Paid Conversions ÷ Trials Started) × 100 | Billing + Product DB | Growth | Weekly |
| ACQ-006 | Organic vs Paid Traffic Ratio | Share of traffic from organic vs. paid channels | Organic Sessions ÷ Total Sessions | Analytics (GA4) | Marketing | Weekly |
| ACQ-007 | Signup Growth Rate | WoW or MoM growth in new signups | (Signups This Period − Signups Last Period) ÷ Signups Last Period × 100 | Product DB | Growth | Weekly |

---

## 5. Activation KPIs

| KPI ID | KPI Name | Definition | Formula | Data Source | Owner | Cadence |
|---|---|---|---|---|---|---|
| ACT-001 | Activation Rate | % of signups who reach the activation milestone | (Users Activated ÷ Total Signups) × 100 | Product DB | Product | Weekly |
| ACT-002 | Time-to-Activation (TTA) | Median time from signup to activation event | Median(activation_timestamp − signup_timestamp) | Product DB | Product | Weekly |
| ACT-003 | Onboarding Completion Rate | % of users who complete all onboarding steps | (Users Completing All Steps ÷ Users Starting Onboarding) × 100 | Product DB | Product | Weekly |
| ACT-004 | Setup Completion Rate | % of users who complete initial setup (e.g., connect data source) | (Users Completing Setup ÷ Total Signups) × 100 | Product DB | Product | Weekly |
| ACT-005 | First Value Moment Rate | % of users who reach the "aha moment" within Day 1 | (Users Reaching Aha Moment on Day 1 ÷ Total Day 1 Users) × 100 | Product DB | Product | Weekly |

---

## 6. Engagement KPIs

| KPI ID | KPI Name | Definition | Formula | Data Source | Owner | Cadence |
|---|---|---|---|---|---|---|
| ENG-001 | Daily Active Users (DAU) | Unique users who perform a meaningful action daily | Count of distinct users with qualifying events in a day | Product DB | Product | Daily |
| ENG-002 | Monthly Active Users (MAU) | Unique users who perform a meaningful action monthly | Count of distinct users with qualifying events in 30 days | Product DB | Product | Monthly |
| ENG-003 | DAU/MAU Ratio (Stickiness) | Measure of daily engagement relative to monthly base | DAU ÷ MAU | Computed | Product | Monthly |
| ENG-004 | Session Frequency | Average number of sessions per user per week | Total Sessions ÷ Active Users | Product DB | Product | Weekly |
| ENG-005 | Average Session Duration | Mean time spent per session | Sum of Session Durations ÷ Total Sessions | Product DB | Product | Weekly |
| ENG-006 | Feature Adoption Rate | % of active users using a specific feature | (Users Using Feature ÷ Total Active Users) × 100 | Product DB | Product | Monthly |
| ENG-007 | Breadth of Use | Average number of distinct features used per user per month | Sum of Distinct Features Used ÷ Active Users | Product DB | Product | Monthly |

---

## 7. Retention KPIs

| KPI ID | KPI Name | Definition | Formula | Data Source | Owner | Cadence |
|---|---|---|---|---|---|---|
| RET-001 | Logo Churn Rate | % of customers who cancel in a period | (Customers Churned ÷ Customers at Start of Period) × 100 | Billing System | CS / Growth | Monthly |
| RET-002 | Revenue Churn Rate | % of MRR lost due to cancellations | Churned MRR ÷ MRR at Start of Period × 100 | Billing System | Finance | Monthly |
| RET-003 | D1 / D7 / D30 Retention | % of new users returning on Day 1, 7, 30 | (Users Active on Day N ÷ Users Who Signed Up in Cohort) × 100 | Product DB | Product | Weekly |
| RET-004 | Churn Prediction Score | AI-generated probability of churn within 30 days | ML model output (0–1) per account | ML Model | Data | Daily |
| RET-005 | At-Risk Account Count | Number of accounts with churn score > 0.70 | Count where churn_score > 0.70 | ML Model | CS | Daily |
| RET-006 | Customer Lifetime (Avg) | Average duration a customer stays before churning | 1 ÷ Monthly Logo Churn Rate | Computed | Finance | Quarterly |

---

## 8. Monetization KPIs

| KPI ID | KPI Name | Definition | Formula | Data Source | Owner | Cadence |
|---|---|---|---|---|---|---|
| MON-001 | Customer Lifetime Value (LTV) | Total revenue expected from one customer | ARPU ÷ Monthly Churn Rate | Computed | Finance | Monthly |
| MON-002 | Upgrade Rate | % of users who move to a higher plan | (Upgrades ÷ Total Active Paying Users) × 100 | Billing System | Growth | Monthly |
| MON-003 | Downgrade Rate | % of users who move to a lower plan | (Downgrades ÷ Total Active Paying Users) × 100 | Billing System | Growth | Monthly |
| MON-004 | Expansion Revenue Rate | MoM growth in expansion MRR | (Expansion MRR This Month − Last Month) ÷ Last Month × 100 | Billing System | Growth | Monthly |
| MON-005 | Payback Period | Months to recover CAC | CAC ÷ ARPU | Computed | Finance | Quarterly |

---

## 9. Marketing KPIs

| KPI ID | KPI Name | Definition | Formula | Data Source | Owner | Cadence |
|---|---|---|---|---|---|---|
| MKT-001 | Cost Per Lead (CPL) | Average spend to generate one lead | Total Ad Spend ÷ Leads Generated | Ad Platforms + CRM | Marketing | Weekly |
| MKT-002 | Cost Per Acquisition (CPA) | Average spend to acquire one paying customer | Total Ad Spend ÷ New Paying Customers | Ad Platforms + Billing | Marketing | Monthly |
| MKT-003 | Return on Ad Spend (ROAS) | Revenue generated per dollar of ad spend | Revenue Attributed to Ads ÷ Total Ad Spend | Ad Platforms + Billing | Marketing | Weekly |
| MKT-004 | Email Open Rate | % of recipients who open a marketing email | (Emails Opened ÷ Emails Delivered) × 100 | Email Platform | Marketing | Campaign |
| MKT-005 | Email Click-Through Rate (CTR) | % of recipients who click a link in the email | (Clicks ÷ Emails Delivered) × 100 | Email Platform | Marketing | Campaign |
| MKT-006 | Landing Page Conversion Rate | % of landing page visitors who sign up | (Signups ÷ Landing Page Visitors) × 100 | Analytics + Product DB | Marketing | Weekly |
| MKT-007 | Channel Attribution — First Touch | % of conversions attributed to first channel touched | First-touch attribution model output | Analytics + CRM | Marketing | Monthly |

---

## 10. Product KPIs

| KPI ID | KPI Name | Definition | Formula | Data Source | Owner | Cadence |
|---|---|---|---|---|---|---|
| PRD-001 | Funnel Conversion Rate | % of users completing each step in a defined funnel | Users at Step N+1 ÷ Users at Step N × 100 | Product DB | Product | Weekly |
| PRD-002 | Feature Retention Impact | Correlation between feature use and 30-day retention | Statistical correlation (Pearson r) | ML / Analytics | Data | Monthly |
| PRD-003 | Avg. Time in Key Workflow | Time users spend completing a core workflow | Median(workflow_end − workflow_start) | Product DB | Product | Weekly |
| PRD-004 | Error / Failure Rate | % of user actions resulting in an error | (Errors ÷ Total Actions) × 100 | Product DB / Logs | Engineering | Daily |
| PRD-005 | NPS Score | Net Promoter Score from in-app surveys | % Promoters − % Detractors | Survey Tool | Product | Monthly |

---

## 11. KPI Health Thresholds

| Status | Definition |
|---|---|
| 🟢 **Healthy** | Metric is within ±5% of target or trending positively |
| 🟡 **Warning** | Metric is 5–15% off target or showing a declining trend |
| 🔴 **Critical** | Metric is >15% off target or has crossed a hard threshold |

---

*Document Version: 1.0 | Status: Draft | Owner: Head of Data & Growth Analyst*
