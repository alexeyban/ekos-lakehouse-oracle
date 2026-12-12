---
title: "TR-618 ADEMPIERE__M_BP_PRICE"
order: 1017
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.bc7551
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-618 ADEMPIERE__M_BP_PRICE

How `silver_ADEMPIERE.M_BP_PRICE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-618 |
| Input | `bronze_idem_ADEMPIERE.M_BP_PRICE` (from [ADEMPIERE.M_BP_PRICE](../../source/data-model/m/m_bp_price.md)) |
| Output | `silver_ADEMPIERE.M_BP_PRICE` — [model page](../../target/silver/tables/adempiere__m_bp_price.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_BP_PRICE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_BP_PRICE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_BP_PRICE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISNETPRICE` = computed as `CASE "ISNETPRICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `M_BP_PRICE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `BREAKVALUE`, `C_BPARTNER_ID`, `COMMENTS`, `CREATED`, `CREATEDBY`, `DISCOUNT`, `M_PRODUCT_ID`, `PRICELIMIT`, `PRICELIST` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2009 | `silver_ADEMPIERE.M_BP_PRICE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `BREAKVALUE`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_CURRENCY_ID`, `ISACTIVE`, `M_BP_PRICE_ID`, `M_PRODUCT_ID`, `PRICELIMIT`, `PRICELIST`, `PRICESTD`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2852 | `silver_ADEMPIERE.M_BP_PRICE` has one row per `M_BP_PRICE_ID`. | unique: not run |
| CON-380 | `ADEMPIERE__M_BP_PRICE`.`PRICEOVERRIDETYPE`: accepted values `D` Discount, `P` Fixed Price (from application code). | accepted values `D` Discount, `P` Fixed Price: not run |
| CON-5494 | `ADEMPIERE__M_BP_PRICE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5495 | `ADEMPIERE__M_BP_PRICE`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-5496 | `ADEMPIERE__M_BP_PRICE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_BP_PRICE_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_BP_PRICE` — [model page](../../target/silver/tables/adempiere__m_bp_price.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_bp_price-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
