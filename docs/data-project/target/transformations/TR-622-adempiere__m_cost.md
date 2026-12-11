---
title: "TR-622 ADEMPIERE__M_COST"
order: 1021
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.a883c9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-622 ADEMPIERE__M_COST

|  |  |
|---|---|
| ID | TR-622 |
| Input | `bronze_idem_ADEMPIERE.M_COST` (from [ADEMPIERE.M_COST](../../source/tables/adempiere.m_cost.md)) |
| Output | `silver_ADEMPIERE.M_COST` — [model page](../../target/silver/tables/adempiere__m_cost.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_COST`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_CLIENT_ID`, `AD_ORG_ID`, `M_PRODUCT_ID`, `M_COSTTYPE_ID`, `C_ACCTSCHEMA_ID`, `M_COSTELEMENT_ID`, `M_ATTRIBUTESETINSTANCE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_CLIENT_ID`, `AD_ORG_ID`, `M_PRODUCT_ID`, `M_COSTTYPE_ID`, `C_ACCTSCHEMA_ID`, `M_COSTELEMENT_ID`, `M_ATTRIBUTESETINSTANCE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISCOSTFROZEN` = computed as `CASE "ISCOSTFROZEN" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `M_PRODUCT_ID`, `M_COSTTYPE_ID`, `C_ACCTSCHEMA_ID`, `M_COSTELEMENT_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `CURRENTCOSTPRICE` and 9 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1472 | `silver_ADEMPIERE.M_COST`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `CURRENTCOSTPRICE`, `CURRENTQTY`, `C_ACCTSCHEMA_ID`, `ISACTIVE`, `M_ATTRIBUTESETINSTANCE_ID`, `M_COSTELEMENT_ID`, `M_COSTTYPE_ID`, `M_PRODUCT_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2315 | `silver_ADEMPIERE.M_COST` has one row per `AD_CLIENT_ID`, `AD_ORG_ID`, `M_PRODUCT_ID`, `M_COSTTYPE_ID`, `C_ACCTSCHEMA_ID`, `M_COSTELEMENT_ID`, `M_ATTRIBUTESETINSTANCE_ID`. | unique combination (AD_CLIENT_ID, AD_ORG_ID, M_PRODUCT_ID, M_COSTTYPE_ID, C_ACCTSCHEMA_ID, M_COSTELEMENT_ID, M_ATTRIBUTESETINSTANCE_ID): not run |
| CON-4961 | `ADEMPIERE__M_COST`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4962 | `ADEMPIERE__M_COST`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4963 | `ADEMPIERE__M_COST`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-4964 | `ADEMPIERE__M_COST`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-4965 | `ADEMPIERE__M_COST`.`M_COSTELEMENT_ID` references ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID". | relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID": not run |
| CON-4966 | `ADEMPIERE__M_COST`.`M_COSTTYPE_ID` references ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID". | relationships → ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID": not run |
| CON-4967 | `ADEMPIERE__M_COST`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_CLIENT_ID, AD_ORG_ID, M_PRODUCT_ID, M_COSTTYPE_ID, C_ACCTSCHEMA_ID, M_COSTELEMENT_ID, M_ATTRIBUTESETINSTANCE_ID; rows deleted in the source (tombstones).
- 22 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_COST` — [model page](../../target/silver/tables/adempiere__m_cost.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_cost-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
