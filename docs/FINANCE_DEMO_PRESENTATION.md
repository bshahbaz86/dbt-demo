# Acme Co. Finance Team Demo - 30-Minute Presentation

## Executive Summary
Presenting dbt Cloud to Acme Co.'s finance team to solve their critical challenges: slow book closing (causing late fees) and lack of audit visibility. Leveraging marketing's 93% efficiency gain as social proof.

---

## Audience
- **Data Engineering Manager** (decision maker)
- **Data Engineer** (technical implementer)
- **Current stack**: Snowflake (stored procedures) + internal orchestration

## Finance Team Pain Points
1. **Struggling to close books on time** → incurring late submission fees
2. **Auditors lack visibility** into financial statement accuracy
3. **Manual processes** with brittle stored procedures

---

## 30-Minute Demo Structure

### **1. Opening & Context** (3 min) - SLIDES
**Goal**: Establish credibility through marketing's success

**Content**:
- Brief intro to dbt Cloud
- **Marketing team success story**:
  - Before: Rebuilt pipelines daily (6+ hours)
  - After: Incremental models → **93% time reduction** (25 minutes)
- Transition: "Let's solve finance's specific challenges"

**Key message**: Same efficiency gains can accelerate month-end close

---

### **2. Finance Value Proposition** (4 min) - SLIDES

#### Slide 1: Faster Book Closing
- **Pain**: Late submission fees
- **Solution**: Incremental models
  - Process only changed data (not full rebuild)
  - 70-90% reduction in processing time
  - Daily updates vs. waiting for month-end
- **Preview**: "We'll show a live incremental model"

#### Slide 2: Audit Visibility & Data Quality
- **Pain**: Auditors can't validate accuracy
- **Solution**: Built-in testing + documentation
  - Automated quality checks on every run
  - Complete lineage tracking
  - Self-service portal for auditors
- **Preview**: "See how tests catch errors before they reach statements"

#### Slide 3: Better Than Stored Procedures
- **Current**: Snowflake stored procs + internal orchestration
- **With dbt**:
  - ✅ Version control (Git)
  - ✅ Modular, reusable code
  - ✅ Integrated testing
  - ✅ Built-in orchestration
- **Key point**: "Keep Snowflake, upgrade your transformation layer"

---

### **3. HANDS-ON DEMO: Incremental Processing** (8 min) - dbt Cloud

#### Part A: Show the incremental model (3 min)
1. Open `models/mart/daily_order_metrics.sql` in dbt Cloud IDE
2. **Highlight lines 49-52** - the incremental logic:
   ```sql
   {% if is_incremental() %}
       -- Only process orders from the last 7 days
       where o.order_date >= (select max(metric_date) from {{ this }})
   {% endif %}
   ```
3. **Explain**:
   - First run = full history (initial month-end close)
   - Subsequent runs = only NEW data (daily updates)
   - **Finance analogy**: "Like processing only new journal entries, not entire ledger"

#### Part B: Run the model twice (3 min)
1. **First run**: `dbt run --select daily_order_metrics --full-refresh`
   - Processes all data
   - "Initial setup or full reconciliation"
2. **Second run**: `dbt run --select daily_order_metrics`
   - Processes only incremental changes
   - **Show speed difference**: "Daily refresh—no month-end wait"

#### Part C: Show model structure (2 min)
- Display 3-layer architecture in file tree:
  - `source/` → Raw Snowflake tables
  - `intermediate/` → Staging (views)
  - `mart/` → Analytics (incremental tables)
- **Finance analogy**: "Chart of accounts → Subledgers → Financial statements"

**Key talking points**:
- 70-90% time reduction
- Daily metric refreshes
- Shorter month-end close window → avoid late fees

---

### **4. HANDS-ON DEMO: Data Quality Testing** (6 min) - dbt Cloud

#### Part A: Show the tests (2 min)
1. Open `models/mart/schema.yml`
2. **Scroll through tests** (lines 13-103)
3. **Highlight examples**:
   - `unique` + `not_null` on `metric_date`
   - `not_null` on revenue fields
4. **Explain**:
   - "Tests run automatically with every model"
   - "Like reconciliation checks before finalizing statements"
   - "Catches errors before auditors see them"

