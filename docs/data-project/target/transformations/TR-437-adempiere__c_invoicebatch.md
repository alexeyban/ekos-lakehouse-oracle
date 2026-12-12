---
title: "TR-437 ADEMPIERE__C_INVOICEBATCH"
order: 836
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ad49d6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-437 ADEMPIERE__C_INVOICEBATCH

How `silver_ADEMPIERE.C_INVOICEBATCH` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-437 |
| Input | `bronze_idem_ADEMPIERE.C_INVOICEBATCH` (from [ADEMPIERE.C_INVOICEBATCH](../../source/data-model/c/c_invoicebatch.md)) |
| Output | `silver_ADEMPIERE.C_INVOICEBATCH` — [model page](../../target/silver/tables/adempiere__c_invoicebatch.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_INVOICEBATCH`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISSOTRX` = computed as `CASE "ISSOTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
9. (result) Pass through `C_INVOICEBATCH_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `DESCRIPTION`, `DATEDOC`, `SALESREP_ID`, `C_CURRENCY_ID` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1830 | `silver_ADEMPIERE.C_INVOICEBATCH`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CONTROLAMT`, `CREATED`, `CREATEDBY`, `C_CURRENCY_ID`, `C_INVOICEBATCH_ID`, `DATEDOC`, `DOCUMENTAMT`, `DOCUMENTNO`, `ISACTIVE`, `ISSOTRX`, `PROCESSED`, `SALESREP_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (16 columns): not run 16 |
| CON-2674 | `silver_ADEMPIERE.C_INVOICEBATCH` has one row per `C_INVOICEBATCH_ID`. | unique: not run |
| CON-4702 | `ADEMPIERE__C_INVOICEBATCH`.`C_CONVERSIONTYPE_ID` references ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID". | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID": not run |
| CON-4703 | `ADEMPIERE__C_INVOICEBATCH`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4704 | `ADEMPIERE__C_INVOICEBATCH`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- No row is dropped by a filter.
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_INVOICEBATCH` — [model page](../../target/silver/tables/adempiere__c_invoicebatch.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_invoicebatch-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
