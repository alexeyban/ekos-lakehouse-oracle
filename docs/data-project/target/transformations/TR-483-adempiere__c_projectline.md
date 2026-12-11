---
title: "TR-483 ADEMPIERE__C_PROJECTLINE"
order: 882
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.3658ba
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-483 ADEMPIERE__C_PROJECTLINE

|  |  |
|---|---|
| ID | TR-483 |
| Input | `bronze_idem_ADEMPIERE.C_PROJECTLINE` (from [ADEMPIERE.C_PROJECTLINE](../../source/tables/adempiere.c_projectline.md)) |
| Output | `silver_ADEMPIERE.C_PROJECTLINE` — [model page](../../target/silver/tables/adempiere__c_projectline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PROJECTLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_PROJECTLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_PROJECTLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISPRINTED` = computed as `CASE "ISPRINTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `C_PROJECTLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_PROJECT_ID`, `LINE`, `DESCRIPTION`, `PLANNEDQTY`, `PLANNEDPRICE` and 16 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1335 | `silver_ADEMPIERE.C_PROJECTLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_PROJECTLINE_ID`, `C_PROJECT_ID`, `INVOICEDAMT`, `INVOICEDQTY`, `ISACTIVE`, `ISPRINTED`, `LINE`, `PLANNEDAMT`, `PLANNEDMARGINAMT`, `PLANNEDPRICE`, `PLANNEDQTY`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (18 columns): not run 18 |
| CON-2179 | `silver_ADEMPIERE.C_PROJECTLINE` has one row per `C_PROJECTLINE_ID`. | unique: not run |
| CON-4432 | `ADEMPIERE__C_PROJECTLINE`.`C_ORDERPO_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4433 | `ADEMPIERE__C_PROJECTLINE`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4434 | `ADEMPIERE__C_PROJECTLINE`.`C_PROJECTISSUE_ID` references ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID". | relationships → ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID": not run |
| CON-4435 | `ADEMPIERE__C_PROJECTLINE`.`C_PROJECTPHASE_ID` references ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID". | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID": not run |
| CON-4436 | `ADEMPIERE__C_PROJECTLINE`.`C_PROJECTTASK_ID` references ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID". | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID": not run |
| CON-4437 | `ADEMPIERE__C_PROJECTLINE`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4438 | `ADEMPIERE__C_PROJECTLINE`.`M_PRODUCTION_ID` references ADEMPIERE__M_PRODUCTION."M_PRODUCTION_ID". | relationships → ADEMPIERE__M_PRODUCTION."M_PRODUCTION_ID": not run |
| CON-4439 | `ADEMPIERE__C_PROJECTLINE`.`M_PRODUCT_CATEGORY_ID` references ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID". | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID": not run |
| CON-4440 | `ADEMPIERE__C_PROJECTLINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_PROJECTLINE_ID; rows deleted in the source (tombstones).
- 28 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_PROJECTLINE` — [model page](../../target/silver/tables/adempiere__c_projectline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_projectline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
