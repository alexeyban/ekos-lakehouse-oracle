---
title: "TR-447 ADEMPIERE__C_LANDEDCOST"
order: 846
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.ceb4a9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-447 ADEMPIERE__C_LANDEDCOST

|  |  |
|---|---|
| ID | TR-447 |
| Input | `bronze_idem_ADEMPIERE.C_LANDEDCOST` (from [ADEMPIERE.C_LANDEDCOST](../../source/tables/adempiere.c_landedcost.md)) |
| Output | `silver_ADEMPIERE.C_LANDEDCOST` — [model page](../../target/silver/tables/adempiere__c_landedcost.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_LANDEDCOST`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_LANDEDCOST_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_LANDEDCOST_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_LANDEDCOST_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DESCRIPTION`, `C_INVOICELINE_ID`, `M_COSTELEMENT_ID`, `M_INOUTLINE_ID`, `M_INOUT_ID` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-288 | `ADEMPIERE__C_LANDEDCOST`.`LANDEDCOSTDISTRIBUTION`: accepted_values ['C', 'L', 'Q', 'V', 'W'] (from application code). | accepted_values ['C', 'L', 'Q', 'V', 'W']: not run |
| CON-1299 | `silver_ADEMPIERE.C_LANDEDCOST`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_INVOICELINE_ID`, `C_LANDEDCOST_ID`, `LANDEDCOSTDISTRIBUTION`, `M_COSTELEMENT_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2143 | `silver_ADEMPIERE.C_LANDEDCOST` has one row per `C_LANDEDCOST_ID`. | unique: not run |
| CON-4212 | `ADEMPIERE__C_LANDEDCOST`.`C_INVOICELINE_ID` references ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID". | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID": not run |
| CON-4213 | `ADEMPIERE__C_LANDEDCOST`.`M_COSTELEMENT_ID` references ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID". | relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID": not run |
| CON-4214 | `ADEMPIERE__C_LANDEDCOST`.`M_INOUTLINE_ID` references ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID". | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID": not run |
| CON-4215 | `ADEMPIERE__C_LANDEDCOST`.`M_INOUT_ID` references ADEMPIERE__M_INOUT."M_INOUT_ID". | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID": not run |
| CON-4216 | `ADEMPIERE__C_LANDEDCOST`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_LANDEDCOST_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_LANDEDCOST` — [model page](../../target/silver/tables/adempiere__c_landedcost.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_landedcost-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
