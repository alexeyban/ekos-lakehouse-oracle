---
title: "TR-776 ADEMPIERE__PP_PRODUCT_BOMLINE"
order: 1175
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.048bb3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-776 ADEMPIERE__PP_PRODUCT_BOMLINE

How `silver_ADEMPIERE.PP_PRODUCT_BOMLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-776 |
| Input | `bronze_idem_ADEMPIERE.PP_PRODUCT_BOMLINE` (from [ADEMPIERE.PP_PRODUCT_BOMLINE](../../source/data-model/pp/pp_product_bomline.md)) |
| Output | `silver_ADEMPIERE.PP_PRODUCT_BOMLINE` — [model page](../../target/silver/tables/adempiere__pp_product_bomline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PP_PRODUCT_BOMLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PP_PRODUCT_BOMLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PP_PRODUCT_BOMLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISCRITICAL` = computed as `CASE "ISCRITICAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISQTYPERCENTAGE` = computed as `CASE "ISQTYPERCENTAGE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `FEATURE`, `AD_ORG_ID`, `ASSAY`, `BACKFLUSHGROUP`, `C_UOM_ID`, `COMPONENTTYPE`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `FORECAST`, `HELP`, `ISSUEMETHOD` and 17 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2167 | `silver_ADEMPIERE.PP_PRODUCT_BOMLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `LINE`, `M_PRODUCT_ID`, `PP_PRODUCT_BOMLINE_ID`, `PP_PRODUCT_BOM_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-3010 | `silver_ADEMPIERE.PP_PRODUCT_BOMLINE` has one row per `PP_PRODUCT_BOMLINE_ID`. | unique: not run |
| CON-504 | `ADEMPIERE__PP_PRODUCT_BOMLINE`.`COMPONENTTYPE`: accepted values `BY` By-Product, `CO` Component, `CP` Co-Product, `OP` Option, `PH` Phantom, `PK` Packing, `PL` Planning, `TL` Tools, `VA` Variant (from application code). | accepted values `BY` By-Product, `CO` Component, `CP` Co-Product, `OP` Option, `PH` Phantom, `PK` Packing, `PL` Planning, `TL` Tools, `VA` Variant: not run |
| CON-505 | `ADEMPIERE__PP_PRODUCT_BOMLINE`.`ISSUEMETHOD`: accepted values `0` Issue, `1` Backflush, `2` Floor Stock (from application code). | accepted values `0` Issue, `1` Backflush, `2` Floor Stock: not run |
| CON-6260 | `ADEMPIERE__PP_PRODUCT_BOMLINE`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-6261 | `ADEMPIERE__PP_PRODUCT_BOMLINE`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-6262 | `ADEMPIERE__PP_PRODUCT_BOMLINE`.`M_CHANGENOTICE_ID` references ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID". | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID": not run |
| CON-6263 | `ADEMPIERE__PP_PRODUCT_BOMLINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-6264 | `ADEMPIERE__PP_PRODUCT_BOMLINE`.`PP_PRODUCT_BOM_ID` references ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID". | relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_PRODUCT_BOMLINE_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PP_PRODUCT_BOMLINE` — [model page](../../target/silver/tables/adempiere__pp_product_bomline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pp_product_bomline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
