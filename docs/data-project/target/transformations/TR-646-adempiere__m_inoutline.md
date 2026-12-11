---
title: "TR-646 ADEMPIERE__M_INOUTLINE"
order: 1045
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.d37474
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-646 ADEMPIERE__M_INOUTLINE

|  |  |
|---|---|
| ID | TR-646 |
| Input | `bronze_idem_ADEMPIERE.M_INOUTLINE` (from [ADEMPIERE.M_INOUTLINE](../../source/tables/adempiere.m_inoutline.md)) |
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
| CON-1496 | `silver_ADEMPIERE.M_INOUTLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_UOM_ID`, `ISACTIVE`, `ISDESCRIPTION`, `ISINVOICED`, `LINE`, `MOVEMENTQTY`, `M_INOUTLINE_ID`, `M_INOUT_ID`, `PROCESSED`, `QTYENTERED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (16 columns): not run 16 |
| CON-2339 | `silver_ADEMPIERE.M_INOUTLINE` has one row per `M_INOUTLINE_ID`. | unique: not run |
| CON-5066 | `ADEMPIERE__M_INOUTLINE`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5067 | `ADEMPIERE__M_INOUTLINE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5068 | `ADEMPIERE__M_INOUTLINE`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-5069 | `ADEMPIERE__M_INOUTLINE`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-5070 | `ADEMPIERE__M_INOUTLINE`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-5071 | `ADEMPIERE__M_INOUTLINE`.`C_ORDERLINE_ID` references ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID". | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID": not run |
| CON-5072 | `ADEMPIERE__M_INOUTLINE`.`C_PROJECTPHASE_ID` references ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID". | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID": not run |
| CON-5073 | `ADEMPIERE__M_INOUTLINE`.`C_PROJECTTASK_ID` references ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID". | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID": not run |
| CON-5074 | `ADEMPIERE__M_INOUTLINE`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-5075 | `ADEMPIERE__M_INOUTLINE`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-5076 | `ADEMPIERE__M_INOUTLINE`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-5077 | `ADEMPIERE__M_INOUTLINE`.`M_INOUT_ID` references ADEMPIERE__M_INOUT."M_INOUT_ID". | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID": not run |
| CON-5078 | `ADEMPIERE__M_INOUTLINE`.`M_LOCATOR_ID` references ADEMPIERE__M_LOCATOR."M_LOCATOR_ID". | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID": not run |
| CON-5079 | `ADEMPIERE__M_INOUTLINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5080 | `ADEMPIERE__M_INOUTLINE`.`M_RMALINE_ID` references ADEMPIERE__M_RMALINE."M_RMALINE_ID". | relationships → ADEMPIERE__M_RMALINE."M_RMALINE_ID": not run |
| CON-5081 | `ADEMPIERE__M_INOUTLINE`.`REF_INOUTLINE_ID` references ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID". | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID": not run |
| CON-5082 | `ADEMPIERE__M_INOUTLINE`.`REVERSALLINE_ID` references ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID". | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID": not run |
| CON-5083 | `ADEMPIERE__M_INOUTLINE`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-5084 | `ADEMPIERE__M_INOUTLINE`.`USER2_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 36 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_INOUTLINE` — [model page](../../target/silver/tables/adempiere__m_inoutline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_inoutline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
