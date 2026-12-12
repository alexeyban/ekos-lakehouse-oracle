---
title: "C_INVOICE"
order: 94
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.49b2ba
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_INVOICE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Invoice`, access level 1 - Org.

## Columns

72 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_invoice_id` | Invoice | numeric(10,0) | PK | yes |  | Invoice Identifier |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `issotrx` | Sales Transaction | character(1) |  | yes | `Y` yes, `N` no | This is a Sales Transaction; default `'Y'::bpchar` |
| `documentno` | Document No | character varying(30) |  | yes |  | Document sequence number of the document |
| `docstatus` | Document Status | character(2) |  | yes | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document |
| `docaction` | Document Action | character(2) |  | yes | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `posted` | Posted | character(1) |  | yes | `Y` yes, `N` no | Posting status; default `'N'::bpchar` |
| `c_doctype_id` | Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | yes |  | Document type or rules |
| `c_doctypetarget_id` | Target Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) (code) | yes |  | Target document type for conversing documents |
| `c_order_id` | Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) |  |  | Order |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `isapproved` | Approved | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document requires approval; default `'N'::bpchar` |
| `istransferred` | Transferred | character(1) |  | yes | `Y` yes, `N` no | Transferred to General Ledger (i.e. accounted); default `'N'::bpchar` |
| `isprinted` | Printed | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document / line is printed; default `'N'::bpchar` |
| `salesrep_id` | Sales Representative | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) (code) |  |  | Sales Representative or Company Agent |
| `dateinvoiced` | Date Invoiced | timestamp without time zone |  | yes |  | Date printed on Invoice |
| `dateprinted` | Date Printed | timestamp without time zone |  |  |  | Date the document was printed. |
| `dateacct` | Account Date | timestamp without time zone |  | yes |  | Accounting Date |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | yes |  | Identifies a Business Partner |
| `c_bpartner_location_id` | Partner Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | yes |  | Identifies the (ship to) address for this Business Partner |
| `poreference` | Order Reference | character varying(20) |  |  |  | Transaction Reference Number (Sales Order, Purchase Order) of your Business Partner |
| `isdiscountprinted` | Discount Printed | character(1) |  | yes | `Y` yes, `N` no | Print Discount on Invoice and Order; default `'Y'::bpchar` |
| `dateordered` | Date Ordered | timestamp without time zone |  |  |  | Date of Order |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes |  | The Currency for this record |
| `paymentrule` | Payment Rule | character(1) |  | yes | `B` Cash, `D` Direct Debit, `K` Credit Card, [4 more](#codes) | How you pay the invoice |
| `c_paymentterm_id` | Payment Term | numeric(10,0) | → [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) | yes |  | The terms of Payment (timing, discount) |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  | Additional document charges |
| `chargeamt` | Charge amount | numeric |  |  |  | Charge Amount; default `0` |
| `totallines` | Total Lines | numeric |  | yes |  | Total of all document lines; default `0` |
| `grandtotal` | Grand Total | numeric |  | yes |  | Total amount of document; default `0` |
| `m_pricelist_id` | Price List | numeric(10,0) | → [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | yes |  | Unique identifier of a Price List |
| `istaxincluded` | Price includes Tax | character(1) |  | yes | `Y` yes, `N` no | Tax is included in the price; default `'N'::bpchar` |
| `c_campaign_id` | Campaign | numeric(10,0) | → [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  | Marketing Campaign |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  | Financial Project |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  | Business Activity |
| `ispaid` | Paid | character(1) |  | yes | `Y` yes, `N` no | The document is fully paid; default `'N'::bpchar` |
| `c_payment_id` | Payment | numeric(10,0) | → [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  | Payment identifier |
| `c_cashline_id` | Cash Journal Line | numeric(10,0) | → [C_CASHLINE](../../../source/data-model/c/c_cashline.md) |  |  | Cash Journal Line |
| `createfrom` | Create lines from | character(1) |  |  |  | Process which will generate a new document lines based on an existing document |
| `generateto` | Generate To | character(1) |  |  |  | Generate To |
| `sendemail` | Send EMail | character(1) |  | yes | `Y` yes, `N` no | Enable sending Document EMail; named like personal data (email) but a yes/no flag; default `'N'::bpchar` |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `copyfrom` | Copy From | character(1) |  |  |  | Copy From Record |
| `isselfservice` | Self-Service | character(1) |  | yes | `Y` yes, `N` no | This is a Self-Service entry or this entry can be changed via Self-Service; default `'N'::bpchar` |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) |  |  |  | Performing or initiating organization |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  | User defined list element #1 |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  |  | User defined list element #2 |
| `c_conversiontype_id` | Currency Type | numeric(10,0) | → [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) |  |  | Currency Conversion Rate Type |
| `ispayschedulevalid` | Pay Schedule valid | character(1) |  | yes | `Y` yes, `N` no | Is the Payment Schedule is valid; default `'N'::bpchar` |
| `ref_invoice_id` | Referenced Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  | Referenced Invoice |
| `isindispute` | In Dispute | character(1) |  | yes | `Y` yes, `N` no | Document is in dispute; default `'N'::bpchar` |
| `invoicecollectiontype` | Collection Status | character(1) |  |  | `C` Collection Agency, `D` Dunning, `L` Legal Procedure, [1 more](#codes) | Invoice Collection Status |
| `m_rma_id` | RMA | numeric(10,0) | → [M_RMA](../../../source/data-model/m/m_rma.md) |  |  | Return Material Authorization |
| `dunninggrace` | Dunning Grace Date | timestamp without time zone |  |  |  | Dunning Grace Date |
| `c_dunninglevel_id` | Dunning Level | numeric(10,0) | → [C_DUNNINGLEVEL](../../../source/data-model/c/c_dunninglevel.md) |  |  | Dunning Level |
| `reversal_id` | Reversal ID | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) (code) |  |  | ID of document reversal |
| `processedon` | Processed On | numeric |  |  |  | The date+time (expressed in decimal format) when the document has been processed |
| `c_cashplanline_id` | Cash Plan Line | numeric(10,0) | → [C_CASHPLANLINE](../../../source/data-model/c/c_cashplanline.md) |  |  | Cash Plan Line; default `NULL::numeric` |
| `c_invoice_uu` | C_Invoice_UU | character varying(36) |  |  |  | C_Invoice_UU; default `NULL::character varying` |
| `isfixedassetinvoice` | Is Fixed Asset Invoice | character(1) |  |  | `Y` yes, `N` no | Is Fixed Asset Invoice |
| `relatedinvoice_id` | Related Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) (code) |  |  | Related Invoice; default `NULL::numeric` |
| `isoverridecurrencyrate` | Override Currency Conversion Rate | character(1) |  | yes | `Y` yes, `N` no | Override Currency Conversion Rate; default `'N'::bpchar` |
| `currencyrate` | Rate | numeric |  |  |  | Currency Conversion Rate |
| `createlinesfrom` | Create lines from | character(1) |  |  |  | Process which will generate a new document lines based on an existing document; default `NULL::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `c_invoice.c_invoice_createfrom_check` | `createfrom = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_invoice.c_invoice_generateto_check` | `generateto = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_invoice.c_invoice_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_invoice.c_invoice_isapproved_check` | `isapproved = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_invoice.c_invoice_isdiscountprinted_check` | `isdiscountprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_invoice.c_invoice_isfixedassetinvoice_check` | `isfixedassetinvoice = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_invoice.c_invoice_isoverridecurrencyrate_check` | `isoverridecurrencyrate = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_invoice.c_invoice_ispaid_check` | `ispaid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_invoice.c_invoice_isprinted_check` | `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_invoice.c_invoice_issotrx_check` | `issotrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_invoice.c_invoice_istaxincluded_check` | `istaxincluded = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_invoice.c_invoice_istransferred_check` | `istransferred = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_invoice.c_invoice_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 21 rows).

| table | columns |
|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_invoice.ad_org_id → ad_org.ad_org_id |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_invoice.ad_user_id → ad_user.ad_user_id |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | c_invoice.c_activity_id → c_activity.c_activity_id |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_invoice.c_bpartner_id → c_bpartner.c_bpartner_id |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | c_invoice.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | c_invoice.c_campaign_id → c_campaign.c_campaign_id |
| [C_CASHLINE](../../../source/data-model/c/c_cashline.md) | c_invoice.c_cashline_id → c_cashline.c_cashline_id |
| [C_CASHPLANLINE](../../../source/data-model/c/c_cashplanline.md) | c_invoice.c_cashplanline_id → c_cashplanline.c_cashplanline_id |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | c_invoice.c_charge_id → c_charge.c_charge_id |
| [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) | c_invoice.c_conversiontype_id → c_conversiontype.c_conversiontype_id |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_invoice.c_currency_id → c_currency.c_currency_id |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | c_invoice.c_doctype_id → c_doctype.c_doctype_id |
| [C_DUNNINGLEVEL](../../../source/data-model/c/c_dunninglevel.md) | c_invoice.c_dunninglevel_id → c_dunninglevel.c_dunninglevel_id |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | c_invoice.user1_id → c_elementvalue.c_elementvalue_id |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.ref_invoice_id → c_invoice.c_invoice_id |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_invoice.c_order_id → c_order.c_order_id |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_invoice.c_payment_id → c_payment.c_payment_id |
| [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) | c_invoice.c_paymentterm_id → c_paymentterm.c_paymentterm_id |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_invoice.c_project_id → c_project.c_project_id |
| [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | c_invoice.m_pricelist_id → m_pricelist.m_pricelist_id |
| [M_RMA](../../../source/data-model/m/m_rma.md) | c_invoice.m_rma_id → m_rma.m_rma_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_ASSET_ADDITION](../../../source/data-model/a/a_asset_addition.md) | a_asset_addition.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [A_ASSET_DISPOSED](../../../source/data-model/a/a_asset_disposed.md) | a_asset_disposed.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_ALLOCATIONLINE](../../../source/data-model/c/c_allocationline.md) | c_allocationline.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_BANKSTATEMENTLINE](../../../source/data-model/c/c_bankstatementline.md) | c_bankstatementline.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_CASHLINE](../../../source/data-model/c/c_cashline.md) | c_cashline.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_COMMISSIONRUN](../../../source/data-model/c/c_commissionrun.md) | c_commissionrun.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_DUNNINGRUNLINE](../../../source/data-model/c/c_dunningrunline.md) | c_dunningrunline.c_invoice_id → c_invoice.c_invoice_id | SET NULL |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.ref_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_INVOICEBATCHLINE](../../../source/data-model/c/c_invoicebatchline.md) | c_invoicebatchline.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_invoiceline.c_invoice_id → c_invoice.c_invoice_id | CASCADE |
| [C_INVOICEPAYSCHEDULE](../../../source/data-model/c/c_invoicepayschedule.md) | c_invoicepayschedule.c_invoice_id → c_invoice.c_invoice_id | CASCADE |
| [C_INVOICETAX](../../../source/data-model/c/c_invoicetax.md) | c_invoicetax.c_invoice_id → c_invoice.c_invoice_id | CASCADE |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_payment.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_PAYMENTALLOCATE](../../../source/data-model/c/c_paymentallocate.md) | c_paymentallocate.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) | c_paymenttransaction.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_PAYSELECTIONLINE](../../../source/data-model/c/c_payselectionline.md) | c_payselectionline.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_RECURRING](../../../source/data-model/c/c_recurring.md) | c_recurring.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_RECURRING_RUN](../../../source/data-model/c/c_recurring_run.md) | c_recurring_run.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_TAXDECLARATIONLINE](../../../source/data-model/c/c_taxdeclarationline.md) | c_taxdeclarationline.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [DD_ORDER](../../../source/data-model/dd/dd_order.md) | dd_order.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| `I_BANKSTATEMENT` | i_bankstatement.c_invoice_id → c_invoice.c_invoice_id | SET NULL |
| `I_INVOICE` | i_invoice.c_invoice_id → c_invoice.c_invoice_id | SET NULL |
| `I_PAYMENT` | i_payment.c_invoice_id → c_invoice.c_invoice_id | SET NULL |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_inout.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [M_INOUTCONFIRM](../../../source/data-model/m/m_inoutconfirm.md) | m_inoutconfirm.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [M_SHIPPINGTRANSACTION](../../../source/data-model/m/m_shippingtransaction.md) | m_shippingtransaction.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.c_invoicerequest_id → c_invoice.c_invoice_id | NO ACTION |
| [R_REQUESTACTION](../../../source/data-model/r/r_requestaction.md) | r_requestaction.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| `T_INVOICEGL` | t_invoicegl.c_invoice_id → c_invoice.c_invoice_id | CASCADE |

