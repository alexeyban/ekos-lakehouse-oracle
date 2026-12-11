---
title: "TR-468 ADEMPIERE__C_PAYSCHEDULE"
order: 867
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.d617bc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-468 ADEMPIERE__C_PAYSCHEDULE

|  |  |
|---|---|
| ID | TR-468 |
| Input | `bronze_idem_ADEMPIERE.C_PAYSCHEDULE` (from [ADEMPIERE.C_PAYSCHEDULE](../../source/tables/adempiere.c_payschedule.md)) |
| Output | `silver_ADEMPIERE.C_PAYSCHEDULE` — [model page](../../target/silver/tables/adempiere__c_payschedule.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PAYSCHEDULE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_PAYSCHEDULE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_PAYSCHEDULE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISVALID` = computed as `CASE "ISVALID" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_PAYSCHEDULE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_PAYMENTTERM_ID`, `PERCENTAGE`, `NETDAYS`, `NETDAY`, `DISCOUNTDAYS` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-313 | `ADEMPIERE__C_PAYSCHEDULE`.`NETDAY`: accepted_values ['1', '2', '3', '4', '5', '6', '7'] (from application code). | accepted_values ['1', '2', '3', '4', '5', '6', '7']: not run |
| CON-1320 | `silver_ADEMPIERE.C_PAYSCHEDULE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_PAYMENTTERM_ID`, `C_PAYSCHEDULE_ID`, `DISCOUNT`, `DISCOUNTDAYS`, `GRACEDAYS`, `ISACTIVE`, `ISVALID`, `NETDAYS`, `PERCENTAGE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2164 | `silver_ADEMPIERE.C_PAYSCHEDULE` has one row per `C_PAYSCHEDULE_ID`. | unique: not run |
| CON-4371 | `ADEMPIERE__C_PAYSCHEDULE`.`C_PAYMENTTERM_ID` references ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID". | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_PAYSCHEDULE_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PAYSCHEDULE` — [model page](../../target/silver/tables/adempiere__c_payschedule.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_payschedule-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
