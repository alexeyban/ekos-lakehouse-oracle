---
title: "TR-490 ADEMPIERE__C_RECURRING_RUN"
order: 889
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.671499
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-490 ADEMPIERE__C_RECURRING_RUN

How `silver_ADEMPIERE.C_RECURRING_RUN` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-490 |
| Input | `bronze_idem_ADEMPIERE.C_RECURRING_RUN` (from [ADEMPIERE.C_RECURRING_RUN](../../source/data-model/c/c_recurring_run.md)) |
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
| CON-1883 | `silver_ADEMPIERE.C_RECURRING_RUN`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_RECURRING_ID`, `C_RECURRING_RUN_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2727 | `silver_ADEMPIERE.C_RECURRING_RUN` has one row per `C_RECURRING_RUN_ID`. | unique: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__C_RECURRING_RUN`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID" on `C_INVOICE_ID`, `C_ORDER_ID`, `C_PAYMENT_ID`, `C_PROJECT_ID`, `C_RECURRING_ID`, `GL_JOURNALBATCH_ID` (CON-5003 to CON-5008; tests: not run 6).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_RECURRING_RUN_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_RECURRING_RUN` — [model page](../../target/silver/tables/adempiere__c_recurring_run.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_recurring_run-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
