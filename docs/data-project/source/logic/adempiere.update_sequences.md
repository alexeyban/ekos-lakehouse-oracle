---
title: "adempiere.update_sequences()"
order: 62
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.c00878
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.update_sequences()

A plpgsql function of the source database: it reads 2 table(s) and writes none, returns `void`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/update_sequences()`
- language: plpgsql · fidelity: statements · statements recovered: 31
- returns: `void`

**Reads:** [AD_COLUMN](../../source/data-model/ad/ad_column.md), [AD_TABLE](../../source/data-model/ad/ad_table.md)

## Statements

| line | statement | condition |
|---|---|---|
| 20 | `loop` |  |
| 30 | · `assign` |  |
| 39 | · `assign` |  |
| 40 | · `block` |  |
| 41 | · · `dynamic_execute` |  |
| 45 | · · `assign` |  |
| 48 | · `if` | `ok` |
| 49 | · · `assign` |  |
| 50 | · · `if` | `currentnextsys IS NULL` |
| 52 | · · · `assign` |  |
| 55 | · · `sql` |  |
| 60 | · · `assign` |  |
| 69 | · · `dynamic_execute` |  |
| 71 | · · `if` | `currentnext IS NULL` |
| 73 | · · · `assign` |  |
| 76 | · · `sql` |  |
| 81 | · · `if` | `isnativeseqon ='Y'` |
| 82 | · · · `assign` |  |
| 89 | · · · `block` |  |
| 90 | · · · · `dynamic_execute` |  |
| 93 | · · · · `assign` |  |
| 94 | · · · · `dynamic_execute` |  |
| 95 | · · · · `dynamic_execute` |  |
| 98 | · · · `assign` |  |
| 103 | · · · `dynamic_execute` |  |
| 106 | · · `if` | `currentnextsys <> currentseqsys OR (currentnext <> currentseq AND isnativeseqon ='N')` |
| 108 | · · · `assign` |  |
| 116 | · · · `dynamic_execute` |  |
| 118 | · · `if` | `currentseq < currentnext AND isnativeseqon ='Y'` |
| 119 | · · · `assign` |  |
| 125 | · · · `dynamic_execute` |  |

reads is given for 1 of 31 rows only: 20 (ad_column, ad_table).

