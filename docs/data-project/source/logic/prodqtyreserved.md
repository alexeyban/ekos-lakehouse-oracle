---
title: "prodqtyreserved()"
order: 144
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.aa1c20
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# prodqtyreserved()

- defined in: `db/postgresql/functions/prodqtyreserved.sql`
- language: plpgsql · fidelity: statements · statements recovered: 15 · unrecovered: 0
- arguments: `p_product_id numeric, p_warehouse_id numeric`
- returns: `numeric`
- also defined in `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql` (plpgsql)
- also defined in `db/oracle/functions/prodqtyreserved.sql` (plsql)
- also defined in `migration-historic/360lts-i1.0a/postgresql/866_IDEMPIERE-246_Manufacturing_Light_fixes.sql` (plpgsql)
- also defined in `migration-historic/360lts-i1.0a/oracle/866_IDEMPIERE-246_Manufacturing_Light_fixes.sql` (plsql)

**Reads:** [C_UOM](../../source/data-model/c/c_uom.md), [M_LOCATOR](../../source/data-model/m/m_locator.md), [M_PRODUCT](../../source/data-model/m/m_product.md), [M_PRODUCTIONLINE](../../source/data-model/m/m_productionline.md)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 14 | `assign` |  |  |  |
| 15 | `if` | `(v_Warehouse_ID IS NULL)` |  |  |
| 16 | · `return` |  |  |  |
| 21 | `block` |  |  |  |
| 22 | · `sql` |  | m_product |  |
| 29 | · `return` |  |  |  |
| 33 | `if` | `(v_IsStocked='Y')` |  |  |
| 35 | · `sql` |  | m_locator, m_productionline |  |
| 42 | · `return` |  |  |  |
| 46 | `if` | `(v_Quantity = 99999)` |  |  |
| 47 | · `return` |  |  |  |
| 50 | `if` | `(v_Quantity > 0)` |  |  |
| 52 | · `sql` |  | c_uom, m_product |  |
| 57 | · `return` |  |  |  |
| 59 | `return` |  |  |  |

