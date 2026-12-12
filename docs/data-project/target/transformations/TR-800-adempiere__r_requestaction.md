---
title: "TR-800 ADEMPIERE__R_REQUESTACTION"
order: 1199
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.78054f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-800 ADEMPIERE__R_REQUESTACTION

How `silver_ADEMPIERE.R_REQUESTACTION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-800 |
| Input | `bronze_idem_ADEMPIERE.R_REQUESTACTION` (from [ADEMPIERE.R_REQUESTACTION](../../source/data-model/r/r_requestaction.md)) |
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
| CON-2191 | `silver_ADEMPIERE.R_REQUESTACTION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `R_REQUESTACTION_ID`, `R_REQUEST_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-3034 | `silver_ADEMPIERE.R_REQUESTACTION` has one row per `R_REQUESTACTION_ID`. | unique: not run |
| CON-519 | `ADEMPIERE__R_REQUESTACTION`.`CONFIDENTIALTYPE`: accepted values `A` Public Information, `C` Partner Confidential, `I` Internal, `P` Private Information (from application code). | accepted values `A` Public Information, `C` Partner Confidential, `I` Internal, `P` Private Information: not run |
| CON-520 | `ADEMPIERE__R_REQUESTACTION`.`ISESCALATED`: accepted values `N` No, `Y` Yes (from application code). | accepted values `N` No, `Y` Yes: not run |
| CON-521 | `ADEMPIERE__R_REQUESTACTION`.`ISSELFSERVICE`: accepted values `N` No, `Y` Yes (from application code). | accepted values `N` No, `Y` Yes: not run |
| CON-522 | `ADEMPIERE__R_REQUESTACTION`.`PRIORITY`: accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor (from application code). | accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor: not run |
| CON-523 | `ADEMPIERE__R_REQUESTACTION`.`PRIORITYUSER`: accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor (from application code). | accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor: not run |
| CON-524 | `ADEMPIERE__R_REQUESTACTION`.`TASKSTATUS`: accepted values `0` 0% Not Started, `2` 20% Started, `4` 40% Busy, `6` 60% Good Progress, `8` 80% Nearly Done, `9` 90% Finishing, `A` 95% Almost Done, `C` 99% Cleaning up, `D` 100% Complete (from application code). | accepted values `0` 0% Not Started, `2` 20% Started, `4` 40% Busy, `6` 60% Good Progress, `8` 80% Nearly Done, `9` 90% Finishing, `A` 95% Almost Done, `C` 99% Cleaning up, `D` 100% Complete: not run |

- **20 foreign key rules** of one kind, like `ADEMPIERE__R_REQUESTACTION`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID" on `AD_ROLE_ID`, `AD_USER_ID`, `A_ASSET_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_INVOICE_ID`, `C_ORDER_ID`, `C_PAYMENT_ID`, `C_PROJECT_ID`, `M_INOUT_ID`, `M_PRODUCTSPENT_ID`, `M_PRODUCT_ID`, `M_RMA_ID`, `R_CATEGORY_ID`, `R_GROUP_ID`, `R_REQUESTTYPE_ID`, `R_REQUEST_ID`, `R_RESOLUTION_ID`, `R_STATUS_ID`, `SALESREP_ID` (CON-6336 to CON-6355; tests: not run 20).

## Error handling

- Rows dropped, not kept anywhere: older versions of each R_REQUESTACTION_ID; rows deleted in the source (tombstones).
- 30 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 6 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.R_REQUESTACTION` — [model page](../../target/silver/tables/adempiere__r_requestaction.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__r_requestaction-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
