---
title: "TR-709 ADEMPIERE__M_SERNOCTLEXCLUDE"
order: 1108
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.ea0905
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-709 ADEMPIERE__M_SERNOCTLEXCLUDE

|  |  |
|---|---|
| ID | TR-709 |
| Input | `bronze_idem_ADEMPIERE.M_SERNOCTLEXCLUDE` (from [ADEMPIERE.M_SERNOCTLEXCLUDE](../../source/tables/adempiere.m_sernoctlexclude.md)) |
| Output | `silver_ADEMPIERE.M_SERNOCTLEXCLUDE` — [model page](../../target/silver/tables/adempiere__m_sernoctlexclude.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_SERNOCTLEXCLUDE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_SERNOCTLEXCLUDE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_SERNOCTLEXCLUDE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSOTRX` = computed as `CASE "ISSOTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `M_SERNOCTLEXCLUDE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_SERNOCTL_ID`, `AD_TABLE_ID`, `M_SERNOCTLEXCLUDE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1559 | `silver_ADEMPIERE.M_SERNOCTLEXCLUDE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISSOTRX`, `M_SERNOCTLEXCLUDE_ID`, `M_SERNOCTL_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2402 | `silver_ADEMPIERE.M_SERNOCTLEXCLUDE` has one row per `M_SERNOCTLEXCLUDE_ID`. | unique: not run |
| CON-5386 | `ADEMPIERE__M_SERNOCTLEXCLUDE`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-5387 | `ADEMPIERE__M_SERNOCTLEXCLUDE`.`M_SERNOCTL_ID` references ADEMPIERE__M_SERNOCTL."M_SERNOCTL_ID". | relationships → ADEMPIERE__M_SERNOCTL."M_SERNOCTL_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_SERNOCTLEXCLUDE_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_SERNOCTLEXCLUDE` — [model page](../../target/silver/tables/adempiere__m_sernoctlexclude.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_sernoctlexclude-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
