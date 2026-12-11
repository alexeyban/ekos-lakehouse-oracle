---
title: "ADEMPIERE.C_BPARTNER"
order: 469
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f03a9a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_BPARTNER

<!-- ekos:manual id="source-adempiere.c_bpartner" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_BPARTNER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(120 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `NAME2` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 12 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 13 | `ISSUMMARY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `C_BP_GROUP_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_BP_GROUP.C_BP_GROUP_ID](../../source/tables/adempiere.c_bp_group.md) |  |  |  |
| 15 | `ISONETIME` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `ISPROSPECT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 17 | `ISVENDOR` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `ISCUSTOMER` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 19 | `ISEMPLOYEE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 20 | `ISSALESREP` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 21 | `REFERENCENO` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  | Own Custoner or Vendor Number at the Business Partner |
| 22 | `DUNS` | `VARCHAR2(11 CHAR)` | null | yes |  |  |  |  |  |
| 23 | `URL` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 24 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | null |  |  | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 25 | `TAXID` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 26 | `ISTAXEXEMPT` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 27 | `C_INVOICESCHEDULE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_INVOICESCHEDULE.C_INVOICESCHEDULE_ID](../../source/tables/adempiere.c_invoiceschedule.md) |  |  |  |
| 28 | `RATING` | `CHAR(1)` | null |  |  |  |  |  | Payment, Delivery Performance, Strategic Partner |
| 29 | `SALESVOLUME` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 30 | `NUMBEREMPLOYEES` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 31 | `NAICS` | `VARCHAR2(6 CHAR)` | null | yes |  |  |  |  |  |
| 32 | `FIRSTSALE` | `DATE` | null |  |  |  |  |  |  |
| 33 | `ACQUSITIONCOST` | `NUMBER` | null | yes |  |  |  |  |  |
| 34 | `POTENTIALLIFETIMEVALUE` | `NUMBER` | null | yes |  |  |  |  |  |
| 35 | `ACTUALLIFETIMEVALUE` | `NUMBER` | null | yes |  |  |  |  |  |
| 36 | `SHAREOFCUSTOMER` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 37 | `PAYMENTRULE` | `CHAR(1)` | null |  |  |  |  |  | Check, BACS, Letter of Credit |
| 38 | `SO_CREDITLIMIT` | `NUMBER` | null | yes |  |  |  |  |  |
| 39 | `SO_CREDITUSED` | `NUMBER` | null | yes |  |  |  |  |  |
| 40 | `C_PAYMENTTERM_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_PAYMENTTERM.C_PAYMENTTERM_ID](../../source/tables/adempiere.c_paymentterm.md) |  |  |  |
| 41 | `M_PRICELIST_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PRICELIST.M_PRICELIST_ID](../../source/tables/adempiere.m_pricelist.md) |  |  |  |
| 42 | `M_DISCOUNTSCHEMA_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_DISCOUNTSCHEMA.M_DISCOUNTSCHEMA_ID](../../source/tables/adempiere.m_discountschema.md) |  |  |  |
| 43 | `C_DUNNING_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_DUNNING.C_DUNNING_ID](../../source/tables/adempiere.c_dunning.md) |  |  |  |
| 44 | `ISDISCOUNTPRINTED` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 45 | `SO_DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 46 | `POREFERENCE` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 47 | `PAYMENTRULEPO` | `CHAR(1)` | null |  |  |  |  |  |  |
| 48 | `PO_PRICELIST_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PRICELIST.M_PRICELIST_ID](../../source/tables/adempiere.m_pricelist.md) |  |  |  |
| 49 | `PO_DISCOUNTSCHEMA_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_DISCOUNTSCHEMA.M_DISCOUNTSCHEMA_ID](../../source/tables/adempiere.m_discountschema.md) |  |  |  |
| 50 | `PO_PAYMENTTERM_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_PAYMENTTERM.C_PAYMENTTERM_ID](../../source/tables/adempiere.c_paymentterm.md) |  |  |  |
| 51 | `DOCUMENTCOPIES` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 52 | `C_GREETING_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_GREETING.C_GREETING_ID](../../source/tables/adempiere.c_greeting.md) |  |  |  |
| 53 | `INVOICERULE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 54 | `DELIVERYRULE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 55 | `FREIGHTCOSTRULE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 56 | `DELIVERYVIARULE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 57 | `SALESREP_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 58 | `SENDEMAIL` | `CHAR(1)` | NOT NULL | yes |  |  |  | email |  |
| 59 | `BPARTNER_PARENT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 60 | `INVOICE_PRINTFORMAT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_PRINTFORMAT.AD_PRINTFORMAT_ID](../../source/tables/adempiere.ad_printformat.md) |  |  |  |
| 61 | `SOCREDITSTATUS` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 62 | `SHELFLIFEMINPCT` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 63 | `AD_ORGBP_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 64 | `FLATDISCOUNT` | `NUMBER` | null |  |  |  |  |  |  |
| 65 | `TOTALOPENBALANCE` | `NUMBER` | null |  |  |  |  |  |  |
| 66 | `DUNNINGGRACE` | `DATE` | null |  |  |  |  |  |  |
| 67 | `C_TAXGROUP_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_TAXGROUP.C_TAXGROUP_ID](../../source/tables/adempiere.c_taxgroup.md) |  |  |  |
| 68 | `LOGO_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_IMAGE.AD_IMAGE_ID](../../source/tables/adempiere.ad_image.md) |  |  |  |
| 69 | `ISPOTAXEXEMPT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 70 | `ISMANUFACTURER` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 71 | `C_BPARTNER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 72 | `CUSTOMERPROFILEID` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 73 | `DEFAULT1099BOX_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_1099BOX.C_1099BOX_ID](../../source/tables/adempiere.c_1099box.md) |  |  |  |
| 74 | `IS1099VENDOR` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_CBPARTNER |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CBPARTNER |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORGBP_ID → AD_ORG_ID | ADORG_CBPARTNERORG |
| → references | [ADEMPIERE.AD_PRINTFORMAT](../../source/tables/adempiere.ad_printformat.md) | INVOICE_PRINTFORMAT_ID → AD_PRINTFORMAT_ID | ADPRINTFORMATINV_CBPARTNER |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | SALESREP_ID → AD_USER_ID | ADUSERSALESREP_CBPARTNER |
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | AD_LANGUAGE_C_BUSPARTNER |
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | BPARTNER_PARENT_ID → C_BPARTNER_ID | CBPARTNER_CPBARTNERPARENT |
| → references | [ADEMPIERE.C_BP_GROUP](../../source/tables/adempiere.c_bp_group.md) | C_BP_GROUP_ID → C_BP_GROUP_ID | CBPGROUP_CBPARTNER |
| → references | [ADEMPIERE.C_DUNNING](../../source/tables/adempiere.c_dunning.md) | C_DUNNING_ID → C_DUNNING_ID | CDUNNING_CBPARTNER |
| → references | [ADEMPIERE.C_GREETING](../../source/tables/adempiere.c_greeting.md) | C_GREETING_ID → C_GREETING_ID | CGREETING_CBPARTNER |
| → references | [ADEMPIERE.C_INVOICESCHEDULE](../../source/tables/adempiere.c_invoiceschedule.md) | C_INVOICESCHEDULE_ID → C_INVOICESCHEDULE_ID | CINVOICESCHEDULE_CBPARTNER |
| → references | [ADEMPIERE.C_PAYMENTTERM](../../source/tables/adempiere.c_paymentterm.md) | C_PAYMENTTERM_ID → C_PAYMENTTERM_ID | CPAYMENTTERM_CBPARTNER |
| → references | [ADEMPIERE.C_PAYMENTTERM](../../source/tables/adempiere.c_paymentterm.md) | PO_PAYMENTTERM_ID → C_PAYMENTTERM_ID | CPOPAYMENTTERM_CBPARTNER |
| → references | [ADEMPIERE.C_TAXGROUP](../../source/tables/adempiere.c_taxgroup.md) | C_TAXGROUP_ID → C_TAXGROUP_ID | CTAXGROUP_CBPARTNER |
| → references | [ADEMPIERE.C_1099BOX](../../source/tables/adempiere.c_1099box.md) | DEFAULT1099BOX_ID → C_1099BOX_ID | DEFAULT1099BOX_CBPARTNER |
| → references | [ADEMPIERE.AD_IMAGE](../../source/tables/adempiere.ad_image.md) | LOGO_ID → AD_IMAGE_ID | LOGO_CBPARTNER |
| → references | [ADEMPIERE.M_DISCOUNTSCHEMA](../../source/tables/adempiere.m_discountschema.md) | PO_DISCOUNTSCHEMA_ID → M_DISCOUNTSCHEMA_ID | MDISCOUNTSPO_CBPARTNER |
| → references | [ADEMPIERE.M_DISCOUNTSCHEMA](../../source/tables/adempiere.m_discountschema.md) | M_DISCOUNTSCHEMA_ID → M_DISCOUNTSCHEMA_ID | MDISCOUNTS_CBPARTNER |
| → references | [ADEMPIERE.M_PRICELIST](../../source/tables/adempiere.m_pricelist.md) | PO_PRICELIST_ID → M_PRICELIST_ID | MPRICELISTPO_CBUSPARTNER |
| → references | [ADEMPIERE.M_PRICELIST](../../source/tables/adempiere.m_pricelist.md) | M_PRICELIST_ID → M_PRICELIST_ID | MPRICELIST_CBPARTNER |
| ← referenced by | [ADEMPIERE.AD_ARCHIVE](../../source/tables/adempiere.ad_archive.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_ADARCHIVE |
| ← referenced by | [ADEMPIERE.AD_CLIENTINFO](../../source/tables/adempiere.ad_clientinfo.md) | C_BPARTNERCASHTRX_ID → C_BPARTNER_ID | CBPARTNERCASHTRX_ADCLIENTINFO |
| ← referenced by | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_ADUSER |
| ← referenced by | [ADEMPIERE.AD_WF_NODE](../../source/tables/adempiere.ad_wf_node.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_ADWFNODE |
| ← referenced by | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | C_BPARTNERSR_ID → C_BPARTNER_ID | CBPARTNERSR_AASSET |
| ← referenced by | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_AASSET |
| ← referenced by | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | LEASE_BPARTNER_ID → C_BPARTNER_ID | LEASEBPARTNER_AASSET |
| ← referenced by | [ADEMPIERE.A_ASSET_CHANGE](../../source/tables/adempiere.a_asset_change.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_AASSETCHANGE |
| ← referenced by | [ADEMPIERE.A_ASSET_INFO_FIN](../../source/tables/adempiere.a_asset_info_fin.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_AASSETINFOFIN |
| ← referenced by | [ADEMPIERE.A_REGISTRATION](../../source/tables/adempiere.a_registration.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_AREGISTRATION |
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA_ELEMENT](../../source/tables/adempiere.c_acctschema_element.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBUSPARTNER_CASCHEMAELEMENT |
| ← referenced by | [ADEMPIERE.C_ALLOCATIONLINE](../../source/tables/adempiere.c_allocationline.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CALLOCATIONLINE |
| ← referenced by | [ADEMPIERE.C_BANKSTATEMENTLINE](../../source/tables/adempiere.c_bankstatementline.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CBANKSTATEMENTLINE |
| ← referenced by | [ADEMPIERE.C_BANKTRANSFER](../../source/tables/adempiere.c_banktransfer.md) | FROM_C_BPARTNER_ID → C_BPARTNER_ID | FROMCBPARTNER_CBANKTRANSFER |
| ← referenced by | [ADEMPIERE.C_BANKTRANSFER](../../source/tables/adempiere.c_banktransfer.md) | TO_C_BPARTNER_ID → C_BPARTNER_ID | TOCBPARTNER_CBANKTRANSFER |
| ← referenced by | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | BPARTNER_PARENT_ID → C_BPARTNER_ID | CBPARTNER_CPBARTNERPARENT |
| ← referenced by | [ADEMPIERE.C_BPARTNER_LOCATION](../../source/tables/adempiere.c_bpartner_location.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CBPLOCATION |
| ← referenced by | [ADEMPIERE.C_BPARTNER_PRODUCT](../../source/tables/adempiere.c_bpartner_product.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CBPPRODUCT |
| ← referenced by | [ADEMPIERE.C_BP_BANKACCOUNT](../../source/tables/adempiere.c_bp_bankaccount.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CBPBANKACCOUNT |
| ← referenced by | [ADEMPIERE.C_BP_CUSTOMER_ACCT](../../source/tables/adempiere.c_bp_customer_acct.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBUSPARTNER_CBPCUSTOMER_ACCT |
| ← referenced by | [ADEMPIERE.C_BP_EDI](../../source/tables/adempiere.c_bp_edi.md) | C_BPARTNER_ID → C_BPARTNER_ID | C_BPARTNER_CBPEDI |
| ← referenced by | [ADEMPIERE.C_BP_EMPLOYEE_ACCT](../../source/tables/adempiere.c_bp_employee_acct.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBUSPARTNER_C_BPEMPLOYEEACCT |
| ← referenced by | [ADEMPIERE.C_BP_RELATION](../../source/tables/adempiere.c_bp_relation.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CBPRELATION |
| ← referenced by | [ADEMPIERE.C_BP_RELATION](../../source/tables/adempiere.c_bp_relation.md) | C_BPARTNERRELATION_ID → C_BPARTNER_ID | CBPARTNER_CBPRELATIONBP |
| ← referenced by | [ADEMPIERE.C_BP_SHIPPINGACCT](../../source/tables/adempiere.c_bp_shippingacct.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CBPSHIPPINGACCT |
| ← referenced by | [ADEMPIERE.C_BP_VENDOR_ACCT](../../source/tables/adempiere.c_bp_vendor_acct.md) | C_BPARTNER_ID → C_BPARTNER_ID | C_BUSPARTNER_C_BP_VENDOR_ACCT |
| ← referenced by | [ADEMPIERE.C_BP_WITHHOLDING](../../source/tables/adempiere.c_bp_withholding.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CBPWITHHOLDING |
| ← referenced by | [ADEMPIERE.C_CASHPLAN](../../source/tables/adempiere.c_cashplan.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CCASHPLAN |
| ← referenced by | [ADEMPIERE.C_CASHPLANLINE](../../source/tables/adempiere.c_cashplanline.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CCASHPLANLINE |
| ← referenced by | [ADEMPIERE.C_CHARGE](../../source/tables/adempiere.c_charge.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CCHARGE |
| ← referenced by | [ADEMPIERE.C_COMMISSION](../../source/tables/adempiere.c_commission.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CCOMMISSION |
| ← referenced by | [ADEMPIERE.C_COMMISSIONLINE](../../source/tables/adempiere.c_commissionline.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CCOMMISSIONLINE |
| ← referenced by | [ADEMPIERE.C_DUNNINGRUNENTRY](../../source/tables/adempiere.c_dunningrunentry.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CDUNNINGRUNENTRY |
| ← referenced by | [ADEMPIERE.C_INVOICE](../../source/tables/adempiere.c_invoice.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CINVOICE |
| ← referenced by | [ADEMPIERE.C_INVOICEBATCHLINE](../../source/tables/adempiere.c_invoicebatchline.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CINVOICEBATCHLINE |
| ← referenced by | [ADEMPIERE.C_OPPORTUNITY](../../source/tables/adempiere.c_opportunity.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_COPPORTUNITY |
| ← referenced by | [ADEMPIERE.C_ORDER](../../source/tables/adempiere.c_order.md) | BILL_BPARTNER_ID → C_BPARTNER_ID | CBPARTNERBILL_CORDER |
| ← referenced by | [ADEMPIERE.C_ORDER](../../source/tables/adempiere.c_order.md) | PAY_BPARTNER_ID → C_BPARTNER_ID | CBPARTNERPAY_CORDER |
| ← referenced by | [ADEMPIERE.C_ORDER](../../source/tables/adempiere.c_order.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CORDER |
| ← referenced by | [ADEMPIERE.C_ORDER](../../source/tables/adempiere.c_order.md) | DROPSHIP_BPARTNER_ID → C_BPARTNER_ID | DROPSHIPBPARTNER_CORDER |
| ← referenced by | [ADEMPIERE.C_ORDERLINE](../../source/tables/adempiere.c_orderline.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_SOLINE |
| ← referenced by | [ADEMPIERE.C_PAYMENT](../../source/tables/adempiere.c_payment.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CPAYMENT |
| ← referenced by | [ADEMPIERE.C_PAYMENTTRANSACTION](../../source/tables/adempiere.c_paymenttransaction.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CPAYMENTTRANSACTION |
| ← referenced by | [ADEMPIERE.C_PAYSELECTIONCHECK](../../source/tables/adempiere.c_payselectioncheck.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CPAYSELECTIONCHECK |
| ← referenced by | [ADEMPIERE.C_POS](../../source/tables/adempiere.c_pos.md) | C_BPARTNERCASHTRX_ID → C_BPARTNER_ID | CBPARTNERCASHTRX_CPOS |
| ← referenced by | [ADEMPIERE.C_PROJECT](../../source/tables/adempiere.c_project.md) | C_BPARTNERSR_ID → C_BPARTNER_ID | CBPARTNERSR_CPROJECT |
| ← referenced by | [ADEMPIERE.C_PROJECT](../../source/tables/adempiere.c_project.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CPROJECT |
| ← referenced by | [ADEMPIERE.C_RFQ](../../source/tables/adempiere.c_rfq.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CRFQ |
| ← referenced by | [ADEMPIERE.C_RFQRESPONSE](../../source/tables/adempiere.c_rfqresponse.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CRFQRESPONSE |
| ← referenced by | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER](../../source/tables/adempiere.c_rfq_topicsubscriber.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CRFQTOPICSUBR |
| ← referenced by | [ADEMPIERE.C_SUBSCRIPTION](../../source/tables/adempiere.c_subscription.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CSUBSCRIPTION |
| ← referenced by | [ADEMPIERE.C_TAXDECLARATIONLINE](../../source/tables/adempiere.c_taxdeclarationline.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CTAXDECLLINE |
| ← referenced by | [ADEMPIERE.C_TAXDEFINITION](../../source/tables/adempiere.c_taxdefinition.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_CTAXDEFINITION |
| ← referenced by | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_VC |
| ← referenced by | [ADEMPIERE.C_WITHHOLDING](../../source/tables/adempiere.c_withholding.md) | BENEFICIARY → C_BPARTNER_ID | BENEFICI_CWITHHOLDING |
| ← referenced by | [ADEMPIERE.DD_ORDER](../../source/tables/adempiere.dd_order.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_DDORDER |
| ← referenced by | [ADEMPIERE.FACT_ACCT](../../source/tables/adempiere.fact_acct.md) | C_BPARTNER_ID → C_BPARTNER_ID | C_BUSPARTNER_FACT_ACCT |
| ← referenced by | [ADEMPIERE.FACT_ACCT_SUMMARY](../../source/tables/adempiere.fact_acct_summary.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_FACTACCTSUMMARY |
| ← referenced by | [ADEMPIERE.GL_DISTRIBUTION](../../source/tables/adempiere.gl_distribution.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_GLDIST |
| ← referenced by | [ADEMPIERE.GL_DISTRIBUTIONLINE](../../source/tables/adempiere.gl_distributionline.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_GLDISTLINE |
| ← referenced by | [ADEMPIERE.GL_JOURNALGENERATORLINE](../../source/tables/adempiere.gl_journalgeneratorline.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_QSSJOURNALGENERATORL |
| ← referenced by | [ADEMPIERE.GL_JOURNALLINE](../../source/tables/adempiere.gl_journalline.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_GLJOURNALLINE |
| ← referenced by | [ADEMPIERE.HR_ATTRIBUTE](../../source/tables/adempiere.hr_attribute.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_HRATTRIBUTE |
| ← referenced by | [ADEMPIERE.HR_CONTRACT](../../source/tables/adempiere.hr_contract.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_HRCONTRACT |
| ← referenced by | [ADEMPIERE.HR_EMPLOYEE](../../source/tables/adempiere.hr_employee.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_HREMPLOYEE |
| ← referenced by | [ADEMPIERE.HR_MOVEMENT](../../source/tables/adempiere.hr_movement.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_HRMOVEMENT |
| ← referenced by | [ADEMPIERE.HR_PROCESS](../../source/tables/adempiere.hr_process.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_HRPROCESS |
| ← referenced by | [ADEMPIERE.M_BP_PRICE](../../source/tables/adempiere.m_bp_price.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_MBPPRICE |
| ← referenced by | [ADEMPIERE.M_DISCOUNTSCHEMALINE](../../source/tables/adempiere.m_discountschemaline.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_MDISCOUNTSLINE |
| ← referenced by | [ADEMPIERE.M_DISTRIBUTIONLISTLINE](../../source/tables/adempiere.m_distributionlistline.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_MDISTLISTLINE |
| ← referenced by | [ADEMPIERE.M_DISTRIBUTIONRUN](../../source/tables/adempiere.m_distributionrun.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_MDISTRIBUTIONRUN |
| ← referenced by | [ADEMPIERE.M_INOUT](../../source/tables/adempiere.m_inout.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_MINOUT |
| ← referenced by | [ADEMPIERE.M_INOUT](../../source/tables/adempiere.m_inout.md) | DROPSHIP_BPARTNER_ID → C_BPARTNER_ID | DROPSHIPBPARTNER_MINOUT |
| ← referenced by | [ADEMPIERE.M_INOUT](../../source/tables/adempiere.m_inout.md) | RETURNBPARTNER_ID → C_BPARTNER_ID | RETURNBPARTNER_MINOUT |
| ← referenced by | [ADEMPIERE.M_MOVEMENT](../../source/tables/adempiere.m_movement.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_MMOVEMENT |
| ← referenced by | [ADEMPIERE.M_PRODUCTION](../../source/tables/adempiere.m_production.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_MPRODUCTION |
| ← referenced by | [ADEMPIERE.M_PRODUCTPRICEVENDORBREAK](../../source/tables/adempiere.m_productpricevendorbreak.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_MPRODUCTPRICEVENDORB |
| ← referenced by | [ADEMPIERE.M_PRODUCT_PO](../../source/tables/adempiere.m_product_po.md) | C_BPARTNER_ID → C_BPARTNER_ID | C_BUSPARTNER_M_PRODUCT_PO |
| ← referenced by | [ADEMPIERE.M_PROMOTIONPRECONDITION](../../source/tables/adempiere.m_promotionprecondition.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_MPROMOTIONPRECONDITI |
| ← referenced by | [ADEMPIERE.M_REQUISITIONLINE](../../source/tables/adempiere.m_requisitionline.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_MREQUISITIONLINE |
| ← referenced by | [ADEMPIERE.M_RMA](../../source/tables/adempiere.m_rma.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_MRMA |
| ← referenced by | [ADEMPIERE.M_SHIPPER](../../source/tables/adempiere.m_shipper.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_MSHIPPER |
| ← referenced by | [ADEMPIERE.M_SHIPPINGTRANSACTION](../../source/tables/adempiere.m_shippingtransaction.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_MSHIPPINGTRANSACTION |
| ← referenced by | [ADEMPIERE.M_SHIPPINGTRANSACTION](../../source/tables/adempiere.m_shippingtransaction.md) | RETURNBPARTNER_ID → C_BPARTNER_ID | RETURNBPARTNER_MSHIPPINGTRANSA |
| ← referenced by | [ADEMPIERE.PA_GOALRESTRICTION](../../source/tables/adempiere.pa_goalrestriction.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_PAGOALRESTRICTION |
| ← referenced by | [ADEMPIERE.PA_REPORTCOLUMN](../../source/tables/adempiere.pa_reportcolumn.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_PAREPORTCOLUMN |
| ← referenced by | [ADEMPIERE.PA_REPORTSOURCE](../../source/tables/adempiere.pa_reportsource.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_PAREPORTSOURCE |
| ← referenced by | [ADEMPIERE.PA_SLA_GOAL](../../source/tables/adempiere.pa_sla_goal.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_PASLAGOAL |
| ← referenced by | [ADEMPIERE.PP_MRP](../../source/tables/adempiere.pp_mrp.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_PPMRP |
| ← referenced by | [ADEMPIERE.PP_ORDER_NODE](../../source/tables/adempiere.pp_order_node.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_PPORDERNODE |
| ← referenced by | [ADEMPIERE.R_REQUEST](../../source/tables/adempiere.r_request.md) | C_BPARTNER_ID → C_BPARTNER_ID | C_BPARTNER_RREQUEST |
| ← referenced by | [ADEMPIERE.R_REQUESTACTION](../../source/tables/adempiere.r_requestaction.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_RREQUESTACTION |
| ← referenced by | [ADEMPIERE.S_TIMEEXPENSE](../../source/tables/adempiere.s_timeexpense.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_STIMEEXPENSE |
| ← referenced by | [ADEMPIERE.S_TIMEEXPENSELINE](../../source/tables/adempiere.s_timeexpenseline.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_STIMEEXPENSELINE |
| ← referenced by | [ADEMPIERE.U_POSTERMINAL](../../source/tables/adempiere.u_posterminal.md) | C_CASHBPARTNER_ID → C_BPARTNER_ID | CCASHBPARTNER_UPOSTERMINAL |
| ← referenced by | [ADEMPIERE.U_POSTERMINAL](../../source/tables/adempiere.u_posterminal.md) | C_TEMPLATEBPARTNER_ID → C_BPARTNER_ID | CTEMPLATEBPARTNER_UPOSTERMINAL |
| ← referenced by | [ADEMPIERE.W_ADVERTISEMENT](../../source/tables/adempiere.w_advertisement.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_WADVERTISEMENT |
| ← referenced by | [ADEMPIERE.W_BASKET](../../source/tables/adempiere.w_basket.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_WBASKET |
| ← referenced by | [ADEMPIERE.W_CLICKCOUNT](../../source/tables/adempiere.w_clickcount.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_WCLICKCOUNT |
| ← referenced by | [ADEMPIERE.W_COUNTERCOUNT](../../source/tables/adempiere.w_countercount.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_WCOUNTERCOUNT |

```mermaid
erDiagram
  ADEMPIERE_C_BPARTNER {
    NUMBER C_BPARTNER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
    VARCHAR2 NAME
    VARCHAR2 NAME2
    VARCHAR2 DESCRIPTION
    CHAR ISSUMMARY
    NUMBER C_BP_GROUP_ID FK
    CHAR ISONETIME
    CHAR ISPROSPECT
    CHAR ISVENDOR
    CHAR ISCUSTOMER
    CHAR ISEMPLOYEE
    CHAR ISSALESREP
    VARCHAR2 REFERENCENO "Own Custoner or Vendor Number at the Business Partner"
    VARCHAR2 DUNS
    VARCHAR2 URL
    VARCHAR2 AD_LANGUAGE FK
    VARCHAR2 TAXID
    CHAR ISTAXEXEMPT
    NUMBER C_INVOICESCHEDULE_ID FK
    CHAR RATING "Payment, Delivery Performance, Strategic Partner"
    NUMBER SALESVOLUME
    NUMBER NUMBEREMPLOYEES
    VARCHAR2 NAICS
    DATE FIRSTSALE
    NUMBER ACQUSITIONCOST
    NUMBER POTENTIALLIFETIMEVALUE
    NUMBER ACTUALLIFETIMEVALUE
    NUMBER SHAREOFCUSTOMER
    CHAR PAYMENTRULE "Check, BACS, Letter of Credit"
    NUMBER SO_CREDITLIMIT
    NUMBER SO_CREDITUSED
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER C_DUNNING_ID FK
    CHAR ISDISCOUNTPRINTED
    VARCHAR2 SO_DESCRIPTION
    VARCHAR2 POREFERENCE
    CHAR PAYMENTRULEPO
    NUMBER PO_PRICELIST_ID FK
    NUMBER PO_DISCOUNTSCHEMA_ID FK
    NUMBER PO_PAYMENTTERM_ID FK
    NUMBER DOCUMENTCOPIES
    NUMBER C_GREETING_ID FK
    CHAR INVOICERULE
    CHAR DELIVERYRULE
    CHAR FREIGHTCOSTRULE
    CHAR DELIVERYVIARULE
    NUMBER SALESREP_ID FK
    CHAR SENDEMAIL
    NUMBER BPARTNER_PARENT_ID FK
    NUMBER INVOICE_PRINTFORMAT_ID FK
    CHAR SOCREDITSTATUS
    NUMBER SHELFLIFEMINPCT
    NUMBER AD_ORGBP_ID FK
    NUMBER FLATDISCOUNT
    NUMBER TOTALOPENBALANCE
    DATE DUNNINGGRACE
    NUMBER C_TAXGROUP_ID FK
    NUMBER LOGO_ID FK
    CHAR ISPOTAXEXEMPT
    CHAR ISMANUFACTURER
    VARCHAR2 C_BPARTNER_UU
    VARCHAR2 CUSTOMERPROFILEID
    NUMBER DEFAULT1099BOX_ID FK
    CHAR IS1099VENDOR
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_AD_PRINTFORMAT {
    NUMBER AD_PRINTFORMAT_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_PRINTPAPER_ID FK
    NUMBER AD_PRINTCOLOR_ID FK
    NUMBER AD_PRINTFONT_ID FK
    NUMBER AD_REPORTVIEW_ID FK
    NUMBER AD_PRINTTABLEFORMAT_ID FK
    NUMBER JASPERPROCESS_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_PRINTHEADERFOOTER_ID FK
  }
  ADEMPIERE_AD_USER {
    NUMBER AD_USER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_JOB_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BP_LOCATION_ID FK
    NUMBER R_DEFAULTMAILTEXT_ID FK
    NUMBER AD_IMAGE_ID FK
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_C_BP_GROUP {
    NUMBER C_BP_GROUP_ID PK
    NUMBER AD_PRINTCOLOR_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER PO_PRICELIST_ID FK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER PO_DISCOUNTSCHEMA_ID FK
    NUMBER C_DUNNING_ID FK
  }
  ADEMPIERE_C_DUNNING {
    NUMBER C_DUNNING_ID PK
  }
  ADEMPIERE_C_GREETING {
    NUMBER C_GREETING_ID PK
  }
  ADEMPIERE_C_INVOICESCHEDULE {
    NUMBER C_INVOICESCHEDULE_ID PK
  }
  ADEMPIERE_C_PAYMENTTERM {
    NUMBER C_PAYMENTTERM_ID PK
  }
  ADEMPIERE_C_TAXGROUP {
    NUMBER C_TAXGROUP_ID PK
  }
  ADEMPIERE_C_1099BOX {
    NUMBER C_1099BOX_ID PK
  }
  ADEMPIERE_AD_IMAGE {
    NUMBER AD_IMAGE_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_STORAGEPROVIDER_ID FK
  }
  ADEMPIERE_M_DISCOUNTSCHEMA {
    NUMBER M_DISCOUNTSCHEMA_ID PK
  }
  ADEMPIERE_M_PRICELIST {
    NUMBER M_PRICELIST_ID PK
    NUMBER BASEPRICELIST_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_AD_ARCHIVE {
    NUMBER AD_ARCHIVE_ID PK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_STORAGEPROVIDER_ID FK
  }
  ADEMPIERE_AD_CLIENTINFO {
    NUMBER AD_CLIENT_ID PK,FK
    NUMBER C_CALENDAR_ID FK
    NUMBER C_ACCTSCHEMA1_ID FK
    NUMBER C_UOM_VOLUME_ID FK
    NUMBER C_UOM_WEIGHT_ID FK
    NUMBER C_UOM_LENGTH_ID FK
    NUMBER C_UOM_TIME_ID FK
    NUMBER AD_TREE_MENU_ID FK
    NUMBER AD_TREE_ORG_ID FK
    NUMBER AD_TREE_BPARTNER_ID FK
    NUMBER AD_TREE_PROJECT_ID FK
    NUMBER AD_TREE_SALESREGION_ID FK
    NUMBER AD_TREE_PRODUCT_ID FK
    NUMBER M_PRODUCTFREIGHT_ID FK
    NUMBER C_BPARTNERCASHTRX_ID FK
    NUMBER AD_TREE_ACTIVITY_ID FK
    NUMBER AD_TREE_CAMPAIGN_ID FK
    NUMBER LOGO_ID FK
    NUMBER LOGOREPORT_ID FK
    NUMBER LOGOWEB_ID FK
    NUMBER AD_STORAGEPROVIDER_ID FK
    NUMBER STORAGEARCHIVE_ID FK
    NUMBER C_CHARGEFREIGHT_ID FK
    NUMBER STORAGEIMAGE_ID FK
  }
  ADEMPIERE_AD_WF_NODE {
    NUMBER AD_WF_NODE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER WORKFLOW_ID FK
    NUMBER AD_TASK_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_FORM_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WF_BLOCK_ID FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_COLUMN_ID FK
    NUMBER R_MAILTEXT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER AD_CTXHELP_ID FK
    NUMBER AD_INFOWINDOW_ID FK
  }
  ADEMPIERE_A_ASSET {
    NUMBER A_ASSET_ID PK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_BPARTNERSR_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER LEASE_BPARTNER_ID FK
    NUMBER A_PARENT_ASSET_ID FK
    NUMBER A_ASSET_CLASS_ID FK
    NUMBER A_ASSET_TYPE_ID FK
    NUMBER C_ACTIVITY_ID FK
  }
  ADEMPIERE_A_ASSET_CHANGE {
    NUMBER A_ASSET_CHANGE_ID PK
    NUMBER A_ASSET_ID FK
    NUMBER A_ASSET_RETIREMENT_ID FK
    NUMBER A_ASSET_ADDITION_ID FK
    NUMBER A_ACCUMDEPRECIATION_ACCT FK
    NUMBER A_PARENT_ASSET_ID FK
    NUMBER A_DEPRECIATION_TABLE_HEADER_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_VALIDCOMBINATION_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER A_DEPRECIATION_ACCT FK
    NUMBER A_ASSET_ACCT FK
    NUMBER A_DISPOSAL_REVENUE_ACCT FK
    NUMBER A_DISPOSAL_LOSS_ACCT FK
  }
  ADEMPIERE_A_ASSET_INFO_FIN {
    NUMBER A_ASSET_INFO_FIN_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER A_ASSET_ID FK
  }
  ADEMPIERE_A_REGISTRATION {
    NUMBER A_REGISTRATION_ID PK
    NUMBER A_ASSET_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT {
    NUMBER C_ACCTSCHEMA_ELEMENT_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER C_ELEMENT_ID FK
    NUMBER AD_CLIENT_ID FK
    NUMBER ORG_ID FK
    NUMBER C_ELEMENTVALUE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER AD_COLUMN_ID FK
  }
  ADEMPIERE_C_ALLOCATIONLINE {
    NUMBER C_ALLOCATIONLINE_ID PK
    NUMBER C_INVOICE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER C_CASHLINE_ID FK
    NUMBER C_ALLOCATIONHDR_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_BANKTRANSFER_ID FK
  }
  ADEMPIERE_C_BANKSTATEMENTLINE {
    NUMBER C_BANKSTATEMENTLINE_ID PK
    NUMBER C_BANKSTATEMENT_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_DEPOSITBATCH_ID FK
  }
  ADEMPIERE_C_BANKTRANSFER {
    NUMBER C_BANKTRANSFER_ID PK
    NUMBER FROM_C_BANKACCOUNT_ID FK
    NUMBER FROM_AD_ORG_ID FK
    NUMBER FROM_C_CHARGE_ID FK
    NUMBER FROM_C_CURRENCY_ID FK
    NUMBER TO_C_BANKACCOUNT_ID FK
    NUMBER TO_AD_ORG_ID FK
    NUMBER TO_C_CHARGE_ID FK
    NUMBER TO_C_CURRENCY_ID FK
    NUMBER TO_C_BPARTNER_ID FK
    NUMBER FROM_C_BPARTNER_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
  }
  ADEMPIERE_C_BPARTNER_LOCATION {
    NUMBER C_BPARTNER_LOCATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_LOCATION_ID FK
  }
  ADEMPIERE_C_BPARTNER_PRODUCT {
    NUMBER C_BPARTNER_ID PK,FK
    NUMBER M_PRODUCT_ID PK,FK
  }
  ADEMPIERE_C_BP_BANKACCOUNT {
    NUMBER C_BP_BANKACCOUNT_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BANK_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_PAYMENTPROCESSOR_ID FK
  }
  ADEMPIERE_C_BP_CUSTOMER_ACCT {
    NUMBER C_BPARTNER_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER C_RECEIVABLE_ACCT FK
    NUMBER C_PREPAYMENT_ACCT FK
    NUMBER C_RECEIVABLE_SERVICES_ACCT FK
  }
  ADEMPIERE_C_BP_EDI {
    NUMBER C_BP_EDI_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER AD_SEQUENCE_ID FK
  }
  ADEMPIERE_C_BP_EMPLOYEE_ACCT {
    NUMBER C_BPARTNER_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER E_EXPENSE_ACCT FK
    NUMBER E_PREPAYMENT_ACCT FK
  }
  ADEMPIERE_C_BP_RELATION {
    NUMBER C_BP_RELATION_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_BPARTNERRELATION_ID FK
    NUMBER C_BPARTNERRELATION_LOCATION_ID FK
  }
  ADEMPIERE_C_BP_SHIPPINGACCT {
    NUMBER C_BP_SHIPPINGACCT_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER M_SHIPPINGPROCESSOR_ID FK
  }
  ADEMPIERE_C_BP_VENDOR_ACCT {
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER C_BPARTNER_ID PK,FK
    NUMBER V_LIABILITY_ACCT FK
    NUMBER V_LIABILITY_SERVICES_ACCT FK
    NUMBER V_PREPAYMENT_ACCT FK
  }
  ADEMPIERE_C_BP_WITHHOLDING {
    NUMBER C_BPARTNER_ID PK,FK
    NUMBER C_WITHHOLDING_ID PK,FK
  }
  ADEMPIERE_C_CASHPLAN {
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_CASHPLAN_ID PK
    NUMBER C_PROJECT_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_C_CASHPLANLINE {
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_CASHPLAN_ID FK
    NUMBER C_CASHPLANLINE_ID PK
    NUMBER C_CHARGE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_C_CHARGE {
    NUMBER C_CHARGE_ID PK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CHARGETYPE_ID FK
  }
  ADEMPIERE_C_COMMISSION {
    NUMBER C_COMMISSION_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_C_COMMISSIONLINE {
    NUMBER C_COMMISSIONLINE_ID PK
    NUMBER C_COMMISSION_ID FK
    NUMBER ORG_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BP_GROUP_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_SALESREGION_ID FK
  }
  ADEMPIERE_C_DUNNINGRUNENTRY {
    NUMBER C_DUNNINGRUNENTRY_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_DUNNINGRUN_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_DUNNINGLEVEL_ID FK
  }
  ADEMPIERE_C_INVOICE {
    NUMBER C_INVOICE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_DOCTYPETARGET_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER C_CASHLINE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER REF_INVOICE_ID FK
    NUMBER M_RMA_ID FK
    NUMBER C_DUNNINGLEVEL_ID FK
    NUMBER REVERSAL_ID FK
    NUMBER C_CASHPLANLINE_ID FK
    NUMBER RELATEDINVOICE_ID FK
  }
  ADEMPIERE_C_INVOICEBATCHLINE {
    NUMBER C_INVOICEBATCHLINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_INVOICEBATCH_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_TAX_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_INVOICELINE_ID FK
  }
  ADEMPIERE_C_OPPORTUNITY {
    NUMBER C_OPPORTUNITY_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_SALESSTAGE_ID FK
    NUMBER C_ORDER_ID FK
  }
  ADEMPIERE_C_ORDER {
    NUMBER C_ORDER_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_DOCTYPETARGET_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER C_CASHLINE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER BILL_BPARTNER_ID FK
    NUMBER BILL_LOCATION_ID FK
    NUMBER BILL_USER_ID FK
    NUMBER PAY_BPARTNER_ID FK
    NUMBER PAY_LOCATION_ID FK
    NUMBER REF_ORDER_ID FK
    NUMBER C_POS_ID FK
    NUMBER LINK_ORDER_ID FK
    NUMBER M_FREIGHTCATEGORY_ID FK
    NUMBER DROPSHIP_BPARTNER_ID FK
    NUMBER DROPSHIP_LOCATION_ID FK
    NUMBER DROPSHIP_USER_ID FK
    NUMBER C_ORDERSOURCE_ID FK
    NUMBER C_CASHPLANLINE_ID FK
    NUMBER C_OPPORTUNITY_ID FK
    NUMBER QUOTATIONORDER_ID FK
  }
  ADEMPIERE_C_ORDERLINE {
    NUMBER C_ORDERLINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_TAX_ID FK
    NUMBER S_RESOURCEASSIGNMENT_ID FK
    NUMBER REF_ORDERLINE_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER LINK_ORDERLINE_ID FK
    NUMBER PP_COST_COLLECTOR_ID FK
    NUMBER M_PROMOTION_ID FK
  }
  ADEMPIERE_C_PAYMENT {
    NUMBER C_PAYMENT_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_BP_BANKACCOUNT_ID FK
    NUMBER C_PAYMENTBATCH_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER REF_PAYMENT_ID FK
    NUMBER REVERSAL_ID FK
    NUMBER C_CASHBOOK_ID FK
    NUMBER C_POSTENDERTYPE_ID FK
    NUMBER C_PAYMENTPROCESSOR_ID FK
    NUMBER C_DEPOSITBATCH_ID FK
    NUMBER C_BANKTRANSFER_ID FK
  }
  ADEMPIERE_C_PAYMENTTRANSACTION {
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER C_BP_BANKACCOUNT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_CASHBOOK_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER C_PAYMENTBATCH_ID FK
    NUMBER C_PAYMENTPROCESSOR_ID FK
    NUMBER C_PAYMENTTRANSACTION_ID PK
    NUMBER C_POSTENDERTYPE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER REF_PAYMENTTRANSACTION_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_C_PAYSELECTIONCHECK {
    NUMBER C_PAYSELECTIONCHECK_ID PK
    NUMBER C_PAYSELECTION_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER C_BP_BANKACCOUNT_ID FK
  }
  ADEMPIERE_C_POS {
    NUMBER C_POS_ID PK
    NUMBER SALESREP_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER C_CASHBOOK_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_POSKEYLAYOUT_ID FK
    NUMBER C_BPARTNERCASHTRX_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER OSK_KEYLAYOUT_ID FK
    NUMBER OSNP_KEYLAYOUT_ID FK
  }
  ADEMPIERE_C_PROJECT {
    NUMBER C_PROJECT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER M_PRICELIST_VERSION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_PROJECTTYPE_ID FK
    NUMBER C_PHASE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_BPARTNERSR_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_ACTIVITY_ID FK
  }
  ADEMPIERE_C_RFQ {
    NUMBER C_RFQ_ID PK
    NUMBER C_RFQ_TOPIC_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_ORDER_ID FK
  }
  ADEMPIERE_C_RFQRESPONSE {
    NUMBER C_RFQRESPONSE_ID PK
    NUMBER C_RFQ_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_ORDER_ID FK
  }
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBER {
    NUMBER C_RFQ_TOPICSUBSCRIBER_ID PK
    NUMBER C_RFQ_TOPIC_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_C_SUBSCRIPTION {
    NUMBER C_SUBSCRIPTION_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_SUBSCRIPTIONTYPE_ID FK
  }
  ADEMPIERE_C_TAXDECLARATIONLINE {
    NUMBER C_TAXDECLARATIONLINE_ID PK
    NUMBER C_TAXDECLARATION_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_TAX_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_INVOICELINE_ID FK
    NUMBER C_ALLOCATIONLINE_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_TAXDEFINITION {
    NUMBER C_BP_GROUP_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_TAXBASE_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER C_TAXDEFINITION_ID PK
    NUMBER C_TAXGROUP_ID FK
    NUMBER C_TAXTYPE_ID FK
    NUMBER C_TAX_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER AD_ORGTYPE_ID FK
  }
  ADEMPIERE_C_VALIDCOMBINATION {
    NUMBER C_VALIDCOMBINATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_SUBACCT_ID FK
  }
  ADEMPIERE_C_WITHHOLDING {
    NUMBER C_WITHHOLDING_ID PK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER BENEFICIARY FK
  }
  ADEMPIERE_DD_ORDER {
    NUMBER AD_ORGTRX_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER DD_ORDER_ID PK
    NUMBER M_SHIPPER_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER REF_ORDER_ID FK
    NUMBER SALESREP_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_FACT_ACCT {
    NUMBER FACT_ACCT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER GL_CATEGORY_ID FK
    NUMBER GL_BUDGET_ID FK
    NUMBER C_TAX_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER C_SUBACCT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
  }
  ADEMPIERE_FACT_ACCT_SUMMARY {
    NUMBER AD_ORGTRX_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_SUBACCT_ID FK
    NUMBER GL_BUDGET_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER PA_REPORTCUBE_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_GL_DISTRIBUTION {
    NUMBER GL_DISTRIBUTION_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER ORG_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_GL_DISTRIBUTIONLINE {
    NUMBER GL_DISTRIBUTIONLINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER GL_DISTRIBUTION_ID FK
    NUMBER ORG_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_GL_JOURNALGENERATORLINE {
    NUMBER GL_JOURNALGENERATORLINE_ID PK
    NUMBER GL_JOURNALGENERATOR_ID FK
    NUMBER C_ELEMENTVALUEDR_ID FK
    NUMBER C_ELEMENTVALUECR_ID FK
    NUMBER C_BPARTNER_ID FK
  }
  ADEMPIERE_GL_JOURNALLINE {
    NUMBER GL_JOURNALLINE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER GL_JOURNAL_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_UOM_ID FK
    NUMBER C_VALIDCOMBINATION_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_SUBACCT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER ALIAS_VALIDCOMBINATION_ID FK
  }
  ADEMPIERE_HR_ATTRIBUTE {
    NUMBER AD_RULE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER HR_ATTRIBUTE_ACCT FK
    NUMBER HR_ATTRIBUTE_ID PK
    NUMBER HR_CONCEPT_ID FK
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_EMPLOYEE_ID FK
    NUMBER HR_JOB_ID FK
    NUMBER HR_PAYROLL_ID FK
  }
  ADEMPIERE_HR_CONTRACT {
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER HR_CONTRACT_ID PK
  }
  ADEMPIERE_HR_EMPLOYEE {
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_EMPLOYEE_ID PK
    NUMBER HR_JOB_ID FK
    NUMBER HR_PAYROLL_ID FK
  }
  ADEMPIERE_HR_MOVEMENT {
    NUMBER HR_CONCEPT_CATEGORY_ID FK
    NUMBER HR_PROCESS_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER HR_CONCEPT_ID FK
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_JOB_ID FK
    NUMBER HR_MOVEMENT_ID PK
    NUMBER AD_RULE_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER PP_COST_COLLECTOR_ID FK
    NUMBER C_BP_GROUP_ID FK
    NUMBER C_BP_BANKACCOUNT_ID FK
  }
  ADEMPIERE_HR_PROCESS {
    NUMBER HR_JOB_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_PAYSELECTION_ID FK
    NUMBER HR_PROCESS_ID PK
    NUMBER HR_EMPLOYEE_ID FK
    NUMBER C_DOCTYPETARGET_ID FK
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_PAYROLL_ID FK
    NUMBER HR_PERIOD_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER REVERSAL_ID FK
  }
  ADEMPIERE_M_BP_PRICE {
    NUMBER M_BP_PRICE_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_M_DISCOUNTSCHEMALINE {
    NUMBER M_DISCOUNTSCHEMALINE_ID PK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
  }
  ADEMPIERE_M_DISTRIBUTIONLISTLINE {
    NUMBER M_DISTRIBUTIONLISTLINE_ID PK
    NUMBER M_DISTRIBUTIONLIST_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
  }
  ADEMPIERE_M_DISTRIBUTIONRUN {
    NUMBER M_DISTRIBUTIONRUN_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
  }
  ADEMPIERE_M_INOUT {
    NUMBER M_INOUT_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER SALESREP_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER REF_INOUT_ID FK
    NUMBER M_RMA_ID FK
    NUMBER REVERSAL_ID FK
    NUMBER DROPSHIP_BPARTNER_ID FK
    NUMBER DROPSHIP_LOCATION_ID FK
    NUMBER DROPSHIP_USER_ID FK
    NUMBER RETURNBPARTNER_ID FK
    NUMBER RETURNLOCATION_ID FK
    NUMBER RETURNUSER_ID FK
  }
  ADEMPIERE_M_MOVEMENT {
    NUMBER M_MOVEMENT_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER SALESREP_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER DD_ORDER_ID FK
    NUMBER REVERSAL_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_WAREHOUSETO_ID FK
  }
  ADEMPIERE_M_PRODUCTION {
    NUMBER M_PRODUCTION_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER REVERSAL_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER PP_PRODUCT_BOM_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER C_DOCTYPE_ID FK
  }
  ADEMPIERE_M_PRODUCTPRICEVENDORBREAK {
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRICELIST_VERSION_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_PRODUCTPRICEVENDORBREAK_ID PK
  }
  ADEMPIERE_M_PRODUCT_PO {
    NUMBER M_PRODUCT_ID PK,FK
    NUMBER C_BPARTNER_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_UOM_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_M_PROMOTIONPRECONDITION {
    NUMBER C_BP_GROUP_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_PROMOTIONPRECONDITION_ID PK
    NUMBER M_PROMOTION_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_ACTIVITY_ID FK
  }
  ADEMPIERE_M_REQUISITIONLINE {
    NUMBER M_REQUISITIONLINE_ID PK
    NUMBER M_REQUISITION_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_UOM_ID FK
  }
  ADEMPIERE_M_RMA {
    NUMBER M_RMA_ID PK
    NUMBER INOUT_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER SALESREP_ID FK
    NUMBER M_RMATYPE_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER REF_RMA_ID FK
  }
  ADEMPIERE_M_SHIPPER {
    NUMBER M_SHIPPER_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_SHIPPINGPROCESSOR_ID FK
    NUMBER M_SHIPPERCFG_ID FK
  }
  ADEMPIERE_M_SHIPPINGTRANSACTION {
    NUMBER C_BP_SHIPPINGACCT_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_UOM_LENGTH_ID FK
    NUMBER C_UOM_WEIGHT_ID FK
    NUMBER M_INOUT_ID FK
    NUMBER M_PACKAGE_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER M_SHIPPERLABELS_ID FK
    NUMBER M_SHIPPERPACKAGING_ID FK
    NUMBER M_SHIPPERPICKUPTYPES_ID FK
    NUMBER M_SHIPPINGPROCESSOR_ID FK
    NUMBER M_SHIPPINGTRANSACTION_ID PK
    NUMBER RETURNBPARTNER_ID FK
    NUMBER RETURNLOCATION_ID FK
    NUMBER RETURNUSER_ID FK
    NUMBER SALESREP_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER BILL_LOCATION_ID FK
    NUMBER HOLDADDRESS_ID FK
  }
  ADEMPIERE_PA_GOALRESTRICTION {
    NUMBER PA_GOALRESTRICTION_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER PA_GOAL_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER ORG_ID FK
    NUMBER C_BP_GROUP_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
  }
  ADEMPIERE_PA_REPORTCOLUMN {
    NUMBER PA_REPORTCOLUMN_ID PK
    NUMBER PA_REPORTCOLUMNSET_ID FK
    NUMBER GL_BUDGET_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER OPER_1_ID FK
    NUMBER OPER_2_ID FK
    NUMBER ORG_ID FK
    NUMBER C_ELEMENTVALUE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER AD_ORGTRX_ID FK
  }
  ADEMPIERE_PA_REPORTSOURCE {
    NUMBER PA_REPORTSOURCE_ID PK
    NUMBER PA_REPORTLINE_ID FK
    NUMBER ORG_ID FK
    NUMBER C_ELEMENTVALUE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER AD_ORGTRX_ID FK
  }
  ADEMPIERE_PA_SLA_GOAL {
    NUMBER PA_SLA_GOAL_ID PK
    NUMBER PA_SLA_CRITERIA_ID FK
    NUMBER C_BPARTNER_ID FK
  }
  ADEMPIERE_PP_MRP {
    NUMBER C_BPARTNER_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER M_FORECASTLINE_ID FK
    NUMBER M_FORECAST_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_REQUISITIONLINE_ID FK
    NUMBER M_REQUISITION_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER PP_MRP_ID PK
    NUMBER PP_ORDER_BOMLINE_ID FK
    NUMBER PP_ORDER_ID FK
    NUMBER PLANNER_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER DD_ORDER_ID FK
    NUMBER DD_ORDERLINE_ID FK
  }
  ADEMPIERE_PP_ORDER_NODE {
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_FORM_ID FK
    NUMBER AD_IMAGE_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_TASK_ID FK
    NUMBER AD_WF_BLOCK_ID FK
    NUMBER AD_WF_NODE_ID FK
    NUMBER AD_WF_RESPONSIBLE_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_WORKFLOW_ID FK
    NUMBER C_BPARTNER_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER PP_ORDER_ID FK
    NUMBER PP_ORDER_NODE_ID PK
    NUMBER PP_ORDER_WORKFLOW_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER WORKFLOW_ID FK
  }
  ADEMPIERE_R_REQUEST {
    NUMBER R_REQUEST_ID PK
    NUMBER R_REQUESTTYPE_ID FK
    NUMBER R_GROUP_ID FK
    NUMBER R_CATEGORY_ID FK
    NUMBER R_STATUS_ID FK
    NUMBER R_RESOLUTION_ID FK
    NUMBER R_REQUESTRELATED_ID FK
    NUMBER SALESREP_ID FK
    NUMBER AD_ROLE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER M_INOUT_ID FK
    NUMBER M_RMA_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER R_MAILTEXT_ID FK
    NUMBER R_STANDARDRESPONSE_ID FK
    NUMBER M_PRODUCTSPENT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_INVOICEREQUEST_ID FK
    NUMBER M_CHANGEREQUEST_ID FK
    NUMBER M_FIXCHANGENOTICE_ID FK
  }
  ADEMPIERE_R_REQUESTACTION {
    NUMBER R_REQUESTACTION_ID PK
    NUMBER R_REQUEST_ID FK
    NUMBER R_GROUP_ID FK
    NUMBER R_CATEGORY_ID FK
    NUMBER R_STATUS_ID FK
    NUMBER R_RESOLUTION_ID FK
    NUMBER SALESREP_ID FK
    NUMBER AD_ROLE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER R_REQUESTTYPE_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER M_INOUT_ID FK
    NUMBER M_RMA_ID FK
    NUMBER M_PRODUCTSPENT_ID FK
  }
  ADEMPIERE_S_TIMEEXPENSE {
    NUMBER S_TIMEEXPENSE_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_WAREHOUSE_ID FK
  }
  ADEMPIERE_S_TIMEEXPENSELINE {
    NUMBER S_TIMEEXPENSELINE_ID PK
    NUMBER S_TIMEEXPENSE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER S_RESOURCEASSIGNMENT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_INVOICELINE_ID FK
    NUMBER C_UOM_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER S_TIMETYPE_ID FK
  }
  ADEMPIERE_U_POSTERMINAL {
    NUMBER CARD_BANKACCOUNT_ID FK
    NUMBER CARDTRANSFERBANKACCOUNT_ID FK
    NUMBER CARDTRANSFERCASHBOOK_ID FK
    NUMBER CASHTRANSFERBANKACCOUNT_ID FK
    NUMBER CASHTRANSFERCASHBOOK_ID FK
    NUMBER C_CASHBOOK_ID FK
    NUMBER C_CASHBPARTNER_ID FK
    NUMBER CHECK_BANKACCOUNT_ID FK
    NUMBER CHECKTRANSFERBANKACCOUNT_ID FK
    NUMBER CHECKTRANSFERCASHBOOK_ID FK
    NUMBER C_TEMPLATEBPARTNER_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER PO_PRICELIST_ID FK
    NUMBER SALESREP_ID FK
    NUMBER SO_PRICELIST_ID FK
    NUMBER U_POSTERMINAL_ID PK
  }
  ADEMPIERE_W_ADVERTISEMENT {
    NUMBER W_ADVERTISEMENT_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER W_CLICKCOUNT_ID FK
    NUMBER W_COUNTERCOUNT_ID FK
  }
  ADEMPIERE_W_BASKET {
    NUMBER W_BASKET_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_W_CLICKCOUNT {
    NUMBER W_CLICKCOUNT_ID PK
    NUMBER C_BPARTNER_ID FK
  }
  ADEMPIERE_W_COUNTERCOUNT {
    NUMBER W_COUNTERCOUNT_ID PK
    NUMBER C_BPARTNER_ID FK
  }
  ADEMPIERE_C_BPARTNER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_BPARTNER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_AD_ORG : "AD_ORGBP_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_AD_PRINTFORMAT : "INVOICE_PRINTFORMAT_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_C_BPARTNER }o--|| ADEMPIERE_C_BP_GROUP : "C_BP_GROUP_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_DUNNING : "C_DUNNING_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_GREETING : "C_GREETING_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_INVOICESCHEDULE : "C_INVOICESCHEDULE_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_PAYMENTTERM : "C_PAYMENTTERM_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_PAYMENTTERM : "PO_PAYMENTTERM_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_TAXGROUP : "C_TAXGROUP_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_1099BOX : "DEFAULT1099BOX_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_AD_IMAGE : "LOGO_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_M_DISCOUNTSCHEMA : "PO_DISCOUNTSCHEMA_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_M_DISCOUNTSCHEMA : "M_DISCOUNTSCHEMA_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_M_PRICELIST : "PO_PRICELIST_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_M_PRICELIST : "M_PRICELIST_ID"
  ADEMPIERE_AD_CLIENT }o--o| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_IMAGE : "AD_IMAGE_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_GREETING : "C_GREETING_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_AD_LANGUAGE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_LANGUAGE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_BP_GROUP }o--o| ADEMPIERE_C_DUNNING : "C_DUNNING_ID"
  ADEMPIERE_C_BP_GROUP }o--o| ADEMPIERE_M_DISCOUNTSCHEMA : "PO_DISCOUNTSCHEMA_ID"
  ADEMPIERE_C_BP_GROUP }o--o| ADEMPIERE_M_DISCOUNTSCHEMA : "M_DISCOUNTSCHEMA_ID"
  ADEMPIERE_C_BP_GROUP }o--o| ADEMPIERE_M_PRICELIST : "PO_PRICELIST_ID"
  ADEMPIERE_C_BP_GROUP }o--o| ADEMPIERE_M_PRICELIST : "M_PRICELIST_ID"
  ADEMPIERE_M_PRICELIST }o--o| ADEMPIERE_M_PRICELIST : "BASEPRICELIST_ID"
  ADEMPIERE_AD_ARCHIVE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_AD_CLIENTINFO }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNERCASHTRX_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_C_CHARGE : "C_CHARGEFREIGHT_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_AD_IMAGE : "LOGOREPORT_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_AD_IMAGE : "LOGOWEB_ID"
  ADEMPIERE_AD_CLIENTINFO }o--o| ADEMPIERE_AD_IMAGE : "LOGO_ID"
  ADEMPIERE_AD_WF_NODE }o--o| ADEMPIERE_AD_IMAGE : "AD_IMAGE_ID"
  ADEMPIERE_AD_WF_NODE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_AD_WF_NODE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_WF_NODE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNERSR_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_C_BPARTNER : "LEASE_BPARTNER_ID"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_ACCUMDEPRECIATION_ACCT"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_ASSET_ACCT"
  ADEMPIERE_A_ASSET_CHANGE }o--|| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_DEPRECIATION_ACCT"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_DISPOSAL_LOSS_ACCT"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "A_DISPOSAL_REVENUE_ACCT"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_A_ASSET_CHANGE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "C_VALIDCOMBINATION_ID"
  ADEMPIERE_A_ASSET_INFO_FIN }o--|| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_A_ASSET_INFO_FIN }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_A_REGISTRATION }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_A_REGISTRATION }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_A_REGISTRATION }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_ACCTSCHEMA_ELEMENT }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_ALLOCATIONLINE }o--o| ADEMPIERE_C_BANKTRANSFER : "C_BANKTRANSFER_ID"
  ADEMPIERE_C_ALLOCATIONLINE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_ALLOCATIONLINE }o--o| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_C_ALLOCATIONLINE }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_C_ALLOCATIONLINE }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_C_ALLOCATIONLINE }o--o| ADEMPIERE_C_PAYMENT : "C_PAYMENT_ID"
  ADEMPIERE_C_BANKSTATEMENTLINE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BANKSTATEMENTLINE }o--o| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_C_BANKSTATEMENTLINE }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_C_BANKSTATEMENTLINE }o--o| ADEMPIERE_C_PAYMENT : "C_PAYMENT_ID"
  ADEMPIERE_C_BANKTRANSFER }o--|| ADEMPIERE_AD_ORG : "FROM_AD_ORG_ID"
  ADEMPIERE_C_BANKTRANSFER }o--|| ADEMPIERE_C_BPARTNER : "FROM_C_BPARTNER_ID"
  ADEMPIERE_C_BANKTRANSFER }o--|| ADEMPIERE_C_CHARGE : "FROM_C_CHARGE_ID"
  ADEMPIERE_C_BANKTRANSFER }o--|| ADEMPIERE_AD_ORG : "TO_AD_ORG_ID"
  ADEMPIERE_C_BANKTRANSFER }o--|| ADEMPIERE_C_BPARTNER : "TO_C_BPARTNER_ID"
  ADEMPIERE_C_BANKTRANSFER }o--|| ADEMPIERE_C_CHARGE : "TO_C_CHARGE_ID"
  ADEMPIERE_C_BPARTNER_LOCATION }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BPARTNER_LOCATION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_BPARTNER_LOCATION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_BPARTNER_PRODUCT }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BP_BANKACCOUNT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_BP_BANKACCOUNT }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BP_CUSTOMER_ACCT }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BP_CUSTOMER_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "C_RECEIVABLE_SERVICES_ACCT"
  ADEMPIERE_C_BP_CUSTOMER_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "C_PREPAYMENT_ACCT"
  ADEMPIERE_C_BP_CUSTOMER_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "C_RECEIVABLE_ACCT"
  ADEMPIERE_C_BP_EDI }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BP_EMPLOYEE_ACCT }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BP_EMPLOYEE_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "E_EXPENSE_ACCT"
  ADEMPIERE_C_BP_EMPLOYEE_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "E_PREPAYMENT_ACCT"
  ADEMPIERE_C_BP_RELATION }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BP_RELATION }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNERRELATION_ID"
  ADEMPIERE_C_BP_RELATION }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_BP_RELATION }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNERRELATION_LOCATION_ID"
  ADEMPIERE_C_BP_SHIPPINGACCT }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_BP_SHIPPINGACCT }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BP_VENDOR_ACCT }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BP_VENDOR_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "V_LIABILITY_SERVICES_ACCT"
  ADEMPIERE_C_BP_VENDOR_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "V_LIABILITY_ACCT"
  ADEMPIERE_C_BP_VENDOR_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "V_PREPAYMENT_ACCT"
  ADEMPIERE_C_BP_WITHHOLDING }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_BP_WITHHOLDING }o--|| ADEMPIERE_C_WITHHOLDING : "C_WITHHOLDING_ID"
  ADEMPIERE_C_CASHPLAN }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_CASHPLAN }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_CASHPLAN }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_CASHPLANLINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_CASHPLANLINE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_CASHPLANLINE }o--|| ADEMPIERE_C_CASHPLAN : "C_CASHPLAN_ID"
  ADEMPIERE_C_CASHPLANLINE }o--o| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_C_CASHPLANLINE }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_CHARGE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_COMMISSION }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_COMMISSION }o--o| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_C_COMMISSIONLINE }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_C_COMMISSIONLINE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_COMMISSIONLINE }o--o| ADEMPIERE_C_BP_GROUP : "C_BP_GROUP_ID"
  ADEMPIERE_C_COMMISSIONLINE }o--|| ADEMPIERE_C_COMMISSION : "C_COMMISSION_ID"
  ADEMPIERE_C_DUNNINGRUNENTRY }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_DUNNINGRUNENTRY }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_DUNNINGRUNENTRY }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_DUNNINGRUNENTRY }o--|| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_INVOICE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_INVOICE }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_CASHPLANLINE : "C_CASHPLANLINE_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_INVOICE : "REF_INVOICE_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_C_INVOICE }o--|| ADEMPIERE_C_PAYMENTTERM : "C_PAYMENTTERM_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_PAYMENT : "C_PAYMENT_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_INVOICE }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_INVOICE }o--|| ADEMPIERE_M_PRICELIST : "M_PRICELIST_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_M_RMA : "M_RMA_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_INVOICE : "RELATEDINVOICE_ID"
  ADEMPIERE_C_INVOICE }o--o| ADEMPIERE_C_INVOICE : "REVERSAL_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--|| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_C_INVOICEBATCHLINE }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_OPPORTUNITY }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_OPPORTUNITY }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_OPPORTUNITY }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_C_OPPORTUNITY }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_ORDER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_AD_USER : "BILL_USER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_BPARTNER : "BILL_BPARTNER_ID"
  ADEMPIERE_C_ORDER }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_BPARTNER : "PAY_BPARTNER_ID"
  ADEMPIERE_C_ORDER }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "BILL_LOCATION_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "PAY_LOCATION_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_CASHPLANLINE : "C_CASHPLANLINE_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_OPPORTUNITY : "C_OPPORTUNITY_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "REF_ORDER_ID"
  ADEMPIERE_C_ORDER }o--|| ADEMPIERE_C_PAYMENTTERM : "C_PAYMENTTERM_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_PAYMENT : "C_PAYMENT_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_POS : "C_POS_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_BPARTNER : "DROPSHIP_BPARTNER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "DROPSHIP_LOCATION_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_AD_USER : "DROPSHIP_USER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "LINK_ORDER_ID"
  ADEMPIERE_C_ORDER }o--|| ADEMPIERE_M_PRICELIST : "M_PRICELIST_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_M_SHIPPER : "M_SHIPPER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "QUOTATIONORDER_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_ORDERLINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_ORDERLINE : "REF_ORDERLINE_ID"
  ADEMPIERE_C_ORDERLINE }o--|| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_ORDERLINE : "LINK_ORDERLINE_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_M_SHIPPER : "M_SHIPPER_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_PAYMENT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_BANKTRANSFER : "C_BANKTRANSFER_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_BP_BANKACCOUNT : "C_BP_BANKACCOUNT_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_PAYMENT : "REF_PAYMENT_ID"
  ADEMPIERE_C_PAYMENT }o--o| ADEMPIERE_C_PAYMENT : "REVERSAL_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_C_BP_BANKACCOUNT : "C_BP_BANKACCOUNT_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_C_PAYMENT : "C_PAYMENT_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_PAYMENTTRANSACTION }o--o| ADEMPIERE_C_PAYMENTTRANSACTION : "REF_PAYMENTTRANSACTION_ID"
  ADEMPIERE_C_PAYSELECTIONCHECK }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_PAYSELECTIONCHECK }o--o| ADEMPIERE_C_BP_BANKACCOUNT : "C_BP_BANKACCOUNT_ID"
  ADEMPIERE_C_PAYSELECTIONCHECK }o--o| ADEMPIERE_C_PAYMENT : "C_PAYMENT_ID"
  ADEMPIERE_C_POS }o--|| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_POS }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNERCASHTRX_ID"
  ADEMPIERE_C_POS }o--|| ADEMPIERE_M_PRICELIST : "M_PRICELIST_ID"
  ADEMPIERE_C_PROJECT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_PROJECT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNERSR_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_PAYMENTTERM : "C_PAYMENTTERM_ID"
  ADEMPIERE_C_RFQ }o--|| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_RFQ }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_RFQ }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_RFQ }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_RFQ }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_C_RFQRESPONSE }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_RFQRESPONSE }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_RFQRESPONSE }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_RFQRESPONSE }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_C_RFQRESPONSE }o--|| ADEMPIERE_C_RFQ : "C_RFQ_ID"
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBER }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBER }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_C_RFQ_TOPICSUBSCRIBER }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_SUBSCRIPTION }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_TAXDECLARATIONLINE }o--o| ADEMPIERE_C_ALLOCATIONLINE : "C_ALLOCATIONLINE_ID"
  ADEMPIERE_C_TAXDECLARATIONLINE }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_TAXDECLARATIONLINE }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_C_TAXDEFINITION }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_TAXDEFINITION }o--o| ADEMPIERE_C_BP_GROUP : "C_BP_GROUP_ID"
  ADEMPIERE_C_TAXDEFINITION }o--o| ADEMPIERE_C_TAXGROUP : "C_TAXGROUP_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_C_WITHHOLDING }o--o| ADEMPIERE_C_BPARTNER : "BENEFICIARY"
  ADEMPIERE_C_WITHHOLDING }o--|| ADEMPIERE_C_PAYMENTTERM : "C_PAYMENTTERM_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_DD_ORDER }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_DD_ORDER }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_M_SHIPPER : "M_SHIPPER_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_C_ORDER : "REF_ORDER_ID"
  ADEMPIERE_DD_ORDER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_FACT_ACCT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_FACT_ACCT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_FACT_ACCT }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_FACT_ACCT_SUMMARY }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_FACT_ACCT_SUMMARY }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_FACT_ACCT_SUMMARY }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_GL_DISTRIBUTION }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_GL_DISTRIBUTION }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_GL_DISTRIBUTION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_GL_DISTRIBUTION }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_GL_DISTRIBUTION }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_GL_DISTRIBUTIONLINE }o--|| ADEMPIERE_GL_DISTRIBUTION : "GL_DISTRIBUTION_ID"
  ADEMPIERE_GL_JOURNALGENERATORLINE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_GL_JOURNALLINE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_GL_JOURNALLINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "ALIAS_VALIDCOMBINATION_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_GL_JOURNALLINE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "C_VALIDCOMBINATION_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_C_VALIDCOMBINATION : "HR_ATTRIBUTE_ACCT"
  ADEMPIERE_HR_ATTRIBUTE }o--o| ADEMPIERE_HR_EMPLOYEE : "HR_EMPLOYEE_ID"
  ADEMPIERE_HR_CONTRACT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_HR_CONTRACT }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_HR_EMPLOYEE }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_HR_MOVEMENT }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_HR_MOVEMENT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_HR_MOVEMENT }o--o| ADEMPIERE_C_BP_BANKACCOUNT : "C_BP_BANKACCOUNT_ID"
  ADEMPIERE_HR_MOVEMENT }o--o| ADEMPIERE_C_BP_GROUP : "C_BP_GROUP_ID"
  ADEMPIERE_HR_MOVEMENT }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_HR_MOVEMENT }o--o| ADEMPIERE_HR_PROCESS : "HR_PROCESS_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_AD_PRINTFORMAT : "AD_PRINTFORMAT_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_HR_EMPLOYEE : "HR_EMPLOYEE_ID"
  ADEMPIERE_HR_PROCESS }o--o| ADEMPIERE_HR_PROCESS : "REVERSAL_ID"
  ADEMPIERE_M_BP_PRICE }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_DISCOUNTSCHEMALINE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_DISCOUNTSCHEMALINE }o--|| ADEMPIERE_M_DISCOUNTSCHEMA : "M_DISCOUNTSCHEMA_ID"
  ADEMPIERE_M_DISTRIBUTIONLISTLINE }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_M_DISTRIBUTIONLISTLINE }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_DISTRIBUTIONRUN }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_DISTRIBUTIONRUN }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_M_INOUT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_M_INOUT }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_BPARTNER : "DROPSHIP_BPARTNER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "DROPSHIP_LOCATION_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_AD_USER : "DROPSHIP_USER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_M_INOUT : "REF_INOUT_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_M_RMA : "M_RMA_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_M_SHIPPER : "M_SHIPPER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_BPARTNER : "RETURNBPARTNER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "RETURNLOCATION_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_AD_USER : "RETURNUSER_ID"
  ADEMPIERE_M_INOUT }o--o| ADEMPIERE_M_INOUT : "REVERSAL_ID"
  ADEMPIERE_M_INOUT }o--|| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_M_MOVEMENT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_DD_ORDER : "DD_ORDER_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_M_SHIPPER : "M_SHIPPER_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_M_MOVEMENT : "REVERSAL_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_M_PRODUCTION }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_M_PRODUCTION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PRODUCTION }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_PRODUCTION }o--o| ADEMPIERE_C_ORDERLINE : "C_ORDERLINE_ID"
  ADEMPIERE_M_PRODUCTION }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_M_PRODUCTION }o--o| ADEMPIERE_M_PRODUCTION : "REVERSAL_ID"
  ADEMPIERE_M_PRODUCTPRICEVENDORBREAK }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_PRODUCT_PO }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_PRODUCT_PO }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_PRODUCT_PO }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PROMOTIONPRECONDITION }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_PROMOTIONPRECONDITION }o--o| ADEMPIERE_C_BP_GROUP : "C_BP_GROUP_ID"
  ADEMPIERE_M_PROMOTIONPRECONDITION }o--o| ADEMPIERE_M_PRICELIST : "M_PRICELIST_ID"
  ADEMPIERE_M_REQUISITIONLINE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_REQUISITIONLINE }o--o| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_M_REQUISITIONLINE }o--o| ADEMPIERE_C_ORDERLINE : "C_ORDERLINE_ID"
  ADEMPIERE_M_RMA }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_RMA }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_M_RMA }o--|| ADEMPIERE_M_INOUT : "INOUT_ID"
  ADEMPIERE_M_RMA }o--o| ADEMPIERE_M_RMA : "REF_RMA_ID"
  ADEMPIERE_M_RMA }o--|| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_M_SHIPPER }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "BILL_LOCATION_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "C_BPARTNER_LOCATION_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_C_BP_SHIPPINGACCT : "C_BP_SHIPPINGACCT_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "HOLDADDRESS_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_M_INOUT : "M_INOUT_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--|| ADEMPIERE_M_SHIPPER : "M_SHIPPER_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_C_BPARTNER : "RETURNBPARTNER_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_C_BPARTNER_LOCATION : "RETURNLOCATION_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_AD_USER : "RETURNUSER_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_PA_GOALRESTRICTION }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_PA_GOALRESTRICTION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_PA_GOALRESTRICTION }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_PA_GOALRESTRICTION }o--o| ADEMPIERE_C_BP_GROUP : "C_BP_GROUP_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_PA_REPORTCOLUMN : "OPER_1_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_PA_REPORTCOLUMN : "OPER_2_ID"
  ADEMPIERE_PA_REPORTSOURCE }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_PA_REPORTSOURCE }o--o| ADEMPIERE_AD_ORG : "ORG_ID"
  ADEMPIERE_PA_REPORTSOURCE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_PA_REPORTSOURCE }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_PA_SLA_GOAL }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_C_ORDERLINE : "C_ORDERLINE_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_DD_ORDER : "DD_ORDER_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_M_REQUISITIONLINE : "M_REQUISITIONLINE_ID"
  ADEMPIERE_PP_MRP }o--o| ADEMPIERE_AD_USER : "PLANNER_ID"
  ADEMPIERE_PP_ORDER_NODE }o--o| ADEMPIERE_AD_IMAGE : "AD_IMAGE_ID"
  ADEMPIERE_PP_ORDER_NODE }o--|| ADEMPIERE_AD_WF_NODE : "AD_WF_NODE_ID"
  ADEMPIERE_PP_ORDER_NODE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_R_REQUEST }o--|| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_C_INVOICE : "C_INVOICEREQUEST_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_C_PAYMENT : "C_PAYMENT_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_M_INOUT : "M_INOUT_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_M_RMA : "M_RMA_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_R_REQUEST }o--o| ADEMPIERE_R_REQUEST : "R_REQUESTRELATED_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_C_INVOICE : "C_INVOICE_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_C_PAYMENT : "C_PAYMENT_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_M_INOUT : "M_INOUT_ID"
  ADEMPIERE_R_REQUESTACTION }o--o| ADEMPIERE_M_RMA : "M_RMA_ID"
  ADEMPIERE_R_REQUESTACTION }o--|| ADEMPIERE_R_REQUEST : "R_REQUEST_ID"
  ADEMPIERE_S_TIMEEXPENSE }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_S_TIMEEXPENSE }o--|| ADEMPIERE_M_PRICELIST : "M_PRICELIST_ID"
  ADEMPIERE_S_TIMEEXPENSELINE }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_S_TIMEEXPENSELINE }o--o| ADEMPIERE_C_ORDERLINE : "C_ORDERLINE_ID"
  ADEMPIERE_S_TIMEEXPENSELINE }o--o| ADEMPIERE_C_PROJECT : "C_PROJECT_ID"
  ADEMPIERE_S_TIMEEXPENSELINE }o--|| ADEMPIERE_S_TIMEEXPENSE : "S_TIMEEXPENSE_ID"
  ADEMPIERE_U_POSTERMINAL }o--|| ADEMPIERE_C_BPARTNER : "C_CASHBPARTNER_ID"
  ADEMPIERE_U_POSTERMINAL }o--o| ADEMPIERE_C_BPARTNER : "C_TEMPLATEBPARTNER_ID"
  ADEMPIERE_U_POSTERMINAL }o--o| ADEMPIERE_M_PRICELIST : "PO_PRICELIST_ID"
  ADEMPIERE_U_POSTERMINAL }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_U_POSTERMINAL }o--o| ADEMPIERE_M_PRICELIST : "SO_PRICELIST_ID"
  ADEMPIERE_W_ADVERTISEMENT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_W_ADVERTISEMENT }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_W_ADVERTISEMENT }o--o| ADEMPIERE_W_CLICKCOUNT : "W_CLICKCOUNT_ID"
  ADEMPIERE_W_ADVERTISEMENT }o--o| ADEMPIERE_W_COUNTERCOUNT : "W_COUNTERCOUNT_ID"
  ADEMPIERE_W_BASKET }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_W_BASKET }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_W_BASKET }o--o| ADEMPIERE_M_PRICELIST : "M_PRICELIST_ID"
  ADEMPIERE_W_CLICKCOUNT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_W_COUNTERCOUNT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_BPARTNER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_BPARTNER](../../target/silver/tables/adempiere__c_bpartner.md) · read by [gold__orders_per_customer](../../target/gold/marts/orders_per_customer.md), [gold__sales_by_month](../../target/gold/marts/sales_by_month.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_BPARTNER_ID` | `ADEMPIERE__C_BPARTNER.C_BPARTNER_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_BPARTNER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_BPARTNER.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_BPARTNER.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_BPARTNER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_BPARTNER.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_BPARTNER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_BPARTNER.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__C_BPARTNER.VALUE` |  |  |
| `NAME` | `ADEMPIERE__C_BPARTNER.NAME` | `gold__orders_per_customer.customer`, `gold__sales_by_month.customer` |  |
| `NAME2` | `ADEMPIERE__C_BPARTNER.NAME2` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_BPARTNER.DESCRIPTION` |  |  |
| `ISSUMMARY` | `ADEMPIERE__C_BPARTNER.ISSUMMARY` |  |  |
| `C_BP_GROUP_ID` | `ADEMPIERE__C_BPARTNER.C_BP_GROUP_ID` |  |  |
| `ISONETIME` | `ADEMPIERE__C_BPARTNER.ISONETIME` |  |  |
| `ISPROSPECT` | `ADEMPIERE__C_BPARTNER.ISPROSPECT` |  |  |
| `ISVENDOR` | `ADEMPIERE__C_BPARTNER.ISVENDOR` |  |  |
| `ISCUSTOMER` | `ADEMPIERE__C_BPARTNER.ISCUSTOMER` |  |  |
| `ISEMPLOYEE` | `ADEMPIERE__C_BPARTNER.ISEMPLOYEE` |  |  |
| `ISSALESREP` | `ADEMPIERE__C_BPARTNER.ISSALESREP` |  |  |
| `REFERENCENO` | `ADEMPIERE__C_BPARTNER.REFERENCENO` |  |  |
| `DUNS` | `ADEMPIERE__C_BPARTNER.DUNS` |  |  |
| `URL` | `ADEMPIERE__C_BPARTNER.URL` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__C_BPARTNER.AD_LANGUAGE` |  |  |
| `TAXID` | `ADEMPIERE__C_BPARTNER.TAXID` |  |  |
| `ISTAXEXEMPT` | `ADEMPIERE__C_BPARTNER.ISTAXEXEMPT` |  |  |
| `C_INVOICESCHEDULE_ID` | `ADEMPIERE__C_BPARTNER.C_INVOICESCHEDULE_ID` |  |  |
| `RATING` | `ADEMPIERE__C_BPARTNER.RATING` |  |  |
| `SALESVOLUME` | `ADEMPIERE__C_BPARTNER.SALESVOLUME` |  |  |
| `NUMBEREMPLOYEES` | `ADEMPIERE__C_BPARTNER.NUMBEREMPLOYEES` |  |  |
| `NAICS` | `ADEMPIERE__C_BPARTNER.NAICS` |  |  |
| `FIRSTSALE` | `ADEMPIERE__C_BPARTNER.FIRSTSALE` |  |  |
| `ACQUSITIONCOST` | `ADEMPIERE__C_BPARTNER.ACQUSITIONCOST` |  |  |
| `POTENTIALLIFETIMEVALUE` | `ADEMPIERE__C_BPARTNER.POTENTIALLIFETIMEVALUE` |  |  |
| `ACTUALLIFETIMEVALUE` | `ADEMPIERE__C_BPARTNER.ACTUALLIFETIMEVALUE` |  |  |
| `SHAREOFCUSTOMER` | `ADEMPIERE__C_BPARTNER.SHAREOFCUSTOMER` |  |  |
| `PAYMENTRULE` | `ADEMPIERE__C_BPARTNER.PAYMENTRULE` |  |  |
| `SO_CREDITLIMIT` | `ADEMPIERE__C_BPARTNER.SO_CREDITLIMIT` |  |  |
| `SO_CREDITUSED` | `ADEMPIERE__C_BPARTNER.SO_CREDITUSED` |  |  |
| `C_PAYMENTTERM_ID` | `ADEMPIERE__C_BPARTNER.C_PAYMENTTERM_ID` |  |  |
| `M_PRICELIST_ID` | `ADEMPIERE__C_BPARTNER.M_PRICELIST_ID` |  |  |
| `M_DISCOUNTSCHEMA_ID` | `ADEMPIERE__C_BPARTNER.M_DISCOUNTSCHEMA_ID` |  |  |
| `C_DUNNING_ID` | `ADEMPIERE__C_BPARTNER.C_DUNNING_ID` |  |  |
| `ISDISCOUNTPRINTED` | `ADEMPIERE__C_BPARTNER.ISDISCOUNTPRINTED` |  |  |
| `SO_DESCRIPTION` | `ADEMPIERE__C_BPARTNER.SO_DESCRIPTION` |  |  |
| `POREFERENCE` | `ADEMPIERE__C_BPARTNER.POREFERENCE` |  |  |
| `PAYMENTRULEPO` | `ADEMPIERE__C_BPARTNER.PAYMENTRULEPO` |  |  |
| `PO_PRICELIST_ID` | `ADEMPIERE__C_BPARTNER.PO_PRICELIST_ID` |  |  |
| `PO_DISCOUNTSCHEMA_ID` | `ADEMPIERE__C_BPARTNER.PO_DISCOUNTSCHEMA_ID` |  |  |
| `PO_PAYMENTTERM_ID` | `ADEMPIERE__C_BPARTNER.PO_PAYMENTTERM_ID` |  |  |
| `DOCUMENTCOPIES` | `ADEMPIERE__C_BPARTNER.DOCUMENTCOPIES` |  |  |
| `C_GREETING_ID` | `ADEMPIERE__C_BPARTNER.C_GREETING_ID` |  |  |
| `INVOICERULE` | `ADEMPIERE__C_BPARTNER.INVOICERULE` |  |  |
| `DELIVERYRULE` | `ADEMPIERE__C_BPARTNER.DELIVERYRULE` |  |  |
| `FREIGHTCOSTRULE` | `ADEMPIERE__C_BPARTNER.FREIGHTCOSTRULE` |  |  |
| `DELIVERYVIARULE` | `ADEMPIERE__C_BPARTNER.DELIVERYVIARULE` |  |  |
| `SALESREP_ID` | `ADEMPIERE__C_BPARTNER.SALESREP_ID` |  |  |
| `SENDEMAIL` | `ADEMPIERE__C_BPARTNER.SENDEMAIL` |  |  |
| `BPARTNER_PARENT_ID` | `ADEMPIERE__C_BPARTNER.BPARTNER_PARENT_ID` |  |  |
| `INVOICE_PRINTFORMAT_ID` | `ADEMPIERE__C_BPARTNER.INVOICE_PRINTFORMAT_ID` |  |  |
| `SOCREDITSTATUS` | `ADEMPIERE__C_BPARTNER.SOCREDITSTATUS` |  |  |
| `SHELFLIFEMINPCT` | `ADEMPIERE__C_BPARTNER.SHELFLIFEMINPCT` |  |  |
| `AD_ORGBP_ID` | `ADEMPIERE__C_BPARTNER.AD_ORGBP_ID` |  |  |
| `FLATDISCOUNT` | `ADEMPIERE__C_BPARTNER.FLATDISCOUNT` |  |  |
| `TOTALOPENBALANCE` | `ADEMPIERE__C_BPARTNER.TOTALOPENBALANCE` |  |  |
| `DUNNINGGRACE` | `ADEMPIERE__C_BPARTNER.DUNNINGGRACE` |  |  |
| `C_TAXGROUP_ID` | `ADEMPIERE__C_BPARTNER.C_TAXGROUP_ID` |  |  |
| `LOGO_ID` | `ADEMPIERE__C_BPARTNER.LOGO_ID` |  |  |
| `ISPOTAXEXEMPT` | `ADEMPIERE__C_BPARTNER.ISPOTAXEXEMPT` |  |  |
| `ISMANUFACTURER` | `ADEMPIERE__C_BPARTNER.ISMANUFACTURER` |  |  |
| `C_BPARTNER_UU` | `ADEMPIERE__C_BPARTNER.C_BPARTNER_UU` |  |  |
| `CUSTOMERPROFILEID` | `ADEMPIERE__C_BPARTNER.CUSTOMERPROFILEID` |  |  |
| `DEFAULT1099BOX_ID` | `ADEMPIERE__C_BPARTNER.DEFAULT1099BOX_ID` |  |  |
| `IS1099VENDOR` | `ADEMPIERE__C_BPARTNER.IS1099VENDOR` |  |  |
