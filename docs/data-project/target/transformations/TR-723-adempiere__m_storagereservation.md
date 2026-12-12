---
title: "TR-723 ADEMPIERE__M_STORAGERESERVATION"
order: 1122
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.4c1c13
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-723 ADEMPIERE__M_STORAGERESERVATION

How `silver_ADEMPIERE.M_STORAGERESERVATION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-723 |
| Input | `bronze_idem_ADEMPIERE.M_STORAGERESERVATION` (from [ADEMPIERE.M_STORAGERESERVATION](../../source/data-model/m/m_storagereservation.md)) |
| Output | `silver_ADEMPIERE.M_STORAGERESERVATION` — [model page](../../target/silver/tables/adempiere__m_storagereservation.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_STORAGERESERVATION`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISSOTRX` = computed as `CASE "ISSOTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DATELASTINVENTORY`, `M_ATTRIBUTESETINSTANCE_ID`, `M_PRODUCT_ID`, `M_WAREHOUSE_ID`, `QTY`, `UPDATED`, `UPDATEDBY`, `M_STORAGERESERVATION_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2114 | `silver_ADEMPIERE.M_STORAGERESERVATION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISSOTRX`, `M_ATTRIBUTESETINSTANCE_ID`, `M_PRODUCT_ID`, `M_WAREHOUSE_ID`, `QTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2957 | `silver_ADEMPIERE.M_STORAGERESERVATION` has one row per `M_PRODUCT_ID`, `M_WAREHOUSE_ID`, `ISSOTRX`, `M_ATTRIBUTESETINSTANCE_ID`. | unique combination (M_PRODUCT_ID, M_WAREHOUSE_ID, ISSOTRX, M_ATTRIBUTESETINSTANCE_ID): not run |
| CON-5973 | `ADEMPIERE__M_STORAGERESERVATION`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-5974 | `ADEMPIERE__M_STORAGERESERVATION`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5975 | `ADEMPIERE__M_STORAGERESERVATION`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_STORAGERESERVATION` — [model page](../../target/silver/tables/adempiere__m_storagereservation.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_storagereservation-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
