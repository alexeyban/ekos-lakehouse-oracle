---
title: "C_PAYMENTTRANSACTION"
order: 125
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.9bef32
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_PAYMENTTRANSACTION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_PaymentTransaction`, access level 1 - Org.

## Columns

79 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `a_city` | Account City | character varying(60) |  |  |  | City or the Credit Card or Account Holder; default `NULL::character varying` |
| `a_country` | Account Country | character varying(40) |  |  |  | Country; default `NULL::character varying` |
| `a_email` | Account EMail | character varying(60) |  |  |  | Email Address; ⚠️ may hold personal data (email); default `NULL::character varying` |
| `a_ident_dl` | Driver License | character varying(20) |  |  |  | Payment Identification - Driver License; default `NULL::character varying` |
| `a_ident_ssn` | Social Security No | character varying(20) |  |  |  | Payment Identification - Social Security No; ⚠️ may hold personal data (national id); default `NULL::character varying` |
| `a_name` | Account Name | character varying(60) |  |  |  | Name on Credit Card or Account holder; default `NULL::character varying` |
| `a_state` | Account State | character varying(40) |  |  |  | State of the Credit Card or Account holder; default `NULL::character varying` |
| `a_street` | Account Street | character varying(60) |  |  |  | Street address of the Credit Card or Account holder; ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `a_zip` | Account Zip/Postal | character varying(20) |  |  |  | Zip Code of the Credit Card or Account Holder; default `NULL::character varying` |
| `accountno` | Account No | character varying(20) |  |  |  | Account Number; default `NULL::character varying` |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) |  |  | Performing or initiating organization; default `NULL::numeric` |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity; default `NULL::numeric` |
| `c_bankaccount_id` | Bank Account | numeric(10,0) | → [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  | Account at the Bank; default `NULL::numeric` |
| `c_bp_bankaccount_id` | Partner Bank Account | numeric(10,0) | → [C_BP_BANKACCOUNT](../../../source/data-model/c/c_bp_bankaccount.md) |  |  | Bank Account of the Business Partner; default `NULL::numeric` |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | yes |  | Identifies a Business Partner |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign; default `NULL::numeric` |
| `c_cashbook_id` | Cash Book | numeric(10,0) | → [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) |  |  | Cash Book for recording petty cash transactions; default `NULL::numeric` |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  | Additional document charges; default `NULL::numeric` |
| `c_conversiontype_id` | Currency Type | numeric(10,0) | → [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) |  |  | Currency Conversion Rate Type; default `NULL::numeric` |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes |  | The Currency for this record |
| `c_doctype_id` |  | numeric(10,0) |  |  |  |  |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  | Invoice Identifier; default `NULL::numeric` |
| `c_order_id` | Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) |  |  | Order; default `NULL::numeric` |
| `c_payment_id` | Payment | numeric(10,0) | → [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  | Payment identifier; default `NULL::numeric` |
| `c_paymentbatch_id` | Payment Batch | numeric(10,0) | → [C_PAYMENTBATCH](../../../source/data-model/c/c_paymentbatch.md) |  |  | Payment batch for EFT; default `NULL::numeric` |
| `c_paymentprocessor_id` | Payment Processor | numeric(10,0) | → [C_PAYMENTPROCESSOR](../../../source/data-model/c/c_paymentprocessor.md) |  |  | Payment processor for electronic payments; default `NULL::numeric` |
| `c_paymenttransaction_id` | Payment Transaction | numeric(10,0) | PK | yes |  | Payment Transaction |
| `c_paymenttransaction_uu` | C_PaymentTransaction_UU | character varying(36) |  |  |  | C_PaymentTransaction_UU; default `NULL::character varying` |
| `c_postendertype_id` | POS Tender Type | numeric(10,0) | → [C_POSTENDERTYPE](../../../source/data-model/c/c_postendertype.md) |  |  | POS Tender Type; default `NULL::numeric` |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project; default `NULL::numeric` |
| `checkno` | Check No | character varying(20) |  |  |  | Check Number; default `NULL::character varying` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `creditcardexpmm` | Exp. Month | numeric(10,0) |  |  |  | Expiry Month; ⚠️ may hold personal data (payment card); default `1` |
| `creditcardexpyy` | Exp. Year | numeric(10,0) |  |  |  | Expiry Year; ⚠️ may hold personal data (payment card); default `3` |
| `creditcardnumber` | Number | character varying(20) |  |  |  | Credit Card Number; ⚠️ may hold personal data (payment card); default `NULL::character varying` |
| `creditcardtype` | Credit Card | character(1) |  |  | `A` Amex, `C` ATM, `D` Diners, [4 more](#codes) | Credit Card (Visa, MC, AmEx); ⚠️ may hold personal data (payment card); default `'M'::bpchar` |
| `creditcardvv` | Verification Code | character varying(4) |  |  |  | Credit Card Verification code on credit card; ⚠️ may hold personal data (payment card); default `NULL::character varying` |
| `customeraddressid` | Customer Address ID | character varying(60) |  |  |  | Customer Address ID; ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `customerpaymentprofileid` | Customer Payment Profile ID | character varying(60) |  |  |  | Customer Payment Profile ID; default `NULL::character varying` |
| `customerprofileid` | Customer Profile ID | character varying(60) |  |  |  | Customer Profile ID; default `NULL::character varying` |
| `datetrx` | Transaction Date | timestamp without time zone |  | yes |  | Transaction Date |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `isapproved` | Approved | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document requires approval; default `'N'::bpchar` |
| `isdelayedcapture` | Delayed Capture | character(1) |  | yes | `Y` yes, `N` no | Charge after Shipment |
| `isonline` | Online Access | character(1) |  | yes | `Y` yes, `N` no | Can be accessed online |
| `isreceipt` | Receipt | character(1) |  | yes | `Y` yes, `N` no | This is a sales transaction (receipt) |
| `isselfservice` | Self-Service | character(1) |  | yes | `Y` yes, `N` no | This is a Self-Service entry or this entry can be changed via Self-Service |
| `isvoided` | Voided | character(1) |  | yes | `Y` yes, `N` no | Voided; default `'N'::bpchar` |
| `micr` | Micr | character varying(20) |  |  |  | Combination of routing no, account and check no; default `NULL::character varying` |
| `orig_trxid` | Original Transaction ID | character varying(20) |  |  |  | Original Transaction ID; default `NULL::character varying` |
| `payamt` | Payment amount | numeric |  | yes |  | Amount being paid; default `0` |
| `ponum` | PO Number | character varying(60) |  |  |  | Purchase Order Number; default `NULL::character varying` |
| `r_authcode` | Authorization Code | character varying(20) |  |  |  | Authorization Code returned; default `NULL::character varying` |
| `r_avsaddr` | Address verified | character(1) |  |  | `N` No Match, `X` Unavailable, `Y` Match | This address has been verified; default `NULL::bpchar` |
| `r_avszip` | Zip verified | character(1) |  |  | `N` No Match, `X` Unavailable, `Y` Match | The Zip Code has been verified; default `NULL::bpchar` |
| `r_cvv2match` | CVV Match | character(1) |  |  | `Y` yes, `N` no | Credit Card Verification Code Match; default `NULL::bpchar` |
| `r_info` | Info | character varying(2000) |  |  |  | Response info; default `NULL::character varying` |
| `r_pnref` | Reference | character varying(20) |  |  |  | Payment reference; default `NULL::character varying` |
| `r_respmsg` | Response Message | character varying(60) |  |  |  | Response message; default `NULL::character varying` |
| `r_result` | Result | character varying(20) |  |  |  | Result of transmission; default `NULL::character varying` |
| `r_voidmsg` | Void Message | character varying(255) |  |  |  | Void Message; default `NULL::character varying` |
| `ref_paymenttransaction_id` | Referenced Payment Transaction | numeric(10,0) | → [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) |  |  | Referenced Payment Transaction; default `NULL::numeric` |
| `routingno` | Routing No | character varying(20) |  |  |  | Bank Routing Number; default `NULL::character varying` |
| `taxamt` | Tax Amount | numeric |  |  |  | Tax Amount for a document |
| `tendertype` | Tender type | character(1) |  | yes | `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, [3 more](#codes) | Method of Payment; default `'K'::bpchar` |
| `trxtype` | Transaction Type | character(1) |  | yes | `A` Authorization, `C` Credit (Payment), `D` Delayed Capture, [3 more](#codes) | Type of credit card transaction; default `'S'::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | User defined list element #1; default `NULL::numeric` |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  |  | User defined list element #2; default `NULL::numeric` |
| `voiceauthcode` | Voice authorization code | character varying(20) |  |  |  | Voice Authorization Code from credit card company; default `NULL::character varying` |
| `voidit` | Void It | character(1) |  |  |  | Void It; default `NULL::bpchar` |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `iban` | IBAN | character varying(40) |  |  |  | International Bank Account Number; ⚠️ may hold personal data (bank account); default `NULL::character varying` |
| `swiftcode` | Swift code | character varying(20) |  |  |  | Swift Code or BIC; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_paymenttransaction.c_paymenttransaction_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymenttransaction.c_paymenttransaction_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymenttransaction.c_paymenttransaction_isdelayedcapture_check` | `isdelayedcapture = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymenttransaction.c_paymenttransaction_isonline_check` | `isonline = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymenttransaction.c_paymenttransaction_isreceipt_check` | `isreceipt = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymenttransaction.c_paymenttransaction_isselfservice_check` | `isselfservice = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymenttransaction.c_paymenttransaction_isvoided_check` | `isvoided = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymenttransaction.c_paymenttransaction_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymenttransaction.c_paymenttransaction_r_cvv2match_check` | `r_cvv2match = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 19 rows).

| table | columns |
|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_paymenttransaction.ad_orgtrx_id → ad_org.ad_org_id |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | c_paymenttransaction.c_activity_id → c_activity.c_activity_id |
| [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | c_paymenttransaction.c_bankaccount_id → c_bankaccount.c_bankaccount_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_paymenttransaction.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_BP_BANKACCOUNT](../../../source/data-model/c/c_bp_bankaccount.md) | c_paymenttransaction.c_bp_bankaccount_id → c_bp_bankaccount.c_bp_bankaccount_id |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | c_paymenttransaction.c_campaign_id → c_campaign.c_campaign_id |
| [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) | c_paymenttransaction.c_cashbook_id → c_cashbook.c_cashbook_id |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | c_paymenttransaction.c_charge_id → c_charge.c_charge_id |
| [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) | c_paymenttransaction.c_conversiontype_id → c_conversiontype.c_conversiontype_id |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_paymenttransaction.c_currency_id → c_currency.c_currency_id |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | c_paymenttransaction.user1_id → c_elementvalue.c_elementvalue_id |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_paymenttransaction.c_invoice_id → c_invoice.c_invoice_id |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_paymenttransaction.c_order_id → c_order.c_order_id |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_paymenttransaction.c_payment_id → c_payment.c_payment_id |
| [C_PAYMENTBATCH](../../../source/data-model/c/c_paymentbatch.md) | c_paymenttransaction.c_paymentbatch_id → c_paymentbatch.c_paymentbatch_id |
| [C_PAYMENTPROCESSOR](../../../source/data-model/c/c_paymentprocessor.md) | c_paymenttransaction.c_paymentprocessor_id → c_paymentprocessor.c_paymentprocessor_id |
| [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) | c_paymenttransaction.ref_paymenttransaction_id → c_paymenttransaction.c_paymenttransaction_id |
| [C_POSTENDERTYPE](../../../source/data-model/c/c_postendertype.md) | c_paymenttransaction.c_postendertype_id → c_postendertype.c_postendertype_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_paymenttransaction.c_project_id → c_project.c_project_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) | c_paymenttransaction.ref_paymenttransaction_id → c_paymenttransaction.c_paymenttransaction_id | NO ACTION |