#### Part B: Run the tests (2 min)
1. Execute: `dbt test --select daily_order_metrics`
2. Show green checkmarks (passing tests)
3. **Explain**:
   - "All quality checks passed"
   - "Failed test = immediate alert and stop"
   - "Configure tests for SOX compliance framework"

#### Part C: Finance-specific test examples (2 min)
**Potential tests for finance**:
- Balance sheet equation: `Assets = Liabilities + Equity`
- Trial balance: `Debits = Credits`
- Revenue recognition compliance
- Intercompany elimination validation

**Key message**: "Build control framework into the data pipeline"

**Key talking points**:
- Fewer manual reconciliations (60-80% reduction)
- Catch errors BEFORE financial statements
- Auditors can review test results

---

### **5. HANDS-ON DEMO: Documentation & Lineage** (5 min) - dbt Cloud

#### Part A: Generate docs (1 min)
- Click "Generate docs" in dbt Cloud
- Navigate to documentation portal

#### Part B: Show the catalog (2 min)
1. Navigate to `daily_order_metrics` model
2. **Display**:
   - Model description
   - All 18 column descriptions
   - Data types and definitions
3. **Explain**:
   - "Auditors see exactly what each metric means"
   - "No more 'where did this number come from?'"
   - "Self-service = reduced audit prep time"

#### Part C: Show lineage graph (2 min)
1. Click "View lineage graph"
2. Show data flow: Source → Staging → Metrics
3. **Explain**:
   - "Complete audit trail from source to report"
   - "Trace any number back to origin"
   - "Meets regulatory transparency requirements"
4. Zoom in/out to show detail levels

**Key talking points**:
- Automatic documentation (no manual Excel trackers)
- Auditor self-service
- 50-70% reduction in audit prep time

---

### **6. Integration with Current Stack** (2 min) - SLIDES

