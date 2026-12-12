---
title: "TR-137 ADEMPIERE__AD_REPLICATIONSTRATEGY"
order: 536
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.72dfa0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-137 ADEMPIERE__AD_REPLICATIONSTRATEGY

How `silver_ADEMPIERE.AD_REPLICATIONSTRATEGY` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-137 |
| Input | `bronze_idem_ADEMPIERE.AD_REPLICATIONSTRATEGY` (from [ADEMPIERE.AD_REPLICATIONSTRATEGY](../../source/data-model/ad/ad_replicationstrategy.md)) |
| Output | `silver_ADEMPIERE.AD_REPLICATIONSTRATEGY` — [model page](../../target/silver/tables/adempiere__ad_replicationstrategy.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_REPLICATIONSTRATEGY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_REPLICATIONSTRATEGY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_REPLICATIONSTRATEGY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_REPLICATIONSTRATEGY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `ENTITYTYPE`, `EXP_PROCESSOR_ID` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1531 | `silver_ADEMPIERE.AD_REPLICATIONSTRATEGY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_REPLICATIONSTRATEGY_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2377 | `silver_ADEMPIERE.AD_REPLICATIONSTRATEGY` has one row per `AD_REPLICATIONSTRATEGY_ID`. | unique: not run |
| CON-3560 | `ADEMPIERE__AD_REPLICATIONSTRATEGY`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-3561 | `ADEMPIERE__AD_REPLICATIONSTRATEGY`.`EXP_PROCESSOR_ID` references ADEMPIERE__EXP_PROCESSOR."EXP_PROCESSOR_ID". | relationships → ADEMPIERE__EXP_PROCESSOR."EXP_PROCESSOR_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_REPLICATIONSTRATEGY_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_REPLICATIONSTRATEGY` — [model page](../../target/silver/tables/adempiere__ad_replicationstrategy.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_replicationstrategy-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
