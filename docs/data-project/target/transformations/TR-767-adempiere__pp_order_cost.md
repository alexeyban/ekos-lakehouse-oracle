---
title: "TR-767 ADEMPIERE__PP_ORDER_COST"
order: 1166
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.d36731
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-767 ADEMPIERE__PP_ORDER_COST

|  |  |
|---|---|
| ID | TR-767 |
| Input | `bronze_idem_ADEMPIERE.PP_ORDER_COST` (from [ADEMPIERE.PP_ORDER_COST](../../source/tables/adempiere.pp_order_cost.md)) |
| Output | `silver_ADEMPIERE.PP_ORDER_COST` — [model page](../../target/silver/tables/adempiere__pp_order_cost.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PP_ORDER_COST`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PP_ORDER_COST_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PP_ORDER_COST_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WORKFLOW_ID`, `C_ACCTSCHEMA_ID`, `COSTINGMETHOD`, `CREATED`, `CREATEDBY`, `CUMULATEDAMT`, `CUMULATEDAMTPOST`, `CUMULATEDQTY`, `CUMULATEDQTYPOST`, `CURRENTCOSTPRICE` and 11 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-488 | `ADEMPIERE__PP_ORDER_COST`.`COSTINGMETHOD`: accepted_values ['A', 'F', 'I', 'L', 'S', 'U', 'i', 'p', 'x'] (from application code). | accepted_values ['A', 'F', 'I', 'L', 'S', 'U', 'i', 'p', 'x']: not run |
| CON-1617 | `silver_ADEMPIERE.PP_ORDER_COST`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `ISACTIVE`, `M_COSTTYPE_ID`, `M_PRODUCT_ID`, `PP_ORDER_COST_ID`, `PP_ORDER_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2460 | `silver_ADEMPIERE.PP_ORDER_COST` has one row per `PP_ORDER_COST_ID`. | unique: not run |
| CON-5665 | `ADEMPIERE__PP_ORDER_COST`.`AD_WORKFLOW_ID` references ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID". | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID": not run |
| CON-5666 | `ADEMPIERE__PP_ORDER_COST`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-5667 | `ADEMPIERE__PP_ORDER_COST`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-5668 | `ADEMPIERE__PP_ORDER_COST`.`M_COSTELEMENT_ID` references ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID". | relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID": not run |
| CON-5669 | `ADEMPIERE__PP_ORDER_COST`.`M_COSTTYPE_ID` references ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID". | relationships → ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID": not run |
| CON-5670 | `ADEMPIERE__PP_ORDER_COST`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5671 | `ADEMPIERE__PP_ORDER_COST`.`PP_ORDER_ID` references ADEMPIERE__PP_ORDER."PP_ORDER_ID". | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_ORDER_COST_ID; rows deleted in the source (tombstones).
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PP_ORDER_COST` — [model page](../../target/silver/tables/adempiere__pp_order_cost.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pp_order_cost-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
