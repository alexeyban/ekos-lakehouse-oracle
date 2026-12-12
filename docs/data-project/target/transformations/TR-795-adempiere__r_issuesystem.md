---
title: "TR-795 ADEMPIERE__R_ISSUESYSTEM"
order: 1194
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ddbe28
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-795 ADEMPIERE__R_ISSUESYSTEM

How `silver_ADEMPIERE.R_ISSUESYSTEM` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-795 |
| Input | `bronze_idem_ADEMPIERE.R_ISSUESYSTEM` (from [ADEMPIERE.R_ISSUESYSTEM](../../source/data-model/r/r_issuesystem.md)) |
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
| CON-2186 | `silver_ADEMPIERE.R_ISSUESYSTEM`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DBADDRESS`, `ISACTIVE`, `R_ISSUESYSTEM_ID`, `SYSTEMSTATUS`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-3029 | `silver_ADEMPIERE.R_ISSUESYSTEM` has one row per `R_ISSUESYSTEM_ID`. | unique: not run |
| CON-511 | `ADEMPIERE__R_ISSUESYSTEM`.`SYSTEMSTATUS`: accepted values `E` Evaluation, `I` Implementation, `P` Production (from application code). | accepted values `E` Evaluation, `I` Implementation, `P` Production: not run |
| CON-6305 | `ADEMPIERE__R_ISSUESYSTEM`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each R_ISSUESYSTEM_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.R_ISSUESYSTEM` — [model page](../../target/silver/tables/adempiere__r_issuesystem.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__r_issuesystem-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
