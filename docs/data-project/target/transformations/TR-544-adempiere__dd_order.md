---
title: "TR-544 ADEMPIERE__DD_ORDER"
order: 943
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.6fb238
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-544 ADEMPIERE__DD_ORDER

How `silver_ADEMPIERE.DD_ORDER` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-544 |
| Input | `bronze_idem_ADEMPIERE.DD_ORDER` (from [ADEMPIERE.DD_ORDER](../../source/data-model/dd/dd_order.md)) |
| Output | `silver_ADEMPIERE.DD_ORDER` — [model page](../../target/silver/tables/adempiere__dd_order.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.DD_ORDER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `DD_ORDER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `DD_ORDER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 13 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISAPPROVED`, `ISDELIVERED`, `ISDROPSHIP`, `ISINDISPUTE`, `ISINTRANSIT`, `ISPRINTED`, `ISSOTRX`, `ISSELECTED`, `POSTED`, `PROCESSED`, `PROCESSING`, `SENDEMAIL`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `DOCUMENTNO`, `AD_ORGTRX_ID`, `AD_ORG_ID`, `AD_USER_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CAMPAIGN_ID`, `C_CHARGE_ID`, `C_DOCTYPE_ID`, `C_INVOICE_ID`, `C_ORDER_ID` and 39 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1936 | `silver_ADEMPIERE.DD_ORDER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_DOCTYPE_ID`, `DATEORDERED`, `DATEPROMISED`, `DD_ORDER_ID`, `DELIVERYRULE`, `DELIVERYVIARULE`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `FREIGHTCOSTRULE`, `ISACTIVE`, `ISAPPROVED`, `ISINDISPUTE`, `ISINTRANSIT`, `ISPRINTED`, `ISSOTRX`, `M_WAREHOUSE_ID`, `POSTED`, `PRIORITYRULE`, `PROCESSED`, `SENDEMAIL`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (29 columns): not run 29 |
| CON-2780 | `silver_ADEMPIERE.DD_ORDER` has one row per `DD_ORDER_ID`. | unique: not run |
| CON-343 | `ADEMPIERE__DD_ORDER`.`DELIVERYRULE`: accepted values `A` Availability, `F` Force, `L` Complete Line, `M` Manual, `O` Complete Order, `R` After Payment (from application code). | accepted values `A` Availability, `F` Force, `L` Complete Line, `M` Manual, `O` Complete Order, `R` After Payment: not run |
| CON-344 | `ADEMPIERE__DD_ORDER`.`DELIVERYVIARULE`: accepted values `D` Delivery, `P` Pickup, `S` Shipper (from application code). | accepted values `D` Delivery, `P` Pickup, `S` Shipper: not run |
| CON-345 | `ADEMPIERE__DD_ORDER`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-346 | `ADEMPIERE__DD_ORDER`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-347 | `ADEMPIERE__DD_ORDER`.`FREIGHTCOSTRULE`: accepted values `C` Calculated, `F` Fix price, `I` Freight included, `L` Line, `U` Customer Account (from application code). | accepted values `C` Calculated, `F` Fix price, `I` Freight included, `L` Line, `U` Customer Account: not run |
| CON-348 | `ADEMPIERE__DD_ORDER`.`PRIORITYRULE`: accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor (from application code). | accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor: not run |

- **17 foreign key rules** of one kind, like `ADEMPIERE__DD_ORDER`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORGTRX_ID`, `AD_USER_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CAMPAIGN_ID`, `C_CHARGE_ID`, `C_DOCTYPE_ID`, `C_INVOICE_ID`, `C_ORDER_ID`, `C_PROJECT_ID`, `M_SHIPPER_ID`, `M_WAREHOUSE_ID`, `REF_ORDER_ID`, `SALESREP_ID`, `USER1_ID`, `USER2_ID` (CON-5176 to CON-5192; tests: not run 17).

## Error handling

- Rows dropped, not kept anywhere: older versions of each DD_ORDER_ID; rows deleted in the source (tombstones).
- 47 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 6 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.DD_ORDER` — [model page](../../target/silver/tables/adempiere__dd_order.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__dd_order-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
