---
title: "TR-495 ADEMPIERE__C_REVENUERECOGNITION_PLAN"
order: 894
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.1709a6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-495 ADEMPIERE__C_REVENUERECOGNITION_PLAN

How `silver_ADEMPIERE.C_REVENUERECOGNITION_PLAN` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-495 |
| Input | `bronze_idem_ADEMPIERE.C_REVENUERECOGNITION_PLAN` (from [ADEMPIERE.C_REVENUERECOGNITION_PLAN](../../source/data-model/c/c_revenuerecognition_plan.md)) |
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
| CON-1888 | `silver_ADEMPIERE.C_REVENUERECOGNITION_PLAN`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_CURRENCY_ID`, `C_INVOICELINE_ID`, `C_REVENUERECOGNITION_ID`, `C_REVENUERECOGNITION_PLAN_ID`, `ISACTIVE`, `P_REVENUE_ACCT`, `RECOGNIZEDAMT`, `TOTALAMT`, `UNEARNEDREVENUE_ACCT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (16 columns): not run 16 |
| CON-2732 | `silver_ADEMPIERE.C_REVENUERECOGNITION_PLAN` has one row per `C_REVENUERECOGNITION_PLAN_ID`. | unique: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__C_REVENUERECOGNITION_PLAN`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" on `C_ACCTSCHEMA_ID`, `C_CURRENCY_ID`, `C_INVOICELINE_ID`, `C_REVENUERECOGNITION_ID`, `P_REVENUE_ACCT`, `UNEARNEDREVENUE_ACCT` (CON-5018 to CON-5023; tests: not run 6).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_REVENUERECOGNITION_PLAN_ID; rows deleted in the source (tombstones).
- 23 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_REVENUERECOGNITION_PLAN` — [model page](../../target/silver/tables/adempiere__c_revenuerecognition_plan.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_revenuerecognition_plan-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
