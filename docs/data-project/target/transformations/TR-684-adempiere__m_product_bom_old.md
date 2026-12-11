---
title: "TR-684 ADEMPIERE__M_PRODUCT_BOM_OLD"
order: 1083
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.0b590b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-684 ADEMPIERE__M_PRODUCT_BOM_OLD

|  |  |
|---|---|
| ID | TR-684 |
| Input | `bronze_idem_ADEMPIERE.M_PRODUCT_BOM_OLD` (from [ADEMPIERE.M_PRODUCT_BOM_OLD](../../source/tables/adempiere.m_product_bom_old.md)) |
| Output | `silver_ADEMPIERE.M_PRODUCT_BOM_OLD` — [model page](../../target/silver/tables/adempiere__m_product_bom_old.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PRODUCT_BOM_OLD`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_PRODUCT_BOM_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_PRODUCT_BOM_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_PRODUCT_BOM_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `LINE`, `M_PRODUCT_ID`, `M_PRODUCTBOM_ID`, `BOMQTY`, `DESCRIPTION` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1534 | `silver_ADEMPIERE.M_PRODUCT_BOM_OLD`: `AD_CLIENT_ID`, `AD_ORG_ID`, `BOMQTY`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `LINE`, `M_PRODUCTBOM_ID`, `M_PRODUCT_BOM_ID`, `M_PRODUCT_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2377 | `silver_ADEMPIERE.M_PRODUCT_BOM_OLD` has one row per `M_PRODUCT_BOM_ID`. | unique: not run |
| CON-5286 | `ADEMPIERE__M_PRODUCT_BOM_OLD`.`M_PRODUCTBOM_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5287 | `ADEMPIERE__M_PRODUCT_BOM_OLD`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PRODUCT_BOM_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_PRODUCT_BOM_OLD` — [model page](../../target/silver/tables/adempiere__m_product_bom_old.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_product_bom_old-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
