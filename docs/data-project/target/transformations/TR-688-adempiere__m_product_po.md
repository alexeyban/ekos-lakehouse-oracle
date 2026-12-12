---
title: "TR-688 ADEMPIERE__M_PRODUCT_PO"
order: 1087
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.d1d106
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-688 ADEMPIERE__M_PRODUCT_PO

How `silver_ADEMPIERE.M_PRODUCT_PO` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-688 |
| Input | `bronze_idem_ADEMPIERE.M_PRODUCT_PO` (from [ADEMPIERE.M_PRODUCT_PO](../../source/data-model/m/m_product_po.md)) |
| Output | `silver_ADEMPIERE.M_PRODUCT_PO` — [model page](../../target/silver/tables/adempiere__m_product_po.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PRODUCT_PO`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISCURRENTVENDOR` = computed as `CASE "ISCURRENTVENDOR" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `DISCONTINUED` = computed as `CASE "DISCONTINUED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
8. (result) Pass through `M_PRODUCT_ID`, `C_BPARTNER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_UOM_ID`, `C_CURRENCY_ID`, `PRICELIST`, `PRICEPO` and 17 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2079 | `silver_ADEMPIERE.M_PRODUCT_PO`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `ISACTIVE`, `ISCURRENTVENDOR`, `M_PRODUCT_ID`, `UPDATED`, `UPDATEDBY`, `VENDORPRODUCTNO` never NULL. | not_null (11 columns): not run 11 |
| CON-2922 | `silver_ADEMPIERE.M_PRODUCT_PO` has one row per `M_PRODUCT_ID`, `C_BPARTNER_ID`. | unique combination (M_PRODUCT_ID, C_BPARTNER_ID): not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__M_PRODUCT_PO`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_ORG_ID`, `C_BPARTNER_ID`, `C_CURRENCY_ID`, `C_UOM_ID`, `M_PRODUCT_ID` (CON-5864 to CON-5869; tests: not run 6).

## Error handling

- No row is dropped by a filter.
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_PRODUCT_PO` — [model page](../../target/silver/tables/adempiere__m_product_po.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_product_po-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
