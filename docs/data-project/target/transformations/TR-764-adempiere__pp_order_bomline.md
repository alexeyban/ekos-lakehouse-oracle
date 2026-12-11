---
title: "TR-764 ADEMPIERE__PP_ORDER_BOMLINE"
order: 1163
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.f84f0c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-764 ADEMPIERE__PP_ORDER_BOMLINE

|  |  |
|---|---|
| ID | TR-764 |
| Input | `bronze_idem_ADEMPIERE.PP_ORDER_BOMLINE` (from [ADEMPIERE.PP_ORDER_BOMLINE](../../source/tables/adempiere.pp_order_bomline.md)) |
| Output | `silver_ADEMPIERE.PP_ORDER_BOMLINE` — [model page](../../target/silver/tables/adempiere__pp_order_bomline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PP_ORDER_BOMLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PP_ORDER_BOMLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PP_ORDER_BOMLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISCRITICAL` = computed as `CASE "ISCRITICAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISQTYPERCENTAGE` = computed as `CASE "ISQTYPERCENTAGE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `DESCRIPTION`, `FEATURE`, `M_PRODUCT_ID`, `BACKFLUSHGROUP`, `C_UOM_ID`, `COMPONENTTYPE`, `CREATED`, `CREATEDBY`, `DATEDELIVERED`, `FORECAST`, `HELP`, `ISSUEMETHOD` and 29 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-486 | `ADEMPIERE__PP_ORDER_BOMLINE`.`COMPONENTTYPE`: accepted_values ['BY', 'CO', 'CP', 'OP', 'PH', 'PK', 'PL', 'TL', 'VA'] (from application code). | accepted_values ['BY', 'CO', 'CP', 'OP', 'PH', 'PK', 'PL', 'TL', 'VA']: not run |
| BR-487 | `ADEMPIERE__PP_ORDER_BOMLINE`.`ISSUEMETHOD`: accepted_values ['0', '1', '2'] (from application code). | accepted_values ['0', '1', '2']: not run |
| CON-1614 | `silver_ADEMPIERE.PP_ORDER_BOMLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_UOM_ID`, `ISACTIVE`, `ISCRITICAL`, `LINE`, `M_PRODUCT_ID`, `M_WAREHOUSE_ID`, `PP_ORDER_BOMLINE_ID`, `PP_ORDER_BOM_ID`, `PP_ORDER_ID`, `QTYBATCH`, `QTYBOM`, `QTYDELIVERED`, `QTYPOST`, `QTYREJECT`, `QTYREQUIERED`, `QTYRESERVED`, `QTYSCRAP`, `UPDATED`, `UPDATEDBY`, `VALIDFROM` never NULL. | not_null (24 columns): not run 24 |
| CON-2457 | `silver_ADEMPIERE.PP_ORDER_BOMLINE` has one row per `PP_ORDER_BOMLINE_ID`. | unique: not run |
| CON-5652 | `ADEMPIERE__PP_ORDER_BOMLINE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5653 | `ADEMPIERE__PP_ORDER_BOMLINE`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-5654 | `ADEMPIERE__PP_ORDER_BOMLINE`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-5655 | `ADEMPIERE__PP_ORDER_BOMLINE`.`M_CHANGENOTICE_ID` references ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID". | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID": not run |
| CON-5656 | `ADEMPIERE__PP_ORDER_BOMLINE`.`M_LOCATOR_ID` references ADEMPIERE__M_LOCATOR."M_LOCATOR_ID". | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID": not run |
| CON-5657 | `ADEMPIERE__PP_ORDER_BOMLINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5658 | `ADEMPIERE__PP_ORDER_BOMLINE`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-5659 | `ADEMPIERE__PP_ORDER_BOMLINE`.`PP_ORDER_BOM_ID` references ADEMPIERE__PP_ORDER_BOM."PP_ORDER_BOM_ID". | relationships → ADEMPIERE__PP_ORDER_BOM."PP_ORDER_BOM_ID": not run |
| CON-5660 | `ADEMPIERE__PP_ORDER_BOMLINE`.`PP_ORDER_ID` references ADEMPIERE__PP_ORDER."PP_ORDER_ID". | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_ORDER_BOMLINE_ID; rows deleted in the source (tombstones).
- 34 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PP_ORDER_BOMLINE` — [model page](../../target/silver/tables/adempiere__pp_order_bomline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pp_order_bomline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
