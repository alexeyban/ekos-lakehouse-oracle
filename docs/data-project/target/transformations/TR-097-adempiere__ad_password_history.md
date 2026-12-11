---
title: "TR-097 ADEMPIERE__AD_PASSWORD_HISTORY"
order: 496
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.58b956
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-097 ADEMPIERE__AD_PASSWORD_HISTORY

|  |  |
|---|---|
| ID | TR-097 |
| Input | `bronze_idem_ADEMPIERE.AD_PASSWORD_HISTORY` (from [ADEMPIERE.AD_PASSWORD_HISTORY](../../source/tables/adempiere.ad_password_history.md)) |
| Output | `silver_ADEMPIERE.AD_PASSWORD_HISTORY` — [model page](../../target/silver/tables/adempiere__ad_password_history.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PASSWORD_HISTORY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_PASSWORD_HISTORY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_PASSWORD_HISTORY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_PASSWORD_HISTORY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USER_ID`, `PASSWORD`, `SALT`, `DATEPASSWORDCHANGED`, `AD_PASSWORD_HISTORY_UU`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1796 | `silver_ADEMPIERE.AD_PASSWORD_HISTORY` has one row per `AD_PASSWORD_HISTORY_ID`. | unique: not run |
| CON-2861 | `ADEMPIERE__AD_PASSWORD_HISTORY`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-2862 | `ADEMPIERE__AD_PASSWORD_HISTORY`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-2863 | `ADEMPIERE__AD_PASSWORD_HISTORY`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-2864 | `ADEMPIERE__AD_PASSWORD_HISTORY`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-2865 | `ADEMPIERE__AD_PASSWORD_HISTORY`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-950 | `silver_ADEMPIERE.AD_PASSWORD_HISTORY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PASSWORD_HISTORY_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (8 columns): not run 8 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_PASSWORD_HISTORY_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_PASSWORD_HISTORY` — [model page](../../target/silver/tables/adempiere__ad_password_history.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_password_history-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
