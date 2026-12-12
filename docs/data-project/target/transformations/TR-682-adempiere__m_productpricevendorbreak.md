---
title: "TR-682 ADEMPIERE__M_PRODUCTPRICEVENDORBREAK"
order: 1081
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.3de5f9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-682 ADEMPIERE__M_PRODUCTPRICEVENDORBREAK

How `silver_ADEMPIERE.M_PRODUCTPRICEVENDORBREAK` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-682 |
| Input | `bronze_idem_ADEMPIERE.M_PRODUCTPRICEVENDORBREAK` (from [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK](../../source/data-model/m/m_productpricevendorbreak.md)) |
| Output | `silver_ADEMPIERE.M_PRODUCTPRICEVENDORBREAK` — [model page](../../target/silver/tables/adempiere__m_productpricevendorbreak.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PRODUCTPRICEVENDORBREAK`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_PRODUCTPRICEVENDORBREAK_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_PRODUCTPRICEVENDORBREAK_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `BREAKVALUE`, `C_BPARTNER_ID`, `CREATED`, `CREATEDBY`, `M_PRICELIST_VERSION_ID`, `M_PRODUCT_ID`, `PRICELIMIT`, `PRICELIST`, `PRICESTD`, `UPDATED` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2073 | `silver_ADEMPIERE.M_PRODUCTPRICEVENDORBREAK`: `AD_CLIENT_ID`, `AD_ORG_ID`, `BREAKVALUE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_PRICELIST_VERSION_ID`, `M_PRODUCTPRICEVENDORBREAK_ID`, `M_PRODUCT_ID`, `PRICELIMIT`, `PRICELIST`, `PRICESTD`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2916 | `silver_ADEMPIERE.M_PRODUCTPRICEVENDORBREAK` has one row per `M_PRODUCTPRICEVENDORBREAK_ID`. | unique: not run |
| CON-5798 | `ADEMPIERE__M_PRODUCTPRICEVENDORBREAK`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5799 | `ADEMPIERE__M_PRODUCTPRICEVENDORBREAK`.`M_PRICELIST_VERSION_ID` references ADEMPIERE__M_PRICELIST_VERSION."M_PRICELIST_VERSION_ID". | relationships → ADEMPIERE__M_PRICELIST_VERSION."M_PRICELIST_VERSION_ID": not run |
| CON-5800 | `ADEMPIERE__M_PRODUCTPRICEVENDORBREAK`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PRODUCTPRICEVENDORBREAK_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_PRODUCTPRICEVENDORBREAK` — [model page](../../target/silver/tables/adempiere__m_productpricevendorbreak.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_productpricevendorbreak-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
