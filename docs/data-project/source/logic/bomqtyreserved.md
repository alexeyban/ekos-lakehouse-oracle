---
title: "bomqtyreserved()"
order: 90
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.e43bd2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# bomqtyreserved()

A plpgsql function of the source database: it reads 5 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/i2.0/postgresql/201405160521_IDEMPIERE-1953.sql`
- language: plpgsql · fidelity: statements · statements recovered: 30
- arguments: `in p_product_id numeric, in p_warehouse_id numeric, in p_locator_id numeric`
- returns: `numeric`
- also defined in `db/oracle/functions/BOM_Qty_Reserved.sql` (plsql)
- also defined in `migration/iD11/postgresql/202411301155_IDEMPIERE-6329.sql` (plpgsql)
- also defined in `migration/iD13/postgresql/202602181112_IDEMPIERE-6849.sql` (plpgsql)
- also defined in `migration-historic/340s-351a/oracle/181_Bomqtyreserved.sql` (plsql)
- also defined in `migration-historic/352a-353a/postgresql/370_ASIFunctions.sql` (plpgsql)
- also defined in `migration/iD13/oracle/202602181112_IDEMPIERE-6849.sql` (plsql)
- also defined in `migration-historic/i1.0c/oracle/201309192024_IDEMPIERE-1370.sql` (plsql)
- also defined in `migration-historic/352a-353a/postgresql/315_replace_pljava_for34.sql` (plpgsql)
- also defined in `db/postgresql/functions/BOM_Qty_Reserved.sql` (plpgsql)
- also defined in `migration-historic/i1.0c/postgresql/201309192024_IDEMPIERE-1370.sql` (plpgsql)
- also defined in `migration/iD11/oracle/202412091327_IDEMPIERE-6329.sql` (plsql)
- also defined in `migration-historic/i2.0/postgresql/201404290949_Ticket_1003965.sql` (plpgsql)
- also defined in `migration-historic/i2.0/oracle/201405160521_IDEMPIERE-1953.sql` (plsql)
- also defined in `migration/iD11/postgresql/202412091327_IDEMPIERE-6329.sql` (plpgsql)
- also defined in `migration/iD11/oracle/202411301155_IDEMPIERE-6329.sql` (plsql)
- also defined in `migration-historic/i2.0/oracle/201404290949_Ticket_1003965.sql` (plsql)

**Reads:** [C_UOM](../../source/data-model/c/c_uom.md), [M_LOCATOR](../../source/data-model/m/m_locator.md), [M_PRODUCT](../../source/data-model/m/m_product.md), `M_PRODUCT_BOM`, [M_STORAGERESERVATION](../../source/data-model/m/m_storagereservation.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 371 | `assign` |  |  |
| 372 | `if` | `(v_Warehouse_ID IS NULL)` |  |
| 373 | · `if` | `(p_Locator_ID IS NULL)` |  |
| 374 | · · `return` |  |  |
| 376 | · · `sql` |  | m_locator |
| 381 | `if` | `(v_Warehouse_ID IS NULL)` |  |
| 382 | · `return` |  |  |
| 386 | `block` |  |  |
| 387 | · `sql` |  | m_product |
| 394 | · `return` |  |  |
| 398 | `if` | `(v_IsBOM='N' AND (v_ProductType<>'I' OR v_IsStocked='N')) / (v_IsStocked='Y')` |  |
| 399 | · `return` |  |  |
| 403 | · `sql` |  | m_storagereservation |
| 411 | · `return` |  |  |
| 415 | `loop` |  | m_product, m_product_bom |
| 427 | · `if` | `(bom.ProductType = 'I' AND bom.IsStocked = 'Y') / (bom.IsBOM = 'Y')` |  |
| 429 | · · `sql` |  | m_storagereservation |
| 437 | · · `sql` |  | c_uom, m_product |
| 442 | · · `assign` |  |  |
| 444 | · · `if` | `(v_ProductQty < v_Quantity)` |  |
| 445 | · · · `assign` |  |  |
| 449 | · · `assign` |  |  |
| 451 | · · `if` | `(v_ProductQty < v_Quantity)` |  |
| 452 | · · · `assign` |  |  |
| 458 | `if` | `(v_Quantity = 99999)` |  |
| 459 | · `return` |  |  |
| 462 | `if` | `(v_Quantity > 0)` |  |
| 464 | · `sql` |  | c_uom, m_product |
| 469 | · `return` |  |  |
| 471 | `return` |  |  |

