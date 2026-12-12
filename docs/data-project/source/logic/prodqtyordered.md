---
title: "prodqtyordered()"
order: 143
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.ffd8a1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# prodqtyordered()

A plsql function of the source database: it reads 4 table(s) and writes none, returns `NUMBER`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/360lts-i1.0a/oracle/866_IDEMPIERE-246_Manufacturing_Light_fixes.sql`
- language: plsql · fidelity: statements · statements recovered: 15
- arguments: `p_product_id NUMBER, p_warehouse_id NUMBER`
- returns: `NUMBER`
- also defined in `migration-historic/360lts-i1.0a/postgresql/866_IDEMPIERE-246_Manufacturing_Light_fixes.sql` (plpgsql)
- also defined in `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql` (plpgsql)
- also defined in `db/oracle/functions/prodqtyordered.sql` (plsql)
- also defined in `db/postgresql/functions/prodqtyordered.sql` (plpgsql)

**Reads:** [C_UOM](../../source/data-model/c/c_uom.md), [M_LOCATOR](../../source/data-model/m/m_locator.md), [M_PRODUCT](../../source/data-model/m/m_product.md), [M_PRODUCTIONLINE](../../source/data-model/m/m_productionline.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 94 | `assign` |  |  |
| 95 | `if` | `(v_Warehouse_ID IS NULL)` |  |
| 96 | · `return` |  |  |
| 100 | `block` |  |  |
| 101 | · `sql` |  | m_product |
| 112 | · `return` |  |  |
| 115 | `if` | `(v_IsStocked='Y')` |  |
| 117 | · `sql` |  | m_locator, m_productionline |
| 130 | · `return` |  |  |
| 133 | `if` | `(v_Quantity = 99999)` |  |
| 134 | · `return` |  |  |
| 136 | `if` | `(v_Quantity > 0)` |  |
| 138 | · `sql` |  | c_uom, m_product |
| 145 | · `return` |  |  |
| 147 | `return` |  |  |

