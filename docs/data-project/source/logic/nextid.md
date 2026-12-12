---
title: "nextid()"
order: 134
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.0845df
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# nextid()

A plpgsql function of the source database: it reads 1 table(s) and writes 1, returns `INTEGER`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/360lts-i1.0a/postgresql/921_IDEMPIERE-422_NativeSequence.sql`
- language: plpgsql · fidelity: statements · statements recovered: 12
- arguments: `p_AD_Sequence_ID 	IN 	INTEGER, p_System 		IN 	VARCHAR, o_NextID		OUT	INTEGER`
- returns: `INTEGER`
- also defined in `db/postgresql/functions/nextID.sql` (plpgsql)
- also defined in `migration-historic/352a-353a/postgresql/316_replace_pljava_for352.sql` (plpgsql)
- also defined in `migration-historic/352a-353a/postgresql/315_replace_pljava_for34.sql` (plpgsql)
- also defined in `db/oracle/procedures/nextID.sql` (plsql)
- also defined in `migration-historic/360lts-i1.0a/oracle/921_IDEMPIERE-422_NativeSequence.sql` (plsql)

**Reads:** [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md)

**Writes:** [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 24 | `block` |  |  |  |
| 28 | · `if` | `(p_System = 'Y')` |  |  |
| 29 | · · `raise` |  |  |  |
| 30 | · · `sql` |  | ad_sequence |  |
| 35 | · · `sql` |  |  | ad_sequence |
| 40 | · · `assign` |  |  |  |
| 41 | · · `if` | `Isnativeseqon = 'Y'` |  |  |
| 42 | · · · `sql` |  | ad_sequence |  |
| 47 | · · · `dynamic_execute` |  |  |  |
| 50 | · · · `sql` |  | ad_sequence |  |
| 55 | · · · `sql` |  |  | ad_sequence |
| 63 | · `raise` |  |  |  |

