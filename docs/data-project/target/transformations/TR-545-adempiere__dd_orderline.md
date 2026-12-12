---
title: "TR-545 ADEMPIERE__DD_ORDERLINE"
order: 944
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.3f7891
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-545 ADEMPIERE__DD_ORDERLINE

How `silver_ADEMPIERE.DD_ORDERLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-545 |
| Input | `bronze_idem_ADEMPIERE.DD_ORDERLINE` (from [ADEMPIERE.DD_ORDERLINE](../../source/data-model/dd/dd_orderline.md)) |
| Output | `silver_ADEMPIERE.DD_ORDERLINE` — [model page](../../target/silver/tables/adempiere__dd_orderline.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.DD_ORDERLINE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISDESCRIPTION` = computed as `CASE "ISDESCRIPTION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISINVOICED` = computed as `CASE "ISINVOICED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
9. (result) Pass through `LINE`, `QTYINTRANSIT`, `QTYORDERED`, `M_PRODUCT_ID`, `DD_ORDER_ID`, `C_CHARGE_ID`, `C_PROJECT_ID`, `C_UOM_ID`, `CONFIRMEDQTY`, `CREATED`, `CREATEDBY`, `DD_ORDERLINE_ID` and 27 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1937 | `silver_ADEMPIERE.DD_ORDERLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_UOM_ID`, `DD_ORDERLINE_ID`, `DD_ORDER_ID`, `ISACTIVE`, `ISDESCRIPTION`, `ISINVOICED`, `LINE`, `M_LOCATORTO_ID`, `M_LOCATOR_ID`, `PROCESSED`, `QTYENTERED`, `QTYORDERED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (18 columns): not run 18 |
| CON-2781 | `silver_ADEMPIERE.DD_ORDERLINE` has one row per `DD_ORDERLINE_ID`. | unique: not run |

- **15 foreign key rules** of one kind, like `ADEMPIERE__DD_ORDERLINE`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORGTRX_ID`, `C_ACTIVITY_ID`, `C_CAMPAIGN_ID`, `C_CHARGE_ID`, `C_PROJECT_ID`, `C_UOM_ID`, `DD_ORDER_ID`, `M_ATTRIBUTESETINSTANCETO_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_LOCATORTO_ID`, `M_LOCATOR_ID`, `M_PRODUCT_ID`, `M_SHIPPER_ID`, `USER1_ID`, `USER2_ID` (CON-5193 to CON-5207; tests: not run 15).

## Error handling

- No row is dropped by a filter.
- 34 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.DD_ORDERLINE` — [model page](../../target/silver/tables/adempiere__dd_orderline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__dd_orderline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
