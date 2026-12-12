---
title: "TR-645 ADEMPIERE__M_INOUTCONFIRM"
order: 1044
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.41e7bb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-645 ADEMPIERE__M_INOUTCONFIRM

How `silver_ADEMPIERE.M_INOUTCONFIRM` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-645 |
| Input | `bronze_idem_ADEMPIERE.M_INOUTCONFIRM` (from [ADEMPIERE.M_INOUTCONFIRM](../../source/data-model/m/m_inoutconfirm.md)) |
| Output | `silver_ADEMPIERE.M_INOUTCONFIRM` — [model page](../../target/silver/tables/adempiere__m_inoutconfirm.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_INOUTCONFIRM`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_INOUTCONFIRM_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_INOUTCONFIRM_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 6 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISAPPROVED`, `PROCESSING`, `PROCESSED`, `ISCANCELLED`, `ISINDISPUTE`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_INOUTCONFIRM_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `M_INOUT_ID`, `CONFIRMTYPE`, `DESCRIPTION`, `CREATEPACKAGE` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2036 | `silver_ADEMPIERE.M_INOUTCONFIRM`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CONFIRMTYPE`, `CREATED`, `CREATEDBY`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `ISACTIVE`, `ISAPPROVED`, `ISCANCELLED`, `ISINDISPUTE`, `M_INOUTCONFIRM_ID`, `M_INOUT_ID`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (17 columns): not run 17 |
| CON-2879 | `silver_ADEMPIERE.M_INOUTCONFIRM` has one row per `M_INOUTCONFIRM_ID`. | unique: not run |
| CON-401 | `ADEMPIERE__M_INOUTCONFIRM`.`CONFIRMTYPE`: accepted values `DS` Drop Ship Confirm, `PC` Pick/QA Confirm, `SC` Ship/Receipt Confirm, `XC` Customer Confirmation, `XV` Vendor Confirmation (from application code). | accepted values `DS` Drop Ship Confirm, `PC` Pick/QA Confirm, `SC` Ship/Receipt Confirm, `XC` Customer Confirmation, `XV` Vendor Confirmation: not run |
| CON-402 | `ADEMPIERE__M_INOUTCONFIRM`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-403 | `ADEMPIERE__M_INOUTCONFIRM`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-5604 | `ADEMPIERE__M_INOUTCONFIRM`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-5605 | `ADEMPIERE__M_INOUTCONFIRM`.`M_INOUT_ID` references ADEMPIERE__M_INOUT."M_INOUT_ID". | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID": not run |
| CON-5606 | `ADEMPIERE__M_INOUTCONFIRM`.`M_INVENTORY_ID` references ADEMPIERE__M_INVENTORY."M_INVENTORY_ID". | relationships → ADEMPIERE__M_INVENTORY."M_INVENTORY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_INOUTCONFIRM_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_INOUTCONFIRM` — [model page](../../target/silver/tables/adempiere__m_inoutconfirm.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_inoutconfirm-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
