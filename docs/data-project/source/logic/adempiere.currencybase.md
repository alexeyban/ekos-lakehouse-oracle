---
title: "adempiere.currencybase()"
order: 20
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.d12300
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.currencybase()

A plpgsql function of the source database: it reads 2 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/currencybase(p_amount numeric, p_curfrom_id numeric, p_convdate timestamp with time zone, p_client_id numeric, p_org_id numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 6
- arguments: `p_amount numeric, p_curfrom_id numeric, p_convdate timestamp with time zone, p_client_id numeric, p_org_id numeric`
- returns: `numeric`

**Reads:** [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md), [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 30 | `sql` |  | ad_clientinfo, c_acctschema |
| 36 | `if` | `(v_CurTo_ID IS NULL)` |  |
| 37 | · `return` |  |  |
| 40 | `if` | `(p_CurFrom_ID = v_CurTo_ID)` |  |
| 41 | · `return` |  |  |
| 44 | `return` |  |  |

