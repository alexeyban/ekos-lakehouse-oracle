---
title: "TR-401 ADEMPIERE__C_COMMISSIONDETAIL"
order: 800
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.92dd47
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-401 ADEMPIERE__C_COMMISSIONDETAIL

How `silver_ADEMPIERE.C_COMMISSIONDETAIL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-401 |
| Input | `bronze_idem_ADEMPIERE.C_COMMISSIONDETAIL` (from [ADEMPIERE.C_COMMISSIONDETAIL](../../source/data-model/c/c_commissiondetail.md)) |
| Output | `silver_ADEMPIERE.C_COMMISSIONDETAIL` — [model page](../../target/silver/tables/adempiere__c_commissiondetail.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_COMMISSIONDETAIL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_COMMISSIONDETAIL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_COMMISSIONDETAIL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_COMMISSIONDETAIL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_COMMISSIONAMT_ID`, `REFERENCE`, `C_ORDERLINE_ID`, `C_INVOICELINE_ID`, `INFO` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1794 | `silver_ADEMPIERE.C_COMMISSIONDETAIL`: `ACTUALAMT`, `ACTUALQTY`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CONVERTEDAMT`, `CREATED`, `CREATEDBY`, `C_COMMISSIONAMT_ID`, `C_COMMISSIONDETAIL_ID`, `C_CURRENCY_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2638 | `silver_ADEMPIERE.C_COMMISSIONDETAIL` has one row per `C_COMMISSIONDETAIL_ID`. | unique: not run |
| CON-4561 | `ADEMPIERE__C_COMMISSIONDETAIL`.`C_COMMISSIONAMT_ID` references ADEMPIERE__C_COMMISSIONAMT."C_COMMISSIONAMT_ID". | relationships → ADEMPIERE__C_COMMISSIONAMT."C_COMMISSIONAMT_ID": not run |
| CON-4562 | `ADEMPIERE__C_COMMISSIONDETAIL`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4563 | `ADEMPIERE__C_COMMISSIONDETAIL`.`C_INVOICELINE_ID` references ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID". | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID": not run |
| CON-4564 | `ADEMPIERE__C_COMMISSIONDETAIL`.`C_ORDERLINE_ID` references ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID". | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_COMMISSIONDETAIL_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_COMMISSIONDETAIL` — [model page](../../target/silver/tables/adempiere__c_commissiondetail.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_commissiondetail-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
