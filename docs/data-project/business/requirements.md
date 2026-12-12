---
title: "Requirements and implemented constraints"
order: 13
ekos_generated: true
doc_id: BUS-REQ
purpose: "Stated requirements (REQ) and the constraints the systems already enforce (CON)."
owner: "Business Analyst"
status: generated
version: 2.cd9231
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Requirements and implemented constraints

**Implemented constraints. No stated requirements were provided.** Add them in this format:

```yaml
# <pipeline>/docs/requirements.yaml (or `requirements = [...]` in lakehouse-docs.toml)
requirements:
  - id: REQ-001              # optional: kept when free, else the next number
    title: Monthly revenue per customer
    text: Finance needs revenue per customer and month, net of refunds.
    source: Retention team brief, 2026-10
    implemented_by: [rentals_by_customer_month.revenue]
```
A mart can also state `implements: [REQ-001]` in its front matter.

## Implemented constraints

What the source and the pipeline enforce, with where each is checked and the last result.

| Kind | Constraints | Ids | Enforced by |
|---|---|---|---|
| foreign key | 3397 | CON-3084 to CON-6480 | foreign key of `ADEMPIERE.AD_ALERTPROCESSOR`<br>foreign key of `ADEMPIERE.AD_ALERTRECIPIENT`<br>foreign key of `ADEMPIERE.AD_ALERTRULE` |
| load mode | 849 | CON-1000 to CON-999 | bronze loader, plan decision for `ADEMPIERE.AD_ALERTPROCESSOR`<br>bronze loader, plan decision for `ADEMPIERE.AD_ALERTRECIPIENT`<br>bronze loader, plan decision for `ADEMPIERE.AD_ALERTRULE` |
| not null | 846 | CON-1395 to CON-2240 | NOT NULL columns of `ADEMPIERE.AD_ALERTPROCESSOR`<br>NOT NULL columns of `ADEMPIERE.AD_ALERTRECIPIENT`<br>NOT NULL columns of `ADEMPIERE.AD_ALERTRULE` |
| primary key | 843 | CON-2241 to CON-3083 | source primary key of `ADEMPIERE.AD_ALERTPROCESSOR`<br>source primary key of `ADEMPIERE.AD_ALERTRECIPIENT`<br>source primary key of `ADEMPIERE.AD_ALERTRULE` |
| code assumption | 541 | CON-001 to CON-541 | application code |

Each of these is listed with its columns and last result on the [transformation specification](../target/transformations/index.md) of the table it constrains; `_model/requirements.yaml` holds every one.

| ID | Constraint | Kind | Enforced by | Checked by |
|---|---|---|---|---|
| CON-542 | `gold.category_region_sales` has one row per `month`, `product_category`, `region`. | grain | mart definition `marts/category_region_sales.md` (grain) | unique combination (month, product_category, region) on `gold__category_region_sales`: not run |
| CON-543 | `gold.invoices_by_month` has one row per `month`. | grain | mart definition `marts/invoices_by_month.md` (grain) | unique combination (month) on `gold__invoices_by_month`: not run |
| CON-544 | `gold.orders_per_customer` has one row per `month`, `customer`. | grain | mart definition `marts/orders_per_customer.md` (grain) | unique combination (month, customer) on `gold__orders_per_customer`: not run |
| CON-545 | `gold.sales_by_month` has one row per `month`, `customer`. | grain | mart definition `marts/sales_by_month.md` (grain) | unique combination (month, customer) on `gold__sales_by_month`: not run |
