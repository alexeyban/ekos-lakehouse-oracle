---
title: "TR-436 ADEMPIERE__C_INVOICE"
order: 835
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ac0760
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-436 ADEMPIERE__C_INVOICE

How `silver_ADEMPIERE.C_INVOICE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-436 |
| Input | `bronze_idem_ADEMPIERE.C_INVOICE` (from [ADEMPIERE.C_INVOICE](../../source/data-model/c/c_invoice.md)) |
| Output | `silver_ADEMPIERE.C_INVOICE` — [model page](../../target/silver/tables/adempiere__c_invoice.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_INVOICE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 19 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISSOTRX`, `PROCESSING`, `PROCESSED`, `POSTED`, `ISAPPROVED`, `ISTRANSFERRED`, `ISPRINTED`, `ISDISCOUNTPRINTED`, `ISTAXINCLUDED`, `ISPAID`, `CREATEFROM`, `GENERATETO`, `SENDEMAIL`, `ISSELFSERVICE`, `ISPAYSCHEDULEVALID`, `ISINDISPUTE`, `ISFIXEDASSETINVOICE`, `ISOVERRIDECURRENCYRATE`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `C_INVOICE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `DOCSTATUS`, `DOCACTION`, `C_DOCTYPE_ID`, `C_DOCTYPETARGET_ID` and 41 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1829 | `silver_ADEMPIERE.C_INVOICE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CURRENCY_ID`, `C_DOCTYPETARGET_ID`, `C_DOCTYPE_ID`, `C_INVOICE_ID`, `C_PAYMENTTERM_ID`, `DATEACCT`, `DATEINVOICED`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `GRANDTOTAL`, `ISACTIVE`, `ISAPPROVED`, `ISDISCOUNTPRINTED`, `ISINDISPUTE`, `ISOVERRIDECURRENCYRATE`, `ISPAID`, `ISPAYSCHEDULEVALID`, `ISPRINTED`, `ISSELFSERVICE`, `ISSOTRX`, `ISTAXINCLUDED`, `ISTRANSFERRED`, `M_PRICELIST_ID`, `PAYMENTRULE`, `POSTED`, `PROCESSED`, `SENDEMAIL`, `TOTALLINES`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (37 columns): not run 37 |
| CON-2673 | `silver_ADEMPIERE.C_INVOICE` has one row per `C_INVOICE_ID`. | unique: not run |
| CON-280 | `ADEMPIERE__C_INVOICE`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-281 | `ADEMPIERE__C_INVOICE`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-282 | `ADEMPIERE__C_INVOICE`.`INVOICECOLLECTIONTYPE`: accepted values `C` Collection Agency, `D` Dunning, `L` Legal Procedure, `U` Uncollectable (from application code). | accepted values `C` Collection Agency, `D` Dunning, `L` Legal Procedure, `U` Uncollectable: not run |
| CON-283 | `ADEMPIERE__C_INVOICE`.`PAYMENTRULE`: accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit (from application code). | accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit: not run |

- **27 foreign key rules** of one kind, like `ADEMPIERE__C_INVOICE`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORGTRX_ID`, `AD_ORG_ID`, `AD_USER_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CAMPAIGN_ID`, `C_CASHLINE_ID`, `C_CASHPLANLINE_ID`, `C_CHARGE_ID`, `C_CONVERSIONTYPE_ID`, `C_CURRENCY_ID`, `C_DOCTYPETARGET_ID`, `C_DOCTYPE_ID`, `C_DUNNINGLEVEL_ID`, `C_ORDER_ID`, `C_PAYMENTTERM_ID`, `C_PAYMENT_ID`, `C_PROJECT_ID`, `M_PRICELIST_ID`, `M_RMA_ID`, `REF_INVOICE_ID`, `RELATEDINVOICE_ID`, `REVERSAL_ID`, `SALESREP_ID`, `USER1_ID`, `USER2_ID` (CON-4675 to CON-4701; tests: not run 27).

## Error handling

- No row is dropped by a filter.
- 65 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 4 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_INVOICE` — [model page](../../target/silver/tables/adempiere__c_invoice.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_invoice-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
