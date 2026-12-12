---
title: "TR-105 ADEMPIERE__AD_PRINTFORM"
order: 504
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.7418ab
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-105 ADEMPIERE__AD_PRINTFORM

How `silver_ADEMPIERE.AD_PRINTFORM` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-105 |
| Input | `bronze_idem_ADEMPIERE.AD_PRINTFORM` (from [ADEMPIERE.AD_PRINTFORM](../../source/data-model/ad/ad_printform.md)) |
| Output | `silver_ADEMPIERE.AD_PRINTFORM` — [model page](../../target/silver/tables/adempiere__ad_printform.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PRINTFORM`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_PRINTFORM_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_PRINTFORM_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_PRINTFORM_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `INVOICE_PRINTFORMAT_ID`, `ORDER_PRINTFORMAT_ID`, `REMITTANCE_PRINTFORMAT_ID` and 12 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1499 | `silver_ADEMPIERE.AD_PRINTFORM`: `AD_ORG_ID`, `AD_PRINTFORM_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (8 columns): not run 8 |
| CON-2345 | `silver_ADEMPIERE.AD_PRINTFORM` has one row per `AD_PRINTFORM_ID`. | unique: not run |

- **15 foreign key rules** of one kind, like `ADEMPIERE__AD_PRINTFORM`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `DISTRIB_ORDER_MAILTEXT_ID`, `DISTRIB_ORDER_PRINTFORMAT_ID`, `INVOICE_MAILTEXT_ID`, `INVOICE_PRINTFORMAT_ID`, `MANUF_ORDER_MAILTEXT_ID`, `MANUF_ORDER_PRINTFORMAT_ID`, `ORDER_MAILTEXT_ID`, `ORDER_PRINTFORMAT_ID`, `PROJECT_MAILTEXT_ID`, `PROJECT_PRINTFORMAT_ID`, `REMITTANCE_MAILTEXT_ID`, `REMITTANCE_PRINTFORMAT_ID`, `SHIPMENT_MAILTEXT_ID`, `SHIPMENT_PRINTFORMAT_ID` (CON-3432 to CON-3446; tests: not run 15).

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_PRINTFORM_ID; rows deleted in the source (tombstones).
- 24 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_PRINTFORM` — [model page](../../target/silver/tables/adempiere__ad_printform.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_printform-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
