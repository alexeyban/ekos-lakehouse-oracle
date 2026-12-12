---
title: "TR-440 ADEMPIERE__C_INVOICEPAYSCHEDULE"
order: 839
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.c7421d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-440 ADEMPIERE__C_INVOICEPAYSCHEDULE

How `silver_ADEMPIERE.C_INVOICEPAYSCHEDULE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-440 |
| Input | `bronze_idem_ADEMPIERE.C_INVOICEPAYSCHEDULE` (from [ADEMPIERE.C_INVOICEPAYSCHEDULE](../../source/data-model/c/c_invoicepayschedule.md)) |
| Output | `silver_ADEMPIERE.C_INVOICEPAYSCHEDULE` — [model page](../../target/silver/tables/adempiere__c_invoicepayschedule.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_INVOICEPAYSCHEDULE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_INVOICEPAYSCHEDULE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_INVOICEPAYSCHEDULE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISVALID` = computed as `CASE "ISVALID" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `C_INVOICEPAYSCHEDULE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_INVOICE_ID`, `C_PAYSCHEDULE_ID`, `DUEDATE`, `DUEAMT`, `DISCOUNTDATE` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1833 | `silver_ADEMPIERE.C_INVOICEPAYSCHEDULE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_INVOICEPAYSCHEDULE_ID`, `C_INVOICE_ID`, `DISCOUNTAMT`, `DISCOUNTDATE`, `DUEAMT`, `DUEDATE`, `ISACTIVE`, `ISVALID`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2677 | `silver_ADEMPIERE.C_INVOICEPAYSCHEDULE` has one row per `C_INVOICEPAYSCHEDULE_ID`. | unique: not run |
| CON-4743 | `ADEMPIERE__C_INVOICEPAYSCHEDULE`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-4744 | `ADEMPIERE__C_INVOICEPAYSCHEDULE`.`C_PAYSCHEDULE_ID` references ADEMPIERE__C_PAYSCHEDULE."C_PAYSCHEDULE_ID". | relationships → ADEMPIERE__C_PAYSCHEDULE."C_PAYSCHEDULE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_INVOICEPAYSCHEDULE_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_INVOICEPAYSCHEDULE` — [model page](../../target/silver/tables/adempiere__c_invoicepayschedule.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_invoicepayschedule-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
