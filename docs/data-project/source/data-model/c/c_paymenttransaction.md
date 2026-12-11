---
title: "C_PAYMENTTRANSACTION"
order: 125
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.feb9ac
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_PAYMENTTRANSACTION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_PaymentTransaction`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `a_city` | character varying(60) |  |  | Account City |  |  |  |
| `a_country` | character varying(40) |  |  | Account Country |  |  |  |
| `a_email` | character varying(60) |  |  | Account EMail |  |  |  |
| `a_ident_dl` | character varying(20) |  |  | Driver License |  |  |  |
| `a_ident_ssn` | character varying(20) |  |  | Social Security No |  |  |  |
| `a_name` | character varying(60) |  |  | Account Name |  |  |  |
| `a_state` | character varying(40) |  |  | Account State |  |  |  |
| `a_street` | character varying(60) |  |  | Account Street |  |  |  |
| `a_zip` | character varying(20) |  |  | Account Zip/Postal |  |  |  |
| `accountno` | character varying(20) |  |  | Account No |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `c_bankaccount_id` | numeric(10,0) |  |  | Bank Account | [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  |
| `c_bp_bankaccount_id` | numeric(10,0) |  |  | Partner Bank Account | [C_BP_BANKACCOUNT](../../../source/data-model/c/c_bp_bankaccount.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  | yes | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `c_cashbook_id` | numeric(10,0) |  |  | Cash Book | [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) |  |  |
| `c_charge_id` | numeric(10,0) |  |  | Charge | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `c_conversiontype_id` | numeric(10,0) |  |  | Currency Type | [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `c_doctype_id` | numeric(10,0) |  |  |  |  |  |  |
| `c_invoice_id` | numeric(10,0) |  |  | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `c_order_id` | numeric(10,0) |  |  | Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `c_payment_id` | numeric(10,0) |  |  | Payment | [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  |
| `c_paymentbatch_id` | numeric(10,0) |  |  | Payment Batch | [C_PAYMENTBATCH](../../../source/data-model/c/c_paymentbatch.md) |  |  |
| `c_paymentprocessor_id` | numeric(10,0) |  |  | Payment Processor | [C_PAYMENTPROCESSOR](../../../source/data-model/c/c_paymentprocessor.md) |  |  |
| `c_paymenttransaction_id` | numeric(10,0) | PK | yes | Payment Transaction |  |  |  |
| `c_paymenttransaction_uu` | character varying(36) |  |  | C_PaymentTransaction_UU |  |  |  |
| `c_postendertype_id` | numeric(10,0) |  |  | POS Tender Type | [C_POSTENDERTYPE](../../../source/data-model/c/c_postendertype.md) |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `checkno` | character varying(20) |  |  | Check No |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `creditcardexpmm` | numeric(10,0) |  |  | Exp. Month |  |  |  |
| `creditcardexpyy` | numeric(10,0) |  |  | Exp. Year |  |  |  |
| `creditcardnumber` | character varying(20) |  |  | Number |  |  |  |
| `creditcardtype` | character(1) |  |  | Credit Card |  |  |  |
| `creditcardvv` | character varying(4) |  |  | Verification Code |  |  |  |
| `customeraddressid` | character varying(60) |  |  | Customer Address ID |  |  |  |
| `customerpaymentprofileid` | character varying(60) |  |  | Customer Payment Profile ID |  |  |  |
| `customerprofileid` | character varying(60) |  |  | Customer Profile ID |  |  |  |
| `datetrx` | timestamp without time zone |  | yes | Transaction Date |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `isapproved` | character(1) |  | yes | Approved |  |  |  |
| `isdelayedcapture` | character(1) |  | yes | Delayed Capture |  |  |  |
| `isonline` | character(1) |  | yes | Online Access |  |  |  |
| `isreceipt` | character(1) |  | yes | Receipt |  |  |  |
| `isselfservice` | character(1) |  | yes | Self-Service |  |  |  |
| `isvoided` | character(1) |  | yes | Voided |  |  |  |
| `micr` | character varying(20) |  |  | Micr |  |  |  |
| `orig_trxid` | character varying(20) |  |  | Original Transaction ID |  |  |  |
| `payamt` | numeric |  | yes | Payment amount |  |  |  |
| `ponum` | character varying(60) |  |  | PO Number |  |  |  |
| `r_authcode` | character varying(20) |  |  | Authorization Code |  |  |  |
| `r_avsaddr` | character(1) |  |  | Address verified |  |  |  |
| `r_avszip` | character(1) |  |  | Zip verified |  |  |  |
| `r_cvv2match` | character(1) |  |  | CVV Match |  |  |  |
| `r_info` | character varying(2000) |  |  | Info |  |  |  |
| `r_pnref` | character varying(20) |  |  | Reference |  |  |  |
| `r_respmsg` | character varying(60) |  |  | Response Message |  |  |  |
| `r_result` | character varying(20) |  |  | Result |  |  |  |
| `r_voidmsg` | character varying(255) |  |  | Void Message |  |  |  |
| `ref_paymenttransaction_id` | numeric(10,0) |  |  | Referenced Payment Transaction | [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) |  |  |
| `routingno` | character varying(20) |  |  | Routing No |  |  |  |
| `taxamt` | numeric |  |  | Tax Amount |  |  |  |
| `tendertype` | character(1) |  | yes | Tender type |  |  |  |
| `trxtype` | character(1) |  | yes | Transaction Type |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `user1_id` | numeric(10,0) |  |  | User Element List 1 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `user2_id` | numeric(10,0) |  |  | User Element List 2 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `voiceauthcode` | character varying(20) |  |  | Voice authorization code |  |  |  |
| `voidit` | character(1) |  |  | Void It |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `iban` | character varying(40) |  |  | IBAN |  |  |  |
| `swiftcode` | character varying(20) |  |  | Swift code |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_paymenttransaction.ad_orgtrx_id → ad_org.ad_org_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | c_paymenttransaction.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | c_paymenttransaction.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_paymenttransaction.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BP_BANKACCOUNT](../../../source/data-model/c/c_bp_bankaccount.md) | c_paymenttransaction.c_bp_bankaccount_id → c_bp_bankaccount.c_bp_bankaccount_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | c_paymenttransaction.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_CASHBOOK](../../../source/data-model/c/c_cashbook.md) | c_paymenttransaction.c_cashbook_id → c_cashbook.c_cashbook_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | c_paymenttransaction.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) | c_paymenttransaction.c_conversiontype_id → c_conversiontype.c_conversiontype_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_paymenttransaction.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | c_paymenttransaction.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_paymenttransaction.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_paymenttransaction.c_order_id → c_order.c_order_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_paymenttransaction.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_PAYMENTBATCH](../../../source/data-model/c/c_paymentbatch.md) | c_paymenttransaction.c_paymentbatch_id → c_paymentbatch.c_paymentbatch_id | NO ACTION |
| [C_PAYMENTPROCESSOR](../../../source/data-model/c/c_paymentprocessor.md) | c_paymenttransaction.c_paymentprocessor_id → c_paymentprocessor.c_paymentprocessor_id | NO ACTION |
| [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) | c_paymenttransaction.ref_paymenttransaction_id → c_paymenttransaction.c_paymenttransaction_id | NO ACTION |
| [C_POSTENDERTYPE](../../../source/data-model/c/c_postendertype.md) | c_paymenttransaction.c_postendertype_id → c_postendertype.c_postendertype_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_paymenttransaction.c_project_id → c_project.c_project_id | NO ACTION |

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

## Notes

<!-- ekos:manual id="table.c_paymenttransaction.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
