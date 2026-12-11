---
title: "TR-161 ADEMPIERE__AD_STYLELINE"
order: 560
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.7f7ae1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-161 ADEMPIERE__AD_STYLELINE

|  |  |
|---|---|
| ID | TR-161 |
| Input | `bronze_idem_ADEMPIERE.AD_STYLELINE` (from [ADEMPIERE.AD_STYLELINE](../../source/tables/adempiere.ad_styleline.md)) |
| Output | `silver_ADEMPIERE.AD_STYLELINE` — [model page](../../target/silver/tables/adempiere__ad_styleline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_STYLELINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_STYLELINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_STYLELINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_STYLE_ID`, `AD_STYLELINE_ID`, `AD_STYLELINE_UU`, `CREATED`, `CREATEDBY`, `DISPLAYLOGIC`, `INLINESTYLE`, `LINE`, `THEME`, `UPDATED` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1014 | `silver_ADEMPIERE.AD_STYLELINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_STYLELINE_ID`, `AD_STYLELINE_UU`, `AD_STYLE_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `INLINESTYLE`, `ISACTIVE`, `LINE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-1860 | `silver_ADEMPIERE.AD_STYLELINE` has one row per `AD_STYLELINE_ID`. | unique: not run |
| CON-3093 | `ADEMPIERE__AD_STYLELINE`.`AD_STYLE_ID` references ADEMPIERE__AD_STYLE."AD_STYLE_ID". | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID": not run |
| CON-3094 | `ADEMPIERE__AD_STYLELINE`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_STYLELINE_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_STYLELINE` — [model page](../../target/silver/tables/adempiere__ad_styleline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_styleline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
