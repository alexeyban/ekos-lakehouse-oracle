---
title: "C_PAYMENT"
order: 119
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9dfad7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_PAYMENT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Payment`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_payment_id` | numeric(10,0) | PK | yes | Payment |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `documentno` | character varying(30) |  | yes | Document No |  |  |  |
| `datetrx` | timestamp without time zone |  | yes | Transaction Date |  |  |  |
| `isreceipt` | character(1) |  | yes | Receipt |  |  |  |
| `c_doctype_id` | numeric(10,0) |  | yes | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `trxtype` | character(1) |  | yes | Transaction Type |  |  |  |
| `c_bankaccount_id` | numeric(10,0) |  |  | Bank Account | [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_invoice_id` | numeric(10,0) |  |  | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `c_bp_bankaccount_id` | numeric(10,0) |  |  | Partner Bank Account | [C_BP_BANKACCOUNT](../../../source/data-model/c/c_bp_bankaccount.md) |  |  |
| `c_paymentbatch_id` | numeric(10,0) |  |  | Payment Batch | [C_PAYMENTBATCH](../../../source/data-model/c/c_paymentbatch.md) |  |  |
| `tendertype` | character(1) |  | yes | Tender type |  |  |  |
| `creditcardtype` | character(1) |  |  | Credit Card |  |  |  |
| `creditcardnumber` | character varying(20) |  |  | Number |  |  |  |
| `creditcardvv` | character varying(4) |  |  | Verification Code |  |  |  |
| `creditcardexpmm` | numeric(10,0) |  |  | Exp. Month |  |  |  |
| `creditcardexpyy` | numeric(10,0) |  |  | Exp. Year |  |  |  |
| `micr` | character varying(20) |  |  | Micr |  |  |  |
| `routingno` | character varying(20) |  |  | Routing No |  |  |  |
| `accountno` | character varying(20) |  |  | Account No |  |  |  |
| `checkno` | character varying(20) |  |  | Check No |  |  |  |
| `a_name` | character varying(60) |  |  | Account Name |  |  |  |
| `a_street` | character varying(60) |  |  | Account Street |  |  |  |
| `a_city` | character varying(60) |  |  | Account City |  |  |  |
| `a_state` | character varying(40) |  |  | Account State |  |  |  |
| `a_zip` | character varying(20) |  |  | Account Zip/Postal |  |  |  |
| `a_ident_dl` | character varying(20) |  |  | Driver License |  |  |  |
| `a_ident_ssn` | character varying(20) |  |  | Social Security No |  |  |  |
| `a_email` | character varying(60) |  |  | Account EMail |  |  |  |
| `voiceauthcode` | character varying(20) |  |  | Voice authorization code |  |  |  |
| `orig_trxid` | character varying(20) |  |  | Original Transaction ID |  |  |  |
| `ponum` | character varying(60) |  |  | PO Number |  |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `payamt` | numeric |  | yes | Payment amount |  |  |  |
| `discountamt` | numeric |  |  | Discount Amount |  |  |  |
| `writeoffamt` | numeric |  |  | Write-off Amount |  |  |  |
| `taxamt` | numeric |  |  | Tax Amount |  |  |  |
| `isapproved` | character(1) |  | yes | Approved |  |  |  |
| `r_pnref` | character varying(20) |  |  | Reference |  |  |  |
| `r_result` | character varying(20) |  |  | Result |  |  |  |
| `r_respmsg` | character varying(60) |  |  | Response Message |  |  |  |
| `r_authcode` | character varying(20) |  |  | Authorization Code |  |  |  |
| `r_avsaddr` | character(1) |  |  | Address verified |  |  |  |
| `r_avszip` | character(1) |  |  | Zip verified |  |  |  |
| `r_info` | character varying(2000) |  |  | Info |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `oprocessing` | character(1) |  |  | Online Processing |  |  |  |
| `docstatus` | character(2) |  | yes | Document Status |  |  |  |
| `docaction` | character(2) |  | yes | Document Action |  |  |  |
| `isreconciled` | character(1) |  | yes | Reconciled |  |  |  |
| `isallocated` | character(1) |  | yes | Allocated |  |  |  |
| `isonline` | character(1) |  | yes | Online Access |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `posted` | character(1) |  | yes | Posted |  |  |  |
| `isoverunderpayment` | character(1) |  | yes | Over/Under Payment |  |  |  |
| `overunderamt` | numeric |  |  | Over/Under Payment |  |  |  |
| `a_country` | character varying(40) |  |  | Account Country |  |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `isselfservice` | character(1) |  | yes | Self-Service |  |  |  |
| `chargeamt` | numeric |  |  | Charge amount |  |  |  |
| `c_charge_id` | numeric(10,0) |  |  | Charge | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `isdelayedcapture` | character(1) |  | yes | Delayed Capture |  |  |  |
| `r_authcode_dc` | character varying(20) |  |  | Authorization Code (DC) |  |  |  |
| `r_cvv2match` | character(1) |  |  | CVV Match |  |  |  |
| `r_pnref_dc` | character varying(20) |  |  | Reference (DC) |  |  |  |
| `swipe` | character varying(80) |  |  | Swipe |  |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `user1_id` | numeric(10,0) |  |  | User Element List 1 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `user2_id` | numeric(10,0) |  |  | User Element List 2 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `c_conversiontype_id` | numeric(10,0) |  |  | Currency Type | [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `dateacct` | timestamp without time zone |  | yes | Account Date |  |  |  |
| `c_order_id` | numeric(10,0) |  |  | Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `isprepayment` | character(1) |  | yes | Prepayment |  |  |  |
| `ref_payment_id` | numeric(10,0) |  |  | Referenced Payment | [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  |
| `reversal_id` | numeric(10,0) |  |  | Reversal ID | [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  |
| `c_cashbook_id` | numeric(10,0) |  |  | Cash Book | [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) |  |  |
| `processedon` | numeric |  |  | Processed On |  |  |  |
| `c_payment_uu` | character varying(36) |  |  | C_Payment_UU |  |  |  |
| `c_postendertype_id` | numeric(10,0) |  |  | POS Tender Type | [C_POSTENDERTYPE](../../../source/data-model/c/c_postendertype.md) |  |  |
| `c_paymentprocessor_id` | numeric(10,0) |  |  | Payment Processor | [C_PAYMENTPROCESSOR](../../../source/data-model/c/c_paymentprocessor.md) |  |  |
| `customerpaymentprofileid` | character varying(60) |  |  | Customer Payment Profile ID |  |  |  |
| `customerprofileid` | character varying(60) |  |  | Customer Profile ID |  |  |  |
| `customeraddressid` | character varying(60) |  |  | Customer Address ID |  |  |  |
| `isvoided` | character(1) |  | yes | Voided |  |  |  |
| `r_voidmsg` | character varying(255) |  |  | Void Message |  |  |  |
| `c_depositbatch_id` | numeric(10,0) |  |  | Deposit Batch | [C_DEPOSITBATCH](../../../source/data-model/c/c_depositbatch.md) |  |  |
| `iban` | character varying(40) |  |  | IBAN |  |  |  |
| `swiftcode` | character varying(20) |  |  | Swift code |  |  |  |
| `currencyrate` | numeric |  |  | Rate |  |  |  |
| `convertedamt` | numeric |  |  | Converted Amount |  |  |  |
| `isoverridecurrencyrate` | character(1) |  | yes | Override Currency Conversion Rate |  |  |  |
| `c_banktransfer_id` | numeric(10,0) |  |  | Bank Transfer | [C_BANKTRANSFER](../../../source/data-model/c/c_banktransfer.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui` | read |  |  |
| routine | `c_dunning_line_v` | read |  |  |
| routine | `c_dunning_line_vt` | read |  |  |
| routine | `c_payment_v` | read |  |  |
| routine | `c_payselection_check_v` | read |  |  |
| routine | `c_payselection_check_vt` | read |  |  |
| routine | [currencyConvertPayment](../../../source/logic/currencyconvertpayment.md) | read |  |  |
| routine | [migr_fix_payment_cashline](../../../source/logic/migr_fix_payment_cashline.md) | read |  |  |
| routine | [paymentAllocated](../../../source/logic/paymentallocated.md) | read |  |  |
| routine | [paymentAvailable](../../../source/logic/paymentavailable.md) | read |  |  |
| routine | `rv_payment` | read |  |  |
| routine | `rv_unposted` | read |  |  |
| routine | `rv_unprocessed` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.c_payment.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
