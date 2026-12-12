---
title: "TR-497 ADEMPIERE__C_REVENUERECOG_SERVICE"
order: 896
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.a25d18
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-497 ADEMPIERE__C_REVENUERECOG_SERVICE

How `silver_ADEMPIERE.C_REVENUERECOG_SERVICE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-497 |
| Input | `bronze_idem_ADEMPIERE.C_REVENUERECOG_SERVICE` (from [ADEMPIERE.C_REVENUERECOG_SERVICE](../../source/data-model/c/c_revenuerecog_service.md)) |
| Output | `silver_ADEMPIERE.C_REVENUERECOG_SERVICE` — [model page](../../target/silver/tables/adempiere__c_revenuerecog_service.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_REVENUERECOG_SERVICE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_REVENUERECOG_SERVICE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_REVENUERECOG_SERVICE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_REVENUERECOGNITION_ID`, `C_REVENUERECOG_SERVICE_ID`, `DESCRIPTION`, `LINE`, `PERCENT`, `UPDATED`, `UPDATEDBY`, `C_REVENUERECOG_SERVICE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1890 | `silver_ADEMPIERE.C_REVENUERECOG_SERVICE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_REVENUERECOGNITION_ID`, `C_REVENUERECOG_SERVICE_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2734 | `silver_ADEMPIERE.C_REVENUERECOG_SERVICE` has one row per `C_REVENUERECOG_SERVICE_ID`. | unique: not run |
| CON-5027 | `ADEMPIERE__C_REVENUERECOG_SERVICE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-5028 | `ADEMPIERE__C_REVENUERECOG_SERVICE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5029 | `ADEMPIERE__C_REVENUERECOG_SERVICE`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5030 | `ADEMPIERE__C_REVENUERECOG_SERVICE`.`C_REVENUERECOGNITION_ID` references ADEMPIERE__C_REVENUERECOGNITION."C_REVENUERECOGNITION_ID". | relationships → ADEMPIERE__C_REVENUERECOGNITION."C_REVENUERECOGNITION_ID": not run |
| CON-5031 | `ADEMPIERE__C_REVENUERECOG_SERVICE`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_REVENUERECOG_SERVICE_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_REVENUERECOG_SERVICE` — [model page](../../target/silver/tables/adempiere__c_revenuerecog_service.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_revenuerecog_service-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
