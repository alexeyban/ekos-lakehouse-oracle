---
title: "TR-779 ADEMPIERE__PP_PRODUCT_PLANNING"
order: 1178
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.a4284c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-779 ADEMPIERE__PP_PRODUCT_PLANNING

How `silver_ADEMPIERE.PP_PRODUCT_PLANNING` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-779 |
| Input | `bronze_idem_ADEMPIERE.PP_PRODUCT_PLANNING` (from [ADEMPIERE.PP_PRODUCT_PLANNING](../../source/data-model/pp/pp_product_planning.md)) |
| Output | `silver_ADEMPIERE.PP_PRODUCT_PLANNING` — [model page](../../target/silver/tables/adempiere__pp_product_planning.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PP_PRODUCT_PLANNING`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PP_PRODUCT_PLANNING_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PP_PRODUCT_PLANNING_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 7 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISCREATEPLAN`, `ISISSUE`, `ISMPS`, `ISPHANTOM`, `ISREQUIREDMRP`, `ISREQUIREDDRP`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WORKFLOW_ID`, `CREATED`, `CREATEDBY`, `DELIVERYTIME_PROMISED`, `M_PRODUCT_ID`, `M_WAREHOUSE_ID`, `ORDER_MAX`, `ORDER_MIN`, `ORDER_PACK`, `ORDER_PERIOD` and 15 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2170 | `silver_ADEMPIERE.PP_PRODUCT_PLANNING`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISCREATEPLAN`, `ISISSUE`, `ISPHANTOM`, `ISREQUIREDDRP`, `ISREQUIREDMRP`, `M_PRODUCT_ID`, `PP_PRODUCT_PLANNING_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-3013 | `silver_ADEMPIERE.PP_PRODUCT_PLANNING` has one row per `PP_PRODUCT_PLANNING_ID`. | unique: not run |
| CON-506 | `ADEMPIERE__PP_PRODUCT_PLANNING`.`ORDER_POLICY`: accepted values `FOQ` Fixed Order Quantity, `LFL` Lot-for-Lot, `POQ` Period Order Quantity (from application code). | accepted values `FOQ` Fixed Order Quantity, `LFL` Lot-for-Lot, `POQ` Period Order Quantity: not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__PP_PRODUCT_PLANNING`.`AD_WORKFLOW_ID` references ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" on `AD_WORKFLOW_ID`, `DD_NETWORKDISTRIBUTION_ID`, `M_PRODUCT_ID`, `M_WAREHOUSE_ID`, `PLANNER_ID`, `PP_PRODUCT_BOM_ID`, `S_RESOURCE_ID` (CON-6269 to CON-6275; tests: not run 7).

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_PRODUCT_PLANNING_ID; rows deleted in the source (tombstones).
- 22 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PP_PRODUCT_PLANNING` — [model page](../../target/silver/tables/adempiere__pp_product_planning.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pp_product_planning-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
