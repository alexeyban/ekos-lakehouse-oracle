---
title: "TR-372 ADEMPIERE__C_BPARTNER_PRODUCT"
order: 771
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.9f79c4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-372 ADEMPIERE__C_BPARTNER_PRODUCT

How `silver_ADEMPIERE.C_BPARTNER_PRODUCT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-372 |
| Input | `bronze_idem_ADEMPIERE.C_BPARTNER_PRODUCT` (from [ADEMPIERE.C_BPARTNER_PRODUCT](../../source/data-model/c/c_bpartner_product.md)) |
| Output | `silver_ADEMPIERE.C_BPARTNER_PRODUCT` — [model page](../../target/silver/tables/adempiere__c_bpartner_product.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BPARTNER_PRODUCT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISMANUFACTURER` = computed as `CASE "ISMANUFACTURER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `C_BPARTNER_ID`, `M_PRODUCT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DESCRIPTION`, `SHELFLIFEMINPCT`, `SHELFLIFEMINDAYS`, `QUALITYRATING` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1765 | `silver_ADEMPIERE.C_BPARTNER_PRODUCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `ISACTIVE`, `ISMANUFACTURER`, `M_PRODUCT_ID`, `SHELFLIFEMINDAYS`, `SHELFLIFEMINPCT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2609 | `silver_ADEMPIERE.C_BPARTNER_PRODUCT` has one row per `C_BPARTNER_ID`, `M_PRODUCT_ID`. | unique combination (C_BPARTNER_ID, M_PRODUCT_ID): not run |
| CON-4436 | `ADEMPIERE__C_BPARTNER_PRODUCT`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4437 | `ADEMPIERE__C_BPARTNER_PRODUCT`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- No row is dropped by a filter.
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_BPARTNER_PRODUCT` — [model page](../../target/silver/tables/adempiere__c_bpartner_product.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_bpartner_product-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
