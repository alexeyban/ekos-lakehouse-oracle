---
title: "Bomqtyonhand()"
order: 85
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.c4fce0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Bomqtyonhand()

A plpgsql function of the source database: it reads 6 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/352a-353a/postgresql/370_ASIFunctions.sql`
- language: plpgsql · fidelity: statements · statements recovered: 28
- arguments: `Product_ID 		numeric, Warehouse_ID		numeric, Locator_ID		numeric	--	Only used, if warehouse is null`
- returns: `numeric`
- also defined in `migration/iD13/postgresql/202602181112_IDEMPIERE-6849.sql` (plpgsql)
- also defined in `migration/iD13/oracle/202602181112_IDEMPIERE-6849.sql` (plsql)
- also defined in `migration/iD11/postgresql/202411301155_IDEMPIERE-6329.sql` (plpgsql)
- also defined in `migration-historic/i1.0c/oracle/201309192024_IDEMPIERE-1370.sql` (plsql)
- also defined in `db/postgresql/functions/BOM_Qty_OnHand.sql` (plpgsql)
- also defined in `migration/iD11/postgresql/202412091327_IDEMPIERE-6329.sql` (plpgsql)
- also defined in `migration-historic/i2.0/postgresql/201405160521_IDEMPIERE-1953.sql` (plpgsql)
- also defined in `migration-historic/i2.0/oracle/201405160521_IDEMPIERE-1953.sql` (plsql)
- also defined in `db/oracle/functions/BOM_Qty_OnHand.sql` (plsql)
- also defined in `migration/iD11/oracle/202412091327_IDEMPIERE-6329.sql` (plsql)
- also defined in `migration-historic/i1.0c/postgresql/201309192024_IDEMPIERE-1370.sql` (plpgsql)
- also defined in `migration-historic/352a-353a/postgresql/315_replace_pljava_for34.sql` (plpgsql)
- also defined in `migration/iD11/oracle/202411301155_IDEMPIERE-6329.sql` (plsql)
- also defined in `migration-historic/340s-351a/oracle/182_Bomqtyonhand.sql` (plsql)
- also defined in `migration-historic/i2.1z/oracle/201506091830_IDEMPIERE-2668.sql` (plsql)
- also defined in `migration-historic/i2.1z/postgresql/201506091830_IDEMPIERE-2668.sql` (plpgsql)

**Reads:** [C_UOM](../../source/data-model/c/c_uom.md), [M_LOCATOR](../../source/data-model/m/m_locator.md), [M_PRODUCT](../../source/data-model/m/m_product.md), `M_STORAGE`, [PP_PRODUCT_BOM](../../source/data-model/pp/pp_product_bom.md), [PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 626 | `assign` |  |  |
| 627 | `if` | `(myWarehouse_ID IS NULL)` |  |
| 628 | · `if` | `(Locator_ID IS NULL)` |  |
| 629 | · · `return` |  |  |
| 631 | · · `sql` |  | m_locator |
| 636 | `if` | `(myWarehouse_ID IS NULL)` |  |
| 637 | · `return` |  |  |
| 642 | `block` |  |  |
| 643 | · `sql` |  | m_product |
| 650 | · `return` |  |  |
| 653 | `if` | `(v_IsBOM='N' AND (v_ProductType<>'I' OR v_IsStocked='N')) / (v_IsStocked='Y')` |  |
| 654 | · `return` |  |  |
| 658 | · `sql` |  | m_locator, m_storage |
| 666 | · `return` |  |  |
| 671 | `loop` |  | m_product, pp_product_bom, pp_product_bomline |
| 679 | · `if` | `(bom.ProductType = 'I' AND bom.IsStocked = 'Y') / (bom.IsBOM = 'Y')` |  |
| 681 | · · `sql` |  | m_locator, m_storage |
| 688 | · · `sql` |  | c_uom, m_product |
| 693 | · · `assign` |  |  |
| 695 | · · `if` | `(v_ProductQty < v_Quantity)` |  |
| 696 | · · · `assign` |  |  |
| 700 | · · `assign` |  |  |
| 702 | · · `if` | `(v_ProductQty < v_Quantity)` |  |
| 703 | · · · `assign` |  |  |
| 708 | `if` | `(v_Quantity > 0)` |  |
| 710 | · `sql` |  | c_uom, m_product |
| 715 | · `return` |  |  |
| 717 | `return` |  |  |

