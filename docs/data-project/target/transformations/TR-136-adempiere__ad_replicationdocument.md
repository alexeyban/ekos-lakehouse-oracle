---
title: "TR-136 ADEMPIERE__AD_REPLICATIONDOCUMENT"
order: 535
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.925f68
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-136 ADEMPIERE__AD_REPLICATIONDOCUMENT

How `silver_ADEMPIERE.AD_REPLICATIONDOCUMENT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-136 |
| Input | `bronze_idem_ADEMPIERE.AD_REPLICATIONDOCUMENT` (from [ADEMPIERE.AD_REPLICATIONDOCUMENT](../../source/data-model/ad/ad_replicationdocument.md)) |
| Output | `silver_ADEMPIERE.AD_REPLICATIONDOCUMENT` — [model page](../../target/silver/tables/adempiere__ad_replicationdocument.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_REPLICATIONDOCUMENT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_REPLICATIONDOCUMENT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_REPLICATIONDOCUMENT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_REPLICATIONDOCUMENT_ID`, `AD_REPLICATIONSTRATEGY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DESCRIPTION`, `C_DOCTYPE_ID`, `REPLICATIONTYPE`, `AD_TABLE_ID` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-075 | `ADEMPIERE__AD_REPLICATIONDOCUMENT`.`REPLICATIONTYPE`: accepted values `B` Broadcast, `L` Local, `M` Merge, `R` Reference (from application code). | accepted values `B` Broadcast, `L` Local, `M` Merge, `R` Reference: not run |
| CON-1530 | `silver_ADEMPIERE.AD_REPLICATIONDOCUMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_REPLICATIONDOCUMENT_ID`, `AD_REPLICATIONSTRATEGY_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `C_DOCTYPE_ID`, `ISACTIVE`, `REPLICATIONTYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2376 | `silver_ADEMPIERE.AD_REPLICATIONDOCUMENT` has one row per `AD_REPLICATIONDOCUMENT_ID`. | unique: not run |
| CON-3558 | `ADEMPIERE__AD_REPLICATIONDOCUMENT`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3559 | `ADEMPIERE__AD_REPLICATIONDOCUMENT`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_REPLICATIONDOCUMENT_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_REPLICATIONDOCUMENT` — [model page](../../target/silver/tables/adempiere__ad_replicationdocument.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_replicationdocument-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
