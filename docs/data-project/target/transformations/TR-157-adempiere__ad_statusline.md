---
title: "TR-157 ADEMPIERE__AD_STATUSLINE"
order: 556
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.7c25c9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-157 ADEMPIERE__AD_STATUSLINE

|  |  |
|---|---|
| ID | TR-157 |
| Input | `bronze_idem_ADEMPIERE.AD_STATUSLINE` (from [ADEMPIERE.AD_STATUSLINE](../../source/tables/adempiere.ad_statusline.md)) |
| Output | `silver_ADEMPIERE.AD_STATUSLINE` — [model page](../../target/silver/tables/adempiere__ad_statusline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_STATUSLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_STATUSLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_STATUSLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_STATUSLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_STATUSLINE_UU`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `NAME`, `UPDATED`, `UPDATEDBY`, `AD_MESSAGE_ID`, `SQLSTATEMENT` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1010 | `silver_ADEMPIERE.AD_STATUSLINE`: `AD_CLIENT_ID`, `AD_MESSAGE_ID`, `AD_ORG_ID`, `AD_STATUSLINE_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `NAME`, `SQLSTATEMENT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-1856 | `silver_ADEMPIERE.AD_STATUSLINE` has one row per `AD_STATUSLINE_ID`. | unique: not run |
| CON-3075 | `ADEMPIERE__AD_STATUSLINE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3076 | `ADEMPIERE__AD_STATUSLINE`.`AD_MESSAGE_ID` references ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID". | relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID": not run |
| CON-3077 | `ADEMPIERE__AD_STATUSLINE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3078 | `ADEMPIERE__AD_STATUSLINE`.`AD_STYLE_ID` references ADEMPIERE__AD_STYLE."AD_STYLE_ID". | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID": not run |
| CON-3079 | `ADEMPIERE__AD_STATUSLINE`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3080 | `ADEMPIERE__AD_STATUSLINE`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-3081 | `ADEMPIERE__AD_STATUSLINE`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_STATUSLINE_ID; rows deleted in the source (tombstones).
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_STATUSLINE` — [model page](../../target/silver/tables/adempiere__ad_statusline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_statusline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
