---
title: "TR-231 ADEMPIERE__AD_WINDOW"
order: 630
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.8fa776
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-231 ADEMPIERE__AD_WINDOW

|  |  |
|---|---|
| ID | TR-231 |
| Input | `bronze_idem_ADEMPIERE.AD_WINDOW` (from [ADEMPIERE.AD_WINDOW](../../source/tables/adempiere.ad_window.md)) |
| Output | `silver_ADEMPIERE.AD_WINDOW` — [model page](../../target/silver/tables/adempiere__ad_window.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_WINDOW`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_WINDOW_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_WINDOW_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSOTRX` = computed as `CASE "ISSOTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISBETAFUNCTIONALITY` = computed as `CASE "ISBETAFUNCTIONALITY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
15. (result) Pass through `AD_WINDOW_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `WINDOWTYPE`, `ENTITYTYPE` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-148 | `ADEMPIERE__AD_WINDOW`.`WINDOWTYPE`: accepted_values ['M', 'Q', 'S', 'T'] (from application code). | accepted_values ['M', 'Q', 'S', 'T']: not run |
| CON-1084 | `silver_ADEMPIERE.AD_WINDOW`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WINDOW_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `ISBETAFUNCTIONALITY`, `ISDEFAULT`, `ISSOTRX`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-1929 | `silver_ADEMPIERE.AD_WINDOW` has one row per `AD_WINDOW_ID`. | unique: not run |
| CON-3346 | `ADEMPIERE__AD_WINDOW`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3347 | `ADEMPIERE__AD_WINDOW`.`AD_COLOR_ID` references ADEMPIERE__AD_COLOR."AD_COLOR_ID". | relationships → ADEMPIERE__AD_COLOR."AD_COLOR_ID": not run |
| CON-3348 | `ADEMPIERE__AD_WINDOW`.`AD_IMAGE_ID` references ADEMPIERE__AD_IMAGE."AD_IMAGE_ID". | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID": not run |
| CON-3349 | `ADEMPIERE__AD_WINDOW`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3350 | `ADEMPIERE__AD_WINDOW`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_WINDOW_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_WINDOW` — [model page](../../target/silver/tables/adempiere__ad_window.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_window-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
