---
title: "C_INVOICE"
order: 94
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e2bb5e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_INVOICE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Invoice`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_invoice_id` | numeric(10,0) | PK | yes | Invoice |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `issotrx` | character(1) |  | yes | Sales Transaction |  |  |  |
| `documentno` | character varying(30) |  | yes | Document No |  |  |  |
| `docstatus` | character(2) |  | yes | Document Status |  |  |  |
| `docaction` | character(2) |  | yes | Document Action |  |  |  |
| `processing` | character(1) |  |  | Process Now |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `posted` | character(1) |  | yes | Posted |  |  |  |
| `c_doctype_id` | numeric(10,0) |  | yes | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `c_doctypetarget_id` | numeric(10,0) |  | yes | Target Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `c_order_id` | numeric(10,0) |  |  | Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isapproved` | character(1) |  | yes | Approved |  |  |  |
| `istransferred` | character(1) |  | yes | Transferred |  |  |  |
| `isprinted` | character(1) |  | yes | Printed |  |  |  |
| `salesrep_id` | numeric(10,0) |  |  | Sales Representative | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `dateinvoiced` | timestamp without time zone |  | yes | Date Invoiced |  |  |  |
| `dateprinted` | timestamp without time zone |  |  | Date Printed |  |  |  |
| `dateacct` | timestamp without time zone |  | yes | Account Date |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  | yes | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_bpartner_location_id` | numeric(10,0) |  | yes | Partner Location | [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) |  |  |
| `poreference` | character varying(20) |  |  | Order Reference |  |  |  |
| `isdiscountprinted` | character(1) |  | yes | Discount Printed |  |  |  |
| `dateordered` | timestamp without time zone |  |  | Date Ordered |  |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `paymentrule` | character(1) |  | yes | Payment Rule |  |  |  |
| `c_paymentterm_id` | numeric(10,0) |  | yes | Payment Term | [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) |  |  |
| `c_charge_id` | numeric(10,0) |  |  | Charge | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `chargeamt` | numeric |  |  | Charge amount |  |  |  |
| `totallines` | numeric |  | yes | Total Lines |  |  |  |
| `grandtotal` | numeric |  | yes | Grand Total |  |  |  |
| `m_pricelist_id` | numeric(10,0) |  | yes | Price List | [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) |  |  |
| `istaxincluded` | character(1) |  | yes | Price includes Tax |  |  |  |
| `c_campaign_id` | numeric(10,0) |  |  | Campaign | [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) |  |  |
| `c_project_id` | numeric(10,0) |  |  | Project | [C_PROJECT](../../../source/data-model/c/c_project.md) |  |  |
| `c_activity_id` | numeric(10,0) |  |  | Activity | [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  |  |
| `ispaid` | character(1) |  | yes | Paid |  |  |  |
| `c_payment_id` | numeric(10,0) |  |  | Payment | [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  |
| `c_cashline_id` | numeric(10,0) |  |  | Cash Journal Line | [C_CASHLINE](../../../source/data-model/c/c_cashline.md) |  |  |
| `createfrom` | character(1) |  |  | Create lines from |  |  |  |
| `generateto` | character(1) |  |  | Generate To |  |  |  |
| `sendemail` | character(1) |  | yes | Send EMail |  |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `copyfrom` | character(1) |  |  | Copy From |  |  |  |
| `isselfservice` | character(1) |  | yes | Self-Service |  |  |  |
| `ad_orgtrx_id` | numeric(10,0) |  |  | Trx Organization |  |  |  |
| `user1_id` | numeric(10,0) |  |  | User Element List 1 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `user2_id` | numeric(10,0) |  |  | User Element List 2 | [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  |  |
| `c_conversiontype_id` | numeric(10,0) |  |  | Currency Type | [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) |  |  |
| `ispayschedulevalid` | character(1) |  | yes | Pay Schedule valid |  |  |  |
| `ref_invoice_id` | numeric(10,0) |  |  | Referenced Invoice |  |  |  |
| `isindispute` | character(1) |  | yes | In Dispute |  |  |  |
| `invoicecollectiontype` | character(1) |  |  | Collection Status |  |  |  |
| `m_rma_id` | numeric(10,0) |  |  | RMA | [M_RMA](../../../source/data-model/m/m_rma.md) |  |  |
| `dunninggrace` | timestamp without time zone |  |  | Dunning Grace Date |  |  |  |
| `c_dunninglevel_id` | numeric(10,0) |  |  | Dunning Level | [C_DUNNINGLEVEL](../../../source/data-model/c/c_dunninglevel.md) |  |  |
| `reversal_id` | numeric(10,0) |  |  | Reversal ID | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `processedon` | numeric |  |  | Processed On |  |  |  |
| `c_cashplanline_id` | numeric(10,0) |  |  | Cash Plan Line | [C_CASHPLANLINE](../../../source/data-model/c/c_cashplanline.md) |  |  |
| `c_invoice_uu` | character varying(36) |  |  | C_Invoice_UU |  |  |  |
| `isfixedassetinvoice` | character(1) |  |  | Is Fixed Asset Invoice |  |  |  |
| `relatedinvoice_id` | numeric(10,0) |  |  | Related Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `isoverridecurrencyrate` | character(1) |  | yes | Override Currency Conversion Rate |  |  |  |
| `currencyrate` | numeric |  |  | Rate |  |  |  |
| `createlinesfrom` | character(1) |  |  | Create lines from |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_invoice.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_invoice.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | c_invoice.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_invoice.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | c_invoice.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_CAMPAIGN](../../../source/data-model/c/c_campaign.md) | c_invoice.c_campaign_id → c_campaign.c_campaign_id | NO ACTION |
| [C_CASHLINE](../../../source/data-model/c/c_cashline.md) | c_invoice.c_cashline_id → c_cashline.c_cashline_id | NO ACTION |
| [C_CASHPLANLINE](../../../source/data-model/c/c_cashplanline.md) | c_invoice.c_cashplanline_id → c_cashplanline.c_cashplanline_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | c_invoice.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_CONVERSIONTYPE](../../../source/data-model/c/c_conversiontype.md) | c_invoice.c_conversiontype_id → c_conversiontype.c_conversiontype_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_invoice.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | c_invoice.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_DUNNINGLEVEL](../../../source/data-model/c/c_dunninglevel.md) | c_invoice.c_dunninglevel_id → c_dunninglevel.c_dunninglevel_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | c_invoice.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.ref_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_invoice.c_order_id → c_order.c_order_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_invoice.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) | c_invoice.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_invoice.c_project_id → c_project.c_project_id | NO ACTION |
| [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | c_invoice.m_pricelist_id → m_pricelist.m_pricelist_id | NO ACTION |
| [M_RMA](../../../source/data-model/m/m_rma.md) | c_invoice.m_rma_id → m_rma.m_rma_id | NO ACTION |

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

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 8 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read, update |  |  |
| component | `org.adempiere.ui` | read, update |  |  |
| component | `org.adempiere.ui.zk` | update |  |  |
| component | `org.adempiere.base.callout` | read |  |  |
| routine | [asu_get1099bucket](../../../source/logic/asu_get1099bucket.md) | read |  |  |
| routine | `c_dunning_line_v` | read |  |  |
| routine | `c_dunning_line_vt` | read |  |  |
| routine | `c_invoice_candidate_v` | read |  |  |
| routine | `c_invoice_header_v` | read |  |  |
| routine | `c_invoice_header_vt` | read |  |  |
| routine | `c_invoice_linetax_v` | read |  |  |
| routine | `c_invoice_linetax_vt` | read |  |  |
| routine | `c_invoice_v` | read |  |  |
| routine | `c_invoice_v1` | read |  |  |
| routine | `c_payselection_remittance_v` | read |  |  |
| routine | `c_payselection_remittance_vt` | read |  |  |
| routine | [currencyConvertInvoice](../../../source/logic/currencyconvertinvoice.md) | read |  |  |
| routine | [get1099bucket](../../../source/logic/get1099bucket.md) | read |  |  |
| routine | [invoiceDiscount](../../../source/logic/invoicediscount.md) | read |  |  |
| routine | [invoiceWriteOff](../../../source/logic/invoicewriteoff.md) | read |  |  |
| routine | `m_inout_createfrom_v` | read |  |  |
| routine | `rv_c_invoice` | read |  |  |
| routine | `rv_c_invoice_customerprodqtr` | read |  |  |
| routine | `rv_c_invoice_customervendqtr` | read |  |  |
| routine | `rv_c_invoice_day` | read |  |  |
| routine | `rv_c_invoice_month` | read |  |  |
| routine | `rv_c_invoice_prodmonth` | read |  |  |
| routine | `rv_c_invoice_productmonth` | read |  |  |
| routine | `rv_c_invoice_productqtr` | read |  |  |
| routine | `rv_c_invoice_prodweek` | read |  |  |
| routine | `rv_c_invoice_vendormonth` | read |  |  |
| routine | `rv_c_invoice_week` | read |  |  |
| routine | `rv_c_invoicetax` | read |  |  |
| routine | `rv_commissionrundetail` | read |  |  |
| routine | `rv_unposted` | read |  |  |
| routine | `rv_unprocessed` | read |  |  |
| routine | `t_invoicegl_v` | read |  |  |
| routine | `t_invoicegl_vt` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.c_invoice.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
