---
title: "TR-127 ADEMPIERE__AD_RECORD_ACCESS"
order: 526
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.651047
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-127 ADEMPIERE__AD_RECORD_ACCESS

How `silver_ADEMPIERE.AD_RECORD_ACCESS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-127 |
| Input | `bronze_idem_ADEMPIERE.AD_RECORD_ACCESS` (from [ADEMPIERE.AD_RECORD_ACCESS](../../source/data-model/ad/ad_record_access.md)) |
| Output | `silver_ADEMPIERE.AD_RECORD_ACCESS` — [model page](../../target/silver/tables/adempiere__ad_record_access.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_RECORD_ACCESS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_ROLE_ID`, `AD_TABLE_ID`, `RECORD_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_ROLE_ID`, `AD_TABLE_ID`, `RECORD_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISREADONLY` = computed as `CASE "ISREADONLY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISEXCLUDE` = computed as `CASE "ISEXCLUDE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISDEPENDENTENTITIES` = computed as `CASE "ISDEPENDENTENTITIES" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `AD_ROLE_ID`, `AD_TABLE_ID`, `RECORD_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_RECORD_ACCESS_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1521 | `silver_ADEMPIERE.AD_RECORD_ACCESS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISDEPENDENTENTITIES`, `ISEXCLUDE`, `ISREADONLY`, `RECORD_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2367 | `silver_ADEMPIERE.AD_RECORD_ACCESS` has one row per `AD_ROLE_ID`, `AD_TABLE_ID`, `RECORD_ID`. | unique combination (AD_ROLE_ID, AD_TABLE_ID, RECORD_ID): not run |
| CON-3527 | `ADEMPIERE__AD_RECORD_ACCESS`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-3528 | `ADEMPIERE__AD_RECORD_ACCESS`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_ROLE_ID, AD_TABLE_ID, RECORD_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_RECORD_ACCESS` — [model page](../../target/silver/tables/adempiere__ad_record_access.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_record_access-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
