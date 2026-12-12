---
title: "TR-138 ADEMPIERE__AD_REPLICATIONTABLE"
order: 537
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.eb2316
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-138 ADEMPIERE__AD_REPLICATIONTABLE

How `silver_ADEMPIERE.AD_REPLICATIONTABLE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-138 |
| Input | `bronze_idem_ADEMPIERE.AD_REPLICATIONTABLE` (from [ADEMPIERE.AD_REPLICATIONTABLE](../../source/data-model/ad/ad_replicationtable.md)) |
| Output | `silver_ADEMPIERE.AD_REPLICATIONTABLE` — [model page](../../target/silver/tables/adempiere__ad_replicationtable.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_REPLICATIONTABLE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_REPLICATIONTABLE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_REPLICATIONTABLE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_REPLICATIONTABLE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_REPLICATIONSTRATEGY_ID`, `AD_TABLE_ID`, `REPLICATIONTYPE`, `ENTITYTYPE`, `DESCRIPTION` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-076 | `ADEMPIERE__AD_REPLICATIONTABLE`.`REPLICATIONTYPE`: accepted values `B` Broadcast, `L` Local, `M` Merge, `R` Reference (from application code). | accepted values `B` Broadcast, `L` Local, `M` Merge, `R` Reference: not run |
| CON-1532 | `silver_ADEMPIERE.AD_REPLICATIONTABLE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_REPLICATIONSTRATEGY_ID`, `AD_REPLICATIONTABLE_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `REPLICATIONTYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2378 | `silver_ADEMPIERE.AD_REPLICATIONTABLE` has one row per `AD_REPLICATIONTABLE_ID`. | unique: not run |
| CON-3562 | `ADEMPIERE__AD_REPLICATIONTABLE`.`AD_REPLICATIONSTRATEGY_ID` references ADEMPIERE__AD_REPLICATIONSTRATEGY."AD_REPLICATIONSTRATEGY_ID". | relationships → ADEMPIERE__AD_REPLICATIONSTRATEGY."AD_REPLICATIONSTRATEGY_ID": not run |
| CON-3563 | `ADEMPIERE__AD_REPLICATIONTABLE`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3564 | `ADEMPIERE__AD_REPLICATIONTABLE`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_REPLICATIONTABLE_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_REPLICATIONTABLE` — [model page](../../target/silver/tables/adempiere__ad_replicationtable.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_replicationtable-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
