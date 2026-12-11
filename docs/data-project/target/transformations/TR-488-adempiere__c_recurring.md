---
title: "TR-488 ADEMPIERE__C_RECURRING"
order: 887
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.1062fb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-488 ADEMPIERE__C_RECURRING

|  |  |
|---|---|
| ID | TR-488 |
| Input | `bronze_idem_ADEMPIERE.C_RECURRING` (from [ADEMPIERE.C_RECURRING](../../source/tables/adempiere.c_recurring.md)) |
| Output | `silver_ADEMPIERE.C_RECURRING` — [model page](../../target/silver/tables/adempiere__c_recurring.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_RECURRING`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_RECURRING_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_RECURRING_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_RECURRING_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `RECURRINGTYPE`, `C_ORDER_ID` and 12 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-333 | `ADEMPIERE__C_RECURRING`.`FREQUENCYTYPE`: accepted_values ['D', 'M', 'Q', 'W'] (from application code). | accepted_values ['D', 'M', 'Q', 'W']: not run |
| BR-334 | `ADEMPIERE__C_RECURRING`.`RECURRINGTYPE`: accepted_values ['G', 'I', 'J', 'O', 'P'] (from application code). | accepted_values ['G', 'I', 'J', 'O', 'P']: not run |
| CON-1340 | `silver_ADEMPIERE.C_RECURRING`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_RECURRING_ID`, `FREQUENCYTYPE`, `ISACTIVE`, `NAME`, `RECURRINGTYPE`, `RUNSMAX`, `RUNSREMAINING`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2184 | `silver_ADEMPIERE.C_RECURRING` has one row per `C_RECURRING_ID`. | unique: not run |
| CON-4452 | `ADEMPIERE__C_RECURRING`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-4453 | `ADEMPIERE__C_RECURRING`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4454 | `ADEMPIERE__C_RECURRING`.`C_PAYMENT_ID` references ADEMPIERE__C_PAYMENT."C_PAYMENT_ID". | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID": not run |
| CON-4455 | `ADEMPIERE__C_RECURRING`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4456 | `ADEMPIERE__C_RECURRING`.`C_RECURRINGGROUP_ID` references ADEMPIERE__C_RECURRINGGROUP."C_RECURRINGGROUP_ID". | relationships → ADEMPIERE__C_RECURRINGGROUP."C_RECURRINGGROUP_ID": not run |
| CON-4457 | `ADEMPIERE__C_RECURRING`.`GL_JOURNALBATCH_ID` references ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID". | relationships → ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_RECURRING_ID; rows deleted in the source (tombstones).
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_RECURRING` — [model page](../../target/silver/tables/adempiere__c_recurring.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_recurring-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
