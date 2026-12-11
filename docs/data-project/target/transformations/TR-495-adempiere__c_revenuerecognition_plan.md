---
title: "TR-495 ADEMPIERE__C_REVENUERECOGNITION_PLAN"
order: 894
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.34ebe4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-495 ADEMPIERE__C_REVENUERECOGNITION_PLAN

|  |  |
|---|---|
| ID | TR-495 |
| Input | `bronze_idem_ADEMPIERE.C_REVENUERECOGNITION_PLAN` (from [ADEMPIERE.C_REVENUERECOGNITION_PLAN](../../source/tables/adempiere.c_revenuerecognition_plan.md)) |
| Output | `silver_ADEMPIERE.C_REVENUERECOGNITION_PLAN` — [model page](../../target/silver/tables/adempiere__c_revenuerecognition_plan.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_REVENUERECOGNITION_PLAN`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_REVENUERECOGNITION_PLAN_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_REVENUERECOGNITION_PLAN_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_REVENUERECOGNITION_PLAN_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_ACCTSCHEMA_ID`, `C_REVENUERECOGNITION_ID`, `C_INVOICELINE_ID`, `UNEARNEDREVENUE_ACCT`, `P_REVENUE_ACCT` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1347 | `silver_ADEMPIERE.C_REVENUERECOGNITION_PLAN`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_CURRENCY_ID`, `C_INVOICELINE_ID`, `C_REVENUERECOGNITION_ID`, `C_REVENUERECOGNITION_PLAN_ID`, `ISACTIVE`, `P_REVENUE_ACCT`, `RECOGNIZEDAMT`, `TOTALAMT`, `UNEARNEDREVENUE_ACCT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (16 columns): not run 16 |
| CON-2191 | `silver_ADEMPIERE.C_REVENUERECOGNITION_PLAN` has one row per `C_REVENUERECOGNITION_PLAN_ID`. | unique: not run |
| CON-4477 | `ADEMPIERE__C_REVENUERECOGNITION_PLAN`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-4478 | `ADEMPIERE__C_REVENUERECOGNITION_PLAN`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4479 | `ADEMPIERE__C_REVENUERECOGNITION_PLAN`.`C_INVOICELINE_ID` references ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID". | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID": not run |
| CON-4480 | `ADEMPIERE__C_REVENUERECOGNITION_PLAN`.`C_REVENUERECOGNITION_ID` references ADEMPIERE__C_REVENUERECOGNITION."C_REVENUERECOGNITION_ID". | relationships → ADEMPIERE__C_REVENUERECOGNITION."C_REVENUERECOGNITION_ID": not run |
| CON-4481 | `ADEMPIERE__C_REVENUERECOGNITION_PLAN`.`P_REVENUE_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-4482 | `ADEMPIERE__C_REVENUERECOGNITION_PLAN`.`UNEARNEDREVENUE_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_REVENUERECOGNITION_PLAN_ID; rows deleted in the source (tombstones).
- 23 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_REVENUERECOGNITION_PLAN` — [model page](../../target/silver/tables/adempiere__c_revenuerecognition_plan.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_revenuerecognition_plan-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
