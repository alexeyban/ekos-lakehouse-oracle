---
title: "TR-403 ADEMPIERE__C_COMMISSIONRUN"
order: 802
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.6732cb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-403 ADEMPIERE__C_COMMISSIONRUN

How `silver_ADEMPIERE.C_COMMISSIONRUN` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-403 |
| Input | `bronze_idem_ADEMPIERE.C_COMMISSIONRUN` (from [ADEMPIERE.C_COMMISSIONRUN](../../source/data-model/c/c_commissionrun.md)) |
| Output | `silver_ADEMPIERE.C_COMMISSIONRUN` — [model page](../../target/silver/tables/adempiere__c_commissionrun.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_COMMISSIONRUN`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_COMMISSIONRUN_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_COMMISSIONRUN_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `C_COMMISSIONRUN_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `DESCRIPTION`, `C_COMMISSION_ID`, `STARTDATE`, `GRANDTOTAL` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1796 | `silver_ADEMPIERE.C_COMMISSIONRUN`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_COMMISSIONRUN_ID`, `C_COMMISSION_ID`, `DOCUMENTNO`, `GRANDTOTAL`, `ISACTIVE`, `PROCESSED`, `STARTDATE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2640 | `silver_ADEMPIERE.C_COMMISSIONRUN` has one row per `C_COMMISSIONRUN_ID`. | unique: not run |
| CON-4572 | `ADEMPIERE__C_COMMISSIONRUN`.`C_COMMISSION_ID` references ADEMPIERE__C_COMMISSION."C_COMMISSION_ID". | relationships → ADEMPIERE__C_COMMISSION."C_COMMISSION_ID": not run |
| CON-4573 | `ADEMPIERE__C_COMMISSIONRUN`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_COMMISSIONRUN_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_COMMISSIONRUN` — [model page](../../target/silver/tables/adempiere__c_commissionrun.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_commissionrun-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
