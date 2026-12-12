---
title: "TR-169 ADEMPIERE__AD_TABLE_ACCESS"
order: 568
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ccac64
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-169 ADEMPIERE__AD_TABLE_ACCESS

How `silver_ADEMPIERE.AD_TABLE_ACCESS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-169 |
| Input | `bronze_idem_ADEMPIERE.AD_TABLE_ACCESS` (from [ADEMPIERE.AD_TABLE_ACCESS](../../source/data-model/ad/ad_table_access.md)) |
| Output | `silver_ADEMPIERE.AD_TABLE_ACCESS` — [model page](../../target/silver/tables/adempiere__ad_table_access.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_TABLE_ACCESS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_ROLE_ID`, `AD_TABLE_ID`, `ACCESSTYPERULE` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_ROLE_ID`, `AD_TABLE_ID`, `ACCESSTYPERULE` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISREADONLY` = computed as `CASE "ISREADONLY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISCANREPORT` = computed as `CASE "ISCANREPORT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISCANEXPORT` = computed as `CASE "ISCANEXPORT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISEXCLUDE` = computed as `CASE "ISEXCLUDE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
15. (result) Pass through `AD_ROLE_ID`, `AD_TABLE_ID`, `ACCESSTYPERULE`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATEDBY`, `UPDATED`, `AD_TABLE_ACCESS_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-097 | `ADEMPIERE__AD_TABLE_ACCESS`.`ACCESSTYPERULE`: accepted values `A` Accessing, `E` Exporting, `R` Reporting (from application code). | accepted values `A` Accessing, `E` Exporting, `R` Reporting: not run |
| CON-1563 | `silver_ADEMPIERE.AD_TABLE_ACCESS`: `ACCESSTYPERULE`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISCANEXPORT`, `ISCANREPORT`, `ISEXCLUDE`, `ISREADONLY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2408 | `silver_ADEMPIERE.AD_TABLE_ACCESS` has one row per `AD_ROLE_ID`, `AD_TABLE_ID`, `ACCESSTYPERULE`. | unique combination (AD_ROLE_ID, AD_TABLE_ID, ACCESSTYPERULE): not run |
| CON-3669 | `ADEMPIERE__AD_TABLE_ACCESS`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3670 | `ADEMPIERE__AD_TABLE_ACCESS`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3671 | `ADEMPIERE__AD_TABLE_ACCESS`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-3672 | `ADEMPIERE__AD_TABLE_ACCESS`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_ROLE_ID, AD_TABLE_ID, ACCESSTYPERULE; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_TABLE_ACCESS` — [model page](../../target/silver/tables/adempiere__ad_table_access.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_table_access-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
