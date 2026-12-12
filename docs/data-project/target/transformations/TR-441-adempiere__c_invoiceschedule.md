---
title: "TR-441 ADEMPIERE__C_INVOICESCHEDULE"
order: 840
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.90b63d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-441 ADEMPIERE__C_INVOICESCHEDULE

How `silver_ADEMPIERE.C_INVOICESCHEDULE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-441 |
| Input | `bronze_idem_ADEMPIERE.C_INVOICESCHEDULE` (from [ADEMPIERE.C_INVOICESCHEDULE](../../source/data-model/c/c_invoiceschedule.md)) |
| Output | `silver_ADEMPIERE.C_INVOICESCHEDULE` — [model page](../../target/silver/tables/adempiere__c_invoiceschedule.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_INVOICESCHEDULE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_INVOICESCHEDULE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_INVOICESCHEDULE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISAMOUNT` = computed as `CASE "ISAMOUNT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `EVENINVOICEWEEK` = computed as `CASE "EVENINVOICEWEEK" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `C_INVOICESCHEDULE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `AMT`, `INVOICEFREQUENCY`, `INVOICEWEEKDAY` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1834 | `silver_ADEMPIERE.C_INVOICESCHEDULE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_INVOICESCHEDULE_ID`, `INVOICEFREQUENCY`, `ISACTIVE`, `ISAMOUNT`, `ISDEFAULT`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2678 | `silver_ADEMPIERE.C_INVOICESCHEDULE` has one row per `C_INVOICESCHEDULE_ID`. | unique: not run |
| CON-285 | `ADEMPIERE__C_INVOICESCHEDULE`.`INVOICEFREQUENCY`: accepted values `D` Daily, `M` Monthly, `T` Twice Monthly, `W` Weekly (from application code). | accepted values `D` Daily, `M` Monthly, `T` Twice Monthly, `W` Weekly: not run |
| CON-286 | `ADEMPIERE__C_INVOICESCHEDULE`.`INVOICEWEEKDAY`: accepted values `1` Monday, `2` Tuesday, `3` Wednesday, `4` Thursday, `5` Friday, `6` Saturday, `7` Sunday (from application code). | accepted values `1` Monday, `2` Tuesday, `3` Wednesday, `4` Thursday, `5` Friday, `6` Saturday, `7` Sunday: not run |
| CON-287 | `ADEMPIERE__C_INVOICESCHEDULE`.`INVOICEWEEKDAYCUTOFF`: accepted values `1` Monday, `2` Tuesday, `3` Wednesday, `4` Thursday, `5` Friday, `6` Saturday, `7` Sunday (from application code). | accepted values `1` Monday, `2` Tuesday, `3` Wednesday, `4` Thursday, `5` Friday, `6` Saturday, `7` Sunday: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_INVOICESCHEDULE_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_INVOICESCHEDULE` — [model page](../../target/silver/tables/adempiere__c_invoiceschedule.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_invoiceschedule-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
