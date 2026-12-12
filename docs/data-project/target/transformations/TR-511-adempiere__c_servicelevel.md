---
title: "TR-511 ADEMPIERE__C_SERVICELEVEL"
order: 910
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.e4780e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-511 ADEMPIERE__C_SERVICELEVEL

How `silver_ADEMPIERE.C_SERVICELEVEL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-511 |
| Input | `bronze_idem_ADEMPIERE.C_SERVICELEVEL` (from [ADEMPIERE.C_SERVICELEVEL](../../source/data-model/c/c_servicelevel.md)) |
| Output | `silver_ADEMPIERE.C_SERVICELEVEL` — [model page](../../target/silver/tables/adempiere__c_servicelevel.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_SERVICELEVEL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_SERVICELEVEL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_SERVICELEVEL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `C_SERVICELEVEL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_PRODUCT_ID`, `DESCRIPTION`, `SERVICELEVELPROVIDED`, `SERVICELEVELINVOICED`, `C_REVENUERECOGNITION_PLAN_ID` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1904 | `silver_ADEMPIERE.C_SERVICELEVEL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_REVENUERECOGNITION_PLAN_ID`, `C_SERVICELEVEL_ID`, `ISACTIVE`, `M_PRODUCT_ID`, `SERVICELEVELINVOICED`, `SERVICELEVELPROVIDED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2748 | `silver_ADEMPIERE.C_SERVICELEVEL` has one row per `C_SERVICELEVEL_ID`. | unique: not run |
| CON-5075 | `ADEMPIERE__C_SERVICELEVEL`.`C_REVENUERECOGNITION_PLAN_ID` references ADEMPIERE__C_REVENUERECOGNITION_PLAN."C_REVENUERECOGNITION_PLAN_ID". | relationships → ADEMPIERE__C_REVENUERECOGNITION_PLAN."C_REVENUERECOGNITION_PLAN_ID": not run |
| CON-5076 | `ADEMPIERE__C_SERVICELEVEL`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_SERVICELEVEL_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_SERVICELEVEL` — [model page](../../target/silver/tables/adempiere__c_servicelevel.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_servicelevel-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
