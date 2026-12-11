---
title: "adempiere.bompricelimit()"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.e07c03
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# adempiere.bompricelimit()

- defined in: `postgres://idempiere-db/adempiere/function/bompricelimit(product_id numeric, pricelist_version_id numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 6 · unrecovered: 0
- arguments: `product_id numeric, pricelist_version_id numeric`
- returns: `numeric`

**Reads:** [M_PRODUCT](../../source/data-model/m/m_product.md), [M_PRODUCTPRICE](../../source/data-model/m/m_productprice.md), `M_PRODUCT_BOM`

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 13 | `sql` |  | m_productprice |  |
| 19 | `if` | `(v_Price = 0)` |  |  |
| 20 | · `loop` |  | m_product, m_product_bom |  |
| 29 | · · `assign` |  |  |  |
| 30 | · · `assign` |  |  |  |
| 34 | `return` |  |  |  |

