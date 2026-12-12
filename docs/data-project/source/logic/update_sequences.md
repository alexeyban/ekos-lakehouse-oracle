---
title: "update_sequences()"
order: 153
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.36a1ca
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# update_sequences()

A plpgsql function of the source database: it reads 2 table(s) and writes none, returns `void`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration/processes_post_migration/postgresql/03_update_sequences.sql`
- language: plpgsql · fidelity: statements · statements recovered: 31
- returns: `void`

**Reads:** [AD_COLUMN](../../source/data-model/ad/ad_column.md), [AD_TABLE](../../source/data-model/ad/ad_table.md)

## Statements

| line | statement | condition |
|---|---|---|
| 18 | `loop` |  |
| 28 | · `assign` |  |
| 37 | · `assign` |  |
| 38 | · `block` |  |
| 39 | · · `dynamic_execute` |  |
| 43 | · · `assign` |  |
| 46 | · `if` | `ok` |
| 47 | · · `assign` |  |
| 48 | · · `if` | `currentnextsys IS NULL` |
| 50 | · · · `assign` |  |
| 53 | · · `sql` |  |
| 58 | · · `assign` |  |
| 67 | · · `dynamic_execute` |  |
| 69 | · · `if` | `currentnext IS NULL` |
| 71 | · · · `assign` |  |
| 74 | · · `sql` |  |
| 79 | · · `if` | `isnativeseqon ='Y'` |
| 80 | · · · `assign` |  |
| 87 | · · · `block` |  |
| 88 | · · · · `dynamic_execute` |  |
| 91 | · · · · `assign` |  |
| 92 | · · · · `dynamic_execute` |  |
| 93 | · · · · `dynamic_execute` |  |
| 96 | · · · `assign` |  |
| 101 | · · · `dynamic_execute` |  |
| 104 | · · `if` | `currentnextsys <> currentseqsys OR (currentnext <> currentseq AND isnativeseqon ='N')` |
| 106 | · · · `assign` |  |
| 114 | · · · `dynamic_execute` |  |
| 116 | · · `if` | `currentseq < currentnext AND isnativeseqon ='Y'` |
| 117 | · · · `assign` |  |
| 123 | · · · `dynamic_execute` |  |

reads is given for 1 of 31 rows only: 18 (ad_column, ad_table).

