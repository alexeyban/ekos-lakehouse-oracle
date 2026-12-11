---
title: "TR-005 ADEMPIERE__AD_ARCHIVE"
order: 404
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.9ddf68
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-005 ADEMPIERE__AD_ARCHIVE

|  |  |
|---|---|
| ID | TR-005 |
| Input | `bronze_idem_ADEMPIERE.AD_ARCHIVE` (from [ADEMPIERE.AD_ARCHIVE](../../source/tables/adempiere.ad_archive.md)) |
| Output | `silver_ADEMPIERE.AD_ARCHIVE` — [model page](../../target/silver/tables/adempiere__ad_archive.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_ARCHIVE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_ARCHIVE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_ARCHIVE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISREPORT` = computed as `CASE "ISREPORT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_ARCHIVE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `AD_TABLE_ID`, `RECORD_ID` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1704 | `silver_ADEMPIERE.AD_ARCHIVE` has one row per `AD_ARCHIVE_ID`. | unique: not run |
| CON-2551 | `ADEMPIERE__AD_ARCHIVE`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-2552 | `ADEMPIERE__AD_ARCHIVE`.`AD_STORAGEPROVIDER_ID` references ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID". | relationships → ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID": not run |
| CON-2553 | `ADEMPIERE__AD_ARCHIVE`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-2554 | `ADEMPIERE__AD_ARCHIVE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-858 | `silver_ADEMPIERE.AD_ARCHIVE`: `AD_ARCHIVE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISREPORT`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_ARCHIVE_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_ARCHIVE` — [model page](../../target/silver/tables/adempiere__ad_archive.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_archive-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
