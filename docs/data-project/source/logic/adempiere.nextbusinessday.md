---
title: "adempiere.nextbusinessday()"
order: 44
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.c42bc6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.nextbusinessday()

A plpgsql function of the source database: it reads 4 table(s) and writes none, returns `timestamp with time zone`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/nextbusinessday(p_date timestamp with time zone, p_ad_client_id numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 12
- arguments: `p_date timestamp with time zone, p_ad_client_id numeric`
- returns: `timestamp with time zone`

**Reads:** [AD_CLIENT](../../source/data-model/ad/ad_client.md), [AD_LANGUAGE](../../source/data-model/ad/ad_language.md), [C_COUNTRY](../../source/data-model/c/c_country.md), [C_NONBUSINESSDAY](../../source/data-model/c/c_nonbusinessday.md)

## Statements

| line | statement | reads |
|---|---|---|
| 38 | `assign` |  |
| 39 | `loop` |  |
| 40 | · `sql` |  |
| 45 | · `assign` |  |
| 46 | · `assign` |  |
| 47 | · `sql` | ad_client, ad_language, c_country |
| 53 | · `loop` | c_nonbusinessday |
| 59 | · · `exit` |  |
| 60 | · · `assign` |  |
| 61 | · · `assign` |  |
| 63 | · `exit` |  |
| 66 | `return` |  |

