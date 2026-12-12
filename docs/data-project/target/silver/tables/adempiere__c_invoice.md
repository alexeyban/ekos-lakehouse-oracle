---
title: "ADEMPIERE__C_INVOICE"
order: 635
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.6cce8a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_INVOICE

The silver table `silver_ADEMPIERE.C_INVOICE` holds the source table `ADEMPIERE.C_INVOICE` cleaned and typed for use: 72 column(s) checked by 69 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_INVOICE](../../../source/data-model/c/c_invoice.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_INVOICE` |
| Relation | `silver_ADEMPIERE.C_INVOICE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_INVOICE.sql` |
| Materialized | table |
| Key | C_INVOICE_ID |
| Read by | [gold__invoices_by_month](../../../target/gold/marts/invoices_by_month.md) |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_INVOICE_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_INVOICE.C_INVOICE_ID](../../../source/data-model/c/c_invoice.md) | `bronze."c_invoice_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_INVOICE.AD_CLIENT_ID](../../../source/data-model/c/c_invoice.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_INVOICE.AD_ORG_ID](../../../source/data-model/c/c_invoice.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_INVOICE.ISACTIVE](../../../source/data-model/c/c_invoice.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_INVOICE.CREATED](../../../source/data-model/c/c_invoice.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_INVOICE.CREATEDBY](../../../source/data-model/c/c_invoice.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_INVOICE.UPDATED](../../../source/data-model/c/c_invoice.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_INVOICE.UPDATEDBY](../../../source/data-model/c/c_invoice.md) | `bronze."updatedby"` |
| `ISSOTRX` | `boolean` | not_null | [ADEMPIERE.C_INVOICE.ISSOTRX](../../../source/data-model/c/c_invoice.md) | `CASE bronze."issotrx" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.C_INVOICE.DOCUMENTNO](../../../source/data-model/c/c_invoice.md) | `bronze."documentno"` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.C_INVOICE.DOCSTATUS](../../../source/data-model/c/c_invoice.md) | `bronze."docstatus"` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.C_INVOICE.DOCACTION](../../../source/data-model/c/c_invoice.md) | `bronze."docaction"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.C_INVOICE.PROCESSING](../../../source/data-model/c/c_invoice.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.C_INVOICE.PROCESSED](../../../source/data-model/c/c_invoice.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTED` | `boolean` | not_null | [ADEMPIERE.C_INVOICE.POSTED](../../../source/data-model/c/c_invoice.md) | `CASE bronze."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_DOCTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.C_INVOICE.C_DOCTYPE_ID](../../../source/data-model/c/c_invoice.md) | `bronze."c_doctype_id"` |
| `C_DOCTYPETARGET_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.C_INVOICE.C_DOCTYPETARGET_ID](../../../source/data-model/c/c_invoice.md) | `bronze."c_doctypetarget_id"` |
| `C_ORDER_ID` | `bigint` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.C_INVOICE.C_ORDER_ID](../../../source/data-model/c/c_invoice.md) | `bronze."c_order_id"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_INVOICE.DESCRIPTION](../../../source/data-model/c/c_invoice.md) | `bronze."description"` |
| `ISAPPROVED` | `boolean` | not_null | [ADEMPIERE.C_INVOICE.ISAPPROVED](../../../source/data-model/c/c_invoice.md) | `CASE bronze."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISTRANSFERRED` | `boolean` | not_null | [ADEMPIERE.C_INVOICE.ISTRANSFERRED](../../../source/data-model/c/c_invoice.md) | `CASE bronze."istransferred" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPRINTED` | `boolean` | not_null | [ADEMPIERE.C_INVOICE.ISPRINTED](../../../source/data-model/c/c_invoice.md) | `CASE bronze."isprinted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SALESREP_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_INVOICE.SALESREP_ID](../../../source/data-model/c/c_invoice.md) | `bronze."salesrep_id"` |
| `DATEINVOICED` | `timestamp(6)` | not_null | [ADEMPIERE.C_INVOICE.DATEINVOICED](../../../source/data-model/c/c_invoice.md) | `bronze."dateinvoiced"` |
| `DATEPRINTED` | `timestamp(6)` |  | [ADEMPIERE.C_INVOICE.DATEPRINTED](../../../source/data-model/c/c_invoice.md) | `bronze."dateprinted"` |
| `DATEACCT` | `timestamp(6)` | not_null | [ADEMPIERE.C_INVOICE.DATEACCT](../../../source/data-model/c/c_invoice.md) | `bronze."dateacct"` |
| `C_BPARTNER_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_INVOICE.C_BPARTNER_ID](../../../source/data-model/c/c_invoice.md) | `bronze."c_bpartner_id"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.C_INVOICE.C_BPARTNER_LOCATION_ID](../../../source/data-model/c/c_invoice.md) | `bronze."c_bpartner_location_id"` |
| `POREFERENCE` | `varchar` |  | [ADEMPIERE.C_INVOICE.POREFERENCE](../../../source/data-model/c/c_invoice.md) | `bronze."poreference"` |
| `ISDISCOUNTPRINTED` | `boolean` | not_null | [ADEMPIERE.C_INVOICE.ISDISCOUNTPRINTED](../../../source/data-model/c/c_invoice.md) | `CASE bronze."isdiscountprinted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DATEORDERED` | `timestamp(6)` |  | [ADEMPIERE.C_INVOICE.DATEORDERED](../../../source/data-model/c/c_invoice.md) | `bronze."dateordered"` |
| `C_CURRENCY_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_INVOICE.C_CURRENCY_ID](../../../source/data-model/c/c_invoice.md) | `bronze."c_currency_id"` |
| `PAYMENTRULE` | `varchar` | not_null, accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit | [ADEMPIERE.C_INVOICE.PAYMENTRULE](../../../source/data-model/c/c_invoice.md) | `bronze."paymentrule"` |
| `C_PAYMENTTERM_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID" | [ADEMPIERE.C_INVOICE.C_PAYMENTTERM_ID](../../../source/data-model/c/c_invoice.md) | `bronze."c_paymentterm_id"` |
| `C_CHARGE_ID` | `bigint` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.C_INVOICE.C_CHARGE_ID](../../../source/data-model/c/c_invoice.md) | `bronze."c_charge_id"` |
| `CHARGEAMT` | `decimal(38,0)` |  | [ADEMPIERE.C_INVOICE.CHARGEAMT](../../../source/data-model/c/c_invoice.md) | `bronze."chargeamt"` |
| `TOTALLINES` | `decimal(38,1)` | not_null | [ADEMPIERE.C_INVOICE.TOTALLINES](../../../source/data-model/c/c_invoice.md) | `bronze."totallines"` |
| `GRANDTOTAL` | `decimal(38,2)` | not_null | [ADEMPIERE.C_INVOICE.GRANDTOTAL](../../../source/data-model/c/c_invoice.md) | `bronze."grandtotal"` |
| `M_PRICELIST_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | [ADEMPIERE.C_INVOICE.M_PRICELIST_ID](../../../source/data-model/c/c_invoice.md) | `bronze."m_pricelist_id"` |
| `ISTAXINCLUDED` | `boolean` | not_null | [ADEMPIERE.C_INVOICE.ISTAXINCLUDED](../../../source/data-model/c/c_invoice.md) | `CASE bronze."istaxincluded" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_CAMPAIGN_ID` | `bigint` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.C_INVOICE.C_CAMPAIGN_ID](../../../source/data-model/c/c_invoice.md) | `bronze."c_campaign_id"` |
| `C_PROJECT_ID` | `bigint` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.C_INVOICE.C_PROJECT_ID](../../../source/data-model/c/c_invoice.md) | `bronze."c_project_id"` |
| `C_ACTIVITY_ID` | `bigint` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.C_INVOICE.C_ACTIVITY_ID](../../../source/data-model/c/c_invoice.md) | `bronze."c_activity_id"` |
| `ISPAID` | `boolean` | not_null | [ADEMPIERE.C_INVOICE.ISPAID](../../../source/data-model/c/c_invoice.md) | `CASE bronze."ispaid" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_PAYMENT_ID` | `bigint` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | [ADEMPIERE.C_INVOICE.C_PAYMENT_ID](../../../source/data-model/c/c_invoice.md) | `bronze."c_payment_id"` |
| `C_CASHLINE_ID` | `bigint` | relationships → ADEMPIERE__C_CASHLINE."C_CASHLINE_ID" | [ADEMPIERE.C_INVOICE.C_CASHLINE_ID](../../../source/data-model/c/c_invoice.md) | `bronze."c_cashline_id"` |
| `CREATEFROM` | `boolean` |  | [ADEMPIERE.C_INVOICE.CREATEFROM](../../../source/data-model/c/c_invoice.md) | `CASE bronze."createfrom" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `GENERATETO` | `boolean` |  | [ADEMPIERE.C_INVOICE.GENERATETO](../../../source/data-model/c/c_invoice.md) | `CASE bronze."generateto" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SENDEMAIL` | `boolean` | not_null | [ADEMPIERE.C_INVOICE.SENDEMAIL](../../../source/data-model/c/c_invoice.md) | `CASE bronze."sendemail" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_INVOICE.AD_USER_ID](../../../source/data-model/c/c_invoice.md) | `bronze."ad_user_id"` |
| `COPYFROM` | `varchar` |  | [ADEMPIERE.C_INVOICE.COPYFROM](../../../source/data-model/c/c_invoice.md) | `bronze."copyfrom"` |
| `ISSELFSERVICE` | `boolean` | not_null | [ADEMPIERE.C_INVOICE.ISSELFSERVICE](../../../source/data-model/c/c_invoice.md) | `CASE bronze."isselfservice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_ORGTRX_ID` | `bigint` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_INVOICE.AD_ORGTRX_ID](../../../source/data-model/c/c_invoice.md) | `bronze."ad_orgtrx_id"` |
| `USER1_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_INVOICE.USER1_ID](../../../source/data-model/c/c_invoice.md) | `bronze."user1_id"` |
| `USER2_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_INVOICE.USER2_ID](../../../source/data-model/c/c_invoice.md) | `bronze."user2_id"` |
| `C_CONVERSIONTYPE_ID` | `bigint` | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | [ADEMPIERE.C_INVOICE.C_CONVERSIONTYPE_ID](../../../source/data-model/c/c_invoice.md) | `bronze."c_conversiontype_id"` |
| `ISPAYSCHEDULEVALID` | `boolean` | not_null | [ADEMPIERE.C_INVOICE.ISPAYSCHEDULEVALID](../../../source/data-model/c/c_invoice.md) | `CASE bronze."ispayschedulevalid" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `REF_INVOICE_ID` | `bigint` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.C_INVOICE.REF_INVOICE_ID](../../../source/data-model/c/c_invoice.md) | `bronze."ref_invoice_id"` |
| `ISINDISPUTE` | `boolean` | not_null | [ADEMPIERE.C_INVOICE.ISINDISPUTE](../../../source/data-model/c/c_invoice.md) | `CASE bronze."isindispute" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `INVOICECOLLECTIONTYPE` | `varchar` | accepted values `C` Collection Agency, `D` Dunning, `L` Legal Procedure, `U` Uncollectable | [ADEMPIERE.C_INVOICE.INVOICECOLLECTIONTYPE](../../../source/data-model/c/c_invoice.md) | `bronze."invoicecollectiontype"` |
| `M_RMA_ID` | `bigint` | relationships → ADEMPIERE__M_RMA."M_RMA_ID" | [ADEMPIERE.C_INVOICE.M_RMA_ID](../../../source/data-model/c/c_invoice.md) | `bronze."m_rma_id"` |
| `DUNNINGGRACE` | `timestamp(6)` |  | [ADEMPIERE.C_INVOICE.DUNNINGGRACE](../../../source/data-model/c/c_invoice.md) | `bronze."dunninggrace"` |
| `C_DUNNINGLEVEL_ID` | `bigint` | relationships → ADEMPIERE__C_DUNNINGLEVEL."C_DUNNINGLEVEL_ID" | [ADEMPIERE.C_INVOICE.C_DUNNINGLEVEL_ID](../../../source/data-model/c/c_invoice.md) | `bronze."c_dunninglevel_id"` |
| `REVERSAL_ID` | `bigint` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.C_INVOICE.REVERSAL_ID](../../../source/data-model/c/c_invoice.md) | `bronze."reversal_id"` |
| `PROCESSEDON` | `decimal(38,0)` |  | [ADEMPIERE.C_INVOICE.PROCESSEDON](../../../source/data-model/c/c_invoice.md) | `bronze."processedon"` |
| `C_CASHPLANLINE_ID` | `bigint` | relationships → ADEMPIERE__C_CASHPLANLINE."C_CASHPLANLINE_ID" | [ADEMPIERE.C_INVOICE.C_CASHPLANLINE_ID](../../../source/data-model/c/c_invoice.md) | `bronze."c_cashplanline_id"` |
| `C_INVOICE_UU` | `varchar` |  | [ADEMPIERE.C_INVOICE.C_INVOICE_UU](../../../source/data-model/c/c_invoice.md) | `bronze."c_invoice_uu"` |
| `ISFIXEDASSETINVOICE` | `boolean` |  | [ADEMPIERE.C_INVOICE.ISFIXEDASSETINVOICE](../../../source/data-model/c/c_invoice.md) | `CASE bronze."isfixedassetinvoice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `RELATEDINVOICE_ID` | `bigint` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.C_INVOICE.RELATEDINVOICE_ID](../../../source/data-model/c/c_invoice.md) | `bronze."relatedinvoice_id"` |
| `ISOVERRIDECURRENCYRATE` | `boolean` | not_null | [ADEMPIERE.C_INVOICE.ISOVERRIDECURRENCYRATE](../../../source/data-model/c/c_invoice.md) | `CASE bronze."isoverridecurrencyrate" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CURRENCYRATE` | `decimal(38,10)` |  | [ADEMPIERE.C_INVOICE.CURRENCYRATE](../../../source/data-model/c/c_invoice.md) | `bronze."currencyrate"` |
| `CREATELINESFROM` | `varchar` |  | [ADEMPIERE.C_INVOICE.CREATELINESFROM](../../../source/data-model/c/c_invoice.md) | `bronze."createlinesfrom"` |

Description is given for 3 of 72 rows only: `C_ORDER_ID` (Will only be filled if 1:1 Relationship); `C_PAYMENT_ID` (Temporary); `C_CASHLINE_ID` (Temporary).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_INVOICE_ID` | unique | primary-key | the source's primary key |
| `C_INVOICE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CINVOICE |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISSOTRX` | not_null | not-null | the source column is NOT NULL |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `POSTED` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_CINVOICE |
| `C_DOCTYPETARGET_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPETARGET_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPETARGET_CINVOICE |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_CINVOICE |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `ISTRANSFERRED` | not_null | not-null | the source column is NOT NULL |
| `ISPRINTED` | not_null | not-null | the source column is NOT NULL |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_SR_CINVOICE |
| `DATEINVOICED` | not_null | not-null | the source column is NOT NULL |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CINVOICE |
| `C_BPARTNER_LOCATION_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key C_BPLOCATION_CINVOICE |
| `ISDISCOUNTPRINTED` | not_null | not-null | the source column is NOT NULL |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CINVOICE |
| `PAYMENTRULE` | not_null | not-null | the source column is NOT NULL |
| `PAYMENTRULE` | accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_PAYMENTTERM_ID` | not_null | not-null | the source column is NOT NULL |
| `C_PAYMENTTERM_ID` | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID" | foreign-key | foreign key CPAYMENTTERM_CINVOICE |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_CINVOICE |
| `TOTALLINES` | not_null | not-null | the source column is NOT NULL |
| `GRANDTOTAL` | not_null | not-null | the source column is NOT NULL |
| `M_PRICELIST_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRICELIST_ID` | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | foreign-key | foreign key MPRICELIST_CINVOICE |
| `ISTAXINCLUDED` | not_null | not-null | the source column is NOT NULL |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_CINVOICE |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_CINVOICE |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_CINVOICE |
| `ISPAID` | not_null | not-null | the source column is NOT NULL |
| `C_PAYMENT_ID` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | foreign-key | foreign key CPAYMENT_CINVOICE |
| `C_CASHLINE_ID` | relationships → ADEMPIERE__C_CASHLINE."C_CASHLINE_ID" | foreign-key | foreign key CCASHLINE_CINVOICE |
| `SENDEMAIL` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_CINVOICE |
| `ISSELFSERVICE` | not_null | not-null | the source column is NOT NULL |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_CINVOICE |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEUSER1_CINVOICE |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEUSER2_CINVOICE |
| `C_CONVERSIONTYPE_ID` | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | foreign-key | foreign key CCONVERSIONTYPE_CINVOICE |
| `ISPAYSCHEDULEVALID` | not_null | not-null | the source column is NOT NULL |
| `REF_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_REF |
| `ISINDISPUTE` | not_null | not-null | the source column is NOT NULL |
| `INVOICECOLLECTIONTYPE` | accepted values `C` Collection Agency, `D` Dunning, `L` Legal Procedure, `U` Uncollectable | code-list | the application model's list (code-declared; the dictionary can add values) |
| `M_RMA_ID` | relationships → ADEMPIERE__M_RMA."M_RMA_ID" | foreign-key | foreign key MRMA_CINVOICE |
| `C_DUNNINGLEVEL_ID` | relationships → ADEMPIERE__C_DUNNINGLEVEL."C_DUNNINGLEVEL_ID" | foreign-key | foreign key CDUNNINGLEVEL_CINVOICE |
| `REVERSAL_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key REVERSAL_CINVOICE |
| `C_CASHPLANLINE_ID` | relationships → ADEMPIERE__C_CASHPLANLINE."C_CASHPLANLINE_ID" | foreign-key | foreign key CCASHPLANLINE_CINVOICE |
| `RELATEDINVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key RELATEDINVOICE_CINVOICE |
| `ISOVERRIDECURRENCYRATE` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_INVOICE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_INVOICE') }}
)

