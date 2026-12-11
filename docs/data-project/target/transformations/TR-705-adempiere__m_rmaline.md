---
title: "TR-705 ADEMPIERE__M_RMALINE"
order: 1104
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.878e5a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-705 ADEMPIERE__M_RMALINE

|  |  |
|---|---|
| ID | TR-705 |
| Input | `bronze_idem_ADEMPIERE.M_RMALINE` (from [ADEMPIERE.M_RMALINE](../../source/tables/adempiere.m_rmaline.md)) |
| Output | `silver_ADEMPIERE.M_RMALINE` — [model page](../../target/silver/tables/adempiere__m_rmaline.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_RMALINE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `M_RMALINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_RMA_ID`, `M_INOUTLINE_ID`, `QTY`, `DESCRIPTION`, `AMT` and 9 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1555 | `silver_ADEMPIERE.M_RMALINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_TAX_ID`, `ISACTIVE`, `LINE`, `M_RMALINE_ID`, `M_RMA_ID`, `PROCESSED`, `QTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2398 | `silver_ADEMPIERE.M_RMALINE` has one row per `M_RMALINE_ID`. | unique: not run |
| CON-5377 | `ADEMPIERE__M_RMALINE`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-5378 | `ADEMPIERE__M_RMALINE`.`C_TAX_ID` references ADEMPIERE__C_TAX."C_TAX_ID". | relationships → ADEMPIERE__C_TAX."C_TAX_ID": not run |
| CON-5379 | `ADEMPIERE__M_RMALINE`.`M_INOUTLINE_ID` references ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID". | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID": not run |
| CON-5380 | `ADEMPIERE__M_RMALINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5381 | `ADEMPIERE__M_RMALINE`.`M_RMA_ID` references ADEMPIERE__M_RMA."M_RMA_ID". | relationships → ADEMPIERE__M_RMA."M_RMA_ID": not run |
| CON-5382 | `ADEMPIERE__M_RMALINE`.`REF_RMALINE_ID` references ADEMPIERE__M_RMALINE."M_RMALINE_ID". | relationships → ADEMPIERE__M_RMALINE."M_RMALINE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_RMALINE` — [model page](../../target/silver/tables/adempiere__m_rmaline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_rmaline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
