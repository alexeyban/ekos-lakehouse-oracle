---
title: "TR-763 ADEMPIERE__PP_ORDER_BOM"
order: 1162
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.2324ad
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-763 ADEMPIERE__PP_ORDER_BOM

How `silver_ADEMPIERE.PP_ORDER_BOM` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-763 |
| Input | `bronze_idem_ADEMPIERE.PP_ORDER_BOM` (from [ADEMPIERE.PP_ORDER_BOM](../../source/data-model/pp/pp_order_bom.md)) |
| Output | `silver_ADEMPIERE.PP_ORDER_BOM` — [model page](../../target/silver/tables/adempiere__pp_order_bom.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PP_ORDER_BOM`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PP_ORDER_BOM_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PP_ORDER_BOM_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `NAME`, `AD_ORG_ID`, `BOMTYPE`, `BOMUSE`, `C_UOM_ID`, `COPYFROM`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `DOCUMENTNO`, `HELP`, `M_ATTRIBUTESETINSTANCE_ID` and 12 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2154 | `silver_ADEMPIERE.PP_ORDER_BOM`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_UOM_ID`, `ISACTIVE`, `M_PRODUCT_ID`, `NAME`, `PP_ORDER_BOM_ID`, `PP_ORDER_ID`, `UPDATED`, `UPDATEDBY`, `VALIDFROM`, `VALUE` never NULL. | not_null (14 columns): not run 14 |
| CON-2997 | `silver_ADEMPIERE.PP_ORDER_BOM` has one row per `PP_ORDER_BOM_ID`. | unique: not run |
| CON-484 | `ADEMPIERE__PP_ORDER_BOM`.`BOMTYPE`: accepted values `A` Current Active, `C` Product Configure, `F` Future, `K` Make-To-Kit, `M` Maintenance, `O` Make-To-Order, `P` Previous, `R` Repair, `S` Previous, Spare (from application code). | accepted values `A` Current Active, `C` Product Configure, `F` Future, `K` Make-To-Kit, `M` Maintenance, `O` Make-To-Order, `P` Previous, `R` Repair, `S` Previous, Spare: not run |
| CON-485 | `ADEMPIERE__PP_ORDER_BOM`.`BOMUSE`: accepted values `A` Master, `E` Engineering, `M` Manufacturing, `P` Planning, `Q` Quality (from application code). | accepted values `A` Master, `E` Engineering, `M` Manufacturing, `P` Planning, `Q` Quality: not run |
| CON-6188 | `ADEMPIERE__PP_ORDER_BOM`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-6189 | `ADEMPIERE__PP_ORDER_BOM`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-6190 | `ADEMPIERE__PP_ORDER_BOM`.`M_CHANGENOTICE_ID` references ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID". | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID": not run |
| CON-6191 | `ADEMPIERE__PP_ORDER_BOM`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-6192 | `ADEMPIERE__PP_ORDER_BOM`.`PP_ORDER_ID` references ADEMPIERE__PP_ORDER."PP_ORDER_ID". | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_ORDER_BOM_ID; rows deleted in the source (tombstones).
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PP_ORDER_BOM` — [model page](../../target/silver/tables/adempiere__pp_order_bom.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pp_order_bom-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
