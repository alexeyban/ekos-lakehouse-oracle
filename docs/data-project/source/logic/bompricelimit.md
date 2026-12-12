---
title: "BOMPRICELIMIT()"
order: 80
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.3daeb1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# BOMPRICELIMIT()

A plsql function of the source database: it reads 1 table(s) and writes none, returns `NUMBER`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/i1.0c/oracle/201309192024_IDEMPIERE-1370.sql`
- language: plsql · fidelity: statements · statements recovered: 6
- arguments: `Product_ID IN NUMBER, PriceList_Version_ID IN NUMBER`
- returns: `NUMBER`
- also defined in `db/oracle/functions/BOM_PriceLimit.sql` (plsql)
- also defined in `migration-historic/i2.0/postgresql/201405160521_IDEMPIERE-1953.sql` (plpgsql)
- also defined in `migration-historic/340s-351a/oracle/183_Bompricelimit.sql` (plsql)
- also defined in `migration/iD11/postgresql/202412091327_IDEMPIERE-6329.sql` (plpgsql)
- also defined in `migration/iD11/oracle/202412091327_IDEMPIERE-6329.sql` (plsql)
- also defined in `migration/iD11/postgresql/202411301155_IDEMPIERE-6329.sql` (plpgsql)
- also defined in `migration-historic/352a-353a/postgresql/315_replace_pljava_for34.sql` (plpgsql)
- also defined in `migration/iD12/postgresql/202602101428_IDEMPIERE-6845.sql` (plpgsql)
- also defined in `migration-historic/i2.1/postgresql/201505201243_IDEMPIERE-2625.sql` (plpgsql)
- also defined in `migration/iD11/oracle/202411301155_IDEMPIERE-6329.sql` (plsql)
- also defined in `migration-historic/i1.0c/postgresql/201309192024_IDEMPIERE-1370.sql` (plpgsql)
- also defined in `migration-historic/i2.1/oracle/201505201243_IDEMPIERE-2625.sql` (plsql)
- also defined in `migration/iD12/oracle/202602101428_IDEMPIERE-6845.sql` (plsql)
- also defined in `migration-historic/i2.0/oracle/201405160521_IDEMPIERE-1953.sql` (plsql)
- also defined in `migration/iD11/postgresql/202406072206_IDEMPIERE-6167.sql` (plpgsql)
- also defined in `db/postgresql/functions/BOM_PriceLimit.sql` (plpgsql)
- also defined in `migration/iD11/oracle/202406072206_IDEMPIERE-6167.sql` (plsql)

**Reads:** [M_PRODUCTPRICE](../../source/data-model/m/m_productprice.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 34 | `sql` |  | m_productprice |
| 41 | `if` | `(v_Price = 0)` |  |
| 42 | · `loop` |  |  |
| 43 | · · `assign` |  |  |
| 44 | · · `assign` |  |  |
| 48 | `return` |  |  |

