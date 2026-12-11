---
title: "TR-200 ADEMPIERE__AD_USERDEF_INFO_COLUMN"
order: 599
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.307b3d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-200 ADEMPIERE__AD_USERDEF_INFO_COLUMN

|  |  |
|---|---|
| ID | TR-200 |
| Input | `bronze_idem_ADEMPIERE.AD_USERDEF_INFO_COLUMN` (from [ADEMPIERE.AD_USERDEF_INFO_COLUMN](../../source/tables/adempiere.ad_userdef_info_column.md)) |
| Output | `silver_ADEMPIERE.AD_USERDEF_INFO_COLUMN` — [model page](../../target/silver/tables/adempiere__ad_userdef_info_column.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_USERDEF_INFO_COLUMN`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_USERDEF_INFO_COLUMN_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_USERDEF_INFO_COLUMN_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_USERDEF_INFO_COLUMN_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_INFOCOLUMN_ID`, `NAME`, `DESCRIPTION`, `HELP`, `AD_USERDEF_INFO_COLUMN_UU` and 19 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-116 | `ADEMPIERE__AD_USERDEF_INFO_COLUMN`.`ISAUTOCOMPLETE`: accepted_values ['N', 'Y'] (from application code). | accepted_values ['N', 'Y']: not run |
| BR-117 | `ADEMPIERE__AD_USERDEF_INFO_COLUMN`.`ISDISPLAYED`: accepted_values ['N', 'Y'] (from application code). | accepted_values ['N', 'Y']: not run |
| BR-118 | `ADEMPIERE__AD_USERDEF_INFO_COLUMN`.`ISMANDATORY`: accepted_values ['N', 'Y'] (from application code). | accepted_values ['N', 'Y']: not run |
| BR-119 | `ADEMPIERE__AD_USERDEF_INFO_COLUMN`.`ISQUERYAFTERCHANGE`: accepted_values ['N', 'Y'] (from application code). | accepted_values ['N', 'Y']: not run |
| BR-120 | `ADEMPIERE__AD_USERDEF_INFO_COLUMN`.`ISQUERYCRITERIA`: accepted_values ['N', 'Y'] (from application code). | accepted_values ['N', 'Y']: not run |
| BR-121 | `ADEMPIERE__AD_USERDEF_INFO_COLUMN`.`ISREADONLY`: accepted_values ['N', 'Y'] (from application code). | accepted_values ['N', 'Y']: not run |
| BR-122 | `ADEMPIERE__AD_USERDEF_INFO_COLUMN`.`QUERYOPERATOR`: accepted_values ['!=', '<', '<=', '=', '>', '>=', 'LIKE', 'Like'] (from application code). | accepted_values ['!=', '<', '<=', '=', '>', '>=', 'LIKE', 'Like']: not run |
| CON-1053 | `silver_ADEMPIERE.AD_USERDEF_INFO_COLUMN`: `AD_CLIENT_ID`, `AD_INFOCOLUMN_ID`, `AD_ORG_ID`, `AD_USERDEF_INFO_COLUMN_ID`, `AD_USERDEF_INFO_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-1898 | `silver_ADEMPIERE.AD_USERDEF_INFO_COLUMN` has one row per `AD_USERDEF_INFO_COLUMN_ID`. | unique: not run |
| CON-3214 | `ADEMPIERE__AD_USERDEF_INFO_COLUMN`.`AD_FIELDSTYLE_ID` references ADEMPIERE__AD_STYLE."AD_STYLE_ID". | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID": not run |
| CON-3215 | `ADEMPIERE__AD_USERDEF_INFO_COLUMN`.`AD_INFOCOLUMN_ID` references ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID". | relationships → ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID": not run |
| CON-3216 | `ADEMPIERE__AD_USERDEF_INFO_COLUMN`.`AD_REFERENCE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-3217 | `ADEMPIERE__AD_USERDEF_INFO_COLUMN`.`AD_REFERENCE_VALUE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-3218 | `ADEMPIERE__AD_USERDEF_INFO_COLUMN`.`AD_USERDEF_INFO_ID` references ADEMPIERE__AD_USERDEF_INFO."AD_USERDEF_INFO_ID". | relationships → ADEMPIERE__AD_USERDEF_INFO."AD_USERDEF_INFO_ID": not run |
| CON-3219 | `ADEMPIERE__AD_USERDEF_INFO_COLUMN`.`AD_VAL_RULE_ID` references ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID". | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_USERDEF_INFO_COLUMN_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 7 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_USERDEF_INFO_COLUMN` — [model page](../../target/silver/tables/adempiere__ad_userdef_info_column.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_userdef_info_column-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
