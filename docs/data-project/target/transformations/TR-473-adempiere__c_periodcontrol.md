---
title: "TR-473 ADEMPIERE__C_PERIODCONTROL"
order: 872
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.4fc991
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-473 ADEMPIERE__C_PERIODCONTROL

How `silver_ADEMPIERE.C_PERIODCONTROL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-473 |
| Input | `bronze_idem_ADEMPIERE.C_PERIODCONTROL` (from [ADEMPIERE.C_PERIODCONTROL](../../source/data-model/c/c_periodcontrol.md)) |
| Output | `silver_ADEMPIERE.C_PERIODCONTROL` — [model page](../../target/silver/tables/adempiere__c_periodcontrol.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PERIODCONTROL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_PERIODCONTROL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_PERIODCONTROL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_PERIODCONTROL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_PERIOD_ID`, `DOCBASETYPE`, `PERIODSTATUS`, `PERIODACTION`, `C_PERIODCONTROL_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1866 | `silver_ADEMPIERE.C_PERIODCONTROL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_PERIODCONTROL_ID`, `C_PERIOD_ID`, `DOCBASETYPE`, `ISACTIVE`, `PERIODACTION`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2710 | `silver_ADEMPIERE.C_PERIODCONTROL` has one row per `C_PERIODCONTROL_ID`. | unique: not run |
| CON-317 | `ADEMPIERE__C_PERIODCONTROL`.`DOCBASETYPE`: accepted values `APC` AP Credit Memo, `API` AP Invoice, `APP` AP Payment, `ARC` AR Credit Memo, `ARF` AR Pro Forma Invoice, `ARI` AR Invoice, `ARR` AR Receipt, `CMA` Payment Allocation, `CMB` Bank Statement, `CMC` Cash Journal, `DOO` Distribution Order, `FAA` Fixed Assets Addition, `FAD` Fixed Assets Disposal, `FDP` Fixed Assets Depreciation, `GLD` GL Document, `GLJ` GL Journal, `HRP` Payroll, `MCC` Manufacturing Cost Collector, `MMI` Material Physical Inventory, `MMM` Material Movement, `MMP` Material Production, `MMR` Material Receipt, `MMS` Material Delivery, `MOF` Maintenance Order, `MOP` Manufacturing Order, `MQO` Quality Order, `MXI` Match Invoice, `MXP` Match PO, `PJI` Project Issue, `POO` Purchase Order, `POR` Purchase Requisition, `SOO` Sales Order (from application code). | accepted values `APC` AP Credit Memo, `API` AP Invoice, `APP` AP Payment, `ARC` AR Credit Memo, `ARF` AR Pro Forma Invoice, `ARI` AR Invoice, `ARR` AR Receipt, `CMA` Payment Allocation, `CMB` Bank Statement, `CMC` Cash Journal, `DOO` Distribution Order, `FAA` Fixed Assets Addition, `FAD` Fixed Assets Disposal, `FDP` Fixed Assets Depreciation, `GLD` GL Document, `GLJ` GL Journal, `HRP` Payroll, `MCC` Manufacturing Cost Collector, `MMI` Material Physical Inventory, `MMM` Material Movement, `MMP` Material Production, `MMR` Material Receipt, `MMS` Material Delivery, `MOF` Maintenance Order, `MOP` Manufacturing Order, `MQO` Quality Order, `MXI` Match Invoice, `MXP` Match PO, `PJI` Project Issue, `POO` Purchase Order, `POR` Purchase Requisition, `SOO` Sales Order: not run |
| CON-318 | `ADEMPIERE__C_PERIODCONTROL`.`PERIODACTION`: accepted values `C` Close Period, `D` Document Close Period, `N` &lt;No Action&gt;, `O` Open Period, `P` Permanently Close Period (from application code). | accepted values `C` Close Period, `D` Document Close Period, `N` &lt;No Action&gt;, `O` Open Period, `P` Permanently Close Period: not run |
| CON-319 | `ADEMPIERE__C_PERIODCONTROL`.`PERIODSTATUS`: accepted values `C` Closed, `D` Document closed, `N` Never opened, `O` Open, `P` Permanently closed (from application code). | accepted values `C` Closed, `D` Document closed, `N` Never opened, `O` Open, `P` Permanently closed: not run |
| CON-4924 | `ADEMPIERE__C_PERIODCONTROL`.`C_PERIOD_ID` references ADEMPIERE__C_PERIOD."C_PERIOD_ID". | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_PERIODCONTROL_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PERIODCONTROL` — [model page](../../target/silver/tables/adempiere__c_periodcontrol.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_periodcontrol-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
