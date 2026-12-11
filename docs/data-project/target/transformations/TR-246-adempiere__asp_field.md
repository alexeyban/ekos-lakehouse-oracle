---
title: "TR-246 ADEMPIERE__ASP_FIELD"
order: 645
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.365bd6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-246 ADEMPIERE__ASP_FIELD

|  |  |
|---|---|
| ID | TR-246 |
| Input | `bronze_idem_ADEMPIERE.ASP_FIELD` (from [ADEMPIERE.ASP_FIELD](../../source/tables/adempiere.asp_field.md)) |
| Output | `silver_ADEMPIERE.ASP_FIELD` — [model page](../../target/silver/tables/adempiere__asp_field.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.ASP_FIELD`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `ASP_FIELD_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `ASP_FIELD_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_FIELD_ID`, `AD_ORG_ID`, `ASP_STATUS`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `ASP_FIELD_ID`, `ASP_TAB_ID`, `ASP_FIELD_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-156 | `ADEMPIERE__ASP_FIELD`.`ASP_STATUS`: accepted_values ['H', 'S', 'U'] (from application code). | accepted_values ['H', 'S', 'U']: not run |
| CON-1099 | `silver_ADEMPIERE.ASP_FIELD`: `AD_CLIENT_ID`, `AD_FIELD_ID`, `AD_ORG_ID`, `ASP_FIELD_ID`, `ASP_STATUS`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-1944 | `silver_ADEMPIERE.ASP_FIELD` has one row per `ASP_FIELD_ID`. | unique: not run |
| CON-3403 | `ADEMPIERE__ASP_FIELD`.`AD_FIELD_ID` references ADEMPIERE__AD_FIELD."AD_FIELD_ID". | relationships → ADEMPIERE__AD_FIELD."AD_FIELD_ID": not run |
| CON-3404 | `ADEMPIERE__ASP_FIELD`.`ASP_TAB_ID` references ADEMPIERE__ASP_TAB."ASP_TAB_ID". | relationships → ADEMPIERE__ASP_TAB."ASP_TAB_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each ASP_FIELD_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.ASP_FIELD` — [model page](../../target/silver/tables/adempiere__asp_field.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__asp_field-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
