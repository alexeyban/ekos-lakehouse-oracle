---
title: "TR-623 ADEMPIERE__M_COSTDETAIL"
order: 1022
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.af1c4e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-623 ADEMPIERE__M_COSTDETAIL

|  |  |
|---|---|
| ID | TR-623 |
| Input | `bronze_idem_ADEMPIERE.M_COSTDETAIL` (from [ADEMPIERE.M_COSTDETAIL](../../source/tables/adempiere.m_costdetail.md)) |
| Output | `silver_ADEMPIERE.M_COSTDETAIL` — [model page](../../target/silver/tables/adempiere__m_costdetail.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_COSTDETAIL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_COSTDETAIL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_COSTDETAIL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSOTRX` = computed as `CASE "ISSOTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `M_COSTDETAIL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `C_ACCTSCHEMA_ID`, `M_PRODUCT_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_COSTELEMENT_ID`, `C_ORDERLINE_ID` and 18 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1473 | `silver_ADEMPIERE.M_COSTDETAIL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AMT`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `ISACTIVE`, `ISSOTRX`, `M_ATTRIBUTESETINSTANCE_ID`, `M_COSTDETAIL_ID`, `M_PRODUCT_ID`, `PROCESSED`, `QTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2316 | `silver_ADEMPIERE.M_COSTDETAIL` has one row per `M_COSTDETAIL_ID`. | unique: not run |
| CON-4968 | `ADEMPIERE__M_COSTDETAIL`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4969 | `ADEMPIERE__M_COSTDETAIL`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4970 | `ADEMPIERE__M_COSTDETAIL`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-4971 | `ADEMPIERE__M_COSTDETAIL`.`C_INVOICELINE_ID` references ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID". | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID": not run |
| CON-4972 | `ADEMPIERE__M_COSTDETAIL`.`C_ORDERLINE_ID` references ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID". | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID": not run |
| CON-4973 | `ADEMPIERE__M_COSTDETAIL`.`C_PROJECTISSUE_ID` references ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID". | relationships → ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID": not run |
| CON-4974 | `ADEMPIERE__M_COSTDETAIL`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-4975 | `ADEMPIERE__M_COSTDETAIL`.`M_COSTELEMENT_ID` references ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID". | relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID": not run |
| CON-4976 | `ADEMPIERE__M_COSTDETAIL`.`M_INOUTLINE_ID` references ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID". | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID": not run |
| CON-4977 | `ADEMPIERE__M_COSTDETAIL`.`M_INVENTORYLINE_ID` references ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID". | relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID": not run |
| CON-4978 | `ADEMPIERE__M_COSTDETAIL`.`M_MATCHINV_ID` references ADEMPIERE__M_MATCHINV."M_MATCHINV_ID". | relationships → ADEMPIERE__M_MATCHINV."M_MATCHINV_ID": not run |
| CON-4979 | `ADEMPIERE__M_COSTDETAIL`.`M_MOVEMENTLINE_ID` references ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID". | relationships → ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID": not run |
| CON-4980 | `ADEMPIERE__M_COSTDETAIL`.`M_PRODUCTIONLINE_ID` references ADEMPIERE__M_PRODUCTIONLINE."M_PRODUCTIONLINE_ID". | relationships → ADEMPIERE__M_PRODUCTIONLINE."M_PRODUCTIONLINE_ID": not run |
| CON-4981 | `ADEMPIERE__M_COSTDETAIL`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-4982 | `ADEMPIERE__M_COSTDETAIL`.`PP_COST_COLLECTOR_ID` references ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID". | relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_COSTDETAIL_ID; rows deleted in the source (tombstones).
- 31 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_COSTDETAIL` — [model page](../../target/silver/tables/adempiere__m_costdetail.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_costdetail-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
