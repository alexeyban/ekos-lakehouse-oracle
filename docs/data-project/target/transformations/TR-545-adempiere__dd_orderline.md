---
title: "TR-545 ADEMPIERE__DD_ORDERLINE"
order: 944
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.b586f4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-545 ADEMPIERE__DD_ORDERLINE

|  |  |
|---|---|
| ID | TR-545 |
| Input | `bronze_idem_ADEMPIERE.DD_ORDERLINE` (from [ADEMPIERE.DD_ORDERLINE](../../source/tables/adempiere.dd_orderline.md)) |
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
| CON-1396 | `silver_ADEMPIERE.DD_ORDERLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_UOM_ID`, `DD_ORDERLINE_ID`, `DD_ORDER_ID`, `ISACTIVE`, `ISDESCRIPTION`, `ISINVOICED`, `LINE`, `M_LOCATORTO_ID`, `M_LOCATOR_ID`, `PROCESSED`, `QTYENTERED`, `QTYORDERED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (18 columns): not run 18 |
| CON-2240 | `silver_ADEMPIERE.DD_ORDERLINE` has one row per `DD_ORDERLINE_ID`. | unique: not run |
| CON-4652 | `ADEMPIERE__DD_ORDERLINE`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4653 | `ADEMPIERE__DD_ORDERLINE`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-4654 | `ADEMPIERE__DD_ORDERLINE`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-4655 | `ADEMPIERE__DD_ORDERLINE`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-4656 | `ADEMPIERE__DD_ORDERLINE`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4657 | `ADEMPIERE__DD_ORDERLINE`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-4658 | `ADEMPIERE__DD_ORDERLINE`.`DD_ORDER_ID` references ADEMPIERE__DD_ORDER."DD_ORDER_ID". | relationships → ADEMPIERE__DD_ORDER."DD_ORDER_ID": not run |
| CON-4659 | `ADEMPIERE__DD_ORDERLINE`.`M_ATTRIBUTESETINSTANCETO_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-4660 | `ADEMPIERE__DD_ORDERLINE`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-4661 | `ADEMPIERE__DD_ORDERLINE`.`M_LOCATORTO_ID` references ADEMPIERE__M_LOCATOR."M_LOCATOR_ID". | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID": not run |
| CON-4662 | `ADEMPIERE__DD_ORDERLINE`.`M_LOCATOR_ID` references ADEMPIERE__M_LOCATOR."M_LOCATOR_ID". | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID": not run |
| CON-4663 | `ADEMPIERE__DD_ORDERLINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-4664 | `ADEMPIERE__DD_ORDERLINE`.`M_SHIPPER_ID` references ADEMPIERE__M_SHIPPER."M_SHIPPER_ID". | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID": not run |
| CON-4665 | `ADEMPIERE__DD_ORDERLINE`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4666 | `ADEMPIERE__DD_ORDERLINE`.`USER2_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 34 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.DD_ORDERLINE` — [model page](../../target/silver/tables/adempiere__dd_orderline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__dd_orderline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
