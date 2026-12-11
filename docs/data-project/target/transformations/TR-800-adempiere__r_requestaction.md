---
title: "TR-800 ADEMPIERE__R_REQUESTACTION"
order: 1199
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.e188ea
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-800 ADEMPIERE__R_REQUESTACTION

|  |  |
|---|---|
| ID | TR-800 |
| Input | `bronze_idem_ADEMPIERE.R_REQUESTACTION` (from [ADEMPIERE.R_REQUESTACTION](../../source/tables/adempiere.r_requestaction.md)) |
| Output | `silver_ADEMPIERE.R_REQUESTACTION` — [model page](../../target/silver/tables/adempiere__r_requestaction.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.R_REQUESTACTION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `R_REQUESTACTION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `R_REQUESTACTION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISINVOICED` = computed as `CASE "ISINVOICED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `R_REQUESTACTION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `R_REQUEST_ID`, `R_GROUP_ID`, `R_CATEGORY_ID`, `R_STATUS_ID`, `R_RESOLUTION_ID` and 32 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-519 | `ADEMPIERE__R_REQUESTACTION`.`CONFIDENTIALTYPE`: accepted_values ['A', 'C', 'I', 'P'] (from application code). | accepted_values ['A', 'C', 'I', 'P']: not run |
| BR-520 | `ADEMPIERE__R_REQUESTACTION`.`ISESCALATED`: accepted_values ['N', 'Y'] (from application code). | accepted_values ['N', 'Y']: not run |
| BR-521 | `ADEMPIERE__R_REQUESTACTION`.`ISSELFSERVICE`: accepted_values ['N', 'Y'] (from application code). | accepted_values ['N', 'Y']: not run |
| BR-522 | `ADEMPIERE__R_REQUESTACTION`.`PRIORITY`: accepted_values ['1', '3', '5', '7', '9'] (from application code). | accepted_values ['1', '3', '5', '7', '9']: not run |
| BR-523 | `ADEMPIERE__R_REQUESTACTION`.`PRIORITYUSER`: accepted_values ['1', '3', '5', '7', '9'] (from application code). | accepted_values ['1', '3', '5', '7', '9']: not run |
| BR-524 | `ADEMPIERE__R_REQUESTACTION`.`TASKSTATUS`: accepted_values ['0', '2', '4', '6', '8', '9', 'A', 'C', 'D'] (from application code). | accepted_values ['0', '2', '4', '6', '8', '9', 'A', 'C', 'D']: not run |
| CON-1650 | `silver_ADEMPIERE.R_REQUESTACTION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `R_REQUESTACTION_ID`, `R_REQUEST_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2493 | `silver_ADEMPIERE.R_REQUESTACTION` has one row per `R_REQUESTACTION_ID`. | unique: not run |
| CON-5795 | `ADEMPIERE__R_REQUESTACTION`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-5796 | `ADEMPIERE__R_REQUESTACTION`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5797 | `ADEMPIERE__R_REQUESTACTION`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-5798 | `ADEMPIERE__R_REQUESTACTION`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-5799 | `ADEMPIERE__R_REQUESTACTION`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5800 | `ADEMPIERE__R_REQUESTACTION`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-5801 | `ADEMPIERE__R_REQUESTACTION`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-5802 | `ADEMPIERE__R_REQUESTACTION`.`C_PAYMENT_ID` references ADEMPIERE__C_PAYMENT."C_PAYMENT_ID". | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID": not run |
| CON-5803 | `ADEMPIERE__R_REQUESTACTION`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-5804 | `ADEMPIERE__R_REQUESTACTION`.`M_INOUT_ID` references ADEMPIERE__M_INOUT."M_INOUT_ID". | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID": not run |
| CON-5805 | `ADEMPIERE__R_REQUESTACTION`.`M_PRODUCTSPENT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5806 | `ADEMPIERE__R_REQUESTACTION`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5807 | `ADEMPIERE__R_REQUESTACTION`.`M_RMA_ID` references ADEMPIERE__M_RMA."M_RMA_ID". | relationships → ADEMPIERE__M_RMA."M_RMA_ID": not run |
| CON-5808 | `ADEMPIERE__R_REQUESTACTION`.`R_CATEGORY_ID` references ADEMPIERE__R_CATEGORY."R_CATEGORY_ID". | relationships → ADEMPIERE__R_CATEGORY."R_CATEGORY_ID": not run |
| CON-5809 | `ADEMPIERE__R_REQUESTACTION`.`R_GROUP_ID` references ADEMPIERE__R_GROUP."R_GROUP_ID". | relationships → ADEMPIERE__R_GROUP."R_GROUP_ID": not run |
| CON-5810 | `ADEMPIERE__R_REQUESTACTION`.`R_REQUESTTYPE_ID` references ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID". | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID": not run |
| CON-5811 | `ADEMPIERE__R_REQUESTACTION`.`R_REQUEST_ID` references ADEMPIERE__R_REQUEST."R_REQUEST_ID". | relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID": not run |
| CON-5812 | `ADEMPIERE__R_REQUESTACTION`.`R_RESOLUTION_ID` references ADEMPIERE__R_RESOLUTION."R_RESOLUTION_ID". | relationships → ADEMPIERE__R_RESOLUTION."R_RESOLUTION_ID": not run |
| CON-5813 | `ADEMPIERE__R_REQUESTACTION`.`R_STATUS_ID` references ADEMPIERE__R_STATUS."R_STATUS_ID". | relationships → ADEMPIERE__R_STATUS."R_STATUS_ID": not run |
| CON-5814 | `ADEMPIERE__R_REQUESTACTION`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each R_REQUESTACTION_ID; rows deleted in the source (tombstones).
- 30 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 6 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.R_REQUESTACTION` — [model page](../../target/silver/tables/adempiere__r_requestaction.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__r_requestaction-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
