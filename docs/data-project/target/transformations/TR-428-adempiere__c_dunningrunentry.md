---
title: "TR-428 ADEMPIERE__C_DUNNINGRUNENTRY"
order: 827
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.5779ec
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-428 ADEMPIERE__C_DUNNINGRUNENTRY

How `silver_ADEMPIERE.C_DUNNINGRUNENTRY` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-428 |
| Input | `bronze_idem_ADEMPIERE.C_DUNNINGRUNENTRY` (from [ADEMPIERE.C_DUNNINGRUNENTRY](../../source/data-model/c/c_dunningrunentry.md)) |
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
| CON-1821 | `silver_ADEMPIERE.C_DUNNINGRUNENTRY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AMT`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CURRENCY_ID`, `C_DUNNINGLEVEL_ID`, `C_DUNNINGRUNENTRY_ID`, `C_DUNNINGRUN_ID`, `ISACTIVE`, `PROCESSED`, `QTY`, `SALESREP_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (17 columns): not run 17 |
| CON-2665 | `silver_ADEMPIERE.C_DUNNINGRUNENTRY` has one row per `C_DUNNINGRUNENTRY_ID`. | unique: not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__C_DUNNINGRUNENTRY`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID" on `AD_USER_ID`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CURRENCY_ID`, `C_DUNNINGLEVEL_ID`, `C_DUNNINGRUN_ID`, `SALESREP_ID` (CON-4647 to CON-4653; tests: not run 7).

## Error handling

- No row is dropped by a filter.
- 25 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_DUNNINGRUNENTRY` — [model page](../../target/silver/tables/adempiere__c_dunningrunentry.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_dunningrunentry-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
