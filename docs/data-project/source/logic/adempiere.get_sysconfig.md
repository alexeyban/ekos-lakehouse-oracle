---
title: "adempiere.get_sysconfig()"
order: 33
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.06695a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.get_sysconfig()

A plpgsql function of the source database: it reads 1 table(s) and writes none, returns `character varying`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/get_sysconfig(sysconfig_name character varying, defaultvalue character varying, client_id numeric, org_id numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 4
- arguments: `sysconfig_name character varying, defaultvalue character varying, client_id numeric, org_id numeric`
- returns: `character varying`

**Reads:** [AD_SYSCONFIG](../../source/data-model/ad/ad_sysconfig.md)

## Statements

| line | statement | reads |
|---|---|---|
| 9 | `block` |  |
| 10 | · `sql` | ad_sysconfig |
| 17 | · `assign` |  |
| 19 | `return` |  |

