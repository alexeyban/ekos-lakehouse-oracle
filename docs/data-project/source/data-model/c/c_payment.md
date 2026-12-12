---
title: "C_PAYMENT"
order: 119
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.02bf28
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_PAYMENT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Payment`, access level 1 - Org.

## Columns

102 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_payment_id` | Payment | numeric(10,0) | PK | yes |  | Payment identifier |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `documentno` | Document No | character varying(30) |  | yes |  | Document sequence number of the document |
| `datetrx` | Transaction Date | timestamp without time zone |  | yes |  | Transaction Date |
| `isreceipt` | Receipt | character(1) |  | yes | `Y` yes, `N` no | This is a sales transaction (receipt); default `'Y'::bpchar` |
| `c_doctype_id` | Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | yes |  | Document type or rules |
| `trxtype` | Transaction Type | character(1) |  | yes | `A` Authorization, `C` Credit (Payment), `D` Delayed Capture, [3 more](#codes) | Type of credit card transaction |
| `c_bankaccount_id` | Bank Account | numeric(10,0) | → [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  | Account at the Bank |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Identifies a Business Partner |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  | Invoice Identifier |
| `c_bp_bankaccount_id` | Partner Bank Account | numeric(10,0) | → [C_BP_BANKACCOUNT](../../../source/data-model/c/c_bp_bankaccount.md) |  |  | Bank Account of the Business Partner |
| `c_paymentbatch_id` | Payment Batch | numeric(10,0) | → [C_PAYMENTBATCH](../../../source/data-model/c/c_paymentbatch.md) |  |  | Payment batch for EFT |
| `tendertype` | Tender type | character(1) |  | yes | `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, [3 more](#codes) | Method of Payment |
| `creditcardtype` | Credit Card | character(1) |  |  | `A` Amex, `C` ATM, `D` Diners, [4 more](#codes) | Credit Card (Visa, MC, AmEx); ⚠️ may hold personal data (payment card) |
| `creditcardnumber` | Number | character varying(20) |  |  |  | Credit Card Number; ⚠️ may hold personal data (payment card) |
| `creditcardvv` | Verification Code | character varying(4) |  |  |  | Credit Card Verification code on credit card; ⚠️ may hold personal data (payment card) |
| `creditcardexpmm` | Exp. Month | numeric(10,0) |  |  |  | Expiry Month; ⚠️ may hold personal data (payment card) |
| `creditcardexpyy` | Exp. Year | numeric(10,0) |  |  |  | Expiry Year; ⚠️ may hold personal data (payment card) |
| `micr` | Micr | character varying(20) |  |  |  | Combination of routing no, account and check no |
| `routingno` | Routing No | character varying(20) |  |  |  | Bank Routing Number |
| `accountno` | Account No | character varying(20) |  |  |  | Account Number |
| `checkno` | Check No | character varying(20) |  |  |  | Check Number |
| `a_name` | Account Name | character varying(60) |  |  |  | Name on Credit Card or Account holder |
| `a_street` | Account Street | character varying(60) |  |  |  | Street address of the Credit Card or Account holder; ⚠️ may hold personal data (postal address) |
| `a_city` | Account City | character varying(60) |  |  |  | City or the Credit Card or Account Holder |
| `a_state` | Account State | character varying(40) |  |  |  | State of the Credit Card or Account holder |
| `a_zip` | Account Zip/Postal | character varying(20) |  |  |  | Zip Code of the Credit Card or Account Holder |
| `a_ident_dl` | Driver License | character varying(20) |  |  |  | Payment Identification - Driver License |
| `a_ident_ssn` | Social Security No | character varying(20) |  |  |  | Payment Identification - Social Security No; ⚠️ may hold personal data (national id) |
| `a_email` | Account EMail | character varying(60) |  |  |  | Email Address; ⚠️ may hold personal data (email) |
| `voiceauthcode` | Voice authorization code | character varying(20) |  |  |  | Voice Authorization Code from credit card company |
| `orig_trxid` | Original Transaction ID | character varying(20) |  |  |  | Original Transaction ID |
| `ponum` | PO Number | character varying(60) |  |  |  | Purchase Order Number |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes |  | The Currency for this record |
| `payamt` | Payment amount | numeric |  | yes |  | Amount being paid; default `0` |
| `discountamt` | Discount Amount | numeric |  |  |  | Calculated amount of discount; default `0` |
| `writeoffamt` | Write-off Amount | numeric |  |  |  | Amount to write-off; default `0` |
| `taxamt` | Tax Amount | numeric |  |  |  | Tax Amount for a document; default `0` |
| `isapproved` | Approved | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document requires approval; default `'N'::bpchar` |
| `r_pnref` | Reference | character varying(20) |  |  |  | Payment reference |
| `r_result` | Result | character varying(20) |  |  |  | Result of transmission |
| `r_respmsg` | Response Message | character varying(60) |  |  |  | Response message |
| `r_authcode` | Authorization Code | character varying(20) |  |  |  | Authorization Code returned |
| `r_avsaddr` | Address verified | character(1) |  |  | `N` No Match, `X` Unavailable, `Y` Match | This address has been verified |
| `r_avszip` | Zip verified | character(1) |  |  | `N` No Match, `X` Unavailable, `Y` Match | The Zip Code has been verified |
| `r_info` | Info | character varying(2000) |  |  |  | Response info |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `oprocessing` | Online Processing | character(1) |  |  |  | This payment can be processed online |
| `docstatus` | Document Status | character(2) |  | yes | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document |
| `docaction` | Document Action | character(2) |  | yes | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document |
| `isreconciled` | Reconciled | character(1) |  | yes | `Y` yes, `N` no | Payment is reconciled with bank statement; default `'N'::bpchar` |
| `isallocated` | Allocated | character(1) |  | yes | `Y` yes, `N` no | Indicates if the payment has been allocated; default `'N'::bpchar` |
| `isonline` | Online Access | character(1) |  | yes | `Y` yes, `N` no | Can be accessed online; default `'N'::bpchar` |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `posted` | Posted | character(1) |  | yes | `Y` yes, `N` no | Posting status; default `'N'::bpchar` |
| `isoverunderpayment` | Over/Under Payment | character(1) |  | yes | `Y` yes, `N` no | Over-Payment (unallocated) or Under-Payment (partial payment); default `'Y'::bpchar` |
| `overunderamt` | Over/Under Payment | numeric |  |  |  | Over-Payment (unallocated) or Under-Payment (partial payment) Amount; default `0` |
| `a_country` | Account Country | character varying(40) |  |  |  | Country |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `isselfservice` | Self-Service | character(1) |  | yes | `Y` yes, `N` no | This is a Self-Service entry or this entry can be changed via Self-Service; default `'N'::bpchar` |
| `chargeamt` | Charge amount | numeric |  |  |  | Charge Amount; default `0` |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  | Additional document charges |
| `isdelayedcapture` | Delayed Capture | character(1) |  | yes | `Y` yes, `N` no | Charge after Shipment; default `'N'::bpchar` |
| `r_authcode_dc` | Authorization Code (DC) | character varying(20) |  |  |  | Authorization Code Delayed Capture returned |
| `r_cvv2match` | CVV Match | character(1) |  |  | `Y` yes, `N` no | Credit Card Verification Code Match |
| `r_pnref_dc` | Reference (DC) | character varying(20) |  |  |  | Payment Reference Delayed Capture |
| `swipe` | Swipe | character varying(80) |  |  |  | Track 1 and 2 of the Credit Card |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) |  |  |  | Performing or initiating organization |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | User defined list element #1 |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  |  | User defined list element #2 |
| `c_conversiontype_id` | Currency Type | numeric(10,0) | → [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) |  |  | Currency Conversion Rate Type |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `dateacct` | Account Date | timestamp without time zone |  | yes |  | Accounting Date |
| `c_order_id` | Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) |  |  | Order |
| `isprepayment` | Prepayment | character(1) |  | yes | `Y` yes, `N` no | The Payment/Receipt is a Prepayment; default `'N'::bpchar` |
| `ref_payment_id` | Referenced Payment | numeric(10,0) | → [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  | Referenced Payment |
| `reversal_id` | Reversal ID | numeric(10,0) | → [C_PAYMENT](../../../source/data-model/c/c_payment.md) (code) |  |  | ID of document reversal |
| `c_cashbook_id` | Cash Book | numeric(10,0) | → [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) |  |  | Cash Book for recording petty cash transactions |
| `processedon` | Processed On | numeric |  |  |  | The date+time (expressed in decimal format) when the document has been processed |
| `c_payment_uu` | C_Payment_UU | character varying(36) |  |  |  | C_Payment_UU; default `NULL::character varying` |
| `c_postendertype_id` | POS Tender Type | numeric(10,0) | → [C_POSTENDERTYPE](../../../source/data-model/c/c_postendertype.md) |  |  | POS Tender Type; default `NULL::numeric` |
| `c_paymentprocessor_id` | Payment Processor | numeric(10,0) | → [C_PAYMENTPROCESSOR](../../../source/data-model/c/c_paymentprocessor.md) |  |  | Payment processor for electronic payments; default `NULL::numeric` |
| `customerpaymentprofileid` | Customer Payment Profile ID | character varying(60) |  |  |  | Customer Payment Profile ID; default `NULL::character varying` |
| `customerprofileid` | Customer Profile ID | character varying(60) |  |  |  | Customer Profile ID; default `NULL::character varying` |
| `customeraddressid` | Customer Address ID | character varying(60) |  |  |  | Customer Address ID; ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `isvoided` | Voided | character(1) |  | yes | `Y` yes, `N` no | Voided; default `'N'::bpchar` |
| `r_voidmsg` | Void Message | character varying(255) |  |  |  | Void Message; default `NULL::character varying` |
| `c_depositbatch_id` | Deposit Batch | numeric(10,0) | → [C_DEPOSITBATCH](../../../source/data-model/c/c_depositbatch.md) |  |  | Deposit Batch; default `NULL::numeric` |
| `iban` | IBAN | character varying(40) |  |  |  | International Bank Account Number; ⚠️ may hold personal data (bank account); default `NULL::character varying` |
| `swiftcode` | Swift code | character varying(20) |  |  |  | Swift Code or BIC; default `NULL::character varying` |
| `currencyrate` | Rate | numeric |  |  |  | Currency Conversion Rate |
| `convertedamt` | Converted Amount | numeric |  |  |  | Converted Amount |
| `isoverridecurrencyrate` | Override Currency Conversion Rate | character(1) |  | yes | `Y` yes, `N` no | Override Currency Conversion Rate; default `'N'::bpchar` |
| `c_banktransfer_id` | Bank Transfer | numeric(10,0) | → [C_BANKTRANSFER](../../../source/data-model/c/c_banktransfer.md) |  |  | Bank Transfer; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `c_payment.c_payment_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_payment.c_payment_isallocated_check` | `isallocated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_payment.c_payment_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_payment.c_payment_isonline_check` | `isonline = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_payment.c_payment_isoverridecurrencyrate_check` | `isoverridecurrencyrate = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_payment.c_payment_isreceipt_check` | `isreceipt = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_payment.c_payment_isreconciled_check` | `isreconciled = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_payment.c_payment_isvoided_check` | `isvoided = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_payment.c_payment_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_payment.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | c_payment.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | c_payment.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_BANKTRANSFER](../../../source/data-model/c/c_banktransfer.md) | c_payment.c_banktransfer_id → c_banktransfer.c_banktransfer_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_payment.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BP_BANKACCOUNT](../../../source/data-model/c/c_bp_bankaccount.md) | c_payment.c_bp_bankaccount_id → c_bp_bankaccount.c_bp_bankaccount_id | SET NULL |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | c_payment.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) | c_payment.c_cashbook_id → c_cashbook.c_cashbook_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | c_payment.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) | c_payment.c_conversiontype_id → c_conversiontype.c_conversiontype_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_payment.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_DEPOSITBATCH](../../../source/data-model/c/c_depositbatch.md) | c_payment.c_depositbatch_id → c_depositbatch.c_depositbatch_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | c_payment.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | c_payment.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_payment.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_payment.c_order_id → c_order.c_order_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_payment.ref_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_PAYMENTBATCH](../../../source/data-model/c/c_paymentbatch.md) | c_payment.c_paymentbatch_id → c_paymentbatch.c_paymentbatch_id | NO ACTION |
| [C_PAYMENTPROCESSOR](../../../source/data-model/c/c_paymentprocessor.md) | c_payment.c_paymentprocessor_id → c_paymentprocessor.c_paymentprocessor_id | NO ACTION |
| [C_POSTENDERTYPE](../../../source/data-model/c/c_postendertype.md) | c_payment.c_postendertype_id → c_postendertype.c_postendertype_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_payment.c_project_id → c_project.c_project_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [B_BUYERFUNDS](../../../source/data-model/b/b_buyerfunds.md) | b_buyerfunds.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [B_SELLERFUNDS](../../../source/data-model/b/b_sellerfunds.md) | b_sellerfunds.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_ALLOCATIONLINE](../../../source/data-model/c/c_allocationline.md) | c_allocationline.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_BANKSTATEMENTLINE](../../../source/data-model/c/c_bankstatementline.md) | c_bankstatementline.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_CASHLINE](../../../source/data-model/c/c_cashline.md) | c_cashline.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_DEPOSITBATCHLINE](../../../source/data-model/c/c_depositbatchline.md) | c_depositbatchline.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_DUNNINGRUNLINE](../../../source/data-model/c/c_dunningrunline.md) | c_dunningrunline.c_payment_id → c_payment.c_payment_id | SET NULL |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_payment.ref_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_PAYMENTALLOCATE](../../../source/data-model/c/c_paymentallocate.md) | c_paymentallocate.c_payment_id → c_payment.c_payment_id | CASCADE |
| [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) | c_paymenttransaction.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_PAYSELECTIONCHECK](../../../source/data-model/c/c_payselectioncheck.md) | c_payselectioncheck.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_POSPAYMENT](../../../source/data-model/c/c_pospayment.md) | c_pospayment.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_RECURRING](../../../source/data-model/c/c_recurring.md) | c_recurring.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_RECURRING_RUN](../../../source/data-model/c/c_recurring_run.md) | c_recurring_run.c_payment_id → c_payment.c_payment_id | NO ACTION |
| `I_BANKSTATEMENT` | i_bankstatement.c_payment_id → c_payment.c_payment_id | SET NULL |
| `I_PAYMENT` | i_payment.c_payment_id → c_payment.c_payment_id | SET NULL |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [R_REQUESTACTION](../../../source/data-model/r/r_requestaction.md) | r_requestaction.c_payment_id → c_payment.c_payment_id | NO ACTION |

