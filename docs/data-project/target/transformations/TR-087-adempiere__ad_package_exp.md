---
title: "TR-087 ADEMPIERE__AD_PACKAGE_EXP"
order: 486
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.949355
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-087 ADEMPIERE__AD_PACKAGE_EXP

|  |  |
|---|---|
| ID | TR-087 |
| Input | `bronze_idem_ADEMPIERE.AD_PACKAGE_EXP` (from [ADEMPIERE.AD_PACKAGE_EXP](../../source/tables/adempiere.ad_package_exp.md)) |
| Output | `silver_ADEMPIERE.AD_PACKAGE_EXP` — [model page](../../target/silver/tables/adempiere__ad_package_exp.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PACKAGE_EXP`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_PACKAGE_EXP_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_PACKAGE_EXP_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISEXPORTDICTIONARYENTITY` = computed as `CASE "ISEXPORTDICTIONARYENTITY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `AD_PACKAGE_EXP_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_PACKAGE_TYPE`, `EMAIL`, `INSTRUCTIONS`, `NAME`, `RELEASENO` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-045 | `ADEMPIERE__AD_PACKAGE_EXP`.`AD_PACKAGE_TYPE`: accepted_values ['L', 'R', 'X'] (from application code). | accepted_values ['L', 'R', 'X']: not run |
| BR-046 | `ADEMPIERE__AD_PACKAGE_EXP`.`RELEASENO`: accepted_values ['Release 2.5.2a', 'Release 2.5.2b', 'Release 2.5.2c', 'Release 2.5.2d', 'Release 2.5.2e', 'Release 2.5.3a', 'Release 2.5.3b', 'Release 3.1.0', 'Release 3.2.0', 'Release 3.3.0', 'all'] (from application code). | accepted_values ['Release 2.5.2a', 'Release 2.5.2b', 'Release 2.5.2c', 'Release 2.5.2d', 'Release 2.5.2e', 'Release 2.5.3a', 'Release 2.5.3b', 'Release 3.1.0', 'Release 3.2.0', 'Release 3.3.0', 'all']: not run |
| CON-1786 | `silver_ADEMPIERE.AD_PACKAGE_EXP` has one row per `AD_PACKAGE_EXP_ID`. | unique: not run |
| CON-940 | `silver_ADEMPIERE.AD_PACKAGE_EXP`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PACKAGE_EXP_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISEXPORTDICTIONARYENTITY`, `NAME`, `PK_VERSION`, `PROCESSING`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_PACKAGE_EXP_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PACKAGE_EXP` — [model page](../../target/silver/tables/adempiere__ad_package_exp.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_package_exp-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
