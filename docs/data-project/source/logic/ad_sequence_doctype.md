---
title: "AD_Sequence_DocType()"
order: 75
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.ac18fd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_Sequence_DocType()

- defined in: `db/oracle/procedures/AD_Sequence_DocType.sql`
- language: plsql · fidelity: statements · statements recovered: 15 · unrecovered: 0
- arguments: `p_DocType_ID IN NUMBER, p_ID IN NUMBER, p_DocumentNo OUT VARCHAR2`

**Reads:** [C_DOCTYPE](../../source/data-model/c/c_doctype.md)

**Writes:** [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 30 | `block` |  |  |  |
| 32 | · `block` |  |  |  |
| 33 | · · `sql` |  | c_doctype |  |
| 41 | · · `sql` |  |  |  |
| 44 | · `if` | `(v_Sequence_ID IS NULL)` |  |  |
| 45 | · · `assign` |  |  |  |
| 46 | · · `perform` |  |  |  |
| 47 | · · `return` |  |  |  |
| 51 | · `sql` |  |  |  |
| 61 | · `if` | `(v_NextNoSys <> -1 AND p_ID < 1000000)` |  |  |
| 62 | · · `sql` |  |  | ad_sequence |
| 65 | · · `assign` |  |  |  |
| 67 | · · `sql` |  |  | ad_sequence |
| 70 | · · `assign` |  |  |  |
| 76 | · `raise` |  |  |  |

