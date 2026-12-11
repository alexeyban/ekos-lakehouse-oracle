---
title: "get_Sysconfig()"
order: 119
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.694059
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# get_Sysconfig()

- defined in: `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql`
- language: plpgsql · fidelity: statements · statements recovered: 4 · unrecovered: 0
- arguments: `sysconfig_name ad_sysconfig.name%TYPE, defaultvalue ad_sysconfig.value%TYPE, client_id ad_sysconfig.ad_client_id%TYPE, org_id ad_sysconfig.ad_org_id%TYPE`
- returns: `ad_sysconfig.value%TYPE`
- also defined in `migration-historic/354a-360lts/postgresql/718_get_Sysconfig.sql` (plpgsql)
- also defined in `db/postgresql/functions/get_Sysconfig.sql` (plpgsql)
- also defined in `migration-historic/354a-360lts/oracle/718_get_Sysconfig.sql` (plsql)
- also defined in `db/oracle/functions/get_Sysconfig.sql` (plsql)

**Reads:** [AD_SYSCONFIG](../../source/data-model/ad/ad_sysconfig.md)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 1852 | `block` |  |  |  |
| 1853 | · `sql` |  | ad_sysconfig |  |
| 1860 | · `assign` |  |  |  |
| 1862 | `return` |  |  |  |

