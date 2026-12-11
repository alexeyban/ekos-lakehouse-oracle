---
title: "TR-045 ADEMPIERE__AD_FIND"
order: 444
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.9f6f33
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-045 ADEMPIERE__AD_FIND

|  |  |
|---|---|
| ID | TR-045 |
| Input | `bronze_idem_ADEMPIERE.AD_FIND` (from [ADEMPIERE.AD_FIND](../../source/tables/adempiere.ad_find.md)) |
| Output | `silver_ADEMPIERE.AD_FIND` — [model page](../../target/silver/tables/adempiere__ad_find.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_FIND`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_FIND_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_FIND_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_FIND_ID`, `FIND_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `ANDOR`, `AD_COLUMN_ID`, `OPERATION`, `VALUE` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-032 | `ADEMPIERE__AD_FIND`.`ANDOR`: accepted_values ['A', 'O'] (from application code). | accepted_values ['A', 'O']: not run |
| BR-033 | `ADEMPIERE__AD_FIND`.`OPERATION`: accepted_values ['!=', '<<', '<=', '==', '>=', '>>', 'AB', 'SQ', '~~'] (from application code). | accepted_values ['!=', '<<', '<=', '==', '>=', '>>', 'AB', 'SQ', '~~']: not run |
| CON-1744 | `silver_ADEMPIERE.AD_FIND` has one row per `AD_FIND_ID`. | unique: not run |
| CON-2689 | `ADEMPIERE__AD_FIND`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-898 | `silver_ADEMPIERE.AD_FIND`: `AD_CLIENT_ID`, `AD_COLUMN_ID`, `AD_FIND_ID`, `AD_ORG_ID`, `ANDOR`, `CREATED`, `CREATEDBY`, `FIND_ID`, `ISACTIVE`, `OPERATION`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (13 columns): not run 13 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_FIND_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_FIND` — [model page](../../target/silver/tables/adempiere__ad_find.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_find-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
