---
title: "TR-554 ADEMPIERE__GL_BUDGET"
order: 953
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.8803c8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-554 ADEMPIERE__GL_BUDGET

How `silver_ADEMPIERE.GL_BUDGET` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-554 |
| Input | `bronze_idem_ADEMPIERE.GL_BUDGET` (from [ADEMPIERE.GL_BUDGET](../../source/data-model/gl/gl_budget.md)) |
| Output | `silver_ADEMPIERE.GL_BUDGET` — [model page](../../target/silver/tables/adempiere__gl_budget.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.GL_BUDGET`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `GL_BUDGET_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `GL_BUDGET_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISPRIMARY` = computed as `CASE "ISPRIMARY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `GL_BUDGET_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `BUDGETSTATUS`, `GL_BUDGET_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1946 | `silver_ADEMPIERE.GL_BUDGET`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `GL_BUDGET_ID`, `ISACTIVE`, `ISPRIMARY`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2789 | `silver_ADEMPIERE.GL_BUDGET` has one row per `GL_BUDGET_ID`. | unique: not run |
| CON-351 | `ADEMPIERE__GL_BUDGET`.`BUDGETSTATUS`: accepted values `A` Approved, `D` Draft (from application code). | accepted values `A` Approved, `D` Draft: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each GL_BUDGET_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.GL_BUDGET` — [model page](../../target/silver/tables/adempiere__gl_budget.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__gl_budget-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
