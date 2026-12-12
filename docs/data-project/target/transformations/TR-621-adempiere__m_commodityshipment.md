---
title: "TR-621 ADEMPIERE__M_COMMODITYSHIPMENT"
order: 1020
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.c28fec
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-621 ADEMPIERE__M_COMMODITYSHIPMENT

How `silver_ADEMPIERE.M_COMMODITYSHIPMENT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-621 |
| Input | `bronze_idem_ADEMPIERE.M_COMMODITYSHIPMENT` (from [ADEMPIERE.M_COMMODITYSHIPMENT](../../source/data-model/m/m_commodityshipment.md)) |
| Output | `silver_ADEMPIERE.M_COMMODITYSHIPMENT` — [model page](../../target/silver/tables/adempiere__m_commodityshipment.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_COMMODITYSHIPMENT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_COMMODITYSHIPMENT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_COMMODITYSHIPMENT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `EXPORTLICENSENUM`, `HARMONIZEDCODE`, `M_PRODUCT_ID`, `UPDATED`, `UPDATEDBY`, `M_COMMODITYSHIPMENT_ID`, `M_COMMODITYSHIPMENT_UU` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2012 | `silver_ADEMPIERE.M_COMMODITYSHIPMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `COUNTRYOFMANUFACTURE_ID`, `CREATED`, `CREATEDBY`, `HARMONIZEDCODE`, `ISACTIVE`, `M_COMMODITYSHIPMENT_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2855 | `silver_ADEMPIERE.M_COMMODITYSHIPMENT` has one row per `M_COMMODITYSHIPMENT_ID`. | unique: not run |
| CON-5500 | `ADEMPIERE__M_COMMODITYSHIPMENT`.`COUNTRYOFMANUFACTURE_ID` references ADEMPIERE__C_COUNTRY."C_COUNTRY_ID". | relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID": not run |
| CON-5501 | `ADEMPIERE__M_COMMODITYSHIPMENT`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_COMMODITYSHIPMENT_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_COMMODITYSHIPMENT` — [model page](../../target/silver/tables/adempiere__m_commodityshipment.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_commodityshipment-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
