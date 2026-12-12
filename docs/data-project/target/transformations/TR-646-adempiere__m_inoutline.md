---
title: "TR-646 ADEMPIERE__M_INOUTLINE"
order: 1045
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.a7d227
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-646 ADEMPIERE__M_INOUTLINE

How `silver_ADEMPIERE.M_INOUTLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-646 |
| Input | `bronze_idem_ADEMPIERE.M_INOUTLINE` (from [ADEMPIERE.M_INOUTLINE](../../source/data-model/m/m_inoutline.md)) |
| Output | `silver_ADEMPIERE.M_INOUTLINE` — [model page](../../target/silver/tables/adempiere__m_inoutline.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_INOUTLINE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISINVOICED` = computed as `CASE "ISINVOICED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISDESCRIPTION` = computed as `CASE "ISDESCRIPTION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `ISAUTOPRODUCE` = computed as `CASE "ISAUTOPRODUCE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
10. (result) Pass through `M_INOUTLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `LINE`, `DESCRIPTION`, `M_INOUT_ID`, `C_ORDERLINE_ID`, `M_LOCATOR_ID` and 23 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2037 | `silver_ADEMPIERE.M_INOUTLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_UOM_ID`, `ISACTIVE`, `ISDESCRIPTION`, `ISINVOICED`, `LINE`, `MOVEMENTQTY`, `M_INOUTLINE_ID`, `M_INOUT_ID`, `PROCESSED`, `QTYENTERED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (16 columns): not run 16 |
| CON-2880 | `silver_ADEMPIERE.M_INOUTLINE` has one row per `M_INOUTLINE_ID`. | unique: not run |

- **19 foreign key rules** of one kind, like `ADEMPIERE__M_INOUTLINE`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORGTRX_ID`, `AD_ORG_ID`, `C_ACTIVITY_ID`, `C_CAMPAIGN_ID`, `C_CHARGE_ID`, `C_ORDERLINE_ID`, `C_PROJECTPHASE_ID`, `C_PROJECTTASK_ID`, `C_PROJECT_ID`, `C_UOM_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_INOUT_ID`, `M_LOCATOR_ID`, `M_PRODUCT_ID`, `M_RMALINE_ID`, `REF_INOUTLINE_ID`, `REVERSALLINE_ID`, `USER1_ID`, `USER2_ID` (CON-5607 to CON-5625; tests: not run 19).

## Error handling

- No row is dropped by a filter.
- 36 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_INOUTLINE` — [model page](../../target/silver/tables/adempiere__m_inoutline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_inoutline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
