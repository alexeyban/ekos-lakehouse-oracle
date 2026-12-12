---
title: "adempiere.bomqtyordered()"
order: 16
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.99a8b4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.bomqtyordered()

A plpgsql function of the source database: it reads 5 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/bomqtyordered(p_product_id numeric, p_warehouse_id numeric, p_locator_id numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 29
- arguments: `p_product_id numeric, p_warehouse_id numeric, p_locator_id numeric`
- returns: `numeric`

**Reads:** [C_UOM](../../source/data-model/c/c_uom.md), [M_LOCATOR](../../source/data-model/m/m_locator.md), [M_PRODUCT](../../source/data-model/m/m_product.md), `M_PRODUCT_BOM`, [M_STORAGERESERVATION](../../source/data-model/m/m_storagereservation.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 17 | `assign` |  |  |
| 18 | `if` | `(v_Warehouse_ID IS NULL)` |  |
| 19 | · `if` | `(p_Locator_ID IS NULL)` |  |
| 20 | · · `return` |  |  |
| 22 | · · `sql` |  | m_locator |
| 27 | `if` | `(v_Warehouse_ID IS NULL)` |  |
| 28 | · `return` |  |  |
| 32 | `block` |  |  |
| 33 | · `sql` |  | m_product |
| 40 | · `return` |  |  |
| 44 | `if` | `(v_IsBOM='N' AND (v_ProductType<>'I' OR v_IsStocked='N')) / (v_IsStocked='Y')` |  |
| 45 | · `return` |  |  |
| 49 | · `sql` |  | m_storagereservation |
| 57 | · `return` |  |  |
| 61 | `loop` |  | m_product, m_product_bom |
| 71 | · `if` | `(bom.ProductType = 'I' AND bom.IsStocked = 'Y') / (bom.IsBOM = 'Y' AND BOM.IsVerified = 'Y')` |  |
| 73 | · · `sql` |  | m_storagereservation |
| 81 | · · `assign` |  |  |
| 84 | · · `if` | `(v_ProductQty < v_Quantity)` |  |
| 85 | · · · `assign` |  |  |
| 89 | · · `assign` |  |  |
| 91 | · · `if` | `(v_ProductQty < v_Quantity)` |  |
| 92 | · · · `assign` |  |  |
| 98 | `if` | `(v_Quantity = 99999)` |  |
| 99 | · `return` |  |  |
| 102 | `if` | `(v_Quantity > 0)` |  |
| 104 | · `sql` |  | c_uom, m_product |
| 109 | · `return` |  |  |
| 112 | `return` |  |  |

