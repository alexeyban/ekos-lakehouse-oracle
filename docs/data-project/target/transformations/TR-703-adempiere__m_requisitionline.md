---
title: "TR-703 ADEMPIERE__M_REQUISITIONLINE"
order: 1102
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.02c2ac
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-703 ADEMPIERE__M_REQUISITIONLINE

|  |  |
|---|---|
| ID | TR-703 |
| Input | `bronze_idem_ADEMPIERE.M_REQUISITIONLINE` (from [ADEMPIERE.M_REQUISITIONLINE](../../source/tables/adempiere.m_requisitionline.md)) |
| Output | `silver_ADEMPIERE.M_REQUISITIONLINE` — [model page](../../target/silver/tables/adempiere__m_requisitionline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_REQUISITIONLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_REQUISITIONLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_REQUISITIONLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_REQUISITIONLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `LINE`, `M_REQUISITION_ID`, `QTY`, `M_PRODUCT_ID`, `DESCRIPTION` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1553 | `silver_ADEMPIERE.M_REQUISITIONLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `LINE`, `LINENETAMT`, `M_REQUISITIONLINE_ID`, `M_REQUISITION_ID`, `PRICEACTUAL`, `QTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2396 | `silver_ADEMPIERE.M_REQUISITIONLINE` has one row per `M_REQUISITIONLINE_ID`. | unique: not run |
| CON-5362 | `ADEMPIERE__M_REQUISITIONLINE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5363 | `ADEMPIERE__M_REQUISITIONLINE`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-5364 | `ADEMPIERE__M_REQUISITIONLINE`.`C_ORDERLINE_ID` references ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID". | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID": not run |
| CON-5365 | `ADEMPIERE__M_REQUISITIONLINE`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-5366 | `ADEMPIERE__M_REQUISITIONLINE`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-5367 | `ADEMPIERE__M_REQUISITIONLINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5368 | `ADEMPIERE__M_REQUISITIONLINE`.`M_REQUISITION_ID` references ADEMPIERE__M_REQUISITION."M_REQUISITION_ID". | relationships → ADEMPIERE__M_REQUISITION."M_REQUISITION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_REQUISITIONLINE_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_REQUISITIONLINE` — [model page](../../target/silver/tables/adempiere__m_requisitionline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_requisitionline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
