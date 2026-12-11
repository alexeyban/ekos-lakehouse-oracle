---
title: "TR-215 ADEMPIERE__AD_VERIFYMIGRATION"
order: 614
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.802931
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-215 ADEMPIERE__AD_VERIFYMIGRATION

|  |  |
|---|---|
| ID | TR-215 |
| Input | `bronze_idem_ADEMPIERE.AD_VERIFYMIGRATION` (from [ADEMPIERE.AD_VERIFYMIGRATION](../../source/tables/adempiere.ad_verifymigration.md)) |
| Output | `silver_ADEMPIERE.AD_VERIFYMIGRATION` — [model page](../../target/silver/tables/adempiere__ad_verifymigration.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_VERIFYMIGRATION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_VERIFYMIGRATION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_VERIFYMIGRATION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISIGNORE` = computed as `CASE "ISIGNORE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_VERIFYMIGRATION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_VERIFYMIGRATION_UU`, `HELP`, `AD_PINSTANCE_ID`, `AD_TABLE_ID`, `RECORD_ID` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-130 | `ADEMPIERE__AD_VERIFYMIGRATION`.`PRIORITYRULE`: accepted_values ['1', '3', '5', '7', '9'] (from application code). | accepted_values ['1', '3', '5', '7', '9']: not run |
| CON-1068 | `silver_ADEMPIERE.AD_VERIFYMIGRATION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PINSTANCE_ID`, `AD_TABLE_ID`, `AD_VERIFYMIGRATION_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISIGNORE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-1913 | `silver_ADEMPIERE.AD_VERIFYMIGRATION` has one row per `AD_VERIFYMIGRATION_ID`. | unique: not run |
| CON-3274 | `ADEMPIERE__AD_VERIFYMIGRATION`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3275 | `ADEMPIERE__AD_VERIFYMIGRATION`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-3276 | `ADEMPIERE__AD_VERIFYMIGRATION`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3277 | `ADEMPIERE__AD_VERIFYMIGRATION`.`AD_PINSTANCE_ID` references ADEMPIERE__AD_PINSTANCE."AD_PINSTANCE_ID". | relationships → ADEMPIERE__AD_PINSTANCE."AD_PINSTANCE_ID": not run |
| CON-3278 | `ADEMPIERE__AD_VERIFYMIGRATION`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3279 | `ADEMPIERE__AD_VERIFYMIGRATION`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3280 | `ADEMPIERE__AD_VERIFYMIGRATION`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_VERIFYMIGRATION_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_VERIFYMIGRATION` — [model page](../../target/silver/tables/adempiere__ad_verifymigration.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_verifymigration-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
