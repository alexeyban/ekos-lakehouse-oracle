---
title: "TR-625 ADEMPIERE__M_COSTHISTORY"
order: 1024
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.52fc04
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-625 ADEMPIERE__M_COSTHISTORY

|  |  |
|---|---|
| ID | TR-625 |
| Input | `bronze_idem_ADEMPIERE.M_COSTHISTORY` (from [ADEMPIERE.M_COSTHISTORY](../../source/tables/adempiere.m_costhistory.md)) |
| Output | `silver_ADEMPIERE.M_COSTHISTORY` — [model page](../../target/silver/tables/adempiere__m_costhistory.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_COSTHISTORY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_COSTHISTORY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_COSTHISTORY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `M_ATTRIBUTESETINSTANCE_ID`, `M_COSTDETAIL_ID`, `M_COSTELEMENT_ID`, `M_COSTHISTORY_ID`, `M_COSTHISTORY_UU`, `M_COSTTYPE_ID`, `NEWCAMT`, `NEWCOSTPRICE` and 9 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1475 | `silver_ADEMPIERE.M_COSTHISTORY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_ATTRIBUTESETINSTANCE_ID`, `M_COSTDETAIL_ID`, `M_COSTELEMENT_ID`, `M_COSTHISTORY_ID`, `M_COSTHISTORY_UU`, `M_COSTTYPE_ID`, `NEWCOSTPRICE`, `NEWQTY`, `OLDCOSTPRICE`, `OLDQTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (17 columns): not run 17 |
| CON-2318 | `silver_ADEMPIERE.M_COSTHISTORY` has one row per `M_COSTHISTORY_ID`. | unique: not run |
| CON-4983 | `ADEMPIERE__M_COSTHISTORY`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-4984 | `ADEMPIERE__M_COSTHISTORY`.`M_COSTDETAIL_ID` references ADEMPIERE__M_COSTDETAIL."M_COSTDETAIL_ID". | relationships → ADEMPIERE__M_COSTDETAIL."M_COSTDETAIL_ID": not run |
| CON-4985 | `ADEMPIERE__M_COSTHISTORY`.`M_COSTELEMENT_ID` references ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID". | relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID": not run |
| CON-4986 | `ADEMPIERE__M_COSTHISTORY`.`M_COSTTYPE_ID` references ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID". | relationships → ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID": not run |
| CON-4987 | `ADEMPIERE__M_COSTHISTORY`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_COSTHISTORY_ID; rows deleted in the source (tombstones).
- 23 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_COSTHISTORY` — [model page](../../target/silver/tables/adempiere__m_costhistory.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_costhistory-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
