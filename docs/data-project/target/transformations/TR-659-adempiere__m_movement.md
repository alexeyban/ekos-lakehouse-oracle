---
title: "TR-659 ADEMPIERE__M_MOVEMENT"
order: 1058
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.99b160
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-659 ADEMPIERE__M_MOVEMENT

How `silver_ADEMPIERE.M_MOVEMENT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-659 |
| Input | `bronze_idem_ADEMPIERE.M_MOVEMENT` (from [ADEMPIERE.M_MOVEMENT](../../source/data-model/m/m_movement.md)) |
| Output | `silver_ADEMPIERE.M_MOVEMENT` — [model page](../../target/silver/tables/adempiere__m_movement.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_MOVEMENT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 6 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `POSTED`, `PROCESSED`, `PROCESSING`, `ISINTRANSIT`, `ISAPPROVED`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `M_MOVEMENT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATEDBY`, `UPDATED`, `DOCUMENTNO`, `DESCRIPTION`, `MOVEMENTDATE`, `AD_ORGTRX_ID`, `C_PROJECT_ID` and 29 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2050 | `silver_ADEMPIERE.M_MOVEMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_DOCTYPE_ID`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `ISACTIVE`, `ISAPPROVED`, `ISINTRANSIT`, `MOVEMENTDATE`, `M_MOVEMENT_ID`, `POSTED`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (17 columns): not run 17 |
| CON-2893 | `silver_ADEMPIERE.M_MOVEMENT` has one row per `M_MOVEMENT_ID`. | unique: not run |
| CON-408 | `ADEMPIERE__M_MOVEMENT`.`DELIVERYRULE`: accepted values `A` Availability, `F` Force, `L` Complete Line, `M` Manual, `O` Complete Order, `R` After Payment (from application code). | accepted values `A` Availability, `F` Force, `L` Complete Line, `M` Manual, `O` Complete Order, `R` After Payment: not run |
| CON-409 | `ADEMPIERE__M_MOVEMENT`.`DELIVERYVIARULE`: accepted values `D` Delivery, `P` Pickup, `S` Shipper (from application code). | accepted values `D` Delivery, `P` Pickup, `S` Shipper: not run |
| CON-410 | `ADEMPIERE__M_MOVEMENT`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-411 | `ADEMPIERE__M_MOVEMENT`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-412 | `ADEMPIERE__M_MOVEMENT`.`FREIGHTCOSTRULE`: accepted values `C` Calculated, `F` Fix price, `I` Freight included, `L` Line, `U` Customer Account (from application code). | accepted values `C` Calculated, `F` Fix price, `I` Freight included, `L` Line, `U` Customer Account: not run |
| CON-413 | `ADEMPIERE__M_MOVEMENT`.`PRIORITYRULE`: accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor (from application code). | accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor: not run |

- **18 foreign key rules** of one kind, like `ADEMPIERE__M_MOVEMENT`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORGTRX_ID`, `AD_ORG_ID`, `AD_USER_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CAMPAIGN_ID`, `C_CHARGE_ID`, `C_DOCTYPE_ID`, `C_PROJECT_ID`, `DD_ORDER_ID`, `M_SHIPPER_ID`, `M_WAREHOUSETO_ID`, `M_WAREHOUSE_ID`, `REVERSAL_ID`, `SALESREP_ID`, `USER1_ID`, `USER2_ID` (CON-5678 to CON-5695; tests: not run 18).

## Error handling

- No row is dropped by a filter.
- 36 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 6 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_MOVEMENT` — [model page](../../target/silver/tables/adempiere__m_movement.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_movement-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
