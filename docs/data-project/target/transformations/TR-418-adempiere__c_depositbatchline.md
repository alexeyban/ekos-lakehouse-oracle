---
title: "TR-418 ADEMPIERE__C_DEPOSITBATCHLINE"
order: 817
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.9eb980
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-418 ADEMPIERE__C_DEPOSITBATCHLINE

How `silver_ADEMPIERE.C_DEPOSITBATCHLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-418 |
| Input | `bronze_idem_ADEMPIERE.C_DEPOSITBATCHLINE` (from [ADEMPIERE.C_DEPOSITBATCHLINE](../../source/data-model/c/c_depositbatchline.md)) |
| Output | `silver_ADEMPIERE.C_DEPOSITBATCHLINE` — [model page](../../target/silver/tables/adempiere__c_depositbatchline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_DEPOSITBATCHLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_DEPOSITBATCHLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_DEPOSITBATCHLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `C_PAYMENT_ID`, `CREATED`, `CREATEDBY`, `LINE`, `PAYAMT`, `UPDATED`, `UPDATEDBY`, `C_DEPOSITBATCH_ID`, `C_DEPOSITBATCHLINE_ID`, `C_DEPOSITBATCHLINE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1811 | `silver_ADEMPIERE.C_DEPOSITBATCHLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_DEPOSITBATCHLINE_ID`, `C_DEPOSITBATCH_ID`, `C_PAYMENT_ID`, `ISACTIVE`, `LINE`, `PAYAMT`, `PROCESSED`, `PROCESSING`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2655 | `silver_ADEMPIERE.C_DEPOSITBATCHLINE` has one row per `C_DEPOSITBATCHLINE_ID`. | unique: not run |
| CON-4617 | `ADEMPIERE__C_DEPOSITBATCHLINE`.`C_DEPOSITBATCH_ID` references ADEMPIERE__C_DEPOSITBATCH."C_DEPOSITBATCH_ID". | relationships → ADEMPIERE__C_DEPOSITBATCH."C_DEPOSITBATCH_ID": not run |
| CON-4618 | `ADEMPIERE__C_DEPOSITBATCHLINE`.`C_PAYMENT_ID` references ADEMPIERE__C_PAYMENT."C_PAYMENT_ID". | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_DEPOSITBATCHLINE_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_DEPOSITBATCHLINE` — [model page](../../target/silver/tables/adempiere__c_depositbatchline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_depositbatchline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
