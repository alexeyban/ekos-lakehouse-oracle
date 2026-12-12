---
title: "ProductAttribute()"
order: 145
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.ad4239
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ProductAttribute()

A plpgsql function of the source database: it reads 4 table(s) and writes none, returns `VARCHAR`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/352a-353a/postgresql/316_replace_pljava_for352.sql`
- language: plpgsql · fidelity: statements · statements recovered: 14
- arguments: `p_M_AttributeSetInstance_ID     NUMERIC`
- returns: `VARCHAR`
- also defined in `migration/i8.1z/oracle/202011120940_IDEMPIERE-3862.sql` (plsql)
- also defined in `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql` (plpgsql)
- also defined in `migration/iD13/postgresql/202602260218_IDEMPIERE-6877.sql` (plpgsql)
- also defined in `migration/iD13/oracle/202602260218_IDEMPIERE-6877.sql` (plsql)
- also defined in `migration-historic/i2.1/oracle/201503041855_IDEMPIERE-2501.sql` (plsql)
- also defined in `migration-historic/352a-353a/postgresql/315_replace_pljava_for34.sql` (plpgsql)
- also defined in `db/postgresql/functions/ProductAttribute.sql` (plpgsql)
- also defined in `migration-historic/i2.1/postgresql/201503041855_IDEMPIERE-2501.sql` (plpgsql)
- also defined in `db/oracle/functions/ProductAttribute.sql` (plsql)

**Reads:** [M_ATTRIBUTE](../../source/data-model/m/m_attribute.md), [M_ATTRIBUTEINSTANCE](../../source/data-model/m/m_attributeinstance.md), [M_ATTRIBUTESET](../../source/data-model/m/m_attributeset.md), [M_ATTRIBUTESETINSTANCE](../../source/data-model/m/m_attributesetinstance.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 385 | `if` | `(p_M_AttributeSetInstance_ID > 0)` |  |
| 386 | · `sql` |  | m_attributeset, m_attributesetinstance |
| 395 | · `if` | `(v_SerNo IS NOT NULL)` |  |
| 396 | · · `assign` |  |  |
| 398 | · `if` | `(v_Lot IS NOT NULL)` |  |
| 399 | · · `assign` |  |  |
| 401 | · `if` | `(v_GuaranteeDate IS NOT NULL)` |  |
| 402 | · · `assign` |  |  |
| 406 | · `loop` |  | m_attribute, m_attributeinstance |
| 412 | · · `assign` |  |  |
| 415 | · `if` | `(LENGTH(v_NameAdd) > 0)` |  |
| 416 | · · `assign` |  |  |
| 418 | · · `assign` |  |  |
| 421 | `return` |  |  |

