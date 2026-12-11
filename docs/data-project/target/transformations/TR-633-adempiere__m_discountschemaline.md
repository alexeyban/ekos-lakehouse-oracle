---
title: "TR-633 ADEMPIERE__M_DISCOUNTSCHEMALINE"
order: 1032
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.d1e32b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-633 ADEMPIERE__M_DISCOUNTSCHEMALINE

|  |  |
|---|---|
| ID | TR-633 |
| Input | `bronze_idem_ADEMPIERE.M_DISCOUNTSCHEMALINE` (from [ADEMPIERE.M_DISCOUNTSCHEMALINE](../../source/tables/adempiere.m_discountschemaline.md)) |
| Output | `silver_ADEMPIERE.M_DISCOUNTSCHEMALINE` — [model page](../../target/silver/tables/adempiere__m_discountschemaline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_DISCOUNTSCHEMALINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_DISCOUNTSCHEMALINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_DISCOUNTSCHEMALINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISIGNOREISCURRENTVENDOR` = computed as `CASE "ISIGNOREISCURRENTVENDOR" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `M_DISCOUNTSCHEMALINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_DISCOUNTSCHEMA_ID`, `SEQNO`, `M_PRODUCT_CATEGORY_ID`, `C_BPARTNER_ID`, `M_PRODUCT_ID` and 29 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-385 | `ADEMPIERE__M_DISCOUNTSCHEMALINE`.`LIMIT_BASE`: accepted_values ['F', 'L', 'P', 'S', 'X'] (from application code). | accepted_values ['F', 'L', 'P', 'S', 'X']: not run |
| BR-386 | `ADEMPIERE__M_DISCOUNTSCHEMALINE`.`LIMIT_ROUNDING`: accepted_values ['0', '5', '9', 'C', 'D', 'N', 'Q', 'T', 'h', 't'] (from application code). | accepted_values ['0', '5', '9', 'C', 'D', 'N', 'Q', 'T', 'h', 't']: not run |
| BR-387 | `ADEMPIERE__M_DISCOUNTSCHEMALINE`.`LIST_BASE`: accepted_values ['F', 'L', 'P', 'S', 'X'] (from application code). | accepted_values ['F', 'L', 'P', 'S', 'X']: not run |
| BR-388 | `ADEMPIERE__M_DISCOUNTSCHEMALINE`.`LIST_ROUNDING`: accepted_values ['0', '5', '9', 'C', 'D', 'N', 'Q', 'T', 'h', 't'] (from application code). | accepted_values ['0', '5', '9', 'C', 'D', 'N', 'Q', 'T', 'h', 't']: not run |
| BR-389 | `ADEMPIERE__M_DISCOUNTSCHEMALINE`.`STD_BASE`: accepted_values ['F', 'L', 'P', 'S', 'X'] (from application code). | accepted_values ['F', 'L', 'P', 'S', 'X']: not run |
| BR-390 | `ADEMPIERE__M_DISCOUNTSCHEMALINE`.`STD_ROUNDING`: accepted_values ['0', '5', '9', 'C', 'D', 'N', 'Q', 'T', 'h', 't'] (from application code). | accepted_values ['0', '5', '9', 'C', 'D', 'N', 'Q', 'T', 'h', 't']: not run |
| CON-1483 | `silver_ADEMPIERE.M_DISCOUNTSCHEMALINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CONVERSIONDATE`, `CREATED`, `CREATEDBY`, `C_CONVERSIONTYPE_ID`, `ISACTIVE`, `ISIGNOREISCURRENTVENDOR`, `LIMIT_ADDAMT`, `LIMIT_BASE`, `LIMIT_DISCOUNT`, `LIMIT_MAXAMT`, `LIMIT_MINAMT`, `LIMIT_ROUNDING`, `LIST_ADDAMT`, `LIST_BASE`, `LIST_DISCOUNT`, `LIST_MAXAMT`, `LIST_MINAMT`, `LIST_ROUNDING`, `M_DISCOUNTSCHEMALINE_ID`, `M_DISCOUNTSCHEMA_ID`, `SEQNO`, `STD_ADDAMT`, `STD_BASE`, `STD_DISCOUNT`, `STD_MAXAMT`, `STD_MINAMT`, `STD_ROUNDING`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (31 columns): not run 31 |
| CON-2326 | `silver_ADEMPIERE.M_DISCOUNTSCHEMALINE` has one row per `M_DISCOUNTSCHEMALINE_ID`. | unique: not run |
| CON-5005 | `ADEMPIERE__M_DISCOUNTSCHEMALINE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5006 | `ADEMPIERE__M_DISCOUNTSCHEMALINE`.`C_CONVERSIONTYPE_ID` references ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID". | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID": not run |
| CON-5007 | `ADEMPIERE__M_DISCOUNTSCHEMALINE`.`M_DISCOUNTSCHEMA_ID` references ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID". | relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID": not run |
| CON-5008 | `ADEMPIERE__M_DISCOUNTSCHEMALINE`.`M_PRODUCT_CATEGORY_ID` references ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID". | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID": not run |
| CON-5009 | `ADEMPIERE__M_DISCOUNTSCHEMALINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_DISCOUNTSCHEMALINE_ID; rows deleted in the source (tombstones).
- 37 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 6 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_DISCOUNTSCHEMALINE` — [model page](../../target/silver/tables/adempiere__m_discountschemaline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_discountschemaline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