select
    "C_INVOICE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    case "ISSOTRX" when 'Y' then true when 'N' then false end as "ISSOTRX",
    "DOCUMENTNO",
    "DOCSTATUS",
    "DOCACTION",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    "C_DOCTYPE_ID",
    "C_DOCTYPETARGET_ID",
    "C_ORDER_ID",
    "DESCRIPTION",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    case "ISTRANSFERRED" when 'Y' then true when 'N' then false end as "ISTRANSFERRED",
    case "ISPRINTED" when 'Y' then true when 'N' then false end as "ISPRINTED",
    "SALESREP_ID",
    "DATEINVOICED",
    "DATEPRINTED",
    "DATEACCT",
    "C_BPARTNER_ID",
    "C_BPARTNER_LOCATION_ID",
    "POREFERENCE",
    case "ISDISCOUNTPRINTED" when 'Y' then true when 'N' then false end as "ISDISCOUNTPRINTED",
    "DATEORDERED",
    "C_CURRENCY_ID",
    "PAYMENTRULE",
    "C_PAYMENTTERM_ID",
    "C_CHARGE_ID",
    "CHARGEAMT",
    "TOTALLINES",
    "GRANDTOTAL",
    "M_PRICELIST_ID",
    case "ISTAXINCLUDED" when 'Y' then true when 'N' then false end as "ISTAXINCLUDED",
    "C_CAMPAIGN_ID",
    "C_PROJECT_ID",
    "C_ACTIVITY_ID",
    case "ISPAID" when 'Y' then true when 'N' then false end as "ISPAID",
    "C_PAYMENT_ID",
    "C_CASHLINE_ID",
    case "CREATEFROM" when 'Y' then true when 'N' then false end as "CREATEFROM",
    case "GENERATETO" when 'Y' then true when 'N' then false end as "GENERATETO",
    case "SENDEMAIL" when 'Y' then true when 'N' then false end as "SENDEMAIL",
    "AD_USER_ID",
    "COPYFROM",
    case "ISSELFSERVICE" when 'Y' then true when 'N' then false end as "ISSELFSERVICE",
    "AD_ORGTRX_ID",
    "USER1_ID",
    "USER2_ID",
    "C_CONVERSIONTYPE_ID",
    case "ISPAYSCHEDULEVALID" when 'Y' then true when 'N' then false end as "ISPAYSCHEDULEVALID",
    "REF_INVOICE_ID",
    case "ISINDISPUTE" when 'Y' then true when 'N' then false end as "ISINDISPUTE",
    "INVOICECOLLECTIONTYPE",
    "M_RMA_ID",
    "DUNNINGGRACE",
    "C_DUNNINGLEVEL_ID",
    "REVERSAL_ID",
    "PROCESSEDON",
    "C_CASHPLANLINE_ID",
    "C_INVOICE_UU",
    case "ISFIXEDASSETINVOICE" when 'Y' then true when 'N' then false end as "ISFIXEDASSETINVOICE",
    "RELATEDINVOICE_ID",
    case "ISOVERRIDECURRENCYRATE" when 'Y' then true when 'N' then false end as "ISOVERRIDECURRENCYRATE",
    "CURRENCYRATE",
    "CREATELINESFROM",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
