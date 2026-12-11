---
title: "TR-655 ADEMPIERE__M_LOTCTL"
order: 1054
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.af434b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-655 ADEMPIERE__M_LOTCTL

|  |  |
|---|---|
| ID | TR-655 |
| Input | `bronze_idem_ADEMPIERE.M_LOTCTL` (from [ADEMPIERE.M_LOTCTL](../../source/tables/adempiere.m_lotctl.md)) |
| Output | `silver_ADEMPIERE.M_LOTCTL` — [model page](../../target/silver/tables/adempiere__m_lotctl.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_LOTCTL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_LOTCTL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_LOTCTL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_LOTCTL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `STARTNO`, `INCREMENTNO`, `CURRENTNEXT` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1505 | `silver_ADEMPIERE.M_LOTCTL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `CURRENTNEXT`, `INCREMENTNO`, `ISACTIVE`, `M_LOTCTL_ID`, `NAME`, `STARTNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2348 | `silver_ADEMPIERE.M_LOTCTL` has one row per `M_LOTCTL_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_LOTCTL_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_LOTCTL` — [model page](../../target/silver/tables/adempiere__m_lotctl.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_lotctl-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