**Slide: "Works with Your Existing Stack"**
- dbt sits **on top** of Snowflake (doesn't replace)
- Generates optimized SQL running natively in Snowflake
- Incremental migration (no "big bang")

**Migration Path**:
1. **Phase 1**: One process (e.g., revenue recognition) - 2-4 weeks
2. **Phase 2**: Additional stored procedures - ongoing
3. **Phase 3**: Replace orchestration tool with dbt Cloud scheduler

**Developer Experience**:
- Write standard SQL (no new language)
- Git version control
- CI/CD for automated testing

---

### **7. Closing & Next Steps** (2 min) - SLIDES

**Summary Slide**:
- ✅ **Faster book closing**: 70-90% time reduction
- ✅ **Audit visibility**: Tests + docs + lineage
- ✅ **Better than stored procedures**: Version control + testing + modularity
- ✅ **Proven results**: Marketing's 93% improvement

**Next Steps**:
- **Pilot project**: Choose one month-end close process
- **Timeline**: 30-day proof of concept
- **Success metrics**:
  - Reduce close window by X days
  - Zero data quality issues in testing
  - Auditor self-service access

**Call to action**: "Schedule follow-up to scope pilot project"

---

## Demo Preparation Checklist

### Before Demo:
- [ ] dbt Cloud project loaded and functional
- [ ] Run `dbt run --full-refresh` to populate incremental model
- [ ] Pre-generate docs (`dbt docs generate`)
- [ ] Open tabs: `schema.yml` and `daily_order_metrics.sql`
- [ ] Rehearse demo flow once

### During Demo:
- [ ] Share screen with dbt Cloud IDE visible
- [ ] Keep slides and dbt Cloud in separate windows
- [ ] Have backup plan (screenshots/video) if live demo fails

### Key Demo Files:
- `models/mart/daily_order_metrics.sql` - Incremental logic
- `models/mart/schema.yml` - Tests and docs
- `models/intermediate/stg_orders.sql` - Staging layer
- `models/source/src_tpch.yml` - Source definitions

---

## Finance-Specific Language Guide

### Incremental Models → Finance Terms:
- "Process only new journal entries, not entire ledger"
- "Month-end close from days to hours"
- "Daily updates vs. month-end batch"

### Testing → Finance Terms:
- "Built-in controls framework (SOX compliance)"
- "Catch errors before financial statements"
- "60-80% less manual reconciliation"

### Documentation → Finance Terms:
- "Trace any number from report to source"
- "Reduced audit prep time"
- "Less time answering auditor questions"

### vs. Stored Procedures → Finance Terms:
- "Same optimized SQL performance"
- "Plus version control, testing, docs"
- "No vendor lock-in—still your Snowflake"

---

## Expected Q&A

**Q: Migration timeline from stored procedures?**
- A: "Start small—one process in 2-4 weeks. Marketing took 3 months total, but saw value in week 1."

**Q: Run alongside current orchestration?**
- A: "Yes! Gradual phase-in. dbt Cloud has scheduling, or trigger from existing tool initially."

**Q: Compliance requirements?**
- A: "Role-based access, audit logs, SOC 2 Type II. Build compliance checks into pipeline."

**Q: Technical skills required?**
- A: "If they write SQL for stored procedures, they can write dbt. Very similar syntax."

**Q: What's the ROI?**
- A: "Marketing: 93% time reduction. Finance: avoid late fees + reduce audit prep + faster close = Q1 ROI."

---

## Success Metrics to Emphasize

1. **Time savings**: 70-90% reduction (marketing proved 93%)
2. **Cost avoidance**: Eliminate late submission fees
3. **Quality**: Catch errors before statements
4. **Audit efficiency**: 50-70% less audit prep
5. **Developer productivity**: 60% less debugging

---

## Post-Demo Follow-Up

Provide after presentation:
1. dbt Cloud trial account link
2. Sample finance-specific dbt project (GL, AR, AP)
3. ROI calculator (based on their close timeline)
4. Reference customer case study (similar finance team)
5. Proposed pilot project scope document

---

## Demo Models Reference

### Incremental Model: `daily_order_metrics`
**Purpose**: Demonstrates efficient change processing

**Metrics included** (18 total):
- Volume: total_orders, unique_customers, total_quantity
- Revenue: extended_price, discounted_price, total_revenue
- Averages: avg_price, avg_discount, avg_customer_balance
- Status: fulfilled_orders, open_orders, pending_orders
- Product: unique_manufacturers, unique_brands
- Timing: avg_days_to_ship, avg_days_ship_to_receipt
- Meta: metric_date, updated_at

**Key features**:
- Incremental materialization (line 3)
- Unique key on metric_date (line 4)
- Conditional logic for incremental runs (lines 49-52)
- Comprehensive aggregations (lines 56-78)

### Tests: `schema.yml`
**Purpose**: Demonstrates data quality validation

**Test types**:
- Uniqueness (metric_date)
- Not null (all 18 metrics)
- Severity levels (error vs. warning)

### Data Lineage:
**Source** (`SNOWFLAKE_SAMPLE_DATA.TPCH_SF1`)
  ↓
**Intermediate** (views: stg_orders, stg_lineitem, stg_customer, stg_part)
  ↓
**Mart** (incremental table: daily_order_metrics)

---

## Time Allocation Summary

| Segment | Duration | Format | Focus |
|---------|----------|--------|-------|
| Opening | 3 min | Slides | Marketing success story |
| Value Prop | 4 min | Slides | Finance pain points → solutions |
| Incremental Demo | 8 min | Hands-on | Speed & efficiency |
| Testing Demo | 6 min | Hands-on | Data quality |
| Docs Demo | 5 min | Hands-on | Audit visibility |
| Integration | 2 min | Slides | Tech stack fit |
| Closing | 2 min | Slides | Summary & next steps |
| **Total** | **30 min** | Mixed | **70% hands-on** |

---

## Key Differentiators vs. Current State

| Current (Stored Procedures) | With dbt Cloud |
|----------------------------|----------------|
| Rebuild from scratch | Incremental processing |
| Manual testing | Automated tests |
| No documentation | Self-service catalog |
| Copy-paste code | Modular, reusable |
| No version control | Git integration |
| Internal orchestration | Built-in scheduler |
| Slow month-end | Daily refreshes |
| Audit prep burden | Auditor self-service |

---

## ROI Framework for Finance

### Cost Savings:
- **Avoid late fees**: $X per month eliminated
- **Reduce audit prep**: Y hours × $Z per hour saved
- **Faster close**: Reduce close window by N days

### Efficiency Gains:
- **70-90% time reduction**: Based on marketing's 93%
- **60% less debugging**: Cleaner, tested code
- **50-70% audit prep reduction**: Self-service docs

### Risk Reduction:
- **Catch errors early**: Before financial statements
- **Compliance**: Built-in control framework
- **Audit trail**: Complete lineage for regulators

**Total estimated ROI**: Measurable positive return within Q1