```mermaid
erDiagram
  AD_ORG ||--o{ C_INVOICE : ""
  AD_USER ||--o{ C_INVOICE : ""
  C_ACTIVITY ||--o{ C_INVOICE : ""
  C_BPARTNER ||--o{ C_INVOICE : ""
  C_BPARTNER_LOCATION ||--o{ C_INVOICE : ""
  C_CAMPAIGN ||--o{ C_INVOICE : ""
  C_CASHLINE ||--o{ C_INVOICE : ""
  C_CASHPLANLINE ||--o{ C_INVOICE : ""
  C_CHARGE ||--o{ C_INVOICE : ""
  C_CONVERSIONTYPE ||--o{ C_INVOICE : ""
  C_CURRENCY ||--o{ C_INVOICE : ""
  C_DOCTYPE ||--o{ C_INVOICE : ""
  C_DUNNINGLEVEL ||--o{ C_INVOICE : ""
  C_ELEMENTVALUE ||--o{ C_INVOICE : ""
  C_INVOICE ||--o{ A_ASSET_ADDITION : ""
  C_INVOICE ||--o{ A_ASSET_DISPOSED : ""
  C_INVOICE ||--o{ C_ALLOCATIONLINE : ""
  C_INVOICE ||--o{ C_BANKSTATEMENTLINE : ""
  C_INVOICE ||--o{ C_CASHLINE : ""
  C_INVOICE ||--o{ C_COMMISSIONRUN : ""
  C_INVOICE ||--o{ C_DUNNINGRUNLINE : ""
  C_INVOICE ||--o{ C_INVOICE : ""
  C_INVOICE ||--o{ C_INVOICEBATCHLINE : ""
  C_INVOICE ||--o{ C_INVOICELINE : ""
  C_INVOICE ||--o{ C_INVOICEPAYSCHEDULE : ""
  C_INVOICE ||--o{ C_INVOICETAX : ""
  C_INVOICE ||--o{ C_PAYMENT : ""
  C_INVOICE ||--o{ C_PAYMENTALLOCATE : ""
  C_INVOICE ||--o{ C_PAYMENTTRANSACTION : ""
  C_ORDER ||--o{ C_INVOICE : ""
  C_PAYMENT ||--o{ C_INVOICE : ""
  C_PAYMENTTERM ||--o{ C_INVOICE : ""
```

