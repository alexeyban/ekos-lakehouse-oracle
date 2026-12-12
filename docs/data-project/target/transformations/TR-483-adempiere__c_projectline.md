---
title: "TR-483 ADEMPIERE__C_PROJECTLINE"
order: 882
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.1836f6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-483 ADEMPIERE__C_PROJECTLINE

How `silver_ADEMPIERE.C_PROJECTLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-483 |
| Input | `bronze_idem_ADEMPIERE.C_PROJECTLINE` (from [ADEMPIERE.C_PROJECTLINE](../../source/data-model/c/c_projectline.md)) |
| Output | `silver_ADEMPIERE.C_PROJECTLINE` — [model page](../../target/silver/tables/adempiere__c_projectline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PROJECTLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_PROJECTLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_PROJECTLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISPRINTED` = computed as `CASE "ISPRINTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `C_PROJECTLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_PROJECT_ID`, `LINE`, `DESCRIPTION`, `PLANNEDQTY`, `PLANNEDPRICE` and 16 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1876 | `silver_ADEMPIERE.C_PROJECTLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_PROJECTLINE_ID`, `C_PROJECT_ID`, `INVOICEDAMT`, `INVOICEDQTY`, `ISACTIVE`, `ISPRINTED`, `LINE`, `PLANNEDAMT`, `PLANNEDMARGINAMT`, `PLANNEDPRICE`, `PLANNEDQTY`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (18 columns): not run 18 |
| CON-2720 | `silver_ADEMPIERE.C_PROJECTLINE` has one row per `C_PROJECTLINE_ID`. | unique: not run |

- **9 foreign key rules** of one kind, like `ADEMPIERE__C_PROJECTLINE`.`C_ORDERPO_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID" on `C_ORDERPO_ID`, `C_ORDER_ID`, `C_PROJECTISSUE_ID`, `C_PROJECTPHASE_ID`, `C_PROJECTTASK_ID`, `C_PROJECT_ID`, `M_PRODUCTION_ID`, `M_PRODUCT_CATEGORY_ID`, `M_PRODUCT_ID` (CON-4973 to CON-4981; tests: not run 9).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_PROJECTLINE_ID; rows deleted in the source (tombstones).
- 28 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_PROJECTLINE` — [model page](../../target/silver/tables/adempiere__c_projectline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_projectline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
