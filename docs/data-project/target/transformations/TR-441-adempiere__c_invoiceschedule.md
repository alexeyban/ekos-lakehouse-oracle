---
title: "TR-441 ADEMPIERE__C_INVOICESCHEDULE"
order: 840
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.b28f01
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-441 ADEMPIERE__C_INVOICESCHEDULE

|  |  |
|---|---|
| ID | TR-441 |
| Input | `bronze_idem_ADEMPIERE.C_INVOICESCHEDULE` (from [ADEMPIERE.C_INVOICESCHEDULE](../../source/tables/adempiere.c_invoiceschedule.md)) |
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
| BR-285 | `ADEMPIERE__C_INVOICESCHEDULE`.`INVOICEFREQUENCY`: accepted_values ['D', 'M', 'T', 'W'] (from application code). | accepted_values ['D', 'M', 'T', 'W']: not run |
| BR-286 | `ADEMPIERE__C_INVOICESCHEDULE`.`INVOICEWEEKDAY`: accepted_values ['1', '2', '3', '4', '5', '6', '7'] (from application code). | accepted_values ['1', '2', '3', '4', '5', '6', '7']: not run |
| BR-287 | `ADEMPIERE__C_INVOICESCHEDULE`.`INVOICEWEEKDAYCUTOFF`: accepted_values ['1', '2', '3', '4', '5', '6', '7'] (from application code). | accepted_values ['1', '2', '3', '4', '5', '6', '7']: not run |
| CON-1293 | `silver_ADEMPIERE.C_INVOICESCHEDULE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_INVOICESCHEDULE_ID`, `INVOICEFREQUENCY`, `ISACTIVE`, `ISAMOUNT`, `ISDEFAULT`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2137 | `silver_ADEMPIERE.C_INVOICESCHEDULE` has one row per `C_INVOICESCHEDULE_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_INVOICESCHEDULE_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_INVOICESCHEDULE` — [model page](../../target/silver/tables/adempiere__c_invoiceschedule.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_invoiceschedule-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
