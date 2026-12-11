---
title: "TR-775 ADEMPIERE__PP_PRODUCT_BOM"
order: 1174
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.df534f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-775 ADEMPIERE__PP_PRODUCT_BOM

|  |  |
|---|---|
| ID | TR-775 |
| Input | `bronze_idem_ADEMPIERE.PP_PRODUCT_BOM` (from [ADEMPIERE.PP_PRODUCT_BOM](../../source/tables/adempiere.pp_product_bom.md)) |
| Output | `silver_ADEMPIERE.PP_PRODUCT_BOM` — [model page](../../target/silver/tables/adempiere__pp_product_bom.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PP_PRODUCT_BOM`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PP_PRODUCT_BOM_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PP_PRODUCT_BOM_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `VALUE`, `NAME`, `DOCUMENTNO`, `REVISION`, `DESCRIPTION`, `COPYFROM`, `CREATED`, `CREATEDBY`, `HELP`, `AD_CLIENT_ID`, `M_CHANGENOTICE_ID`, `M_PRODUCT_ID` and 11 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-502 | `ADEMPIERE__PP_PRODUCT_BOM`.`BOMTYPE`: accepted_values ['A', 'C', 'F', 'K', 'M', 'O', 'P', 'R', 'S'] (from application code). | accepted_values ['A', 'C', 'F', 'K', 'M', 'O', 'P', 'R', 'S']: not run |
| BR-503 | `ADEMPIERE__PP_PRODUCT_BOM`.`BOMUSE`: accepted_values ['A', 'E', 'M', 'P', 'Q'] (from application code). | accepted_values ['A', 'E', 'M', 'P', 'Q']: not run |
| CON-1625 | `silver_ADEMPIERE.PP_PRODUCT_BOM`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_PRODUCT_ID`, `NAME`, `PP_PRODUCT_BOM_ID`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (11 columns): not run 11 |
| CON-2468 | `silver_ADEMPIERE.PP_PRODUCT_BOM` has one row per `PP_PRODUCT_BOM_ID`. | unique: not run |
| CON-5715 | `ADEMPIERE__PP_PRODUCT_BOM`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-5716 | `ADEMPIERE__PP_PRODUCT_BOM`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-5717 | `ADEMPIERE__PP_PRODUCT_BOM`.`M_CHANGENOTICE_ID` references ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID". | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID": not run |
| CON-5718 | `ADEMPIERE__PP_PRODUCT_BOM`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_PRODUCT_BOM_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PP_PRODUCT_BOM` — [model page](../../target/silver/tables/adempiere__pp_product_bom.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pp_product_bom-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
