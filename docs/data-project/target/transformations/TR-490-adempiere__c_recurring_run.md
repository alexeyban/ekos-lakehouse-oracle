---
title: "TR-490 ADEMPIERE__C_RECURRING_RUN"
order: 889
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.fb626c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-490 ADEMPIERE__C_RECURRING_RUN

|  |  |
|---|---|
| ID | TR-490 |
| Input | `bronze_idem_ADEMPIERE.C_RECURRING_RUN` (from [ADEMPIERE.C_RECURRING_RUN](../../source/tables/adempiere.c_recurring_run.md)) |
| Output | `silver_ADEMPIERE.C_RECURRING_RUN` — [model page](../../target/silver/tables/adempiere__c_recurring_run.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_RECURRING_RUN`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_RECURRING_RUN_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_RECURRING_RUN_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_RECURRING_RUN_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_PAYMENT_ID`, `C_ORDER_ID`, `C_INVOICE_ID`, `C_PROJECT_ID`, `GL_JOURNALBATCH_ID` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1342 | `silver_ADEMPIERE.C_RECURRING_RUN`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_RECURRING_ID`, `C_RECURRING_RUN_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2186 | `silver_ADEMPIERE.C_RECURRING_RUN` has one row per `C_RECURRING_RUN_ID`. | unique: not run |
| CON-4462 | `ADEMPIERE__C_RECURRING_RUN`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-4463 | `ADEMPIERE__C_RECURRING_RUN`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4464 | `ADEMPIERE__C_RECURRING_RUN`.`C_PAYMENT_ID` references ADEMPIERE__C_PAYMENT."C_PAYMENT_ID". | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID": not run |
| CON-4465 | `ADEMPIERE__C_RECURRING_RUN`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4466 | `ADEMPIERE__C_RECURRING_RUN`.`C_RECURRING_ID` references ADEMPIERE__C_RECURRING."C_RECURRING_ID". | relationships → ADEMPIERE__C_RECURRING."C_RECURRING_ID": not run |
| CON-4467 | `ADEMPIERE__C_RECURRING_RUN`.`GL_JOURNALBATCH_ID` references ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID". | relationships → ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_RECURRING_RUN_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_RECURRING_RUN` — [model page](../../target/silver/tables/adempiere__c_recurring_run.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_recurring_run-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
