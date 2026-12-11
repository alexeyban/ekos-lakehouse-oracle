---
title: "adempiere.prodqtyreserved()"
order: 54
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.f4582b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# adempiere.prodqtyreserved()

- defined in: `postgres://idempiere-db/adempiere/function/prodqtyreserved(p_product_id numeric, p_warehouse_id numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 15 · unrecovered: 0
- arguments: `p_product_id numeric, p_warehouse_id numeric`
- returns: `numeric`

**Reads:** [C_UOM](../../source/data-model/c/c_uom.md), [M_LOCATOR](../../source/data-model/m/m_locator.md), [M_PRODUCT](../../source/data-model/m/m_product.md), [M_PRODUCTIONLINE](../../source/data-model/m/m_productionline.md)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 16 | `assign` |  |  |  |
| 17 | `if` | `(v_Warehouse_ID IS NULL)` |  |  |
| 18 | · `return` |  |  |  |
| 23 | `block` |  |  |  |
| 24 | · `sql` |  | m_product |  |
| 31 | · `return` |  |  |  |
| 35 | `if` | `(v_IsStocked='Y')` |  |  |
| 37 | · `sql` |  | m_locator, m_productionline |  |
| 44 | · `return` |  |  |  |
| 48 | `if` | `(v_Quantity = 99999)` |  |  |
| 49 | · `return` |  |  |  |
| 52 | `if` | `(v_Quantity > 0)` |  |  |
| 54 | · `sql` |  | c_uom, m_product |  |
| 59 | · `return` |  |  |  |
| 61 | `return` |  |  |  |