```mermaid
erDiagram
  AD_ORG ||--o{ C_PAYMENTTRANSACTION : ""
  C_ACTIVITY ||--o{ C_PAYMENTTRANSACTION : ""
  C_BANKACCOUNT ||--o{ C_PAYMENTTRANSACTION : ""
  C_BPARTNER ||--o{ C_PAYMENTTRANSACTION : ""
  C_BP_BANKACCOUNT ||--o{ C_PAYMENTTRANSACTION : ""
  C_CAMPAIGN ||--o{ C_PAYMENTTRANSACTION : ""
  C_CASHBOOK ||--o{ C_PAYMENTTRANSACTION : ""
  C_CHARGE ||--o{ C_PAYMENTTRANSACTION : ""
  C_CONVERSIONTYPE ||--o{ C_PAYMENTTRANSACTION : ""
  C_CURRENCY ||--o{ C_PAYMENTTRANSACTION : ""
  C_ELEMENTVALUE ||--o{ C_PAYMENTTRANSACTION : ""
  C_INVOICE ||--o{ C_PAYMENTTRANSACTION : ""
  C_ORDER ||--o{ C_PAYMENTTRANSACTION : ""
  C_PAYMENT ||--o{ C_PAYMENTTRANSACTION : ""
  C_PAYMENTBATCH ||--o{ C_PAYMENTTRANSACTION : ""
  C_PAYMENTPROCESSOR ||--o{ C_PAYMENTTRANSACTION : ""
  C_PAYMENTTRANSACTION ||--o{ C_PAYMENTTRANSACTION : ""
  C_POSTENDERTYPE ||--o{ C_PAYMENTTRANSACTION : ""
  C_PROJECT ||--o{ C_PAYMENTTRANSACTION : ""
```

## Codes

The values the application's code names for 5 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `CREDITCARDTYPE` | `A` | Amex |
| `CREDITCARDTYPE` | `C` | ATM |
| `CREDITCARDTYPE` | `D` | Diners |
| `CREDITCARDTYPE` | `M` | MasterCard |
| `CREDITCARDTYPE` | `N` | Discover |
| `CREDITCARDTYPE` | `P` | Purchase Card |
| `CREDITCARDTYPE` | `V` | Visa |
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

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

161 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CUSTOMERPAYMENTPROFILEID | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_EMAIL | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_17_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_IDENT_DL | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_paymenttransaction.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
