---
title: "TR-679 ADEMPIERE__M_PRODUCTIONPLAN"
order: 1078
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.81c408
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-679 ADEMPIERE__M_PRODUCTIONPLAN

|  |  |
|---|---|
| ID | TR-679 |
| Input | `bronze_idem_ADEMPIERE.M_PRODUCTIONPLAN` (from [ADEMPIERE.M_PRODUCTIONPLAN](../../source/tables/adempiere.m_productionplan.md)) |
| Output | `silver_ADEMPIERE.M_PRODUCTIONPLAN` — [model page](../../target/silver/tables/adempiere__m_productionplan.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PRODUCTIONPLAN`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_PRODUCTIONPLAN_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_PRODUCTIONPLAN_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `M_PRODUCTIONPLAN_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_PRODUCTION_ID`, `LINE`, `M_PRODUCT_ID`, `PRODUCTIONQTY`, `M_LOCATOR_ID` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1529 | `silver_ADEMPIERE.M_PRODUCTIONPLAN`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `LINE`, `M_LOCATOR_ID`, `M_PRODUCTIONPLAN_ID`, `M_PRODUCTION_ID`, `M_PRODUCT_ID`, `PROCESSED`, `PRODUCTIONQTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2372 | `silver_ADEMPIERE.M_PRODUCTIONPLAN` has one row per `M_PRODUCTIONPLAN_ID`. | unique: not run |
| CON-5251 | `ADEMPIERE__M_PRODUCTIONPLAN`.`M_LOCATOR_ID` references ADEMPIERE__M_LOCATOR."M_LOCATOR_ID". | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID": not run |
| CON-5252 | `ADEMPIERE__M_PRODUCTIONPLAN`.`M_PRODUCTION_ID` references ADEMPIERE__M_PRODUCTION."M_PRODUCTION_ID". | relationships → ADEMPIERE__M_PRODUCTION."M_PRODUCTION_ID": not run |
| CON-5253 | `ADEMPIERE__M_PRODUCTIONPLAN`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PRODUCTIONPLAN_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_PRODUCTIONPLAN` — [model page](../../target/silver/tables/adempiere__m_productionplan.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_productionplan-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
