# Power BI Dashboard — Setup & DAX Guide
**Project:** E-Commerce Sales Analytics  
**File:** ecommerce_dashboard.pbix  

---

## Step 1 — Connect Data Sources

Open Power BI Desktop → **Get Data → Text/CSV**

Import these files from `data/processed/` one by one:

| File | Load As |
|------|---------|
| orders_clean.csv | orders |
| items_clean.csv | items |
| monthly.csv | monthly |
| category_perf.csv | category_perf |
| product_perf.csv | product_perf |
| state_perf.csv | state_perf |
| rfm_segments.csv | rfm_segments |
| rfm.csv | rfm |
| payment_split.csv | payment_split |
| kpis.csv | kpis |

---

## Step 2 — Data Model (Relationships)

In **Model View**, create these relationships:

```
orders          →  items         (order_id,   One-to-Many)
orders          →  rfm           (customer_id, One-to-Many)
category_perf   →  items         (category,    One-to-Many)
```

All other tables (monthly, state_perf, product_perf) are standalone
summary tables — no relationships needed, they connect via slicers.

---

## Step 3 — DAX Measures

Create a dedicated **Measures Table** (Enter Data → blank table named "Measures").
Add each measure below.

### Core KPIs

```dax
Total Revenue = 
    SUM(orders[order_total])

Total Orders = 
    COUNTROWS(orders)

Unique Customers = 
    DISTINCTCOUNT(orders[customer_id])

Average Order Value = 
    DIVIDE([Total Revenue], [Total Orders], 0)

Revenue per Customer = 
    DIVIDE([Total Revenue], [Unique Customers], 0)
```

### Repeat Purchase Rate

```dax
Repeat Customers = 
    CALCULATE(
        DISTINCTCOUNT(orders[customer_id]),
        FILTER(
            VALUES(orders[customer_id]),
            CALCULATE(COUNTROWS(orders)) > 1
        )
    )

Repeat Purchase Rate = 
    DIVIDE([Repeat Customers], [Unique Customers], 0)
```

### YoY Revenue Growth

```dax
Revenue PY = 
    CALCULATE(
        [Total Revenue],
        SAMEPERIODLASTYEAR(orders[order_date])
    )

YoY Growth % = 
    DIVIDE([Total Revenue] - [Revenue PY], [Revenue PY], 0)
```

### Average Delivery Days

```dax
Avg Delivery Days = 
    AVERAGE(orders[delivery_days])
```

### Average Review Score

```dax
Avg Review Score = 
    AVERAGE(orders[review_score])
```

### Cancellation Rate

```dax
Cancellation Rate = 
    DIVIDE(
        CALCULATE(COUNTROWS(orders), orders[order_status] = "Cancelled"),
        COUNTROWS(orders),
        0
    )
```

### MoM Revenue (for trend tooltip)

```dax
Revenue MoM % = 
    VAR CurrentMonth = [Total Revenue]
    VAR PrevMonth = CALCULATE(
        [Total Revenue],
        DATEADD(orders[order_date], -1, MONTH)
    )
    RETURN DIVIDE(CurrentMonth - PrevMonth, PrevMonth, 0)
```

---

## Step 4 — Dashboard Layout

### PAGE 1 — Executive Overview

**Purpose:** The CEO/manager page. High-level health check at a glance.

**Layout (top to bottom):**

```
┌─────────────────────────────────────────────────────────────┐
│  SLICER: Year (2022 / 2023 / All)   SLICER: Quarter        │
├──────────┬──────────┬──────────┬──────────┬────────────────┤
│ KPI Card │ KPI Card │ KPI Card │ KPI Card │  KPI Card      │
│ Revenue  │ Orders   │ Customers│   AOV    │  Repeat Rate   │
├──────────┴──────────┴──────────┴──────────┴────────────────┤
│                                                             │
│         Line + Bar Chart: Monthly Revenue Trend            │
│         (Bar = revenue, Line = order count)                 │
│                                                             │
├────────────────────────────┬────────────────────────────────┤
│  Bar Chart: Revenue by     │  Donut Chart: Payment Method   │
│  Category (horizontal)     │  (order share %)               │
└────────────────────────────┴────────────────────────────────┘
```

**Visuals & Settings:**

