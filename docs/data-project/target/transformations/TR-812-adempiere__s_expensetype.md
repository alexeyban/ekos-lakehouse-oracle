---
title: "TR-812 ADEMPIERE__S_EXPENSETYPE"
order: 1211
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.9a708d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-812 ADEMPIERE__S_EXPENSETYPE

How `silver_ADEMPIERE.S_EXPENSETYPE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-812 |
| Input | `bronze_idem_ADEMPIERE.S_EXPENSETYPE` (from [ADEMPIERE.S_EXPENSETYPE](../../source/data-model/s/s_expensetype.md)) |
| Output | `silver_ADEMPIERE.S_EXPENSETYPE` — [model page](../../target/silver/tables/adempiere__s_expensetype.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.S_EXPENSETYPE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `S_EXPENSETYPE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `S_EXPENSETYPE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISINVOICED` = computed as `CASE "ISINVOICED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `S_EXPENSETYPE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `C_UOM_ID`, `M_PRODUCT_CATEGORY_ID` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2203 | `silver_ADEMPIERE.S_EXPENSETYPE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_TAXCATEGORY_ID`, `C_UOM_ID`, `ISACTIVE`, `ISINVOICED`, `M_PRODUCT_CATEGORY_ID`, `NAME`, `S_EXPENSETYPE_ID`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (14 columns): not run 14 |
| CON-3046 | `silver_ADEMPIERE.S_EXPENSETYPE` has one row per `S_EXPENSETYPE_ID`. | unique: not run |
| CON-6372 | `ADEMPIERE__S_EXPENSETYPE`.`C_TAXCATEGORY_ID` references ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID". | relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID": not run |
| CON-6373 | `ADEMPIERE__S_EXPENSETYPE`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-6374 | `ADEMPIERE__S_EXPENSETYPE`.`M_PRODUCT_CATEGORY_ID` references ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID". | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each S_EXPENSETYPE_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.S_EXPENSETYPE` — [model page](../../target/silver/tables/adempiere__s_expensetype.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__s_expensetype-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
