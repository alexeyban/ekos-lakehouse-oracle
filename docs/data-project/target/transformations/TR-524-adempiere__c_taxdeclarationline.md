---
title: "TR-524 ADEMPIERE__C_TAXDECLARATIONLINE"
order: 923
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.4a551b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-524 ADEMPIERE__C_TAXDECLARATIONLINE

|  |  |
|---|---|
| ID | TR-524 |
| Input | `bronze_idem_ADEMPIERE.C_TAXDECLARATIONLINE` (from [ADEMPIERE.C_TAXDECLARATIONLINE](../../source/tables/adempiere.c_taxdeclarationline.md)) |
| Output | `silver_ADEMPIERE.C_TAXDECLARATIONLINE` — [model page](../../target/silver/tables/adempiere__c_taxdeclarationline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_TAXDECLARATIONLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_TAXDECLARATIONLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_TAXDECLARATIONLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISMANUAL` = computed as `CASE "ISMANUAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_TAXDECLARATIONLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `LINE`, `DESCRIPTION`, `C_TAXDECLARATION_ID`, `C_BPARTNER_ID`, `C_TAX_ID` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1376 | `silver_ADEMPIERE.C_TAXDECLARATIONLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_CURRENCY_ID`, `C_TAXDECLARATIONLINE_ID`, `C_TAXDECLARATION_ID`, `C_TAX_ID`, `DATEACCT`, `ISACTIVE`, `ISMANUAL`, `LINE`, `TAXAMT`, `TAXBASEAMT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (17 columns): not run 17 |
| CON-2220 | `silver_ADEMPIERE.C_TAXDECLARATIONLINE` has one row per `C_TAXDECLARATIONLINE_ID`. | unique: not run |
| CON-4559 | `ADEMPIERE__C_TAXDECLARATIONLINE`.`C_ALLOCATIONLINE_ID` references ADEMPIERE__C_ALLOCATIONLINE."C_ALLOCATIONLINE_ID". | relationships → ADEMPIERE__C_ALLOCATIONLINE."C_ALLOCATIONLINE_ID": not run |
| CON-4560 | `ADEMPIERE__C_TAXDECLARATIONLINE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4561 | `ADEMPIERE__C_TAXDECLARATIONLINE`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4562 | `ADEMPIERE__C_TAXDECLARATIONLINE`.`C_INVOICELINE_ID` references ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID". | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID": not run |
| CON-4563 | `ADEMPIERE__C_TAXDECLARATIONLINE`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-4564 | `ADEMPIERE__C_TAXDECLARATIONLINE`.`C_TAXDECLARATION_ID` references ADEMPIERE__C_TAXDECLARATION."C_TAXDECLARATION_ID". | relationships → ADEMPIERE__C_TAXDECLARATION."C_TAXDECLARATION_ID": not run |
| CON-4565 | `ADEMPIERE__C_TAXDECLARATIONLINE`.`C_TAX_ID` references ADEMPIERE__C_TAX."C_TAX_ID". | relationships → ADEMPIERE__C_TAX."C_TAX_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_TAXDECLARATIONLINE_ID; rows deleted in the source (tombstones).
- 25 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_TAXDECLARATIONLINE` — [model page](../../target/silver/tables/adempiere__c_taxdeclarationline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_taxdeclarationline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
