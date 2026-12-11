---
title: "TR-630 ADEMPIERE__M_DEMANDLINE"
order: 1029
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.474f56
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-630 ADEMPIERE__M_DEMANDLINE

|  |  |
|---|---|
| ID | TR-630 |
| Input | `bronze_idem_ADEMPIERE.M_DEMANDLINE` (from [ADEMPIERE.M_DEMANDLINE](../../source/tables/adempiere.m_demandline.md)) |
| Output | `silver_ADEMPIERE.M_DEMANDLINE` — [model page](../../target/silver/tables/adempiere__m_demandline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_DEMANDLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_DEMANDLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_DEMANDLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_DEMANDLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_DEMAND_ID`, `C_PERIOD_ID`, `QTY`, `M_PRODUCT_ID`, `QTYCALCULATED` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1480 | `silver_ADEMPIERE.M_DEMANDLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_PERIOD_ID`, `ISACTIVE`, `M_DEMANDLINE_ID`, `M_DEMAND_ID`, `M_PRODUCT_ID`, `QTY`, `QTYCALCULATED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2323 | `silver_ADEMPIERE.M_DEMANDLINE` has one row per `M_DEMANDLINE_ID`. | unique: not run |
| CON-4999 | `ADEMPIERE__M_DEMANDLINE`.`C_PERIOD_ID` references ADEMPIERE__C_PERIOD."C_PERIOD_ID". | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID": not run |
| CON-5000 | `ADEMPIERE__M_DEMANDLINE`.`M_DEMAND_ID` references ADEMPIERE__M_DEMAND."M_DEMAND_ID". | relationships → ADEMPIERE__M_DEMAND."M_DEMAND_ID": not run |
| CON-5001 | `ADEMPIERE__M_DEMANDLINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_DEMANDLINE_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_DEMANDLINE` — [model page](../../target/silver/tables/adempiere__m_demandline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_demandline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