| Visual | Type | Fields | Notes |
|--------|------|--------|-------|
| Revenue card | Card | [Total Revenue] | Format: ₹#,##0 |
| Orders card | Card | [Total Orders] | Format: #,##0 |
| Customers card | Card | [Unique Customers] | — |
| AOV card | Card | [Average Order Value] | Format: ₹#,##0 |
| Repeat Rate card | Card | [Repeat Purchase Rate] | Format: 0.0% |
| Revenue trend | Clustered bar + Line | X: order_yearmonth, Bar: Revenue, Line: Orders | Dual Y-axis |
| Category revenue | Horizontal bar | Y: category, X: revenue | Sort descending |
| Payment donut | Donut | Legend: payment_method, Values: orders | — |

---

### PAGE 2 — Customer Analytics

**Purpose:** Retention & loyalty deep-dive.

```
┌─────────────────────────────────────────────────────────────┐
│  SLICER: Segment   SLICER: State                            │
├──────────┬──────────┬──────────────────────────────────────┤
│ KPI Card │ KPI Card │                                       │
│ Repeat   │ Avg CLV  │  Bar Chart: Customers per Segment     │
│ Rate     │          │                                       │
├──────────┴──────────┤                                       │
│ KPI Card            ├──────────────────────────────────────┤
│ Avg Review Score    │  Bar Chart: Revenue per Segment       │
├─────────────────────┴──────────────────────────────────────┤
│  Scatter Chart: Recency vs Monetary (colour by segment)     │
├────────────────────────────┬────────────────────────────────┤
│  Bar: Frequency Dist.      │  Table: Top 10 Customers       │
│  (orders per customer)     │  (name, state, CLV, orders)    │
└────────────────────────────┴────────────────────────────────┘
```

**Visuals & Settings:**

| Visual | Type | Fields |
|--------|------|--------|
| Customers per segment | Horizontal bar | rfm_segments[segment], rfm_segments[customers] |
| Revenue per segment | Horizontal bar | rfm_segments[segment], rfm_segments[total_revenue] |
| Recency vs Monetary | Scatter | X: recency, Y: monetary, Legend: segment, Color: segment |
| Top customers table | Table | customer_name, customer_state, monetary, frequency |

---

### PAGE 3 — Product & Operations

**Purpose:** Category health, top products, geographic spread, delivery.

```
┌─────────────────────────────────────────────────────────────┐
│  SLICER: Category   SLICER: Year                            │
├────────────────────────────┬────────────────────────────────┤
│  Bar Chart: Top 15 Products│  Map / Bar: Revenue by State   │
│  (horizontal, by revenue)  │  (filled map or horizontal bar)│
├────────────────────────────┴────────────────────────────────┤
│  Clustered Bar: Category Revenue vs Avg Discount           │
├────────────────────────────┬────────────────────────────────┤
│  Line Chart: Delivery Days │  Bar: Review Score Dist.       │
│  vs Review Score           │  (1–5 star counts)             │
└────────────────────────────┴────────────────────────────────┘
```

**Visuals & Settings:**

| Visual | Type | Fields |
|--------|------|--------|
| Top products | Horizontal bar | product_perf[product_name], product_perf[revenue] |
| State revenue | Map / Bar | state_perf[customer_state], state_perf[revenue] |
| Delivery vs review | Line | review_delivery[review_score], review_delivery[med_days] |
| Review dist | Bar | orders[review_score], Count of orders |

---

## Step 5 — Formatting Tips

- **Colour theme:** Use a consistent palette — blue (#2563EB) for primary bars,
  green (#16A34A) for positive metrics, orange (#EA580C) for warnings/highlights
- **KPI Cards:** Add a small sparkline or trend arrow for context
- **Page background:** Light grey (#F8F9FA) looks more professional than white
- **Font:** Use Segoe UI throughout for a clean, modern look
- **Gridlines:** Turn off chart gridlines for a cleaner look in Power BI
- **Titles:** Every visual must have a descriptive title, not just "Bar Chart"
- **Tooltips:** Add custom tooltips showing additional context on hover

---

## Step 6 — Publish & Share

1. **Save as:** `dashboard/ecommerce_dashboard.pbix`
2. **Export PDF:** File → Export → PDF (for GitHub preview image)
3. **Publish:** Power BI Service → My Workspace (for a shareable link)
4. **Screenshot:** Take screenshots of each page for the README

