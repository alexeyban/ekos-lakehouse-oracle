---
title: "TR-158 ADEMPIERE__AD_STATUSLINEUSEDIN"
order: 557
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.dddd7f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-158 ADEMPIERE__AD_STATUSLINEUSEDIN

|  |  |
|---|---|
| ID | TR-158 |
| Input | `bronze_idem_ADEMPIERE.AD_STATUSLINEUSEDIN` (from [ADEMPIERE.AD_STATUSLINEUSEDIN](../../source/tables/adempiere.ad_statuslineusedin.md)) |
| Output | `silver_ADEMPIERE.AD_STATUSLINEUSEDIN` — [model page](../../target/silver/tables/adempiere__ad_statuslineusedin.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_STATUSLINEUSEDIN`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_STATUSLINEUSEDIN_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_STATUSLINEUSEDIN_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSTATUSLINE` = computed as `CASE "ISSTATUSLINE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_STATUSLINEUSEDIN_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_STATUSLINEUSEDIN_UU`, `AD_STATUSLINE_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_WINDOW_ID`, `AD_TAB_ID`, `SEQNO` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1011 | `silver_ADEMPIERE.AD_STATUSLINEUSEDIN`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_STATUSLINEUSEDIN_ID`, `AD_STATUSLINE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISSTATUSLINE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-1857 | `silver_ADEMPIERE.AD_STATUSLINEUSEDIN` has one row per `AD_STATUSLINEUSEDIN_ID`. | unique: not run |
| CON-3082 | `ADEMPIERE__AD_STATUSLINEUSEDIN`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3083 | `ADEMPIERE__AD_STATUSLINEUSEDIN`.`AD_INFOWINDOW_ID` references ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID". | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID": not run |
| CON-3084 | `ADEMPIERE__AD_STATUSLINEUSEDIN`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3085 | `ADEMPIERE__AD_STATUSLINEUSEDIN`.`AD_STATUSLINE_ID` references ADEMPIERE__AD_STATUSLINE."AD_STATUSLINE_ID". | relationships → ADEMPIERE__AD_STATUSLINE."AD_STATUSLINE_ID": not run |
| CON-3086 | `ADEMPIERE__AD_STATUSLINEUSEDIN`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3087 | `ADEMPIERE__AD_STATUSLINEUSEDIN`.`AD_TAB_ID` references ADEMPIERE__AD_TAB."AD_TAB_ID". | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID": not run |
| CON-3088 | `ADEMPIERE__AD_STATUSLINEUSEDIN`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |
| CON-3089 | `ADEMPIERE__AD_STATUSLINEUSEDIN`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3090 | `ADEMPIERE__AD_STATUSLINEUSEDIN`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-3091 | `ADEMPIERE__AD_STATUSLINEUSEDIN`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_STATUSLINEUSEDIN_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_STATUSLINEUSEDIN` — [model page](../../target/silver/tables/adempiere__ad_statuslineusedin.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_statuslineusedin-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
