---
title: "TR-400 ADEMPIERE__C_COMMISSIONAMT"
order: 799
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.52e7e9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-400 ADEMPIERE__C_COMMISSIONAMT

|  |  |
|---|---|
| ID | TR-400 |
| Input | `bronze_idem_ADEMPIERE.C_COMMISSIONAMT` (from [ADEMPIERE.C_COMMISSIONAMT](../../source/tables/adempiere.c_commissionamt.md)) |
| Output | `silver_ADEMPIERE.C_COMMISSIONAMT` — [model page](../../target/silver/tables/adempiere__c_commissionamt.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_COMMISSIONAMT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_COMMISSIONAMT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_COMMISSIONAMT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_COMMISSIONAMT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_COMMISSIONRUN_ID`, `C_COMMISSIONLINE_ID`, `CONVERTEDAMT`, `ACTUALQTY`, `COMMISSIONAMT` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1252 | `silver_ADEMPIERE.C_COMMISSIONAMT`: `ACTUALQTY`, `AD_CLIENT_ID`, `AD_ORG_ID`, `COMMISSIONAMT`, `CONVERTEDAMT`, `CREATED`, `CREATEDBY`, `C_COMMISSIONAMT_ID`, `C_COMMISSIONLINE_ID`, `C_COMMISSIONRUN_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2096 | `silver_ADEMPIERE.C_COMMISSIONAMT` has one row per `C_COMMISSIONAMT_ID`. | unique: not run |
| CON-4018 | `ADEMPIERE__C_COMMISSIONAMT`.`C_COMMISSIONLINE_ID` references ADEMPIERE__C_COMMISSIONLINE."C_COMMISSIONLINE_ID". | relationships → ADEMPIERE__C_COMMISSIONLINE."C_COMMISSIONLINE_ID": not run |
| CON-4019 | `ADEMPIERE__C_COMMISSIONAMT`.`C_COMMISSIONRUN_ID` references ADEMPIERE__C_COMMISSIONRUN."C_COMMISSIONRUN_ID". | relationships → ADEMPIERE__C_COMMISSIONRUN."C_COMMISSIONRUN_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_COMMISSIONAMT_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_COMMISSIONAMT` — [model page](../../target/silver/tables/adempiere__c_commissionamt.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_commissionamt-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
