---
title: "TR-795 ADEMPIERE__R_ISSUESYSTEM"
order: 1194
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.fea178
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-795 ADEMPIERE__R_ISSUESYSTEM

|  |  |
|---|---|
| ID | TR-795 |
| Input | `bronze_idem_ADEMPIERE.R_ISSUESYSTEM` (from [ADEMPIERE.R_ISSUESYSTEM](../../source/tables/adempiere.r_issuesystem.md)) |
| Output | `silver_ADEMPIERE.R_ISSUESYSTEM` — [model page](../../target/silver/tables/adempiere__r_issuesystem.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.R_ISSUESYSTEM`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `R_ISSUESYSTEM_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `R_ISSUESYSTEM_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `R_ISSUESYSTEM_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DBADDRESS`, `STATISTICSINFO`, `PROFILEINFO`, `SYSTEMSTATUS`, `A_ASSET_ID` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-511 | `ADEMPIERE__R_ISSUESYSTEM`.`SYSTEMSTATUS`: accepted_values ['E', 'I', 'P'] (from application code). | accepted_values ['E', 'I', 'P']: not run |
| CON-1645 | `silver_ADEMPIERE.R_ISSUESYSTEM`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DBADDRESS`, `ISACTIVE`, `R_ISSUESYSTEM_ID`, `SYSTEMSTATUS`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2488 | `silver_ADEMPIERE.R_ISSUESYSTEM` has one row per `R_ISSUESYSTEM_ID`. | unique: not run |
| CON-5764 | `ADEMPIERE__R_ISSUESYSTEM`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each R_ISSUESYSTEM_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.R_ISSUESYSTEM` — [model page](../../target/silver/tables/adempiere__r_issuesystem.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__r_issuesystem-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
