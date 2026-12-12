---
title: "TR-661 ADEMPIERE__M_MOVEMENTLINE"
order: 1060
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.e949b7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-661 ADEMPIERE__M_MOVEMENTLINE

How `silver_ADEMPIERE.M_MOVEMENTLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-661 |
| Input | `bronze_idem_ADEMPIERE.M_MOVEMENTLINE` (from [ADEMPIERE.M_MOVEMENTLINE](../../source/data-model/m/m_movementline.md)) |
| Output | `silver_ADEMPIERE.M_MOVEMENTLINE` — [model page](../../target/silver/tables/adempiere__m_movementline.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_MOVEMENTLINE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `M_MOVEMENTLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_MOVEMENT_ID`, `M_LOCATOR_ID`, `M_LOCATORTO_ID`, `M_PRODUCT_ID`, `LINE` and 10 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2052 | `silver_ADEMPIERE.M_MOVEMENTLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `MOVEMENTQTY`, `M_LOCATORTO_ID`, `M_LOCATOR_ID`, `M_MOVEMENTLINE_ID`, `M_MOVEMENT_ID`, `M_PRODUCT_ID`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2895 | `silver_ADEMPIERE.M_MOVEMENTLINE` has one row per `M_MOVEMENTLINE_ID`. | unique: not run |

- **8 foreign key rules** of one kind, like `ADEMPIERE__M_MOVEMENTLINE`.`DD_ORDERLINE_ID` references ADEMPIERE__DD_ORDERLINE."DD_ORDERLINE_ID" on `DD_ORDERLINE_ID`, `M_ATTRIBUTESETINSTANCETO_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_LOCATORTO_ID`, `M_LOCATOR_ID`, `M_MOVEMENT_ID`, `M_PRODUCT_ID`, `REVERSALLINE_ID` (CON-5698 to CON-5705; tests: not run 8).

## Error handling

- No row is dropped by a filter.
- 23 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_MOVEMENTLINE` — [model page](../../target/silver/tables/adempiere__m_movementline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_movementline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
