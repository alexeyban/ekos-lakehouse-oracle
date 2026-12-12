---
title: "nextBusinessDay()"
order: 133
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.29b94a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# nextBusinessDay()

A plsql function of the source database: it reads 4 table(s) and writes none, returns `date`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/i2.0z/oracle/201401150958_IDEMPIERE-1588.sql`
- language: plsql · fidelity: statements · statements recovered: 12
- arguments: `p_Date in date, p_AD_Client_ID in number`
- returns: `date`
- also defined in `migration-historic/352a-353a/postgresql/343_nextBusinessDay.sql` (plpgsql)
- also defined in `db/oracle/functions/nextBusinessDay.sql` (plsql)
- also defined in `migration-historic/i2.0z/postgresql/201401150958_IDEMPIERE-1588.sql` (plpgsql)
- also defined in `migration-historic/320-330/oracle/006_BF_1721252_xe.sql` (plsql)
- also defined in `db/postgresql/functions/nextBusinessDay.sql` (plpgsql)
- also defined in `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql` (plpgsql)

**Reads:** [AD_CLIENT](../../source/data-model/ad/ad_client.md), [AD_LANGUAGE](../../source/data-model/ad/ad_language.md), [C_COUNTRY](../../source/data-model/c/c_country.md), [DUAL](../../source/data-model/other/dual.md)

## Statements

| line | statement | reads |
|---|---|---|
| 138 | `assign` |  |
| 139 | `sql` | ad_client, ad_language, c_country |
| 145 | `loop` |  |
| 146 | · `sql` | dual |
| 147 | · `assign` |  |
| 148 | · `assign` |  |
| 149 | · `loop` |  |
| 150 | · · `exit` |  |
| 151 | · · `assign` |  |
| 152 | · · `assign` |  |
| 154 | · `exit` |  |
| 157 | `return` |  |

