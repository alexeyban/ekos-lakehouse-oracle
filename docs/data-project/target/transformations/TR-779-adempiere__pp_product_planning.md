---
title: "TR-779 ADEMPIERE__PP_PRODUCT_PLANNING"
order: 1178
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.fd57b5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-779 ADEMPIERE__PP_PRODUCT_PLANNING

|  |  |
|---|---|
| ID | TR-779 |
| Input | `bronze_idem_ADEMPIERE.PP_PRODUCT_PLANNING` (from [ADEMPIERE.PP_PRODUCT_PLANNING](../../source/tables/adempiere.pp_product_planning.md)) |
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
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISCREATEPLAN` = computed as `CASE "ISCREATEPLAN" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISISSUE` = computed as `CASE "ISISSUE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISMPS` = computed as `CASE "ISMPS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISPHANTOM` = computed as `CASE "ISPHANTOM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISREQUIREDMRP` = computed as `CASE "ISREQUIREDMRP" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISREQUIREDDRP` = computed as `CASE "ISREQUIREDDRP" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
17. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WORKFLOW_ID`, `CREATED`, `CREATEDBY`, `DELIVERYTIME_PROMISED`, `M_PRODUCT_ID`, `M_WAREHOUSE_ID`, `ORDER_MAX`, `ORDER_MIN`, `ORDER_PACK`, `ORDER_PERIOD` and 15 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-506 | `ADEMPIERE__PP_PRODUCT_PLANNING`.`ORDER_POLICY`: accepted_values ['FOQ', 'LFL', 'POQ'] (from application code). | accepted_values ['FOQ', 'LFL', 'POQ']: not run |
| CON-1629 | `silver_ADEMPIERE.PP_PRODUCT_PLANNING`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISCREATEPLAN`, `ISISSUE`, `ISPHANTOM`, `ISREQUIREDDRP`, `ISREQUIREDMRP`, `M_PRODUCT_ID`, `PP_PRODUCT_PLANNING_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2472 | `silver_ADEMPIERE.PP_PRODUCT_PLANNING` has one row per `PP_PRODUCT_PLANNING_ID`. | unique: not run |
| CON-5728 | `ADEMPIERE__PP_PRODUCT_PLANNING`.`AD_WORKFLOW_ID` references ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID". | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID": not run |
| CON-5729 | `ADEMPIERE__PP_PRODUCT_PLANNING`.`DD_NETWORKDISTRIBUTION_ID` references ADEMPIERE__DD_NETWORKDISTRIBUTION."DD_NETWORKDISTRIBUTION_ID". | relationships → ADEMPIERE__DD_NETWORKDISTRIBUTION."DD_NETWORKDISTRIBUTION_ID": not run |
| CON-5730 | `ADEMPIERE__PP_PRODUCT_PLANNING`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5731 | `ADEMPIERE__PP_PRODUCT_PLANNING`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-5732 | `ADEMPIERE__PP_PRODUCT_PLANNING`.`PLANNER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5733 | `ADEMPIERE__PP_PRODUCT_PLANNING`.`PP_PRODUCT_BOM_ID` references ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID". | relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID": not run |
| CON-5734 | `ADEMPIERE__PP_PRODUCT_PLANNING`.`S_RESOURCE_ID` references ADEMPIERE__S_RESOURCE."S_RESOURCE_ID". | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_PRODUCT_PLANNING_ID; rows deleted in the source (tombstones).
- 22 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PP_PRODUCT_PLANNING` — [model page](../../target/silver/tables/adempiere__pp_product_planning.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pp_product_planning-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