```mermaid
erDiagram
  AD_ORG ||--o{ C_PAYMENT : ""
  C_ACTIVITY ||--o{ C_PAYMENT : ""
  C_BANKACCOUNT ||--o{ C_PAYMENT : ""
  C_BANKTRANSFER ||--o{ C_PAYMENT : ""
  C_BPARTNER ||--o{ C_PAYMENT : ""
  C_BP_BANKACCOUNT ||--o{ C_PAYMENT : ""
  C_CAMPAIGN ||--o{ C_PAYMENT : ""
  C_CASHBOOK ||--o{ C_PAYMENT : ""
  C_CHARGE ||--o{ C_PAYMENT : ""
  C_CONVERSIONTYPE ||--o{ C_PAYMENT : ""
  C_CURRENCY ||--o{ C_PAYMENT : ""
  C_DEPOSITBATCH ||--o{ C_PAYMENT : ""
  C_DOCTYPE ||--o{ C_PAYMENT : ""
  C_ELEMENTVALUE ||--o{ C_PAYMENT : ""
  C_INVOICE ||--o{ C_PAYMENT : ""
  C_ORDER ||--o{ C_PAYMENT : ""
  C_PAYMENT ||--o{ B_BUYERFUNDS : ""
  C_PAYMENT ||--o{ B_SELLERFUNDS : ""
  C_PAYMENT ||--o{ C_ALLOCATIONLINE : ""
  C_PAYMENT ||--o{ C_BANKSTATEMENTLINE : ""
  C_PAYMENT ||--o{ C_CASHLINE : ""
  C_PAYMENT ||--o{ C_DEPOSITBATCHLINE : ""
  C_PAYMENT ||--o{ C_DUNNINGRUNLINE : ""
  C_PAYMENT ||--o{ C_INVOICE : ""
  C_PAYMENT ||--o{ C_ORDER : ""
  C_PAYMENT ||--o{ C_PAYMENT : ""
  C_PAYMENT ||--o{ C_PAYMENTALLOCATE : ""
  C_PAYMENT ||--o{ C_PAYMENTTRANSACTION : ""
  C_PAYMENT ||--o{ C_PAYSELECTIONCHECK : ""
  C_PAYMENT ||--o{ C_POSPAYMENT : ""
  C_PAYMENTBATCH ||--o{ C_PAYMENT : ""
  C_PAYMENTPROCESSOR ||--o{ C_PAYMENT : ""
```

