---
title: "TR-796 ADEMPIERE__R_ISSUEUSER"
order: 1195
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.bb4c40
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-796 ADEMPIERE__R_ISSUEUSER

|  |  |
|---|---|
| ID | TR-796 |
| Input | `bronze_idem_ADEMPIERE.R_ISSUEUSER` (from [ADEMPIERE.R_ISSUEUSER](../../source/tables/adempiere.r_issueuser.md)) |
| Output | `silver_ADEMPIERE.R_ISSUEUSER` — [model page](../../target/silver/tables/adempiere__r_issueuser.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.R_ISSUEUSER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `R_ISSUEUSER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `R_ISSUEUSER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `R_ISSUEUSER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `USERNAME`, `DESCRIPTION`, `AD_USER_ID`, `R_ISSUEUSER_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1646 | `silver_ADEMPIERE.R_ISSUEUSER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `R_ISSUEUSER_ID`, `UPDATED`, `UPDATEDBY`, `USERNAME` never NULL. | not_null (9 columns): not run 9 |
| CON-2489 | `silver_ADEMPIERE.R_ISSUEUSER` has one row per `R_ISSUEUSER_ID`. | unique: not run |
| CON-5765 | `ADEMPIERE__R_ISSUEUSER`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each R_ISSUEUSER_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.R_ISSUEUSER` — [model page](../../target/silver/tables/adempiere__r_issueuser.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__r_issueuser-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
