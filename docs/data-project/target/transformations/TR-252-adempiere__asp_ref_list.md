---
title: "TR-252 ADEMPIERE__ASP_REF_LIST"
order: 651
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.d47627
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-252 ADEMPIERE__ASP_REF_LIST

|  |  |
|---|---|
| ID | TR-252 |
| Input | `bronze_idem_ADEMPIERE.ASP_REF_LIST` (from [ADEMPIERE.ASP_REF_LIST](../../source/tables/adempiere.asp_ref_list.md)) |
| Output | `silver_ADEMPIERE.ASP_REF_LIST` — [model page](../../target/silver/tables/adempiere__asp_ref_list.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.ASP_REF_LIST`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `ASP_REF_LIST_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `ASP_REF_LIST_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_REFERENCE_ID`, `AD_REF_LIST_ID`, `ASP_LEVEL_ID`, `ASP_REF_LIST_ID`, `ASP_REF_LIST_UU`, `ASP_STATUS`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-160 | `ADEMPIERE__ASP_REF_LIST`.`ASP_STATUS`: accepted_values ['H', 'S', 'U'] (from application code). | accepted_values ['H', 'S', 'U']: not run |
| CON-1105 | `silver_ADEMPIERE.ASP_REF_LIST`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_REFERENCE_ID`, `AD_REF_LIST_ID`, `ASP_LEVEL_ID`, `ASP_REF_LIST_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-1950 | `silver_ADEMPIERE.ASP_REF_LIST` has one row per `ASP_REF_LIST_ID`. | unique: not run |
| CON-3412 | `ADEMPIERE__ASP_REF_LIST`.`AD_REFERENCE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-3413 | `ADEMPIERE__ASP_REF_LIST`.`AD_REF_LIST_ID` references ADEMPIERE__AD_REF_LIST."AD_REF_LIST_ID". | relationships → ADEMPIERE__AD_REF_LIST."AD_REF_LIST_ID": not run |
| CON-3414 | `ADEMPIERE__ASP_REF_LIST`.`ASP_LEVEL_ID` references ADEMPIERE__ASP_LEVEL."ASP_LEVEL_ID". | relationships → ADEMPIERE__ASP_LEVEL."ASP_LEVEL_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each ASP_REF_LIST_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.ASP_REF_LIST` — [model page](../../target/silver/tables/adempiere__asp_ref_list.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__asp_ref_list-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
