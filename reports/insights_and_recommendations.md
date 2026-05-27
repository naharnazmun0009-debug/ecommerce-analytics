# Business Insights & Recommendations
**Project:** E-Commerce Sales Analytics  
**Period Analysed:** January 2022 – December 2023  
**Prepared by:** [Your Name]

---

## Executive Summary

Analysis of 9,600 orders across 3,000 customers, 80 products, and 50 sellers.
Total delivered revenue: ₹1.13 Cr | Avg Order Value: ₹16,427 | Repeat Purchase Rate: 72.9%

The business shows healthy growth, strong seasonal patterns, and a loyal repeat buyer base.
The three highest-impact levers are: (1) logistics improvement, (2) at-risk customer retention,
and (3) festival season preparation.

---

## Insight 1 — Festival Season is the Single Biggest Revenue Driver

**Finding:** November revenue in both 2022 and 2023 was ~55% above the monthly average,
driven by Diwali + year-end shopping. This pattern repeated consistently.

**Evidence:** Monthly revenue chart shows sharp spikes in Oct–Nov. December is also elevated
but slightly lower — post-Diwali hangover vs Christmas/New Year spending.

**Recommended Action:**
- Begin inventory stock-up by mid-September for top 20% SKUs
- Allocate 35–40% of annual marketing budget to October–November campaigns
- Launch email warm-up sequences in early October to re-engage dormant customers
- Negotiate faster delivery commitments with sellers for Nov 1–30

**Expected Outcome:** Capturing an additional 5–10% of peak season demand would add ₹5–10L to November revenue.

---

## Insight 2 — Electronics and Furniture Are the Real Revenue Engine

**Finding:** These two categories account for a disproportionate share of total revenue
despite having fewer orders than Fashion or Beauty.

**Evidence:** Category revenue chart shows Electronics and Furniture at the top by revenue;
category scatter confirms high revenue per order despite moderate discount rates.

**Recommended Action:**
- Prioritise homepage placement and search ranking for Electronics and Furniture listings
- Promote no-cost EMI prominently for items above ₹5,000 (EMI users show the highest AOV)
- Increase seller acquisition efforts specifically for these two categories
- Ensure zero stock-out tolerance on top-selling SKUs in these categories

---

## Insight 3 — Delivery Speed Directly Impacts Customer Satisfaction (and Retention)

**Finding:** There is a measurable negative correlation between delivery days and review score.
Orders delivered in ≤3 days average significantly higher reviews than those taking 8+ days.

**Evidence:** Scatter plot shows clear downward trend. Median delivery days analysis shows
1-star orders take nearly 2× as long to arrive as 5-star orders.

**Recommended Action:**
- Set a target delivery SLA of ≤5 days for all metro/Tier-1 city customers
- Identify sellers with consistently long fulfilment times and set improvement targets
- Consider warehouse-forward model (pre-positioning inventory) for top states: MH, KA, DL
- Surface expected delivery date clearly on product and checkout pages

---

## Insight 4 — One-Time Buyers Represent a ₹15–20L Untapped Opportunity

**Finding:** ~27% of customers made exactly one purchase. Repeat buyers spend 2.5–3× more
over their lifetime than one-time buyers.

**Evidence:** Repeat purchase analysis shows one-timers have significantly lower monetary value.
Frequency distribution shows a steep drop-off after order count = 1.

**Recommended Action:**
- Trigger automated "second purchase" email 7 days after delivery confirmation
- Include personalised product recommendations based on first purchase category
- Offer 8% off or free shipping for the second order (time-limited: 30 days)
- Measure: track 30-day and 60-day conversion from one-time to repeat for each cohort

---

## Insight 5 — "At Risk" Customers Must Be Contacted Immediately

**Finding:** RFM segmentation identifies a group of customers who were once regular buyers
but have not purchased recently. These customers are on the verge of becoming "Lost."

**Evidence:** At Risk segment has above-average historical frequency and monetary values
but poor recency scores — they used to be good customers.

**Recommended Action:**
- Launch "We miss you" win-back campaign targeting At Risk segment
- Personalise message based on their most purchased category
- Offer a time-limited discount (15% off, valid 14 days) with clear expiry countdown
- Follow up with a second email on day 10 if no conversion

**Cost vs Return:** Win-back campaigns typically see 5–15% reactivation rates.
Even a 10% reactivation of At Risk customers at their historical AOV = meaningful revenue.

---

## Insight 6 — Top 20% of Products Generate ~80% of Revenue

**Finding:** Classic Pareto distribution holds in the product catalogue. A small number
of SKUs drive the overwhelming majority of revenue.

**Evidence:** Pareto chart shows cumulative revenue reaching ~80% within the top 20% of products.

**Recommended Action:**
- Enforce zero stockout policy on top 16 products (top 20% of 80 SKUs)
- Create "bestseller" badge or placement boost for these products
- Bundle slow-moving products with bestsellers to clear ageing inventory
- Renegotiate pricing/terms with sellers of high-revenue products from a position of strength

---

## Insight 7 — February is Consistently the Weakest Month

**Finding:** Both 2022 and 2023 show February as the weakest revenue month (short month
+ post-January spending fatigue).

**Recommended Action:**
- Run a targeted "February Flash Sale" to prop up revenue
- Use February for internal initiatives: seller quality review, catalogue cleanup,
  loyalty program communications
- This is a good month for A/B testing campaigns — lower baseline makes lift more visible

---

## Insight 8 — Some Smaller States Have High AOV but Low Penetration

**Finding:** Punjab, Rajasthan, and similar states have fewer customers but above-average
order values — suggesting an affluent, underserved buyer base.

**Recommended Action:**
- Run geo-targeted campaigns in high-AOV smaller states
- Partner with regional logistics providers for faster delivery in these states
- Test category-specific campaigns (e.g. premium Electronics promotions in Punjab)

---

## KPI Targets for Next Period (Suggested)

| KPI | Current | Target |
|-----|---------|--------|
| Monthly Revenue Growth | ~8% MoM | 10% MoM |
| Repeat Purchase Rate | 72.9% | 78% |
| Avg Review Score | 3.77/5 | 4.0/5 |
| Avg Delivery Days | 5.3 days | ≤4.5 days |
| Cancellation Rate | 7.2% | <5% |

---

*Analysis conducted using Python (Pandas, Matplotlib, Seaborn) and SQL (SQLite).*  
*Full code available in the project repository.*
