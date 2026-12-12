---
title: "IsMemberOfAcctSchema()"
order: 128
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.33cdca
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# IsMemberOfAcctSchema()

A plsql function of the source database: it reads 4 table(s) and writes none, returns `boolean`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `db/oracle/functions/IsMemberOfAcctSchema.sql`
- language: plsql · fidelity: statements · statements recovered: 6
- arguments: `p_AD_Client_ID NUMBER, p_AD_Org_ID NUMBER, p_C_AcctSchema_ID NUMBER`
- returns: `boolean`
- also defined in `db/postgresql/functions/IsMemberOfAcctSchema.sql` (plpgsql)
- also defined in `migration-historic/i3.1/postgresql/201603031539_IDEMPIERE-3046.sql` (plpgsql)
- also defined in `migration-historic/i3.1/oracle/201603031539_IDEMPIERE-3046.sql` (plsql)

**Reads:** [AD_ORG](../../source/data-model/ad/ad_org.md), [AD_TREE](../../source/data-model/ad/ad_tree.md), [AD_TREENODE](../../source/data-model/ad/ad_treenode.md), [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 6 | `assign` |  |  |
| 7 | `assign` |  |  |
| 8 | `sql` |  | c_acctschema |
| 13 | `if` | `(v_count = 0 )` |  |
| 14 | · `sql` |  | ad_org, ad_tree, ad_treenode, c_acctschema |
| 31 | `return` |  |  |

