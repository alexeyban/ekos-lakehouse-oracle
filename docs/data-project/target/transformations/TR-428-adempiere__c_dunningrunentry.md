---
title: "TR-428 ADEMPIERE__C_DUNNINGRUNENTRY"
order: 827
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.c46ca5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-428 ADEMPIERE__C_DUNNINGRUNENTRY

|  |  |
|---|---|
| ID | TR-428 |
| Input | `bronze_idem_ADEMPIERE.C_DUNNINGRUNENTRY` (from [ADEMPIERE.C_DUNNINGRUNENTRY](../../source/tables/adempiere.c_dunningrunentry.md)) |
| Output | `silver_ADEMPIERE.C_DUNNINGRUNENTRY` — [model page](../../target/silver/tables/adempiere__c_dunningrunentry.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_DUNNINGRUNENTRY`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `C_DUNNINGRUNENTRY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `AD_USER_ID`, `C_DUNNINGRUN_ID`, `C_CURRENCY_ID` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1280 | `silver_ADEMPIERE.C_DUNNINGRUNENTRY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AMT`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CURRENCY_ID`, `C_DUNNINGLEVEL_ID`, `C_DUNNINGRUNENTRY_ID`, `C_DUNNINGRUN_ID`, `ISACTIVE`, `PROCESSED`, `QTY`, `SALESREP_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (17 columns): not run 17 |
| CON-2124 | `silver_ADEMPIERE.C_DUNNINGRUNENTRY` has one row per `C_DUNNINGRUNENTRY_ID`. | unique: not run |
| CON-4106 | `ADEMPIERE__C_DUNNINGRUNENTRY`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4107 | `ADEMPIERE__C_DUNNINGRUNENTRY`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4108 | `ADEMPIERE__C_DUNNINGRUNENTRY`.`C_BPARTNER_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-4109 | `ADEMPIERE__C_DUNNINGRUNENTRY`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4110 | `ADEMPIERE__C_DUNNINGRUNENTRY`.`C_DUNNINGLEVEL_ID` references ADEMPIERE__C_DUNNINGLEVEL."C_DUNNINGLEVEL_ID". | relationships → ADEMPIERE__C_DUNNINGLEVEL."C_DUNNINGLEVEL_ID": not run |
| CON-4111 | `ADEMPIERE__C_DUNNINGRUNENTRY`.`C_DUNNINGRUN_ID` references ADEMPIERE__C_DUNNINGRUN."C_DUNNINGRUN_ID". | relationships → ADEMPIERE__C_DUNNINGRUN."C_DUNNINGRUN_ID": not run |
| CON-4112 | `ADEMPIERE__C_DUNNINGRUNENTRY`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- No row is dropped by a filter.
- 25 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_DUNNINGRUNENTRY` — [model page](../../target/silver/tables/adempiere__c_dunningrunentry.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_dunningrunentry-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
