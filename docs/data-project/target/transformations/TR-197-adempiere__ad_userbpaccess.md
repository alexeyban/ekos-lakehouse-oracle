---
title: "TR-197 ADEMPIERE__AD_USERBPACCESS"
order: 596
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.7328a5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-197 ADEMPIERE__AD_USERBPACCESS

How `silver_ADEMPIERE.AD_USERBPACCESS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-197 |
| Input | `bronze_idem_ADEMPIERE.AD_USERBPACCESS` (from [ADEMPIERE.AD_USERBPACCESS](../../source/data-model/ad/ad_userbpaccess.md)) |
| Output | `silver_ADEMPIERE.AD_USERBPACCESS` — [model page](../../target/silver/tables/adempiere__ad_userbpaccess.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_USERBPACCESS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_USERBPACCESS_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_USERBPACCESS_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_USERBPACCESS_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_USER_ID`, `BPACCESSTYPE`, `R_REQUESTTYPE_ID`, `DOCBASETYPE`, `AD_USERBPACCESS_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-109 | `ADEMPIERE__AD_USERBPACCESS`.`BPACCESSTYPE`: accepted values `A` Assets, Download, `B` Business Documents, `R` Requests (from application code). | accepted values `A` Assets, Download, `B` Business Documents, `R` Requests: not run |
| CON-110 | `ADEMPIERE__AD_USERBPACCESS`.`DOCBASETYPE`: accepted values `APC` AP Credit Memo, `API` AP Invoice, `APP` AP Payment, `ARC` AR Credit Memo, `ARF` AR Pro Forma Invoice, `ARI` AR Invoice, `ARR` AR Receipt, `CMA` Payment Allocation, `CMB` Bank Statement, `CMC` Cash Journal, `DOO` Distribution Order, `FAA` Fixed Assets Addition, `FAD` Fixed Assets Disposal, `FDP` Fixed Assets Depreciation, `GLD` GL Document, `GLJ` GL Journal, `HRP` Payroll, `MCC` Manufacturing Cost Collector, `MMI` Material Physical Inventory, `MMM` Material Movement, `MMP` Material Production, `MMR` Material Receipt, `MMS` Material Delivery, `MOF` Maintenance Order, `MOP` Manufacturing Order, `MQO` Quality Order, `MXI` Match Invoice, `MXP` Match PO, `PJI` Project Issue, `POO` Purchase Order, `POR` Purchase Requisition, `SOO` Sales Order (from application code). | accepted values `APC` AP Credit Memo, `API` AP Invoice, `APP` AP Payment, `ARC` AR Credit Memo, `ARF` AR Pro Forma Invoice, `ARI` AR Invoice, `ARR` AR Receipt, `CMA` Payment Allocation, `CMB` Bank Statement, `CMC` Cash Journal, `DOO` Distribution Order, `FAA` Fixed Assets Addition, `FAD` Fixed Assets Disposal, `FDP` Fixed Assets Depreciation, `GLD` GL Document, `GLJ` GL Journal, `HRP` Payroll, `MCC` Manufacturing Cost Collector, `MMI` Material Physical Inventory, `MMM` Material Movement, `MMP` Material Production, `MMR` Material Receipt, `MMS` Material Delivery, `MOF` Maintenance Order, `MOP` Manufacturing Order, `MQO` Quality Order, `MXI` Match Invoice, `MXP` Match PO, `PJI` Project Issue, `POO` Purchase Order, `POR` Purchase Requisition, `SOO` Sales Order: not run |
| CON-1591 | `silver_ADEMPIERE.AD_USERBPACCESS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USERBPACCESS_ID`, `AD_USER_ID`, `BPACCESSTYPE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2436 | `silver_ADEMPIERE.AD_USERBPACCESS` has one row per `AD_USERBPACCESS_ID`. | unique: not run |
| CON-3736 | `ADEMPIERE__AD_USERBPACCESS`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3737 | `ADEMPIERE__AD_USERBPACCESS`.`R_REQUESTTYPE_ID` references ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID". | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_USERBPACCESS_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_USERBPACCESS` — [model page](../../target/silver/tables/adempiere__ad_userbpaccess.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_userbpaccess-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
