# PesaPap Growth Memo: Onboarding Screen Rollout Recommendation

**To:** Head of Growth, PesaPap  
**From:** Growth Analytics  
**Subject:** Rollout Recommendation for Simplified Sign-Up Screen (Group B)

---

### Result
In our randomized A/B test across **3,000 new users** (1,443 in Control Group A and 1,557 in Treatment Group B, well-balanced across Nairobi, Mombasa, Kisumu, Nakuru, and Eldoret, as well as Agent, Referral, Search, and Social channels), the simplified sign-up screen (**Group B**) increased onboarding conversion from **10.46%** (151/1,443) to **13.81%** (215/1,557). This represents an absolute lift of **+3.34 percentage points** and a **+32.0% relative lift** (95% confidence interval: **+1.01 to +5.67 percentage points**). A chi-square test confirms the lift is statistically significant ($\chi^2 = 7.8197$, **$p = 0.0052$**, well below $\alpha = 0.05$), meaning the improvement is highly unlikely to be due to chance.

### Impact
At our current acquisition pace of roughly **750 new sign-ups per month** (3,000 users over four months), a **+3.34 percentage-point** lift translates into approximately **25 additional converted users per month** (ranging from ~8 to ~43 extra conversions monthly across the 95% confidence interval). Given that converted users generate an average of **KES 3,438.65** in valid post-signup transaction volume, rolling out Group B represents roughly **KES 86,200** in incremental monthly Gross Transaction Value (and **KES 26,050** per month even at the conservative lower bound of the 95% confidence interval).

### Recommendation
**Roll out the simplified sign-up screen (Group B) to 100% of new PesaPap users immediately.** During the first 30 days post-launch, monitor weekly activation rates (currently **90.5%**), repeat transaction rates (currently **79.7%**), and KYC/support ticket volumes to verify that faster onboarding completion maintains downstream transaction quality.

### Caveats
1. **Short-Term Conversion vs. Long-Term Retention:** The experiment measured immediate sign-up conversion (`converted`), not multi-month retention; cohort data shows steady ~54%–59% active retention in Months 1–3, which should be tracked post-rollout to confirm Group B users remain equally sticky.
2. **Sample Ratio & Data Hygiene Limitations:** Group sizes showed a slight split variance (1,557 B vs. 1,443 A, ~51.9% vs. 48.1%), and data validation revealed pre-signup timestamps (`txn_date < signup_date`) in the raw transaction log that had to be excluded from spend metrics. Engineering should verify randomization logging and enforce server-side timestamp checks upon full rollout.
