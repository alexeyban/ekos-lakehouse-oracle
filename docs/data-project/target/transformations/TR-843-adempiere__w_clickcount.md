---
title: "TR-843 ADEMPIERE__W_CLICKCOUNT"
order: 1242
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.191e5d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-843 ADEMPIERE__W_CLICKCOUNT

How `silver_ADEMPIERE.W_CLICKCOUNT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-843 |
| Input | `bronze_idem_ADEMPIERE.W_CLICKCOUNT` (from [ADEMPIERE.W_CLICKCOUNT](../../source/data-model/w/w_clickcount.md)) |
| Output | `silver_ADEMPIERE.W_CLICKCOUNT` — [model page](../../target/silver/tables/adempiere__w_clickcount.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.W_CLICKCOUNT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `W_CLICKCOUNT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `W_CLICKCOUNT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `W_CLICKCOUNT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `TARGETURL`, `C_BPARTNER_ID`, `W_CLICKCOUNT_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2234 | `silver_ADEMPIERE.W_CLICKCOUNT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `TARGETURL`, `UPDATED`, `UPDATEDBY`, `W_CLICKCOUNT_ID` never NULL. | not_null (10 columns): not run 10 |
| CON-3077 | `silver_ADEMPIERE.W_CLICKCOUNT` has one row per `W_CLICKCOUNT_ID`. | unique: not run |
| CON-6467 | `ADEMPIERE__W_CLICKCOUNT`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each W_CLICKCOUNT_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.W_CLICKCOUNT` — [model page](../../target/silver/tables/adempiere__w_clickcount.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__w_clickcount-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
