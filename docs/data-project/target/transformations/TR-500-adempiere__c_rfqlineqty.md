---
title: "TR-500 ADEMPIERE__C_RFQLINEQTY"
order: 899
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.fac169
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-500 ADEMPIERE__C_RFQLINEQTY

How `silver_ADEMPIERE.C_RFQLINEQTY` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-500 |
| Input | `bronze_idem_ADEMPIERE.C_RFQLINEQTY` (from [ADEMPIERE.C_RFQLINEQTY](../../source/data-model/c/c_rfqlineqty.md)) |
| Output | `silver_ADEMPIERE.C_RFQLINEQTY` — [model page](../../target/silver/tables/adempiere__c_rfqlineqty.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_RFQLINEQTY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_RFQLINEQTY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_RFQLINEQTY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISPURCHASEQTY` = computed as `CASE "ISPURCHASEQTY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISOFFERQTY` = computed as `CASE "ISOFFERQTY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISRFQQTY` = computed as `CASE "ISRFQQTY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `C_RFQLINEQTY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_RFQLINE_ID`, `C_UOM_ID`, `QTY`, `MARGIN`, `BESTRESPONSEAMT` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1893 | `silver_ADEMPIERE.C_RFQLINEQTY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `BENCHMARKPRICE`, `CREATED`, `CREATEDBY`, `C_RFQLINEQTY_ID`, `C_RFQLINE_ID`, `C_UOM_ID`, `ISACTIVE`, `ISOFFERQTY`, `ISPURCHASEQTY`, `ISRFQQTY`, `QTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2737 | `silver_ADEMPIERE.C_RFQLINEQTY` has one row per `C_RFQLINEQTY_ID`. | unique: not run |
| CON-5042 | `ADEMPIERE__C_RFQLINEQTY`.`C_RFQLINE_ID` references ADEMPIERE__C_RFQLINE."C_RFQLINE_ID". | relationships → ADEMPIERE__C_RFQLINE."C_RFQLINE_ID": not run |
| CON-5043 | `ADEMPIERE__C_RFQLINEQTY`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_RFQLINEQTY_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_RFQLINEQTY` — [model page](../../target/silver/tables/adempiere__c_rfqlineqty.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_rfqlineqty-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
