---
title: "TR-468 ADEMPIERE__C_PAYSCHEDULE"
order: 867
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.b7900e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-468 ADEMPIERE__C_PAYSCHEDULE

How `silver_ADEMPIERE.C_PAYSCHEDULE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-468 |
| Input | `bronze_idem_ADEMPIERE.C_PAYSCHEDULE` (from [ADEMPIERE.C_PAYSCHEDULE](../../source/data-model/c/c_payschedule.md)) |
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
| CON-1861 | `silver_ADEMPIERE.C_PAYSCHEDULE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_PAYMENTTERM_ID`, `C_PAYSCHEDULE_ID`, `DISCOUNT`, `DISCOUNTDAYS`, `GRACEDAYS`, `ISACTIVE`, `ISVALID`, `NETDAYS`, `PERCENTAGE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2705 | `silver_ADEMPIERE.C_PAYSCHEDULE` has one row per `C_PAYSCHEDULE_ID`. | unique: not run |
| CON-313 | `ADEMPIERE__C_PAYSCHEDULE`.`NETDAY`: accepted values `1` Monday, `2` Tuesday, `3` Wednesday, `4` Thursday, `5` Friday, `6` Saturday, `7` Sunday (from application code). | accepted values `1` Monday, `2` Tuesday, `3` Wednesday, `4` Thursday, `5` Friday, `6` Saturday, `7` Sunday: not run |
| CON-4912 | `ADEMPIERE__C_PAYSCHEDULE`.`C_PAYMENTTERM_ID` references ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID". | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_PAYSCHEDULE_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PAYSCHEDULE` — [model page](../../target/silver/tables/adempiere__c_payschedule.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_payschedule-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
