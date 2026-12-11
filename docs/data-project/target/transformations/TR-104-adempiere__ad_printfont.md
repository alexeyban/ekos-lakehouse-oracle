---
title: "TR-104 ADEMPIERE__AD_PRINTFONT"
order: 503
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.67c85c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-104 ADEMPIERE__AD_PRINTFONT

|  |  |
|---|---|
| ID | TR-104 |
| Input | `bronze_idem_ADEMPIERE.AD_PRINTFONT` (from [ADEMPIERE.AD_PRINTFONT](../../source/tables/adempiere.ad_printfont.md)) |
| Output | `silver_ADEMPIERE.AD_PRINTFONT` — [model page](../../target/silver/tables/adempiere__ad_printfont.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PRINTFONT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_PRINTFONT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_PRINTFONT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_PRINTFONT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `CODE`, `AD_PRINTFONT_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1803 | `silver_ADEMPIERE.AD_PRINTFONT` has one row per `AD_PRINTFONT_ID`. | unique: not run |
| CON-957 | `silver_ADEMPIERE.AD_PRINTFONT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PRINTFONT_ID`, `CODE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISDEFAULT`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_PRINTFONT_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_PRINTFONT` — [model page](../../target/silver/tables/adempiere__ad_printfont.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_printfont-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
