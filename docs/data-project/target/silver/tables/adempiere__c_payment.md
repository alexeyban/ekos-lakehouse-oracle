---
title: "ADEMPIERE__C_PAYMENT"
order: 660
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.0f833c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_PAYMENT

The Payment Line

|  |  |
|---|---|
| Source | [ADEMPIERE.C_PAYMENT](../../../source/tables/adempiere.c_payment.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_PAYMENT` |
| Relation | `silver_ADEMPIERE.C_PAYMENT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_PAYMENT.sql` |
| Materialized | table |
| Key | C_PAYMENT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_PAYMENT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_PAYMENT.C_PAYMENT_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."c_payment_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_PAYMENT.AD_CLIENT_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_PAYMENT.AD_ORG_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENT.ISACTIVE](../../../source/tables/adempiere.c_payment.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_PAYMENT.CREATED](../../../source/tables/adempiere.c_payment.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_PAYMENT.CREATEDBY](../../../source/tables/adempiere.c_payment.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_PAYMENT.UPDATED](../../../source/tables/adempiere.c_payment.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_PAYMENT.UPDATEDBY](../../../source/tables/adempiere.c_payment.md) | `bronze."updatedby"` |
| `DOCUMENTNO` | `varchar` |  | not_null | [ADEMPIERE.C_PAYMENT.DOCUMENTNO](../../../source/tables/adempiere.c_payment.md) | `bronze."documentno"` |
| `DATETRX` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_PAYMENT.DATETRX](../../../source/tables/adempiere.c_payment.md) | `bronze."datetrx"` |
| `ISRECEIPT` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENT.ISRECEIPT](../../../source/tables/adempiere.c_payment.md) | `CASE bronze."isreceipt" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_DOCTYPE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.C_PAYMENT.C_DOCTYPE_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."c_doctype_id"` |
| `TRXTYPE` | `varchar` | S=Sales | not_null, accepted_values ['A', 'C', 'D', 'F', 'S', 'V'] | [ADEMPIERE.C_PAYMENT.TRXTYPE](../../../source/tables/adempiere.c_payment.md) | `bronze."trxtype"` |
| `C_BANKACCOUNT_ID` | `bigint` |  | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | [ADEMPIERE.C_PAYMENT.C_BANKACCOUNT_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."c_bankaccount_id"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_PAYMENT.C_BPARTNER_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."c_bpartner_id"` |
| `C_INVOICE_ID` | `bigint` |  | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.C_PAYMENT.C_INVOICE_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."c_invoice_id"` |
| `C_BP_BANKACCOUNT_ID` | `bigint` |  | relationships → ADEMPIERE__C_BP_BANKACCOUNT."C_BP_BANKACCOUNT_ID" | [ADEMPIERE.C_PAYMENT.C_BP_BANKACCOUNT_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."c_bp_bankaccount_id"` |
| `C_PAYMENTBATCH_ID` | `bigint` |  | relationships → ADEMPIERE__C_PAYMENTBATCH."C_PAYMENTBATCH_ID" | [ADEMPIERE.C_PAYMENT.C_PAYMENTBATCH_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."c_paymentbatch_id"` |
| `TENDERTYPE` | `varchar` |  | not_null, accepted_values ['A', 'C', 'D', 'K', 'T', 'X'] | [ADEMPIERE.C_PAYMENT.TENDERTYPE](../../../source/tables/adempiere.c_payment.md) | `bronze."tendertype"` |
| `CREDITCARDTYPE` | `varchar` |  | accepted_values ['A', 'C', 'D', 'M', 'N', 'P', 'V'] | [ADEMPIERE.C_PAYMENT.CREDITCARDTYPE](../../../source/tables/adempiere.c_payment.md) | `bronze."creditcardtype"` |
| `CREDITCARDNUMBER` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.CREDITCARDNUMBER](../../../source/tables/adempiere.c_payment.md) | `bronze."creditcardnumber"` |
| `CREDITCARDVV` | `varchar` | Verification Value |  | [ADEMPIERE.C_PAYMENT.CREDITCARDVV](../../../source/tables/adempiere.c_payment.md) | `bronze."creditcardvv"` |
| `CREDITCARDEXPMM` | `bigint` |  |  | [ADEMPIERE.C_PAYMENT.CREDITCARDEXPMM](../../../source/tables/adempiere.c_payment.md) | `bronze."creditcardexpmm"` |
| `CREDITCARDEXPYY` | `bigint` |  |  | [ADEMPIERE.C_PAYMENT.CREDITCARDEXPYY](../../../source/tables/adempiere.c_payment.md) | `bronze."creditcardexpyy"` |
| `MICR` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.MICR](../../../source/tables/adempiere.c_payment.md) | `bronze."micr"` |
| `ROUTINGNO` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.ROUTINGNO](../../../source/tables/adempiere.c_payment.md) | `bronze."routingno"` |
| `ACCOUNTNO` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.ACCOUNTNO](../../../source/tables/adempiere.c_payment.md) | `bronze."accountno"` |
| `CHECKNO` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.CHECKNO](../../../source/tables/adempiere.c_payment.md) | `bronze."checkno"` |
| `A_NAME` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.A_NAME](../../../source/tables/adempiere.c_payment.md) | `bronze."a_name"` |
| `A_STREET` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.A_STREET](../../../source/tables/adempiere.c_payment.md) | `bronze."a_street"` |
| `A_CITY` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.A_CITY](../../../source/tables/adempiere.c_payment.md) | `bronze."a_city"` |
| `A_STATE` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.A_STATE](../../../source/tables/adempiere.c_payment.md) | `bronze."a_state"` |
| `A_ZIP` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.A_ZIP](../../../source/tables/adempiere.c_payment.md) | `bronze."a_zip"` |
| `A_IDENT_DL` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.A_IDENT_DL](../../../source/tables/adempiere.c_payment.md) | `bronze."a_ident_dl"` |
| `A_IDENT_SSN` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.A_IDENT_SSN](../../../source/tables/adempiere.c_payment.md) | `bronze."a_ident_ssn"` |
| `A_EMAIL` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.A_EMAIL](../../../source/tables/adempiere.c_payment.md) | `bronze."a_email"` |
| `VOICEAUTHCODE` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.VOICEAUTHCODE](../../../source/tables/adempiere.c_payment.md) | `bronze."voiceauthcode"` |
| `ORIG_TRXID` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.ORIG_TRXID](../../../source/tables/adempiere.c_payment.md) | `bronze."orig_trxid"` |
| `PONUM` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.PONUM](../../../source/tables/adempiere.c_payment.md) | `bronze."ponum"` |
| `C_CURRENCY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_PAYMENT.C_CURRENCY_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."c_currency_id"` |
| `PAYAMT` | `decimal(38,1)` |  | not_null | [ADEMPIERE.C_PAYMENT.PAYAMT](../../../source/tables/adempiere.c_payment.md) | `bronze."payamt"` |
| `DISCOUNTAMT` | `decimal(38,1)` | Copied into Allocation |  | [ADEMPIERE.C_PAYMENT.DISCOUNTAMT](../../../source/tables/adempiere.c_payment.md) | `bronze."discountamt"` |
| `WRITEOFFAMT` | `decimal(38,1)` |  |  | [ADEMPIERE.C_PAYMENT.WRITEOFFAMT](../../../source/tables/adempiere.c_payment.md) | `bronze."writeoffamt"` |
| `TAXAMT` | `decimal(38,0)` | Only used for CreditCard Trx |  | [ADEMPIERE.C_PAYMENT.TAXAMT](../../../source/tables/adempiere.c_payment.md) | `bronze."taxamt"` |
| `ISAPPROVED` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENT.ISAPPROVED](../../../source/tables/adempiere.c_payment.md) | `CASE bronze."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `R_PNREF` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.R_PNREF](../../../source/tables/adempiere.c_payment.md) | `bronze."r_pnref"` |
| `R_RESULT` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.R_RESULT](../../../source/tables/adempiere.c_payment.md) | `bronze."r_result"` |
| `R_RESPMSG` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.R_RESPMSG](../../../source/tables/adempiere.c_payment.md) | `bronze."r_respmsg"` |
| `R_AUTHCODE` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.R_AUTHCODE](../../../source/tables/adempiere.c_payment.md) | `bronze."r_authcode"` |
| `R_AVSADDR` | `varchar` |  | accepted_values ['N', 'X', 'Y'] | [ADEMPIERE.C_PAYMENT.R_AVSADDR](../../../source/tables/adempiere.c_payment.md) | `bronze."r_avsaddr"` |
| `R_AVSZIP` | `varchar` |  | accepted_values ['N', 'X', 'Y'] | [ADEMPIERE.C_PAYMENT.R_AVSZIP](../../../source/tables/adempiere.c_payment.md) | `bronze."r_avszip"` |
| `R_INFO` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.R_INFO](../../../source/tables/adempiere.c_payment.md) | `bronze."r_info"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.C_PAYMENT.PROCESSING](../../../source/tables/adempiere.c_payment.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `OPROCESSING` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.OPROCESSING](../../../source/tables/adempiere.c_payment.md) | `bronze."oprocessing"` |
| `DOCSTATUS` | `varchar` |  | not_null, accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] | [ADEMPIERE.C_PAYMENT.DOCSTATUS](../../../source/tables/adempiere.c_payment.md) | `bronze."docstatus"` |
| `DOCACTION` | `varchar` |  | not_null, accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] | [ADEMPIERE.C_PAYMENT.DOCACTION](../../../source/tables/adempiere.c_payment.md) | `bronze."docaction"` |
| `ISRECONCILED` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENT.ISRECONCILED](../../../source/tables/adempiere.c_payment.md) | `CASE bronze."isreconciled" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISALLOCATED` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENT.ISALLOCATED](../../../source/tables/adempiere.c_payment.md) | `CASE bronze."isallocated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISONLINE` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENT.ISONLINE](../../../source/tables/adempiere.c_payment.md) | `CASE bronze."isonline" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENT.PROCESSED](../../../source/tables/adempiere.c_payment.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTED` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENT.POSTED](../../../source/tables/adempiere.c_payment.md) | `CASE bronze."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISOVERUNDERPAYMENT` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENT.ISOVERUNDERPAYMENT](../../../source/tables/adempiere.c_payment.md) | `CASE bronze."isoverunderpayment" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `OVERUNDERAMT` | `decimal(38,0)` |  |  | [ADEMPIERE.C_PAYMENT.OVERUNDERAMT](../../../source/tables/adempiere.c_payment.md) | `bronze."overunderamt"` |
| `A_COUNTRY` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.A_COUNTRY](../../../source/tables/adempiere.c_payment.md) | `bronze."a_country"` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.C_PAYMENT.C_PROJECT_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."c_project_id"` |
| `ISSELFSERVICE` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENT.ISSELFSERVICE](../../../source/tables/adempiere.c_payment.md) | `CASE bronze."isselfservice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CHARGEAMT` | `decimal(38,0)` |  |  | [ADEMPIERE.C_PAYMENT.CHARGEAMT](../../../source/tables/adempiere.c_payment.md) | `bronze."chargeamt"` |
| `C_CHARGE_ID` | `bigint` |  | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.C_PAYMENT.C_CHARGE_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."c_charge_id"` |
| `ISDELAYEDCAPTURE` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENT.ISDELAYEDCAPTURE](../../../source/tables/adempiere.c_payment.md) | `CASE bronze."isdelayedcapture" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `R_AUTHCODE_DC` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.R_AUTHCODE_DC](../../../source/tables/adempiere.c_payment.md) | `bronze."r_authcode_dc"` |
| `R_CVV2MATCH` | `boolean` |  |  | [ADEMPIERE.C_PAYMENT.R_CVV2MATCH](../../../source/tables/adempiere.c_payment.md) | `CASE bronze."r_cvv2match" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `R_PNREF_DC` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.R_PNREF_DC](../../../source/tables/adempiere.c_payment.md) | `bronze."r_pnref_dc"` |
| `SWIPE` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.SWIPE](../../../source/tables/adempiere.c_payment.md) | `bronze."swipe"` |
| `AD_ORGTRX_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_PAYMENT.AD_ORGTRX_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."ad_orgtrx_id"` |
| `C_CAMPAIGN_ID` | `bigint` |  | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.C_PAYMENT.C_CAMPAIGN_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."c_campaign_id"` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.C_PAYMENT.C_ACTIVITY_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."c_activity_id"` |
| `USER1_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_PAYMENT.USER1_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."user1_id"` |
| `USER2_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_PAYMENT.USER2_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."user2_id"` |
| `C_CONVERSIONTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | [ADEMPIERE.C_PAYMENT.C_CONVERSIONTYPE_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."c_conversiontype_id"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.DESCRIPTION](../../../source/tables/adempiere.c_payment.md) | `bronze."description"` |
| `DATEACCT` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_PAYMENT.DATEACCT](../../../source/tables/adempiere.c_payment.md) | `bronze."dateacct"` |
| `C_ORDER_ID` | `bigint` |  | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.C_PAYMENT.C_ORDER_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."c_order_id"` |
| `ISPREPAYMENT` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENT.ISPREPAYMENT](../../../source/tables/adempiere.c_payment.md) | `CASE bronze."isprepayment" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `REF_PAYMENT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | [ADEMPIERE.C_PAYMENT.REF_PAYMENT_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."ref_payment_id"` |
| `REVERSAL_ID` | `bigint` |  | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | [ADEMPIERE.C_PAYMENT.REVERSAL_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."reversal_id"` |
| `C_CASHBOOK_ID` | `bigint` |  | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID" | [ADEMPIERE.C_PAYMENT.C_CASHBOOK_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."c_cashbook_id"` |
| `PROCESSEDON` | `decimal(38,0)` |  |  | [ADEMPIERE.C_PAYMENT.PROCESSEDON](../../../source/tables/adempiere.c_payment.md) | `bronze."processedon"` |
| `C_PAYMENT_UU` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.C_PAYMENT_UU](../../../source/tables/adempiere.c_payment.md) | `bronze."c_payment_uu"` |
| `C_POSTENDERTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__C_POSTENDERTYPE."C_POSTENDERTYPE_ID" | [ADEMPIERE.C_PAYMENT.C_POSTENDERTYPE_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."c_postendertype_id"` |
| `C_PAYMENTPROCESSOR_ID` | `bigint` |  | relationships → ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID" | [ADEMPIERE.C_PAYMENT.C_PAYMENTPROCESSOR_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."c_paymentprocessor_id"` |
| `CUSTOMERPAYMENTPROFILEID` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.CUSTOMERPAYMENTPROFILEID](../../../source/tables/adempiere.c_payment.md) | `bronze."customerpaymentprofileid"` |
| `CUSTOMERPROFILEID` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.CUSTOMERPROFILEID](../../../source/tables/adempiere.c_payment.md) | `bronze."customerprofileid"` |
| `CUSTOMERADDRESSID` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.CUSTOMERADDRESSID](../../../source/tables/adempiere.c_payment.md) | `bronze."customeraddressid"` |
| `ISVOIDED` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENT.ISVOIDED](../../../source/tables/adempiere.c_payment.md) | `CASE bronze."isvoided" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `R_VOIDMSG` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.R_VOIDMSG](../../../source/tables/adempiere.c_payment.md) | `bronze."r_voidmsg"` |
| `C_DEPOSITBATCH_ID` | `bigint` |  | relationships → ADEMPIERE__C_DEPOSITBATCH."C_DEPOSITBATCH_ID" | [ADEMPIERE.C_PAYMENT.C_DEPOSITBATCH_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."c_depositbatch_id"` |
| `IBAN` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.IBAN](../../../source/tables/adempiere.c_payment.md) | `bronze."iban"` |
| `SWIFTCODE` | `varchar` |  |  | [ADEMPIERE.C_PAYMENT.SWIFTCODE](../../../source/tables/adempiere.c_payment.md) | `bronze."swiftcode"` |
| `CURRENCYRATE` | `decimal(38,10)` |  |  | [ADEMPIERE.C_PAYMENT.CURRENCYRATE](../../../source/tables/adempiere.c_payment.md) | `bronze."currencyrate"` |
| `CONVERTEDAMT` | `decimal(38,10)` |  |  | [ADEMPIERE.C_PAYMENT.CONVERTEDAMT](../../../source/tables/adempiere.c_payment.md) | `bronze."convertedamt"` |
| `ISOVERRIDECURRENCYRATE` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENT.ISOVERRIDECURRENCYRATE](../../../source/tables/adempiere.c_payment.md) | `CASE bronze."isoverridecurrencyrate" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_BANKTRANSFER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BANKTRANSFER."C_BANKTRANSFER_ID" | [ADEMPIERE.C_PAYMENT.C_BANKTRANSFER_ID](../../../source/tables/adempiere.c_payment.md) | `bronze."c_banktransfer_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_PAYMENT_ID` | unique | primary-key | the source's primary key | — |
| `C_PAYMENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CPAYMENT | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL | — |
| `DATETRX` | not_null | not-null | the source column is NOT NULL | — |
| `ISRECEIPT` | not_null | not-null | the source column is NOT NULL | — |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_CPAYMENT | — |
| `TRXTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `TRXTYPE` | accepted_values ['A', 'C', 'D', 'F', 'S', 'V'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `C_BANKACCOUNT_ID` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | foreign-key | foreign key CBANKACCOUNT_CPAYMENT | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CPAYMENT | — |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_CPAYMENT | — |
| `C_BP_BANKACCOUNT_ID` | relationships → ADEMPIERE__C_BP_BANKACCOUNT."C_BP_BANKACCOUNT_ID" | foreign-key | foreign key CBPBANKACCT_CPAYMENT | — |
| `C_PAYMENTBATCH_ID` | relationships → ADEMPIERE__C_PAYMENTBATCH."C_PAYMENTBATCH_ID" | foreign-key | foreign key CPAYMENTBATCH_CPAYMENT | — |
| `TENDERTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `TENDERTYPE` | accepted_values ['A', 'C', 'D', 'K', 'T', 'X'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `CREDITCARDTYPE` | accepted_values ['A', 'C', 'D', 'M', 'N', 'P', 'V'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CPAYMENT | — |
| `PAYAMT` | not_null | not-null | the source column is NOT NULL | — |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL | — |
| `R_AVSADDR` | accepted_values ['N', 'X', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `R_AVSZIP` | accepted_values ['N', 'X', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL | — |
| `DOCSTATUS` | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL | — |
| `DOCACTION` | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISRECONCILED` | not_null | not-null | the source column is NOT NULL | — |
| `ISALLOCATED` | not_null | not-null | the source column is NOT NULL | — |
| `ISONLINE` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `POSTED` | not_null | not-null | the source column is NOT NULL | — |
| `ISOVERUNDERPAYMENT` | not_null | not-null | the source column is NOT NULL | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_CPAYMENT | — |
| `ISSELFSERVICE` | not_null | not-null | the source column is NOT NULL | — |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_CPAYMENT | — |
| `ISDELAYEDCAPTURE` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_CPAYMENT | — |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_CPAYMENT | — |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_CPAYMENT | — |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEUSER1_CPAYMENT | — |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEUSER2_CPAYMENT | — |
| `C_CONVERSIONTYPE_ID` | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | foreign-key | foreign key CCONVERSIONTYPE_CPAYMENT | — |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL | — |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_CPAYMENT | — |
| `ISPREPAYMENT` | not_null | not-null | the source column is NOT NULL | — |
| `REF_PAYMENT_ID` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | foreign-key | foreign key REFPAYMENT_CPAYMENT | — |
| `REVERSAL_ID` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | foreign-key | foreign key REVERSAL_CPAYMENT | — |
| `C_CASHBOOK_ID` | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID" | foreign-key | foreign key C_PAYMENT__C_CASHBO_C_CASHBOOK | — |
| `C_POSTENDERTYPE_ID` | relationships → ADEMPIERE__C_POSTENDERTYPE."C_POSTENDERTYPE_ID" | foreign-key | foreign key CPOSTENDERTYPE_CPAYMENT | — |
| `C_PAYMENTPROCESSOR_ID` | relationships → ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID" | foreign-key | foreign key CPAYMENTPROCESSOR_CPAYMENT | — |
| `ISVOIDED` | not_null | not-null | the source column is NOT NULL | — |
| `C_DEPOSITBATCH_ID` | relationships → ADEMPIERE__C_DEPOSITBATCH."C_DEPOSITBATCH_ID" | foreign-key | foreign key CDEPOSITBATCH_CPAYMENT | — |
| `ISOVERRIDECURRENCYRATE` | not_null | not-null | the source column is NOT NULL | — |
| `C_BANKTRANSFER_ID` | relationships → ADEMPIERE__C_BANKTRANSFER."C_BANKTRANSFER_ID" | foreign-key | foreign key CBANKTRANSFER_CPAYMENT | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_PAYMENT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_PAYMENT') }}
)

