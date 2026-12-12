---
title: "TR-442 ADEMPIERE__C_INVOICETAX"
order: 841
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.1299b8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-442 ADEMPIERE__C_INVOICETAX

How `silver_ADEMPIERE.C_INVOICETAX` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-442 |
| Input | `bronze_idem_ADEMPIERE.C_INVOICETAX` (from [ADEMPIERE.C_INVOICETAX](../../source/data-model/c/c_invoicetax.md)) |
| Output | `silver_ADEMPIERE.C_INVOICETAX` — [model page](../../target/silver/tables/adempiere__c_invoicetax.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_INVOICETAX`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISTAXINCLUDED` = computed as `CASE "ISTAXINCLUDED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
8. (result) Pass through `C_TAX_ID`, `C_INVOICE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `TAXBASEAMT`, `TAXAMT`, `C_INVOICETAX_UU`, `C_TAXPROVIDER_ID`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1835 | `silver_ADEMPIERE.C_INVOICETAX`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_INVOICE_ID`, `C_TAX_ID`, `ISACTIVE`, `ISTAXINCLUDED`, `PROCESSED`, `TAXAMT`, `TAXBASEAMT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2679 | `silver_ADEMPIERE.C_INVOICETAX` has one row per `C_TAX_ID`, `C_INVOICE_ID`. | unique combination (C_TAX_ID, C_INVOICE_ID): not run |
| CON-4745 | `ADEMPIERE__C_INVOICETAX`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-4746 | `ADEMPIERE__C_INVOICETAX`.`C_TAXPROVIDER_ID` references ADEMPIERE__C_TAXPROVIDER."C_TAXPROVIDER_ID". | relationships → ADEMPIERE__C_TAXPROVIDER."C_TAXPROVIDER_ID": not run |
| CON-4747 | `ADEMPIERE__C_INVOICETAX`.`C_TAX_ID` references ADEMPIERE__C_TAX."C_TAX_ID". | relationships → ADEMPIERE__C_TAX."C_TAX_ID": not run |

## Error handling

- No row is dropped by a filter.
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_INVOICETAX` — [model page](../../target/silver/tables/adempiere__c_invoicetax.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_invoicetax-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
