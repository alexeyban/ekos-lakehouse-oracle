---
title: "ADEMPIERE__C_PAYMENTTRANSACTION"
order: 666
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.bf0a7c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_PAYMENTTRANSACTION

|  |  |
|---|---|
| Source | [ADEMPIERE.C_PAYMENTTRANSACTION](../../../source/tables/adempiere.c_paymenttransaction.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_PAYMENTTRANSACTION` |
| Relation | `silver_ADEMPIERE.C_PAYMENTTRANSACTION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_PAYMENTTRANSACTION.sql` |
| Materialized | table |
| Key | C_PAYMENTTRANSACTION_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `A_CITY` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.A_CITY](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."a_city"` |
| `A_COUNTRY` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.A_COUNTRY](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."a_country"` |
| `A_EMAIL` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.A_EMAIL](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."a_email"` |
| `A_IDENT_DL` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.A_IDENT_DL](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."a_ident_dl"` |
| `A_IDENT_SSN` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.A_IDENT_SSN](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."a_ident_ssn"` |
| `A_NAME` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.A_NAME](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."a_name"` |
| `A_STATE` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.A_STATE](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."a_state"` |
| `A_STREET` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.A_STREET](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."a_street"` |
| `A_ZIP` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.A_ZIP](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."a_zip"` |
| `ACCOUNTNO` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.ACCOUNTNO](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."accountno"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_PAYMENTTRANSACTION.AD_CLIENT_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_PAYMENTTRANSACTION.AD_ORG_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."ad_org_id"` |
| `AD_ORGTRX_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_PAYMENTTRANSACTION.AD_ORGTRX_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."ad_orgtrx_id"` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.C_PAYMENTTRANSACTION.C_ACTIVITY_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."c_activity_id"` |
| `C_BANKACCOUNT_ID` | `bigint` |  | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | [ADEMPIERE.C_PAYMENTTRANSACTION.C_BANKACCOUNT_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."c_bankaccount_id"` |
| `C_BP_BANKACCOUNT_ID` | `bigint` |  | relationships → ADEMPIERE__C_BP_BANKACCOUNT."C_BP_BANKACCOUNT_ID" | [ADEMPIERE.C_PAYMENTTRANSACTION.C_BP_BANKACCOUNT_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."c_bp_bankaccount_id"` |
| `C_BPARTNER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_PAYMENTTRANSACTION.C_BPARTNER_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."c_bpartner_id"` |
| `C_CAMPAIGN_ID` | `bigint` |  | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.C_PAYMENTTRANSACTION.C_CAMPAIGN_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."c_campaign_id"` |
| `C_CASHBOOK_ID` | `bigint` |  | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID" | [ADEMPIERE.C_PAYMENTTRANSACTION.C_CASHBOOK_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."c_cashbook_id"` |
| `C_CHARGE_ID` | `bigint` |  | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.C_PAYMENTTRANSACTION.C_CHARGE_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."c_charge_id"` |
| `C_CONVERSIONTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | [ADEMPIERE.C_PAYMENTTRANSACTION.C_CONVERSIONTYPE_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."c_conversiontype_id"` |
| `C_CURRENCY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_PAYMENTTRANSACTION.C_CURRENCY_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."c_currency_id"` |
| `C_DOCTYPE_ID` | `bigint` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.C_DOCTYPE_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."c_doctype_id"` |
| `C_INVOICE_ID` | `bigint` |  | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.C_PAYMENTTRANSACTION.C_INVOICE_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."c_invoice_id"` |
| `C_ORDER_ID` | `bigint` |  | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.C_PAYMENTTRANSACTION.C_ORDER_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."c_order_id"` |
| `C_PAYMENT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | [ADEMPIERE.C_PAYMENTTRANSACTION.C_PAYMENT_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."c_payment_id"` |
| `C_PAYMENTBATCH_ID` | `bigint` |  | relationships → ADEMPIERE__C_PAYMENTBATCH."C_PAYMENTBATCH_ID" | [ADEMPIERE.C_PAYMENTTRANSACTION.C_PAYMENTBATCH_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."c_paymentbatch_id"` |
| `C_PAYMENTPROCESSOR_ID` | `bigint` |  | relationships → ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID" | [ADEMPIERE.C_PAYMENTTRANSACTION.C_PAYMENTPROCESSOR_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."c_paymentprocessor_id"` |
| `C_PAYMENTTRANSACTION_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_PAYMENTTRANSACTION.C_PAYMENTTRANSACTION_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."c_paymenttransaction_id"` |
| `C_PAYMENTTRANSACTION_UU` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.C_PAYMENTTRANSACTION_UU](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."c_paymenttransaction_uu"` |
| `C_POSTENDERTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__C_POSTENDERTYPE."C_POSTENDERTYPE_ID" | [ADEMPIERE.C_PAYMENTTRANSACTION.C_POSTENDERTYPE_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."c_postendertype_id"` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.C_PAYMENTTRANSACTION.C_PROJECT_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."c_project_id"` |
| `CHECKNO` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.CHECKNO](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."checkno"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_PAYMENTTRANSACTION.CREATED](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_PAYMENTTRANSACTION.CREATEDBY](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."createdby"` |
| `CREDITCARDEXPMM` | `bigint` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.CREDITCARDEXPMM](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."creditcardexpmm"` |
| `CREDITCARDEXPYY` | `bigint` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.CREDITCARDEXPYY](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."creditcardexpyy"` |
| `CREDITCARDNUMBER` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.CREDITCARDNUMBER](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."creditcardnumber"` |
| `CREDITCARDTYPE` | `varchar` |  | accepted_values ['A', 'C', 'D', 'M', 'N', 'P', 'V'] | [ADEMPIERE.C_PAYMENTTRANSACTION.CREDITCARDTYPE](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."creditcardtype"` |
| `CREDITCARDVV` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.CREDITCARDVV](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."creditcardvv"` |
| `CUSTOMERADDRESSID` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.CUSTOMERADDRESSID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."customeraddressid"` |
| `CUSTOMERPAYMENTPROFILEID` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.CUSTOMERPAYMENTPROFILEID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."customerpaymentprofileid"` |
| `CUSTOMERPROFILEID` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.CUSTOMERPROFILEID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."customerprofileid"` |
| `DATETRX` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_PAYMENTTRANSACTION.DATETRX](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."datetrx"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.DESCRIPTION](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."description"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENTTRANSACTION.ISACTIVE](../../../source/tables/adempiere.c_paymenttransaction.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISAPPROVED` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENTTRANSACTION.ISAPPROVED](../../../source/tables/adempiere.c_paymenttransaction.md) | `CASE latest."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDELAYEDCAPTURE` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENTTRANSACTION.ISDELAYEDCAPTURE](../../../source/tables/adempiere.c_paymenttransaction.md) | `CASE latest."isdelayedcapture" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISONLINE` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENTTRANSACTION.ISONLINE](../../../source/tables/adempiere.c_paymenttransaction.md) | `CASE latest."isonline" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISRECEIPT` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENTTRANSACTION.ISRECEIPT](../../../source/tables/adempiere.c_paymenttransaction.md) | `CASE latest."isreceipt" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSELFSERVICE` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENTTRANSACTION.ISSELFSERVICE](../../../source/tables/adempiere.c_paymenttransaction.md) | `CASE latest."isselfservice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISVOIDED` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENTTRANSACTION.ISVOIDED](../../../source/tables/adempiere.c_paymenttransaction.md) | `CASE latest."isvoided" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `MICR` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.MICR](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."micr"` |
| `ORIG_TRXID` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.ORIG_TRXID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."orig_trxid"` |
| `PAYAMT` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_PAYMENTTRANSACTION.PAYAMT](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."payamt"` |
| `PONUM` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.PONUM](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."ponum"` |
| `R_AUTHCODE` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.R_AUTHCODE](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."r_authcode"` |
| `R_AVSADDR` | `varchar` |  | accepted_values ['N', 'X', 'Y'] | [ADEMPIERE.C_PAYMENTTRANSACTION.R_AVSADDR](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."r_avsaddr"` |
| `R_AVSZIP` | `varchar` |  | accepted_values ['N', 'X', 'Y'] | [ADEMPIERE.C_PAYMENTTRANSACTION.R_AVSZIP](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."r_avszip"` |
| `R_CVV2MATCH` | `boolean` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.R_CVV2MATCH](../../../source/tables/adempiere.c_paymenttransaction.md) | `CASE latest."r_cvv2match" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `R_INFO` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.R_INFO](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."r_info"` |
| `R_PNREF` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.R_PNREF](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."r_pnref"` |
| `R_RESPMSG` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.R_RESPMSG](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."r_respmsg"` |
| `R_RESULT` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.R_RESULT](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."r_result"` |
| `R_VOIDMSG` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.R_VOIDMSG](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."r_voidmsg"` |
| `REF_PAYMENTTRANSACTION_ID` | `bigint` |  | relationships → ADEMPIERE__C_PAYMENTTRANSACTION."C_PAYMENTTRANSACTION_ID" | [ADEMPIERE.C_PAYMENTTRANSACTION.REF_PAYMENTTRANSACTION_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."ref_paymenttransaction_id"` |
| `ROUTINGNO` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.ROUTINGNO](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."routingno"` |
| `TAXAMT` | `decimal(38,10)` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.TAXAMT](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."taxamt"` |
| `TENDERTYPE` | `varchar` |  | not_null, accepted_values ['A', 'C', 'D', 'K', 'T', 'X'] | [ADEMPIERE.C_PAYMENTTRANSACTION.TENDERTYPE](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."tendertype"` |
| `TRXTYPE` | `varchar` |  | not_null, accepted_values ['A', 'C', 'D', 'F', 'S', 'V'] | [ADEMPIERE.C_PAYMENTTRANSACTION.TRXTYPE](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."trxtype"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_PAYMENTTRANSACTION.UPDATED](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_PAYMENTTRANSACTION.UPDATEDBY](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."updatedby"` |
| `USER1_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_PAYMENTTRANSACTION.USER1_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."user1_id"` |
| `USER2_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_PAYMENTTRANSACTION.USER2_ID](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."user2_id"` |
| `VOICEAUTHCODE` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.VOICEAUTHCODE](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."voiceauthcode"` |
| `VOIDIT` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.VOIDIT](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."voidit"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENTTRANSACTION.PROCESSED](../../../source/tables/adempiere.c_paymenttransaction.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `IBAN` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.IBAN](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."iban"` |
| `SWIFTCODE` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTRANSACTION.SWIFTCODE](../../../source/tables/adempiere.c_paymenttransaction.md) | `latest."swiftcode"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_CPAYMENTTRANSACTION | — |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_CPAYMENTTRANSACTION | — |
| `C_BANKACCOUNT_ID` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | foreign-key | foreign key CBANKACCOUNT_CPAYMENTTRANSACTI | — |
| `C_BP_BANKACCOUNT_ID` | relationships → ADEMPIERE__C_BP_BANKACCOUNT."C_BP_BANKACCOUNT_ID" | foreign-key | foreign key CBPBANKACCOUNT_CPAYMENTTRANSAC | — |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CPAYMENTTRANSACTION | — |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_CPAYMENTTRANSACTION | — |
| `C_CASHBOOK_ID` | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID" | foreign-key | foreign key CCASHBOOK_CPAYMENTTRANSACTION | — |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_CPAYMENTTRANSACTION | — |
| `C_CONVERSIONTYPE_ID` | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | foreign-key | foreign key CCONVERSIONTYPE_CPAYMENTTRANSA | — |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CPAYMENTTRANSACTION | — |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_CPAYMENTTRANSACTION | — |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_CPAYMENTTRANSACTION | — |
| `C_PAYMENT_ID` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | foreign-key | foreign key CPAYMENT_CPAYMENTTRANSACTION | — |
| `C_PAYMENTBATCH_ID` | relationships → ADEMPIERE__C_PAYMENTBATCH."C_PAYMENTBATCH_ID" | foreign-key | foreign key CPAYMENTBATCH_CPAYMENTTRANSACT | — |
| `C_PAYMENTPROCESSOR_ID` | relationships → ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID" | foreign-key | foreign key CPAYMENTPROCESSOR_CPAYMENTTRAN | — |
| `C_PAYMENTTRANSACTION_ID` | unique | primary-key | the source's primary key | — |
| `C_PAYMENTTRANSACTION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_POSTENDERTYPE_ID` | relationships → ADEMPIERE__C_POSTENDERTYPE."C_POSTENDERTYPE_ID" | foreign-key | foreign key CPOSTENDERTYPE_CPAYMENTTRANSAC | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_CPAYMENTTRANSACTION | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `CREDITCARDTYPE` | accepted_values ['A', 'C', 'D', 'M', 'N', 'P', 'V'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `DATETRX` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL | — |
| `ISDELAYEDCAPTURE` | not_null | not-null | the source column is NOT NULL | — |
| `ISONLINE` | not_null | not-null | the source column is NOT NULL | — |
| `ISRECEIPT` | not_null | not-null | the source column is NOT NULL | — |
| `ISSELFSERVICE` | not_null | not-null | the source column is NOT NULL | — |
| `ISVOIDED` | not_null | not-null | the source column is NOT NULL | — |
| `PAYAMT` | not_null | not-null | the source column is NOT NULL | — |
| `R_AVSADDR` | accepted_values ['N', 'X', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `R_AVSZIP` | accepted_values ['N', 'X', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `REF_PAYMENTTRANSACTION_ID` | relationships → ADEMPIERE__C_PAYMENTTRANSACTION."C_PAYMENTTRANSACTION_ID" | foreign-key | foreign key REFPAYMENTTRANSACTION_CPAYMENT | — |
| `TENDERTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `TENDERTYPE` | accepted_values ['A', 'C', 'D', 'K', 'T', 'X'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `TRXTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `TRXTYPE` | accepted_values ['A', 'C', 'D', 'F', 'S', 'V'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key USER1_CPAYMENTTRANSACTION | — |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key USER2_CPAYMENTTRANSACTION | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_PAYMENTTRANSACTION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_PAYMENTTRANSACTION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_PAYMENTTRANSACTION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_CITY",
    "A_COUNTRY",
    "A_EMAIL",
    "A_IDENT_DL",
    "A_IDENT_SSN",
    "A_NAME",
    "A_STATE",
    "A_STREET",
    "A_ZIP",
    "ACCOUNTNO",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_ORGTRX_ID",
    "C_ACTIVITY_ID",
    "C_BANKACCOUNT_ID",
    "C_BP_BANKACCOUNT_ID",
    "C_BPARTNER_ID",
    "C_CAMPAIGN_ID",
    "C_CASHBOOK_ID",
    "C_CHARGE_ID",
    "C_CONVERSIONTYPE_ID",
    "C_CURRENCY_ID",
    "C_DOCTYPE_ID",
    "C_INVOICE_ID",
    "C_ORDER_ID",
    "C_PAYMENT_ID",
    "C_PAYMENTBATCH_ID",
    "C_PAYMENTPROCESSOR_ID",
    "C_PAYMENTTRANSACTION_ID",
    "C_PAYMENTTRANSACTION_UU",
    "C_POSTENDERTYPE_ID",
    "C_PROJECT_ID",
    "CHECKNO",
    "CREATED",
    "CREATEDBY",
    "CREDITCARDEXPMM",
    "CREDITCARDEXPYY",
    "CREDITCARDNUMBER",
    "CREDITCARDTYPE",
    "CREDITCARDVV",
    "CUSTOMERADDRESSID",
    "CUSTOMERPAYMENTPROFILEID",
    "CUSTOMERPROFILEID",
    "DATETRX",
    "DESCRIPTION",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    case "ISDELAYEDCAPTURE" when 'Y' then true when 'N' then false end as "ISDELAYEDCAPTURE",
    case "ISONLINE" when 'Y' then true when 'N' then false end as "ISONLINE",
    case "ISRECEIPT" when 'Y' then true when 'N' then false end as "ISRECEIPT",
    case "ISSELFSERVICE" when 'Y' then true when 'N' then false end as "ISSELFSERVICE",
    case "ISVOIDED" when 'Y' then true when 'N' then false end as "ISVOIDED",
    "MICR",
    "ORIG_TRXID",
    "PAYAMT",
    "PONUM",
    "R_AUTHCODE",
    "R_AVSADDR",
    "R_AVSZIP",
    case "R_CVV2MATCH" when 'Y' then true when 'N' then false end as "R_CVV2MATCH",
    "R_INFO",
    "R_PNREF",
    "R_RESPMSG",
    "R_RESULT",
    "R_VOIDMSG",
    "REF_PAYMENTTRANSACTION_ID",
    "ROUTINGNO",
    "TAXAMT",
    "TENDERTYPE",
    "TRXTYPE",
    "UPDATED",
    "UPDATEDBY",
    "USER1_ID",
    "USER2_ID",
    "VOICEAUTHCODE",
    "VOIDIT",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "IBAN",
    "SWIFTCODE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
