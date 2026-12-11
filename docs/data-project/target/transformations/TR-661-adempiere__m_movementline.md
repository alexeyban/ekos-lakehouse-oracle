---
title: "TR-661 ADEMPIERE__M_MOVEMENTLINE"
order: 1060
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.901246
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-661 ADEMPIERE__M_MOVEMENTLINE

|  |  |
|---|---|
| ID | TR-661 |
| Input | `bronze_idem_ADEMPIERE.M_MOVEMENTLINE` (from [ADEMPIERE.M_MOVEMENTLINE](../../source/tables/adempiere.m_movementline.md)) |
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
| CON-1511 | `silver_ADEMPIERE.M_MOVEMENTLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `MOVEMENTQTY`, `M_LOCATORTO_ID`, `M_LOCATOR_ID`, `M_MOVEMENTLINE_ID`, `M_MOVEMENT_ID`, `M_PRODUCT_ID`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2354 | `silver_ADEMPIERE.M_MOVEMENTLINE` has one row per `M_MOVEMENTLINE_ID`. | unique: not run |
| CON-5157 | `ADEMPIERE__M_MOVEMENTLINE`.`DD_ORDERLINE_ID` references ADEMPIERE__DD_ORDERLINE."DD_ORDERLINE_ID". | relationships → ADEMPIERE__DD_ORDERLINE."DD_ORDERLINE_ID": not run |
| CON-5158 | `ADEMPIERE__M_MOVEMENTLINE`.`M_ATTRIBUTESETINSTANCETO_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-5159 | `ADEMPIERE__M_MOVEMENTLINE`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-5160 | `ADEMPIERE__M_MOVEMENTLINE`.`M_LOCATORTO_ID` references ADEMPIERE__M_LOCATOR."M_LOCATOR_ID". | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID": not run |
| CON-5161 | `ADEMPIERE__M_MOVEMENTLINE`.`M_LOCATOR_ID` references ADEMPIERE__M_LOCATOR."M_LOCATOR_ID". | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID": not run |
| CON-5162 | `ADEMPIERE__M_MOVEMENTLINE`.`M_MOVEMENT_ID` references ADEMPIERE__M_MOVEMENT."M_MOVEMENT_ID". | relationships → ADEMPIERE__M_MOVEMENT."M_MOVEMENT_ID": not run |
| CON-5163 | `ADEMPIERE__M_MOVEMENTLINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5164 | `ADEMPIERE__M_MOVEMENTLINE`.`REVERSALLINE_ID` references ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID". | relationships → ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 23 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_MOVEMENTLINE` — [model page](../../target/silver/tables/adempiere__m_movementline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_movementline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
