---
title: "TR-485 ADEMPIERE__C_PROJECTTASK"
order: 884
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.0d9da2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-485 ADEMPIERE__C_PROJECTTASK

|  |  |
|---|---|
| ID | TR-485 |
| Input | `bronze_idem_ADEMPIERE.C_PROJECTTASK` (from [ADEMPIERE.C_PROJECTTASK](../../source/tables/adempiere.c_projecttask.md)) |
| Output | `silver_ADEMPIERE.C_PROJECTTASK` — [model page](../../target/silver/tables/adempiere__c_projecttask.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PROJECTTASK`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `C_PROJECTTASK_ID`, `C_TASK_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `SEQNO`, `NAME`, `DESCRIPTION`, `HELP` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-331 | `ADEMPIERE__C_PROJECTTASK`.`PROJINVOICERULE`: accepted_values ['-', 'C', 'P', 'T', 'c'] (from application code). | accepted_values ['-', 'C', 'P', 'T', 'c']: not run |
| CON-1337 | `silver_ADEMPIERE.C_PROJECTTASK`: `AD_CLIENT_ID`, `AD_ORG_ID`, `COMMITTEDAMT`, `CREATED`, `CREATEDBY`, `C_PROJECTPHASE_ID`, `C_PROJECTTASK_ID`, `ISACTIVE`, `NAME`, `PLANNEDAMT`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2181 | `silver_ADEMPIERE.C_PROJECTTASK` has one row per `C_PROJECTTASK_ID`. | unique: not run |
| CON-4445 | `ADEMPIERE__C_PROJECTTASK`.`C_PROJECTPHASE_ID` references ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID". | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID": not run |
| CON-4446 | `ADEMPIERE__C_PROJECTTASK`.`C_TASK_ID` references ADEMPIERE__C_TASK."C_TASK_ID". | relationships → ADEMPIERE__C_TASK."C_TASK_ID": not run |
| CON-4447 | `ADEMPIERE__C_PROJECTTASK`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- No row is dropped by a filter.
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PROJECTTASK` — [model page](../../target/silver/tables/adempiere__c_projecttask.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_projecttask-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
