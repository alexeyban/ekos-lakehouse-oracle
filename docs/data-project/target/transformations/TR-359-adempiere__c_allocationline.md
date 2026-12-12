---
title: "TR-359 ADEMPIERE__C_ALLOCATIONLINE"
order: 758
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.9df603
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-359 ADEMPIERE__C_ALLOCATIONLINE

How `silver_ADEMPIERE.C_ALLOCATIONLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-359 |
| Input | `bronze_idem_ADEMPIERE.C_ALLOCATIONLINE` (from [ADEMPIERE.C_ALLOCATIONLINE](../../source/data-model/c/c_allocationline.md)) |
| Output | `silver_ADEMPIERE.C_ALLOCATIONLINE` — [model page](../../target/silver/tables/adempiere__c_allocationline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ALLOCATIONLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_ALLOCATIONLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_ALLOCATIONLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISMANUAL` = computed as `CASE "ISMANUAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_ALLOCATIONLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `ALLOCATIONNO`, `DATETRX`, `C_INVOICE_ID`, `C_BPARTNER_ID`, `C_ORDER_ID` and 10 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1752 | `silver_ADEMPIERE.C_ALLOCATIONLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AMOUNT`, `CREATED`, `CREATEDBY`, `C_ALLOCATIONHDR_ID`, `C_ALLOCATIONLINE_ID`, `DISCOUNTAMT`, `ISACTIVE`, `UPDATED`, `UPDATEDBY`, `WRITEOFFAMT` never NULL. | not_null (12 columns): not run 12 |
| CON-2596 | `silver_ADEMPIERE.C_ALLOCATIONLINE` has one row per `C_ALLOCATIONLINE_ID`. | unique: not run |

- **8 foreign key rules** of one kind, like `ADEMPIERE__C_ALLOCATIONLINE`.`C_ALLOCATIONHDR_ID` references ADEMPIERE__C_ALLOCATIONHDR."C_ALLOCATIONHDR_ID" on `C_ALLOCATIONHDR_ID`, `C_BANKTRANSFER_ID`, `C_BPARTNER_ID`, `C_CASHLINE_ID`, `C_CHARGE_ID`, `C_INVOICE_ID`, `C_ORDER_ID`, `C_PAYMENT_ID` (CON-4360 to CON-4367; tests: not run 8).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_ALLOCATIONLINE_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_ALLOCATIONLINE` — [model page](../../target/silver/tables/adempiere__c_allocationline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_allocationline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
