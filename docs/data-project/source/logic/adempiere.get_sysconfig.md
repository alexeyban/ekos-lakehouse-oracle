---
title: "adempiere.get_sysconfig()"
order: 33
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.e399ef
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# adempiere.get_sysconfig()

- defined in: `postgres://idempiere-db/adempiere/function/get_sysconfig(sysconfig_name character varying, defaultvalue character varying, client_id numeric, org_id numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 4 · unrecovered: 0
- arguments: `sysconfig_name character varying, defaultvalue character varying, client_id numeric, org_id numeric`
- returns: `character varying`

**Reads:** [AD_SYSCONFIG](../../source/data-model/ad/ad_sysconfig.md)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 9 | `block` |  |  |  |
| 10 | · `sql` |  | ad_sysconfig |  |
| 17 | · `assign` |  |  |  |
| 19 | `return` |  |  |  |

