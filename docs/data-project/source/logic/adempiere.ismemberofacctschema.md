---
title: "adempiere.ismemberofacctschema()"
order: 42
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.907026
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.ismemberofacctschema()

A plpgsql function of the source database: it reads 4 table(s) and writes none, returns `boolean`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/ismemberofacctschema(p_ad_client_id numeric, p_ad_org_id numeric, p_c_acctschema_id numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 6
- arguments: `p_ad_client_id numeric, p_ad_org_id numeric, p_c_acctschema_id numeric`
- returns: `boolean`

**Reads:** [AD_ORG](../../source/data-model/ad/ad_org.md), [AD_TREE](../../source/data-model/ad/ad_tree.md), [AD_TREENODE](../../source/data-model/ad/ad_treenode.md), [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 9 | `assign` |  |  |
| 10 | `assign` |  |  |
| 12 | `sql` |  | c_acctschema |
| 17 | `if` | `(v_count = 0 )` |  |
| 18 | · `sql` |  | ad_org, ad_tree, ad_treenode, c_acctschema |
| 34 | `return` |  |  |

