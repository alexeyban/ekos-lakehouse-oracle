---
title: "Dimensional model"
order: 49
ekos_generated: true
doc_id: DM-TGT-DIM
purpose: "Gold models classified as facts and dimensions, with the rule that classified them."
owner: "Data Architect"
status: generated
version: 2.d61300
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Dimensional model

Each gold mart classified for a dimensional reading. A mart is a **fact** when it has numeric measures and keys (`relationships` tests) to two or more other gold models, a **dimension** when other gold models reference it, else **other**. A mart definition's `kind: fact | dimension` overrides the rule.

| Mart | Class | Why |
|---|---|---|
| [gold__category_region_sales](../../target/gold/marts/category_region_sales.md) | other | keys to 0 gold model(s), a fact needs two |
| [gold__invoices_by_month](../../target/gold/marts/invoices_by_month.md) | other | keys to 0 gold model(s), a fact needs two |
| [gold__orders_per_customer](../../target/gold/marts/orders_per_customer.md) | other | keys to 0 gold model(s), a fact needs two |
| [gold__sales_by_month](../../target/gold/marts/sales_by_month.md) | other | keys to 0 gold model(s), a fact needs two |
