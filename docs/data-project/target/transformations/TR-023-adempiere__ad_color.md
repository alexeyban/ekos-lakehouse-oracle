---
title: "TR-023 ADEMPIERE__AD_COLOR"
order: 422
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.cead1d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-023 ADEMPIERE__AD_COLOR

|  |  |
|---|---|
| ID | TR-023 |
| Input | `bronze_idem_ADEMPIERE.AD_COLOR` (from [ADEMPIERE.AD_COLOR](../../source/tables/adempiere.ad_color.md)) |
| Output | `silver_ADEMPIERE.AD_COLOR` — [model page](../../target/silver/tables/adempiere__ad_color.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_COLOR`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_COLOR_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_COLOR_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_COLOR_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `COLORTYPE`, `RED`, `GREEN`, `BLUE` and 12 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-016 | `ADEMPIERE__AD_COLOR`.`COLORTYPE`: accepted_values ['F', 'G', 'L', 'T'] (from application code). | accepted_values ['F', 'G', 'L', 'T']: not run |
| BR-017 | `ADEMPIERE__AD_COLOR`.`STARTPOINT`: accepted_values ['1', '2', '3', '4', '5', '6', '7', '8'] (from application code). | accepted_values ['1', '2', '3', '4', '5', '6', '7', '8']: not run |
| CON-1722 | `silver_ADEMPIERE.AD_COLOR` has one row per `AD_COLOR_ID`. | unique: not run |
| CON-2619 | `ADEMPIERE__AD_COLOR`.`AD_IMAGE_ID` references ADEMPIERE__AD_IMAGE."AD_IMAGE_ID". | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID": not run |
| CON-876 | `silver_ADEMPIERE.AD_COLOR`: `AD_CLIENT_ID`, `AD_COLOR_ID`, `AD_ORG_ID`, `ALPHA`, `BLUE`, `COLORTYPE`, `CREATED`, `CREATEDBY`, `GREEN`, `IMAGEALPHA`, `ISACTIVE`, `ISDEFAULT`, `NAME`, `RED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (16 columns): not run 16 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_COLOR_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_COLOR` — [model page](../../target/silver/tables/adempiere__ad_color.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_color-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
