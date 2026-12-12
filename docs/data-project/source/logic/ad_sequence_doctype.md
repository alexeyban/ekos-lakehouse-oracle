---
title: "AD_Sequence_DocType()"
order: 75
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.369c88
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_Sequence_DocType()

A plsql function of the source database: it reads 1 table(s) and writes 1. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `db/oracle/procedures/AD_Sequence_DocType.sql`
- language: plsql · fidelity: statements · statements recovered: 15
- arguments: `p_DocType_ID IN NUMBER, p_ID IN NUMBER, p_DocumentNo OUT VARCHAR2`

**Reads:** [C_DOCTYPE](../../source/data-model/c/c_doctype.md)

**Writes:** [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md)

## Statements

| line | statement | condition | writes |
|---|---|---|---|
| 30 | `block` |  |  |
| 32 | · `block` |  |  |
| 33 | · · `sql` |  |  |
| 41 | · · `sql` |  |  |
| 44 | · `if` | `(v_Sequence_ID IS NULL)` |  |
| 45 | · · `assign` |  |  |
| 46 | · · `perform` |  |  |
| 47 | · · `return` |  |  |
| 51 | · `sql` |  |  |
| 61 | · `if` | `(v_NextNoSys <> -1 AND p_ID < 1000000)` |  |
| 62 | · · `sql` |  | ad_sequence |
| 65 | · · `assign` |  |  |
| 67 | · · `sql` |  | ad_sequence |
| 70 | · · `assign` |  |  |
| 76 | · `raise` |  |  |

reads is given for 1 of 15 rows only: 33 (c_doctype).

