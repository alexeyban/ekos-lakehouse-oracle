---
title: "Bomqtyordered()"
order: 88
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.2a291f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Bomqtyordered()

A plsql function of the source database: it reads 4 table(s) and writes none, returns `NUMBER`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/340s-351a/oracle/179_Bomqtyordered.sql`
- language: plsql · fidelity: statements · statements recovered: 30
- arguments: `p_Product_ID IN NUMBER, p_Warehouse_ID IN NUMBER, p_Locator_ID IN NUMBER`
- returns: `NUMBER`
- also defined in `migration/iD11/oracle/202411301155_IDEMPIERE-6329.sql` (plsql)
- also defined in `migration-historic/i1.0c/oracle/201309192024_IDEMPIERE-1370.sql` (plsql)
- also defined in `db/oracle/functions/BOM_Qty_Ordered.sql` (plsql)
- also defined in `migration/iD11/postgresql/202412091327_IDEMPIERE-6329.sql` (plpgsql)
- also defined in `migration-historic/i2.0/postgresql/201404290949_Ticket_1003965.sql` (plpgsql)
- also defined in `migration/iD11/postgresql/202411301155_IDEMPIERE-6329.sql` (plpgsql)
- also defined in `migration-historic/352a-353a/postgresql/370_ASIFunctions.sql` (plpgsql)
- also defined in `migration/iD13/oracle/202602181112_IDEMPIERE-6849.sql` (plsql)
- also defined in `migration-historic/352a-353a/postgresql/315_replace_pljava_for34.sql` (plpgsql)
- also defined in `db/postgresql/functions/BOM_Qty_Ordered.sql` (plpgsql)
- also defined in `migration-historic/i2.0/oracle/201405160521_IDEMPIERE-1953.sql` (plsql)
- also defined in `migration/iD13/postgresql/202602181112_IDEMPIERE-6849.sql` (plpgsql)
- also defined in `migration-historic/i2.0/postgresql/201405160521_IDEMPIERE-1953.sql` (plpgsql)
- also defined in `migration-historic/i1.0c/postgresql/201309192024_IDEMPIERE-1370.sql` (plpgsql)
- also defined in `migration/iD11/oracle/202412091327_IDEMPIERE-6329.sql` (plsql)

**Reads:** [C_UOM](../../source/data-model/c/c_uom.md), [M_LOCATOR](../../source/data-model/m/m_locator.md), [M_PRODUCT](../../source/data-model/m/m_product.md), `M_STORAGE`

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 38 | `assign` |  |  |
| 39 | `if` | `(v_Warehouse_ID IS NULL)` |  |
| 40 | · `if` | `(p_Locator_ID IS NULL)` |  |
| 41 | · · `return` |  |  |
| 43 | · · `sql` |  | m_locator |
| 48 | `if` | `(v_Warehouse_ID IS NULL)` |  |
| 49 | · `return` |  |  |
| 54 | `block` |  |  |
| 55 | · `sql` |  | m_product |
| 62 | · `return` |  |  |
| 66 | `if` | `(v_IsBOM='N' AND (v_ProductType<>'I' OR v_IsStocked='N')) / (v_IsStocked='Y')` |  |
| 67 | · `return` |  |  |
| 71 | · `sql` |  | m_locator, m_storage |
| 78 | · `return` |  |  |
| 83 | `loop` |  |  |
| 85 | · `if` | `(bom.ProductType = 'I' AND bom.IsStocked = 'Y') / (bom.IsBOM = 'Y')` |  |
| 87 | · · `sql` |  | m_locator, m_storage |
| 94 | · · `sql` |  | c_uom, m_product |
| 99 | · · `assign` |  |  |
| 101 | · · `if` | `(v_ProductQty < v_Quantity)` |  |
| 102 | · · · `assign` |  |  |
| 106 | · · `assign` |  |  |
| 108 | · · `if` | `(v_ProductQty < v_Quantity)` |  |
| 109 | · · · `assign` |  |  |
| 115 | `if` | `(v_Quantity = 99999)` |  |
| 116 | · `return` |  |  |
| 119 | `if` | `(v_Quantity > 0)` |  |
| 121 | · `sql` |  | c_uom, m_product |
| 126 | · `return` |  |  |
| 129 | `return` |  |  |

