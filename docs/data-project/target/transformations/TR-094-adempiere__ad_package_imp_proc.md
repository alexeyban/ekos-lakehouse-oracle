---
title: "TR-094 ADEMPIERE__AD_PACKAGE_IMP_PROC"
order: 493
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.e1acc7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-094 ADEMPIERE__AD_PACKAGE_IMP_PROC

How `silver_ADEMPIERE.AD_PACKAGE_IMP_PROC` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-094 |
| Input | `bronze_idem_ADEMPIERE.AD_PACKAGE_IMP_PROC` (from [ADEMPIERE.AD_PACKAGE_IMP_PROC](../../source/data-model/ad/ad_package_imp_proc.md)) |
| Output | `silver_ADEMPIERE.AD_PACKAGE_IMP_PROC` — [model page](../../target/silver/tables/adempiere__ad_package_imp_proc.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PACKAGE_IMP_PROC`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_PACKAGE_IMP_PROC_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_PACKAGE_IMP_PROC_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `AD_OVERRIDE_DICT` = computed as `CASE "AD_OVERRIDE_DICT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_PACKAGE_IMP_PROC_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_PACKAGE_DIR`, `AD_PACKAGE_SOURCE`, `AD_PACKAGE_SOURCE_TYPE`, `AD_PACKAGE_IMP_PROC_UU`, `DATEPROCESSED` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-050 | `ADEMPIERE__AD_PACKAGE_IMP_PROC`.`AD_PACKAGE_SOURCE_TYPE`: accepted values `File` File, `WS` WebService (from application code). | accepted values `File` File, `WS` WebService: not run |
| CON-1488 | `silver_ADEMPIERE.AD_PACKAGE_IMP_PROC`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PACKAGE_IMP_PROC_ID`, `AD_PACKAGE_SOURCE_TYPE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2334 | `silver_ADEMPIERE.AD_PACKAGE_IMP_PROC` has one row per `AD_PACKAGE_IMP_PROC_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_PACKAGE_IMP_PROC_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PACKAGE_IMP_PROC` — [model page](../../target/silver/tables/adempiere__ad_package_imp_proc.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_package_imp_proc-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