select
    "C_PAYMENT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DOCUMENTNO",
    "DATETRX",
    case "ISRECEIPT" when 'Y' then true when 'N' then false end as "ISRECEIPT",
    "C_DOCTYPE_ID",
    "TRXTYPE",
    "C_BANKACCOUNT_ID",
    "C_BPARTNER_ID",
    "C_INVOICE_ID",
    "C_BP_BANKACCOUNT_ID",
    "C_PAYMENTBATCH_ID",
    "TENDERTYPE",
    "CREDITCARDTYPE",
    "CREDITCARDNUMBER",
    "CREDITCARDVV",
    "CREDITCARDEXPMM",
    "CREDITCARDEXPYY",
    "MICR",
    "ROUTINGNO",
    "ACCOUNTNO",
    "CHECKNO",
    "A_NAME",
    "A_STREET",
    "A_CITY",
    "A_STATE",
    "A_ZIP",
    "A_IDENT_DL",
    "A_IDENT_SSN",
    "A_EMAIL",
    "VOICEAUTHCODE",
    "ORIG_TRXID",
    "PONUM",
    "C_CURRENCY_ID",
    "PAYAMT",
    "DISCOUNTAMT",
    "WRITEOFFAMT",
    "TAXAMT",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    "R_PNREF",
    "R_RESULT",
    "R_RESPMSG",
    "R_AUTHCODE",
    "R_AVSADDR",
    "R_AVSZIP",
    "R_INFO",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "OPROCESSING",
    "DOCSTATUS",
    "DOCACTION",
    case "ISRECONCILED" when 'Y' then true when 'N' then false end as "ISRECONCILED",
    case "ISALLOCATED" when 'Y' then true when 'N' then false end as "ISALLOCATED",
    case "ISONLINE" when 'Y' then true when 'N' then false end as "ISONLINE",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    case "ISOVERUNDERPAYMENT" when 'Y' then true when 'N' then false end as "ISOVERUNDERPAYMENT",
    "OVERUNDERAMT",
    "A_COUNTRY",
    "C_PROJECT_ID",
    case "ISSELFSERVICE" when 'Y' then true when 'N' then false end as "ISSELFSERVICE",
    "CHARGEAMT",
    "C_CHARGE_ID",
    case "ISDELAYEDCAPTURE" when 'Y' then true when 'N' then false end as "ISDELAYEDCAPTURE",
    "R_AUTHCODE_DC",
    case "R_CVV2MATCH" when 'Y' then true when 'N' then false end as "R_CVV2MATCH",
    "R_PNREF_DC",
    "SWIPE",
    "AD_ORGTRX_ID",
    "C_CAMPAIGN_ID",
    "C_ACTIVITY_ID",
    "USER1_ID",
    "USER2_ID",
    "C_CONVERSIONTYPE_ID",
    "DESCRIPTION",
    "DATEACCT",
    "C_ORDER_ID",
    case "ISPREPAYMENT" when 'Y' then true when 'N' then false end as "ISPREPAYMENT",
    "REF_PAYMENT_ID",
    "REVERSAL_ID",
    "C_CASHBOOK_ID",
    "PROCESSEDON",
    "C_PAYMENT_UU",
    "C_POSTENDERTYPE_ID",
    "C_PAYMENTPROCESSOR_ID",
    "CUSTOMERPAYMENTPROFILEID",
    "CUSTOMERPROFILEID",
    "CUSTOMERADDRESSID",
    case "ISVOIDED" when 'Y' then true when 'N' then false end as "ISVOIDED",
    "R_VOIDMSG",
    "C_DEPOSITBATCH_ID",
    "IBAN",
    "SWIFTCODE",
    "CURRENCYRATE",
    "CONVERTEDAMT",
    case "ISOVERRIDECURRENCYRATE" when 'Y' then true when 'N' then false end as "ISOVERRIDECURRENCYRATE",
    "C_BANKTRANSFER_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
