---
title: "TR-548 ADEMPIERE__EXP_PROCESSOR"
order: 947
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.353817
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-548 ADEMPIERE__EXP_PROCESSOR

How `silver_ADEMPIERE.EXP_PROCESSOR` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-548 |
| Input | `bronze_idem_ADEMPIERE.EXP_PROCESSOR` (from [ADEMPIERE.EXP_PROCESSOR](../../source/data-model/exp/exp_processor.md)) |
| Output | `silver_ADEMPIERE.EXP_PROCESSOR` — [model page](../../target/silver/tables/adempiere__exp_processor.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.EXP_PROCESSOR`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `EXP_PROCESSOR_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `EXP_PROCESSOR_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `EXP_PROCESSOR_ID`, `EXP_PROCESSOR_TYPE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `HELP` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1940 | `silver_ADEMPIERE.EXP_PROCESSOR`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `EXP_PROCESSOR_ID`, `EXP_PROCESSOR_TYPE_ID`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (11 columns): not run 11 |
| CON-2784 | `silver_ADEMPIERE.EXP_PROCESSOR` has one row per `EXP_PROCESSOR_ID`. | unique: not run |
| CON-5212 | `ADEMPIERE__EXP_PROCESSOR`.`EXP_PROCESSOR_TYPE_ID` references ADEMPIERE__EXP_PROCESSOR_TYPE."EXP_PROCESSOR_TYPE_ID". | relationships → ADEMPIERE__EXP_PROCESSOR_TYPE."EXP_PROCESSOR_TYPE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each EXP_PROCESSOR_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.EXP_PROCESSOR` — [model page](../../target/silver/tables/adempiere__exp_processor.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__exp_processor-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
