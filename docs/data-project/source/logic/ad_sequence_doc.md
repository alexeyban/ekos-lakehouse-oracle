---
title: "AD_Sequence_Doc()"
order: 74
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.fe492e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_Sequence_Doc()

- defined in: `db/oracle/procedures/AD_Sequence_Doc.sql`
- language: plsql · fidelity: statements · statements recovered: 8 · unrecovered: 0
- arguments: `p_SequenceName IN VARCHAR2, p_AD_Client_ID IN NUMBER, o_DocumentNo OUT VARCHAR2`

**Writes:** [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 26 | `block` |  |  |  |
| 27 | · `sql` |  |  |  |
| 37 | · `if` | `(v_NextNoSys <> -1 AND p_AD_Client_ID < 1000000)` |  |  |
| 38 | · · `sql` |  |  | ad_sequence |
| 42 | · · `assign` |  |  |  |
| 44 | · · `sql` |  |  | ad_sequence |
| 48 | · · `assign` |  |  |  |
| 53 | · `raise` |  |  |  |

