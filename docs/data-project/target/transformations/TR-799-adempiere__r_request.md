---
title: "TR-799 ADEMPIERE__R_REQUEST"
order: 1198
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.f73815
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-799 ADEMPIERE__R_REQUEST

|  |  |
|---|---|
| ID | TR-799 |
| Input | `bronze_idem_ADEMPIERE.R_REQUEST` (from [ADEMPIERE.R_REQUEST](../../source/tables/adempiere.r_request.md)) |
| Output | `silver_ADEMPIERE.R_REQUEST` — [model page](../../target/silver/tables/adempiere__r_request.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.R_REQUEST`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `R_REQUEST_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `R_REQUEST_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISESCALATED` = computed as `CASE "ISESCALATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISSELFSERVICE` = computed as `CASE "ISSELFSERVICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISINVOICED` = computed as `CASE "ISINVOICED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
15. (result) Pass through `R_REQUEST_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `R_REQUESTTYPE_ID`, `R_GROUP_ID`, `R_CATEGORY_ID`, `R_STATUS_ID` and 49 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-512 | `ADEMPIERE__R_REQUEST`.`CONFIDENTIALTYPE`: accepted_values ['A', 'C', 'I', 'P'] (from application code). | accepted_values ['A', 'C', 'I', 'P']: not run |
| BR-513 | `ADEMPIERE__R_REQUEST`.`CONFIDENTIALTYPEENTRY`: accepted_values ['A', 'C', 'I', 'P'] (from application code). | accepted_values ['A', 'C', 'I', 'P']: not run |
| BR-514 | `ADEMPIERE__R_REQUEST`.`DUETYPE`: accepted_values ['3', '5', '7'] (from application code). | accepted_values ['3', '5', '7']: not run |
| BR-515 | `ADEMPIERE__R_REQUEST`.`NEXTACTION`: accepted_values ['F', 'N'] (from application code). | accepted_values ['F', 'N']: not run |
| BR-516 | `ADEMPIERE__R_REQUEST`.`PRIORITY`: accepted_values ['1', '3', '5', '7', '9'] (from application code). | accepted_values ['1', '3', '5', '7', '9']: not run |
| BR-517 | `ADEMPIERE__R_REQUEST`.`PRIORITYUSER`: accepted_values ['1', '3', '5', '7', '9'] (from application code). | accepted_values ['1', '3', '5', '7', '9']: not run |
| BR-518 | `ADEMPIERE__R_REQUEST`.`TASKSTATUS`: accepted_values ['0', '2', '4', '6', '8', '9', 'A', 'C', 'D'] (from application code). | accepted_values ['0', '2', '4', '6', '8', '9', 'A', 'C', 'D']: not run |
| CON-1649 | `silver_ADEMPIERE.R_REQUEST`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CONFIDENTIALTYPE`, `CONFIDENTIALTYPEENTRY`, `CREATED`, `CREATEDBY`, `DOCUMENTNO`, `DUETYPE`, `ISACTIVE`, `ISESCALATED`, `ISINVOICED`, `ISSELFSERVICE`, `PRIORITY`, `PROCESSED`, `REQUESTAMT`, `R_REQUESTTYPE_ID`, `R_REQUEST_ID`, `SALESREP_ID`, `SUMMARY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (21 columns): not run 21 |
| CON-2492 | `silver_ADEMPIERE.R_REQUEST` has one row per `R_REQUEST_ID`. | unique: not run |
| CON-5768 | `ADEMPIERE__R_REQUEST`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-5769 | `ADEMPIERE__R_REQUEST`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-5770 | `ADEMPIERE__R_REQUEST`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5771 | `ADEMPIERE__R_REQUEST`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-5772 | `ADEMPIERE__R_REQUEST`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-5773 | `ADEMPIERE__R_REQUEST`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5774 | `ADEMPIERE__R_REQUEST`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-5775 | `ADEMPIERE__R_REQUEST`.`C_INVOICEREQUEST_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-5776 | `ADEMPIERE__R_REQUEST`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-5777 | `ADEMPIERE__R_REQUEST`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-5778 | `ADEMPIERE__R_REQUEST`.`C_PAYMENT_ID` references ADEMPIERE__C_PAYMENT."C_PAYMENT_ID". | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID": not run |
| CON-5779 | `ADEMPIERE__R_REQUEST`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-5780 | `ADEMPIERE__R_REQUEST`.`M_CHANGEREQUEST_ID` references ADEMPIERE__M_CHANGEREQUEST."M_CHANGEREQUEST_ID". | relationships → ADEMPIERE__M_CHANGEREQUEST."M_CHANGEREQUEST_ID": not run |
| CON-5781 | `ADEMPIERE__R_REQUEST`.`M_FIXCHANGENOTICE_ID` references ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID". | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID": not run |
| CON-5782 | `ADEMPIERE__R_REQUEST`.`M_INOUT_ID` references ADEMPIERE__M_INOUT."M_INOUT_ID". | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID": not run |
| CON-5783 | `ADEMPIERE__R_REQUEST`.`M_PRODUCTSPENT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5784 | `ADEMPIERE__R_REQUEST`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5785 | `ADEMPIERE__R_REQUEST`.`M_RMA_ID` references ADEMPIERE__M_RMA."M_RMA_ID". | relationships → ADEMPIERE__M_RMA."M_RMA_ID": not run |
| CON-5786 | `ADEMPIERE__R_REQUEST`.`R_CATEGORY_ID` references ADEMPIERE__R_CATEGORY."R_CATEGORY_ID". | relationships → ADEMPIERE__R_CATEGORY."R_CATEGORY_ID": not run |
| CON-5787 | `ADEMPIERE__R_REQUEST`.`R_GROUP_ID` references ADEMPIERE__R_GROUP."R_GROUP_ID". | relationships → ADEMPIERE__R_GROUP."R_GROUP_ID": not run |
| CON-5788 | `ADEMPIERE__R_REQUEST`.`R_MAILTEXT_ID` references ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID". | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID": not run |
| CON-5789 | `ADEMPIERE__R_REQUEST`.`R_REQUESTRELATED_ID` references ADEMPIERE__R_REQUEST."R_REQUEST_ID". | relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID": not run |
| CON-5790 | `ADEMPIERE__R_REQUEST`.`R_REQUESTTYPE_ID` references ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID". | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID": not run |
| CON-5791 | `ADEMPIERE__R_REQUEST`.`R_RESOLUTION_ID` references ADEMPIERE__R_RESOLUTION."R_RESOLUTION_ID". | relationships → ADEMPIERE__R_RESOLUTION."R_RESOLUTION_ID": not run |
| CON-5792 | `ADEMPIERE__R_REQUEST`.`R_STANDARDRESPONSE_ID` references ADEMPIERE__R_STANDARDRESPONSE."R_STANDARDRESPONSE_ID". | relationships → ADEMPIERE__R_STANDARDRESPONSE."R_STANDARDRESPONSE_ID": not run |
| CON-5793 | `ADEMPIERE__R_REQUEST`.`R_STATUS_ID` references ADEMPIERE__R_STATUS."R_STATUS_ID". | relationships → ADEMPIERE__R_STATUS."R_STATUS_ID": not run |
| CON-5794 | `ADEMPIERE__R_REQUEST`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each R_REQUEST_ID; rows deleted in the source (tombstones).
- 49 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 7 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.R_REQUEST` — [model page](../../target/silver/tables/adempiere__r_request.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__r_request-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
