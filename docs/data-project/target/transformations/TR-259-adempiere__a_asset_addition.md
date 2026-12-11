---
title: "TR-259 ADEMPIERE__A_ASSET_ADDITION"
order: 658
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.3e734b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-259 ADEMPIERE__A_ASSET_ADDITION

|  |  |
|---|---|
| ID | TR-259 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_ADDITION` (from [ADEMPIERE.A_ASSET_ADDITION](../../source/tables/adempiere.a_asset_addition.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_ADDITION` — [model page](../../target/silver/tables/adempiere__a_asset_addition.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_ADDITION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_ADDITION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_ADDITION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `A_CREATEASSET` = computed as `CASE "A_CREATEASSET" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `A_ACCUMULATED_DEPR_ADJUST` = computed as `CASE "A_ACCUMULATED_DEPR_ADJUST" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
17. (result) Pass through `A_ASSET_ADDITION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `A_ASSET_ID`, `ASSETVALUEAMT`, `C_INVOICELINE_ID`, `A_QTY_CURRENT`, `DESCRIPTION` and 33 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-170 | `ADEMPIERE__A_ASSET_ADDITION`.`A_CAPVSEXP`: accepted_values ['Cap', 'Exp'] (from application code). | accepted_values ['Cap', 'Exp']: not run |
| BR-171 | `ADEMPIERE__A_ASSET_ADDITION`.`A_SOURCETYPE`: accepted_values ['IMP', 'INV', 'JRN', 'MAN', 'PRJ'] (from application code). | accepted_values ['IMP', 'INV', 'JRN', 'MAN', 'PRJ']: not run |
| BR-172 | `ADEMPIERE__A_ASSET_ADDITION`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-173 | `ADEMPIERE__A_ASSET_ADDITION`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| BR-174 | `ADEMPIERE__A_ASSET_ADDITION`.`POSTINGTYPE`: accepted_values ['A', 'B', 'E', 'R', 'S'] (from application code). | accepted_values ['A', 'B', 'E', 'R', 'S']: not run |
| CON-1112 | `silver_ADEMPIERE.A_ASSET_ADDITION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `ASSETAMTENTERED`, `ASSETVALUEAMT`, `A_ACCUMULATED_DEPR`, `A_ACCUMULATED_DEPR_ADJUST`, `A_ACCUMULATED_DEPR_F`, `A_ASSET_ADDITION_ID`, `A_ASSET_ID`, `A_CAPVSEXP`, `A_CREATEASSET`, `A_PERIOD_START`, `A_QTY_CURRENT`, `A_SOURCETYPE`, `CREATED`, `CREATEDBY`, `C_CONVERSIONTYPE_ID`, `C_CURRENCY_ID`, `DATEDOC`, `DELTAUSELIFEYEARS`, `DELTAUSELIFEYEARS_F`, `DOCSTATUS`, `ISACTIVE`, `ISAPPROVED`, `POSTED`, `POSTINGTYPE`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (29 columns): not run 29 |
| CON-1957 | `silver_ADEMPIERE.A_ASSET_ADDITION` has one row per `A_ASSET_ADDITION_ID`. | unique: not run |
| CON-3460 | `ADEMPIERE__A_ASSET_ADDITION`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-3461 | `ADEMPIERE__A_ASSET_ADDITION`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-3462 | `ADEMPIERE__A_ASSET_ADDITION`.`C_CONVERSIONTYPE_ID` references ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID". | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID": not run |
| CON-3463 | `ADEMPIERE__A_ASSET_ADDITION`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-3464 | `ADEMPIERE__A_ASSET_ADDITION`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-3465 | `ADEMPIERE__A_ASSET_ADDITION`.`C_INVOICELINE_ID` references ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID". | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID": not run |
| CON-3466 | `ADEMPIERE__A_ASSET_ADDITION`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-3467 | `ADEMPIERE__A_ASSET_ADDITION`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-3468 | `ADEMPIERE__A_ASSET_ADDITION`.`GL_JOURNALBATCH_ID` references ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID". | relationships → ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID": not run |
| CON-3469 | `ADEMPIERE__A_ASSET_ADDITION`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-3470 | `ADEMPIERE__A_ASSET_ADDITION`.`M_INOUTLINE_ID` references ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID". | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID": not run |
| CON-3471 | `ADEMPIERE__A_ASSET_ADDITION`.`M_LOCATOR_ID` references ADEMPIERE__M_LOCATOR."M_LOCATOR_ID". | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID": not run |
| CON-3472 | `ADEMPIERE__A_ASSET_ADDITION`.`M_MATCHINV_ID` references ADEMPIERE__M_MATCHINV."M_MATCHINV_ID". | relationships → ADEMPIERE__M_MATCHINV."M_MATCHINV_ID": not run |
| CON-3473 | `ADEMPIERE__A_ASSET_ADDITION`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_ADDITION_ID; rows deleted in the source (tombstones).
- 44 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 5 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET_ADDITION` — [model page](../../target/silver/tables/adempiere__a_asset_addition.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__a_asset_addition-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