8 more neighbour(s) not drawn.

## Codes

The values the application's code names for 7 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `CREDITCARDTYPE` | `A` | Amex |
| `CREDITCARDTYPE` | `C` | ATM |
| `CREDITCARDTYPE` | `D` | Diners |
| `CREDITCARDTYPE` | `M` | MasterCard |
| `CREDITCARDTYPE` | `N` | Discover |
| `CREDITCARDTYPE` | `P` | Purchase Card |
| `CREDITCARDTYPE` | `V` | Visa |
| `DOCACTION` | `--` | &lt;None&gt; |
| `DOCACTION` | `AP` | Approve |
| `DOCACTION` | `CL` | Close |
| `DOCACTION` | `CO` | Complete |
| `DOCACTION` | `IN` | Invalidate |
| `DOCACTION` | `PO` | Post |
| `DOCACTION` | `PR` | Prepare |
| `DOCACTION` | `RA` | Reverse - Accrual |
| `DOCACTION` | `RC` | Reverse - Correct |
| `DOCACTION` | `RE` | Re-activate |
| `DOCACTION` | `RJ` | Reject |
| `DOCACTION` | `VO` | Void |
| `DOCACTION` | `WC` | Wait Complete |
| `DOCACTION` | `XL` | Unlock |
| `DOCSTATUS` | `??` | Unknown |
| `DOCSTATUS` | `AP` | Approved |
| `DOCSTATUS` | `CL` | Closed |
| `DOCSTATUS` | `CO` | Completed |
| `DOCSTATUS` | `DR` | Drafted |
| `DOCSTATUS` | `IN` | Invalid |
| `DOCSTATUS` | `IP` | In Progress |
| `DOCSTATUS` | `NA` | Not Approved |
| `DOCSTATUS` | `RE` | Reversed |
| `DOCSTATUS` | `VO` | Voided |
| `DOCSTATUS` | `WC` | Waiting Confirmation |
| `DOCSTATUS` | `WP` | Waiting Payment |
| `R_AVSADDR` | `N` | No Match |
| `R_AVSADDR` | `X` | Unavailable |
| `R_AVSADDR` | `Y` | Match |
| `R_AVSZIP` | `N` | No Match |
| `R_AVSZIP` | `X` | Unavailable |
| `R_AVSZIP` | `Y` | Match |
| `TENDERTYPE` | `A` | Direct Deposit |
| `TENDERTYPE` | `C` | Credit Card |
| `TENDERTYPE` | `D` | Direct Debit |
| `TENDERTYPE` | `K` | Check |
| `TENDERTYPE` | `T` | Account |
| `TENDERTYPE` | `X` | Cash |
| `TRXTYPE` | `A` | Authorization |
| `TRXTYPE` | `C` | Credit (Payment) |
| `TRXTYPE` | `D` | Delayed Capture |
| `TRXTYPE` | `F` | Voice Authorization |
| `TRXTYPE` | `S` | Sales |
| `TRXTYPE` | `V` | Void |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.ui` | read |
| routine | `c_dunning_line_v` | read |
| routine | `c_dunning_line_vt` | read |
| routine | `c_payment_v` | read |
| routine | `c_payselection_check_v` | read |
| routine | `c_payselection_check_vt` | read |
| routine | [currencyConvertPayment](../../../source/logic/currencyconvertpayment.md) | read |
| routine | [migr_fix_payment_cashline](../../../source/logic/migr_fix_payment_cashline.md) | read |
| routine | [paymentAllocated](../../../source/logic/paymentallocated.md) | read |
| routine | [paymentAvailable](../../../source/logic/paymentavailable.md) | read |
| routine | `rv_payment` | read |
| routine | `rv_unposted` | read |
| routine | `rv_unprocessed` | read |

## Schema history

179 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2025-04-21T11:45 | iD13 | `add_column` | C_Employee_ID | IDEMPIERE-5598 |
| 2025-04-21T11:45 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2025-04-21T11:45 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2025-04-21T11:45 | iD13 | `add_column` | C_Employee_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-04-05T03:00 | iD10 | `add_column` | C_BankTransfer_ID | IDEMPIERE-5088 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.C_BPartner_ID.nullable` | unexplained |
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |
| `model_column_missing` | `columns.C_Employee_ID` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_payment.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
