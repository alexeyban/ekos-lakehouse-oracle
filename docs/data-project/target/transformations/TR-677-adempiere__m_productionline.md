---
title: "TR-677 ADEMPIERE__M_PRODUCTIONLINE"
order: 1076
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.b7615a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-677 ADEMPIERE__M_PRODUCTIONLINE

How `silver_ADEMPIERE.M_PRODUCTIONLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-677 |
| Input | `bronze_idem_ADEMPIERE.M_PRODUCTIONLINE` (from [ADEMPIERE.M_PRODUCTIONLINE](../../source/data-model/m/m_productionline.md)) |
| Output | `silver_ADEMPIERE.M_PRODUCTIONLINE` — [model page](../../target/silver/tables/adempiere__m_productionline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PRODUCTIONLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_PRODUCTIONLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_PRODUCTIONLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISENDPRODUCT` = computed as `CASE "ISENDPRODUCT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `M_PRODUCTIONLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_PRODUCTIONPLAN_ID`, `LINE`, `M_PRODUCT_ID`, `MOVEMENTQTY`, `M_LOCATOR_ID` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2068 | `silver_ADEMPIERE.M_PRODUCTIONLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `LINE`, `MOVEMENTQTY`, `M_LOCATOR_ID`, `M_PRODUCTIONLINE_ID`, `M_PRODUCTION_ID`, `M_PRODUCT_ID`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2911 | `silver_ADEMPIERE.M_PRODUCTIONLINE` has one row per `M_PRODUCTIONLINE_ID`. | unique: not run |
| CON-5785 | `ADEMPIERE__M_PRODUCTIONLINE`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-5786 | `ADEMPIERE__M_PRODUCTIONLINE`.`M_LOCATOR_ID` references ADEMPIERE__M_LOCATOR."M_LOCATOR_ID". | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID": not run |
| CON-5787 | `ADEMPIERE__M_PRODUCTIONLINE`.`M_PRODUCTIONPLAN_ID` references ADEMPIERE__M_PRODUCTIONPLAN."M_PRODUCTIONPLAN_ID". | relationships → ADEMPIERE__M_PRODUCTIONPLAN."M_PRODUCTIONPLAN_ID": not run |
| CON-5788 | `ADEMPIERE__M_PRODUCTIONLINE`.`M_PRODUCTION_ID` references ADEMPIERE__M_PRODUCTION."M_PRODUCTION_ID". | relationships → ADEMPIERE__M_PRODUCTION."M_PRODUCTION_ID": not run |
| CON-5789 | `ADEMPIERE__M_PRODUCTIONLINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PRODUCTIONLINE_ID; rows deleted in the source (tombstones).
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_PRODUCTIONLINE` — [model page](../../target/silver/tables/adempiere__m_productionline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_productionline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
