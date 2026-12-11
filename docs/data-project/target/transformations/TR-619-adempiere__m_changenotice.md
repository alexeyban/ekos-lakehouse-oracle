---
title: "TR-619 ADEMPIERE__M_CHANGENOTICE"
order: 1018
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.47548a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-619 ADEMPIERE__M_CHANGENOTICE

|  |  |
|---|---|
| ID | TR-619 |
| Input | `bronze_idem_ADEMPIERE.M_CHANGENOTICE` (from [ADEMPIERE.M_CHANGENOTICE](../../source/tables/adempiere.m_changenotice.md)) |
| Output | `silver_ADEMPIERE.M_CHANGENOTICE` — [model page](../../target/silver/tables/adempiere__m_changenotice.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_CHANGENOTICE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_CHANGENOTICE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_CHANGENOTICE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `M_CHANGENOTICE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `DETAILINFO`, `M_CHANGENOTICE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1469 | `silver_ADEMPIERE.M_CHANGENOTICE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISAPPROVED`, `M_CHANGENOTICE_ID`, `NAME`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2312 | `silver_ADEMPIERE.M_CHANGENOTICE` has one row per `M_CHANGENOTICE_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_CHANGENOTICE_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_CHANGENOTICE` — [model page](../../target/silver/tables/adempiere__m_changenotice.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_changenotice-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
