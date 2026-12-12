---
title: "AD_Sequence_Next()"
order: 76
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.788d98
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_Sequence_Next()

A plsql function of the source database: it writes 1 table(s). Below: where it is defined, the tables it uses and its statements in order.

- defined in: `db/oracle/procedures/AD_Sequence_Next.sql`
- language: plsql · fidelity: statements · statements recovered: 9
- arguments: `p_TableName IN VARCHAR2, p_ID IN NUMBER, p_NextNo OUT NUMBER`

**Writes:** [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md)

## Called by

| kind | name |
|---|---|
| Procedure | `AD_Synchronize` |

## Statements

| line | statement | condition | writes |
|---|---|---|---|
| 25 | `block` |  |  |
| 26 | · `assign` |  |  |
| 27 | · `sql` |  |  |
| 36 | · `assign` |  |  |
| 37 | · `if` | `(v_NextNoSys <> -1 AND p_ID < 1000000)` |  |
| 38 | · · `sql` |  | ad_sequence |
| 42 | · · `assign` |  |  |
| 44 | · · `sql` |  | ad_sequence |
| 52 | · `raise` |  |  |

