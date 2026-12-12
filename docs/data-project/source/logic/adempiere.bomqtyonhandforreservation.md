---
title: "adempiere.bomqtyonhandforreservation()"
order: 15
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.6bade0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.bomqtyonhandforreservation()

A plpgsql function of the source database: it reads 6 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/bomqtyonhandforreservation(product_id numeric, warehouse_id numeric, locator_id numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 27
- arguments: `product_id numeric, warehouse_id numeric, locator_id numeric`
- returns: `numeric`

**Reads:** [C_UOM](../../source/data-model/c/c_uom.md), [M_LOCATOR](../../source/data-model/m/m_locator.md), [M_LOCATORTYPE](../../source/data-model/m/m_locatortype.md), [M_PRODUCT](../../source/data-model/m/m_product.md), `M_PRODUCT_BOM`, [M_STORAGEONHAND](../../source/data-model/m/m_storageonhand.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 18 | `assign` |  |  |
| 19 | `if` | `(myWarehouse_ID IS NULL)` |  |
| 20 | · `if` | `(Locator_ID IS NULL)` |  |
| 21 | · · `return` |  |  |
| 23 | · · `sql` |  | m_locator |
| 28 | `if` | `(myWarehouse_ID IS NULL)` |  |
| 29 | · `return` |  |  |
| 33 | `block` |  |  |
| 34 | · `sql` |  | m_product |
| 41 | · `return` |  |  |
| 44 | `if` | `(v_IsBOM='N' AND (v_ProductType<>'I' OR v_IsStocked='N')) / (v_IsStocked='Y')` |  |
| 45 | · `return` |  |  |
| 49 | · `sql` |  | m_locator, m_locatortype, m_storageonhand |
| 57 | · `return` |  |  |
| 61 | `loop` |  | m_product, m_product_bom |
| 70 | · `if` | `(bom.ProductType = 'I' AND bom.IsStocked = 'Y') / (bom.IsBOM = 'Y' AND bom.IsVerified = 'Y')` |  |
| 72 | · · `sql` |  | m_locator, m_locatortype, m_storageonhand |
| 80 | · · `assign` |  |  |
| 82 | · · `if` | `(v_ProductQty < v_Quantity)` |  |
| 83 | · · · `assign` |  |  |
| 87 | · · `assign` |  |  |
| 89 | · · `if` | `(v_ProductQty < v_Quantity)` |  |
| 90 | · · · `assign` |  |  |
| 95 | `if` | `(v_Quantity > 0)` |  |
| 97 | · `sql` |  | c_uom, m_product |
| 102 | · `return` |  |  |
| 104 | `return` |  |  |

