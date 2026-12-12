---
title: "BOMQTYONHANDFORRESERVATION()"
order: 87
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.63022c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# BOMQTYONHANDFORRESERVATION()

A plsql function of the source database: it reads 5 table(s) and writes none, returns `NUMBER`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration/iD13/oracle/202602181112_IDEMPIERE-6849.sql`
- language: plsql · fidelity: statements · statements recovered: 29
- arguments: `Product_ID IN NUMBER, Warehouse_ID IN NUMBER, Locator_ID IN NUMBER`
- returns: `NUMBER`
- also defined in `db/postgresql/functions/BOM_Qty_OnHandForReservation.sql` (plpgsql)
- also defined in `db/oracle/functions/BOM_Qty_OnHandForReservation.sql` (plsql)
- also defined in `migration/iD13/postgresql/202602181112_IDEMPIERE-6849.sql` (plpgsql)
- also defined in `migration-historic/i2.1z/oracle/201506091830_IDEMPIERE-2668.sql` (plsql)
- also defined in `migration/iD11/postgresql/202412091327_IDEMPIERE-6329.sql` (plpgsql)
- also defined in `migration-historic/i2.1z/postgresql/201506091830_IDEMPIERE-2668.sql` (plpgsql)
- also defined in `migration/iD11/oracle/202411301155_IDEMPIERE-6329.sql` (plsql)
- also defined in `migration/iD11/oracle/202412091327_IDEMPIERE-6329.sql` (plsql)
- also defined in `migration/iD11/postgresql/202411301155_IDEMPIERE-6329.sql` (plpgsql)

**Reads:** [C_UOM](../../source/data-model/c/c_uom.md), [M_LOCATOR](../../source/data-model/m/m_locator.md), [M_LOCATORTYPE](../../source/data-model/m/m_locatortype.md), [M_PRODUCT](../../source/data-model/m/m_product.md), [M_STORAGEONHAND](../../source/data-model/m/m_storageonhand.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 161 | `assign` |  |  |
| 162 | `if` | `(myWarehouse_ID IS NULL)` |  |
| 163 | · `if` | `(Locator_ID IS NULL)` |  |
| 164 | · · `return` |  |  |
| 166 | · · `sql` |  | m_locator |
| 171 | `if` | `(myWarehouse_ID IS NULL)` |  |
| 172 | · `return` |  |  |
| 177 | `block` |  |  |
| 178 | · `sql` |  | m_product |
| 185 | · `return` |  |  |
| 188 | `if` | `(IsBOM='N' AND (ProductType<>'I' OR IsStocked='N')) / (IsStocked='Y')` |  |
| 189 | · `return` |  |  |
| 193 | · `sql` |  | m_locator, m_locatortype, m_storageonhand |
| 202 | · `return` |  |  |
| 207 | `loop` |  |  |
| 209 | · `if` | `(bom.ProductType = 'I' AND bom.IsStocked = 'Y') / (bom.IsBOM = 'Y' AND bom.IsVerified = 'Y')` |  |
| 211 | · · `sql` |  | m_locator, m_locatortype, m_storageonhand |
| 219 | · · `if` | `bom.BOMQty = 0` |  |
| 220 | · · · `return` |  |  |
| 223 | · · `assign` |  |  |
| 225 | · · `if` | `(ProductQty < Quantity)` |  |
| 226 | · · · `assign` |  |  |
| 230 | · · `assign` |  |  |
| 232 | · · `if` | `(ProductQty < Quantity)` |  |
| 233 | · · · `assign` |  |  |
| 238 | `if` | `(Quantity > 0)` |  |
| 240 | · `sql` |  | c_uom, m_product |
| 245 | · `return` |  |  |
| 247 | `return` |  |  |

