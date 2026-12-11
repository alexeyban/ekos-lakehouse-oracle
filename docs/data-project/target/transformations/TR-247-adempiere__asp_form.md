---
title: "TR-247 ADEMPIERE__ASP_FORM"
order: 646
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.a524d1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-247 ADEMPIERE__ASP_FORM

|  |  |
|---|---|
| ID | TR-247 |
| Input | `bronze_idem_ADEMPIERE.ASP_FORM` (from [ADEMPIERE.ASP_FORM](../../source/tables/adempiere.asp_form.md)) |
| Output | `silver_ADEMPIERE.ASP_FORM` — [model page](../../target/silver/tables/adempiere__asp_form.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.ASP_FORM`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `ASP_FORM_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `ASP_FORM_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_FORM_ID`, `AD_ORG_ID`, `ASP_LEVEL_ID`, `ASP_STATUS`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `ASP_FORM_ID`, `ASP_FORM_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-157 | `ADEMPIERE__ASP_FORM`.`ASP_STATUS`: accepted_values ['H', 'S', 'U'] (from application code). | accepted_values ['H', 'S', 'U']: not run |
| CON-1100 | `silver_ADEMPIERE.ASP_FORM`: `AD_CLIENT_ID`, `AD_FORM_ID`, `AD_ORG_ID`, `ASP_FORM_ID`, `ASP_LEVEL_ID`, `ASP_STATUS`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-1945 | `silver_ADEMPIERE.ASP_FORM` has one row per `ASP_FORM_ID`. | unique: not run |
| CON-3405 | `ADEMPIERE__ASP_FORM`.`AD_FORM_ID` references ADEMPIERE__AD_FORM."AD_FORM_ID". | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID": not run |
| CON-3406 | `ADEMPIERE__ASP_FORM`.`ASP_LEVEL_ID` references ADEMPIERE__ASP_LEVEL."ASP_LEVEL_ID". | relationships → ADEMPIERE__ASP_LEVEL."ASP_LEVEL_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each ASP_FORM_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.ASP_FORM` — [model page](../../target/silver/tables/adempiere__asp_form.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__asp_form-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
