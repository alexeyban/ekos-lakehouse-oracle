---
title: "TR-209 ADEMPIERE__AD_USERPREFERENCE"
order: 608
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.ab340e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-209 ADEMPIERE__AD_USERPREFERENCE

|  |  |
|---|---|
| ID | TR-209 |
| Input | `bronze_idem_ADEMPIERE.AD_USERPREFERENCE` (from [ADEMPIERE.AD_USERPREFERENCE](../../source/tables/adempiere.ad_userpreference.md)) |
| Output | `silver_ADEMPIERE.AD_USERPREFERENCE` — [model page](../../target/silver/tables/adempiere__ad_userpreference.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_USERPREFERENCE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_USERPREFERENCE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_USERPREFERENCE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `AUTOCOMMIT` = computed as `CASE "AUTOCOMMIT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `AUTONEW` = computed as `CASE "AUTONEW" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `TOGGLEONDOUBLECLICK` = computed as `CASE "TOGGLEONDOUBLECLICK" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISDETAILEDZOOMACROSS` = computed as `CASE "ISDETAILEDZOOMACROSS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISUSESIMILARTO` = computed as `CASE "ISUSESIMILARTO" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISREADONLYSESSION` = computed as `CASE "ISREADONLYSESSION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISSHOWTECHNICALINFONHELP` = computed as `CASE "ISSHOWTECHNICALINFONHELP" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
18. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USER_ID`, `AD_USERPREFERENCE_ID`, `AD_USERPREFERENCE_UU`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AUTOMATICDECIMALPLACESFORAMOUN`, `VIEWFINDRESULT`, `GRIDAFTERFINDTHRESHOLD` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-128 | `ADEMPIERE__AD_USERPREFERENCE`.`VIEWFINDRESULT`: accepted_values ['0', '1', '2'] (from application code). | accepted_values ['0', '1', '2']: not run |
| CON-1062 | `silver_ADEMPIERE.AD_USERPREFERENCE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USERPREFERENCE_ID`, `AD_USER_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISREADONLYSESSION`, `ISSHOWTECHNICALINFONHELP`, `UPDATED`, `UPDATEDBY`, `VIEWFINDRESULT` never NULL. | not_null (12 columns): not run 12 |
| CON-1907 | `silver_ADEMPIERE.AD_USERPREFERENCE` has one row per `AD_USERPREFERENCE_ID`. | unique: not run |
| CON-3253 | `ADEMPIERE__AD_USERPREFERENCE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3254 | `ADEMPIERE__AD_USERPREFERENCE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3255 | `ADEMPIERE__AD_USERPREFERENCE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3256 | `ADEMPIERE__AD_USERPREFERENCE`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3257 | `ADEMPIERE__AD_USERPREFERENCE`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_USERPREFERENCE_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_USERPREFERENCE` — [model page](../../target/silver/tables/adempiere__ad_userpreference.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_userpreference-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
