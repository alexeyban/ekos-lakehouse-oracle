---
title: "TR-794 ADEMPIERE__R_ISSUESTATUS"
order: 1193
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.f2b872
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-794 ADEMPIERE__R_ISSUESTATUS

|  |  |
|---|---|
| ID | TR-794 |
| Input | `bronze_idem_ADEMPIERE.R_ISSUESTATUS` (from [ADEMPIERE.R_ISSUESTATUS](../../source/tables/adempiere.r_issuestatus.md)) |
| Output | `silver_ADEMPIERE.R_ISSUESTATUS` — [model page](../../target/silver/tables/adempiere__r_issuestatus.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.R_ISSUESTATUS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `R_ISSUESTATUS_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `R_ISSUESTATUS_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `R_ISSUESTATUS_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `R_ISSUESTATUS_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1644 | `silver_ADEMPIERE.R_ISSUESTATUS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `R_ISSUESTATUS_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2487 | `silver_ADEMPIERE.R_ISSUESTATUS` has one row per `R_ISSUESTATUS_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each R_ISSUESTATUS_ID; rows deleted in the source (tombstones).
- 10 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.R_ISSUESTATUS` — [model page](../../target/silver/tables/adempiere__r_issuestatus.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__r_issuestatus-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
