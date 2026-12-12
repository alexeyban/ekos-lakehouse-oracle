---
title: "TR-623 ADEMPIERE__M_COSTDETAIL"
order: 1022
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.189b8a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-623 ADEMPIERE__M_COSTDETAIL

How `silver_ADEMPIERE.M_COSTDETAIL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-623 |
| Input | `bronze_idem_ADEMPIERE.M_COSTDETAIL` (from [ADEMPIERE.M_COSTDETAIL](../../source/data-model/m/m_costdetail.md)) |
| Output | `silver_ADEMPIERE.M_COSTDETAIL` — [model page](../../target/silver/tables/adempiere__m_costdetail.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_COSTDETAIL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_COSTDETAIL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_COSTDETAIL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSOTRX` = computed as `CASE "ISSOTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `M_COSTDETAIL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `C_ACCTSCHEMA_ID`, `M_PRODUCT_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_COSTELEMENT_ID`, `C_ORDERLINE_ID` and 18 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2014 | `silver_ADEMPIERE.M_COSTDETAIL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AMT`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `ISACTIVE`, `ISSOTRX`, `M_ATTRIBUTESETINSTANCE_ID`, `M_COSTDETAIL_ID`, `M_PRODUCT_ID`, `PROCESSED`, `QTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2857 | `silver_ADEMPIERE.M_COSTDETAIL` has one row per `M_COSTDETAIL_ID`. | unique: not run |

- **15 foreign key rules** of one kind, like `ADEMPIERE__M_COSTDETAIL`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_ORG_ID`, `C_ACCTSCHEMA_ID`, `C_INVOICELINE_ID`, `C_ORDERLINE_ID`, `C_PROJECTISSUE_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_COSTELEMENT_ID`, `M_INOUTLINE_ID`, `M_INVENTORYLINE_ID`, `M_MATCHINV_ID`, `M_MOVEMENTLINE_ID`, `M_PRODUCTIONLINE_ID`, `M_PRODUCT_ID`, `PP_COST_COLLECTOR_ID` (CON-5509 to CON-5523; tests: not run 15).

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_COSTDETAIL_ID; rows deleted in the source (tombstones).
- 31 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_COSTDETAIL` — [model page](../../target/silver/tables/adempiere__m_costdetail.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_costdetail-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