17 more neighbour(s) not drawn.

## Codes

The values the application's code names for 5 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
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
| `DOCBASETYPE` | `APC` | AP Credit Memo |
| `DOCBASETYPE` | `API` | AP Invoice |
| `DOCBASETYPE` | `APP` | AP Payment |
| `DOCBASETYPE` | `ARC` | AR Credit Memo |
| `DOCBASETYPE` | `ARF` | AR Pro Forma Invoice |
| `DOCBASETYPE` | `ARI` | AR Invoice |
| `DOCBASETYPE` | `ARR` | AR Receipt |
| `DOCBASETYPE` | `CMA` | Payment Allocation |
| `DOCBASETYPE` | `CMB` | Bank Statement |
| `DOCBASETYPE` | `CMC` | Cash Journal |
| `DOCBASETYPE` | `DOO` | Distribution Order |
| `DOCBASETYPE` | `FAA` | Fixed Assets Addition |
| `DOCBASETYPE` | `FAD` | Fixed Assets Disposal |
| `DOCBASETYPE` | `FDP` | Fixed Assets Depreciation |
| `DOCBASETYPE` | `GLD` | GL Document |
| `DOCBASETYPE` | `GLJ` | GL Journal |
| `DOCBASETYPE` | `HRP` | Payroll |
| `DOCBASETYPE` | `MCC` | Manufacturing Cost Collector |
| `DOCBASETYPE` | `MMI` | Material Physical Inventory |
| `DOCBASETYPE` | `MMM` | Material Movement |
| `DOCBASETYPE` | `MMP` | Material Production |
| `DOCBASETYPE` | `MMR` | Material Receipt |
| `DOCBASETYPE` | `MMS` | Material Delivery |
| `DOCBASETYPE` | `MOF` | Maintenance Order |
| `DOCBASETYPE` | `MOP` | Manufacturing Order |
| `DOCBASETYPE` | `MQO` | Quality Order |
| `DOCBASETYPE` | `MXI` | Match Invoice |
| `DOCBASETYPE` | `MXP` | Match PO |
| `DOCBASETYPE` | `PJI` | Project Issue |
| `DOCBASETYPE` | `POO` | Purchase Order |
| `DOCBASETYPE` | `POR` | Purchase Requisition |
| `DOCBASETYPE` | `SOO` | Sales Order |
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
| `INVOICECOLLECTIONTYPE` | `C` | Collection Agency |
| `INVOICECOLLECTIONTYPE` | `D` | Dunning |
| `INVOICECOLLECTIONTYPE` | `L` | Legal Procedure |
| `INVOICECOLLECTIONTYPE` | `U` | Uncollectable |
| `PAYMENTRULE` | `B` | Cash |
| `PAYMENTRULE` | `D` | Direct Debit |
| `PAYMENTRULE` | `K` | Credit Card |
| `PAYMENTRULE` | `M` | Mixed POS Payment |
| `PAYMENTRULE` | `P` | On Credit |
| `PAYMENTRULE` | `S` | Check |
| `PAYMENTRULE` | `T` | Direct Deposit |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 8 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read, update |
| component | `org.adempiere.ui` | read, update |
| component | `org.adempiere.ui.zk` | update |
| component | `org.adempiere.base.callout` | read |
| routine | [asu_get1099bucket](../../../source/logic/asu_get1099bucket.md) | read |
| routine | `c_dunning_line_v` | read |
| routine | `c_dunning_line_vt` | read |
| routine | `c_invoice_candidate_v` | read |
| routine | `c_invoice_header_v` | read |
| routine | `c_invoice_header_vt` | read |
| routine | `c_invoice_linetax_v` | read |
| routine | `c_invoice_linetax_vt` | read |
| routine | `c_invoice_v` | read |
| routine | `c_invoice_v1` | read |
| routine | `c_payselection_remittance_v` | read |
| routine | `c_payselection_remittance_vt` | read |
| routine | [currencyConvertInvoice](../../../source/logic/currencyconvertinvoice.md) | read |
| routine | [get1099bucket](../../../source/logic/get1099bucket.md) | read |
| routine | [invoiceDiscount](../../../source/logic/invoicediscount.md) | read |
| routine | [invoiceWriteOff](../../../source/logic/invoicewriteoff.md) | read |
| routine | `m_inout_createfrom_v` | read |
| routine | `rv_c_invoice` | read |
| routine | `rv_c_invoice_customerprodqtr` | read |
| routine | `rv_c_invoice_customervendqtr` | read |
| routine | `rv_c_invoice_day` | read |
| routine | `rv_c_invoice_month` | read |
| routine | `rv_c_invoice_prodmonth` | read |
| routine | `rv_c_invoice_productmonth` | read |
| routine | `rv_c_invoice_productqtr` | read |
| routine | `rv_c_invoice_prodweek` | read |
| routine | `rv_c_invoice_vendormonth` | read |
| routine | `rv_c_invoice_week` | read |
| routine | `rv_c_invoicetax` | read |
| routine | `rv_commissionrundetail` | read |
| routine | `rv_unposted` | read |
| routine | `rv_unprocessed` | read |
| routine | `t_invoicegl_v` | read |
| routine | `t_invoicegl_vt` | read |

## Schema history

99 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2025-04-21T11:45 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2025-04-21T11:45 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2025-04-21T11:45 | iD13 | `add_column` | C_Employee_ID | IDEMPIERE-5598 |
| 2025-04-21T11:45 | iD13 | `add_column` | C_Employee_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-09-06T13:33 | i9 | `add_column` | CreateLinesFrom | IDEMPIERE-5396 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |
| `model_column_missing` | `columns.C_Employee_ID` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_invoice.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
