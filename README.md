# plp-da-a7-pesapap-growth-analytics
# PesaPap Growth Performance & Onboarding Experiment Analysis

This repository evaluates H1 2026 user growth, transaction performance, customer retention, and onboarding A/B test results for **PesaPap**, a Kenyan digital-payments start-up.

---

## Headline Recommendation
**Roll out the simplified sign-up screen (Group B) to 100% of new users.** Group B increased onboarding conversion from **10.46% to 13.81%** (**+3.34 percentage points** / **+32.0% relative lift**, \(p = 0.0052\), 95% CI: `[+1.01 pp, +5.67 pp]`), generating an estimated **25 incremental converted users** and **~KES 86,200 in additional monthly GTV** at current acquisition volume.

---

## Database Schema & Table Descriptions

The SQLite database (`pesapap.db`, excluded from Git) is built from three tables generated with seed `77`:

| Table | Description | Primary Key | Foreign Keys | Row Count |
| :--- | :--- | :--- | :--- | :--- |
| **`users`** | Registered PesaPap accounts with `signup_date` (`2026-01-01` to `2026-04-30`), `county`, and `acquisition_channel`. | `user_id` | — | 3,000 |
| **`transactions`** | Raw payment logs (`txn_date`, `product`, `amount` in KES). Validated into `valid_transactions` (`txn_date >= signup_date`). | `txn_id` | `user_id` → `users(user_id)` | 12,000 raw |
| **`experiment`** | Onboarding A/B test assignments (`A` = control, `B` = simplified sign-up) and binary `converted` flag. | `user_id` | `user_id` → `users(user_id)` | 3,000 |

---

## Key H1 2026 KPI Snapshot (Validated Post-Signup Data)
* **Registered Users:** 3,000 | **Active Users:** 2,716 (**90.5%** activation rate)
* **Gross Transaction Value (GTV):** **KES 10,956,778**
* **ARPU:** **KES 3,652** | **ARPPU:** **KES 4,034** | **Repeat Transaction Rate:** **79.7%**
* **Top RFM Segments:** Loyal / Promising (**891**), Needs Attention (**817**), Champions (**696**), At Risk / Hibernating (**312**)

---

## Repository Structure

```text
├── .gitignore
├── README.md
├── requirements.txt
├── generate_data.py
├── pesapap_analysis.ipynb
├── sql/
│   └── queries.sql
└── reports/
    └── growth_memo.md
```

---

## How to Run

1. **Install dependencies:**
   ```bash
   pip install -r requirements.txt
   ```
2. **Generate raw datasets** (excluded from Git via `.gitignore`):
   ```bash
   python generate_data.py
   ```
3. **Execute the analysis notebook:**
   Open `pesapap_analysis.ipynb`, restart the kernel, and run all cells top-to-bottom to build `pesapap.db`, execute all SQL queries from `sql/queries.sql`, and reproduce the KPI scorecard, RFM/cohort tables, and A/B test analysis.
