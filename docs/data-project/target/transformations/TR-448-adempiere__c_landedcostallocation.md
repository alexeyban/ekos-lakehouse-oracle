---
title: "TR-448 ADEMPIERE__C_LANDEDCOSTALLOCATION"
order: 847
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.584953
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-448 ADEMPIERE__C_LANDEDCOSTALLOCATION

|  |  |
|---|---|
| ID | TR-448 |
| Input | `bronze_idem_ADEMPIERE.C_LANDEDCOSTALLOCATION` (from [ADEMPIERE.C_LANDEDCOSTALLOCATION](../../source/tables/adempiere.c_landedcostallocation.md)) |
| Output | `silver_ADEMPIERE.C_LANDEDCOSTALLOCATION` — [model page](../../target/silver/tables/adempiere__c_landedcostallocation.md) |
| Type | deduplication, filter |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_LANDEDCOSTALLOCATION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_LANDEDCOSTALLOCATION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_LANDEDCOSTALLOCATION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
10. (result) Pass through `C_LANDEDCOSTALLOCATION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_INVOICELINE_ID`, `M_PRODUCT_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_COSTELEMENT_ID`, `AMT` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1300 | `silver_ADEMPIERE.C_LANDEDCOSTALLOCATION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AMT`, `BASE`, `CREATED`, `CREATEDBY`, `C_INVOICELINE_ID`, `C_LANDEDCOSTALLOCATION_ID`, `M_COSTELEMENT_ID`, `M_PRODUCT_ID`, `QTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2144 | `silver_ADEMPIERE.C_LANDEDCOSTALLOCATION` has one row per `C_LANDEDCOSTALLOCATION_ID`. | unique: not run |
| CON-4217 | `ADEMPIERE__C_LANDEDCOSTALLOCATION`.`C_INVOICELINE_ID` references ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID". | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID": not run |
| CON-4218 | `ADEMPIERE__C_LANDEDCOSTALLOCATION`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-4219 | `ADEMPIERE__C_LANDEDCOSTALLOCATION`.`M_COSTELEMENT_ID` references ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID". | relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID": not run |
| CON-4220 | `ADEMPIERE__C_LANDEDCOSTALLOCATION`.`M_INOUTLINE_ID` references ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID". | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID": not run |
| CON-4221 | `ADEMPIERE__C_LANDEDCOSTALLOCATION`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_LANDEDCOSTALLOCATION_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_LANDEDCOSTALLOCATION` — [model page](../../target/silver/tables/adempiere__c_landedcostallocation.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_landedcostallocation-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
