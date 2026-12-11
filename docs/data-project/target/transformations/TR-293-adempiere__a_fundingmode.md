---
title: "TR-293 ADEMPIERE__A_FUNDINGMODE"
order: 692
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.59f255
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-293 ADEMPIERE__A_FUNDINGMODE

|  |  |
|---|---|
| ID | TR-293 |
| Input | `bronze_idem_ADEMPIERE.A_FUNDINGMODE` (from [ADEMPIERE.A_FUNDINGMODE](../../source/tables/adempiere.a_fundingmode.md)) |
| Output | `silver_ADEMPIERE.A_FUNDINGMODE` — [model page](../../target/silver/tables/adempiere__a_fundingmode.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_FUNDINGMODE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_FUNDINGMODE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_FUNDINGMODE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `A_FUNDINGMODE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `A_FUNDINGMODE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1146 | `silver_ADEMPIERE.A_FUNDINGMODE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_FUNDINGMODE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (10 columns): not run 10 |
| CON-1991 | `silver_ADEMPIERE.A_FUNDINGMODE` has one row per `A_FUNDINGMODE_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_FUNDINGMODE_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.A_FUNDINGMODE` — [model page](../../target/silver/tables/adempiere__a_fundingmode.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__a_fundingmode-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
