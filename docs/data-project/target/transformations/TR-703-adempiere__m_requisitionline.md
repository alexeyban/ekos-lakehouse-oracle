---
title: "TR-703 ADEMPIERE__M_REQUISITIONLINE"
order: 1102
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.2becc2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-703 ADEMPIERE__M_REQUISITIONLINE

How `silver_ADEMPIERE.M_REQUISITIONLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-703 |
| Input | `bronze_idem_ADEMPIERE.M_REQUISITIONLINE` (from [ADEMPIERE.M_REQUISITIONLINE](../../source/data-model/m/m_requisitionline.md)) |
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
| CON-2094 | `silver_ADEMPIERE.M_REQUISITIONLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `LINE`, `LINENETAMT`, `M_REQUISITIONLINE_ID`, `M_REQUISITION_ID`, `PRICEACTUAL`, `QTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2937 | `silver_ADEMPIERE.M_REQUISITIONLINE` has one row per `M_REQUISITIONLINE_ID`. | unique: not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__M_REQUISITIONLINE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" on `C_BPARTNER_ID`, `C_CHARGE_ID`, `C_ORDERLINE_ID`, `C_UOM_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_PRODUCT_ID`, `M_REQUISITION_ID` (CON-5903 to CON-5909; tests: not run 7).

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_REQUISITIONLINE_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_REQUISITIONLINE` — [model page](../../target/silver/tables/adempiere__m_requisitionline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_requisitionline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
