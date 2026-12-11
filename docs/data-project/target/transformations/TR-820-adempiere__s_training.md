---
title: "TR-820 ADEMPIERE__S_TRAINING"
order: 1219
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.73df7b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-820 ADEMPIERE__S_TRAINING

|  |  |
|---|---|
| ID | TR-820 |
| Input | `bronze_idem_ADEMPIERE.S_TRAINING` (from [ADEMPIERE.S_TRAINING](../../source/tables/adempiere.s_training.md)) |
| Output | `silver_ADEMPIERE.S_TRAINING` — [model page](../../target/silver/tables/adempiere__s_training.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.S_TRAINING`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `S_TRAINING_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `S_TRAINING_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `S_TRAINING_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATEDBY`, `UPDATED`, `NAME`, `DESCRIPTION`, `HELP`, `DOCUMENTNOTE`, `IMAGEURL` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1670 | `silver_ADEMPIERE.S_TRAINING`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_TAXCATEGORY_ID`, `C_UOM_ID`, `ISACTIVE`, `M_PRODUCT_CATEGORY_ID`, `NAME`, `S_TRAINING_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2513 | `silver_ADEMPIERE.S_TRAINING` has one row per `S_TRAINING_ID`. | unique: not run |
| CON-5859 | `ADEMPIERE__S_TRAINING`.`C_TAXCATEGORY_ID` references ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID". | relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID": not run |
| CON-5860 | `ADEMPIERE__S_TRAINING`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-5861 | `ADEMPIERE__S_TRAINING`.`M_PRODUCT_CATEGORY_ID` references ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID". | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each S_TRAINING_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.S_TRAINING` — [model page](../../target/silver/tables/adempiere__s_training.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__s_training-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
