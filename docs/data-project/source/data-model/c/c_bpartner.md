---
title: "C_BPARTNER"
order: 25
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.bb6f7e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_BPARTNER

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BPartner`, access level 3 - Client - Org.

## Columns

74 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_bpartner_id` | Business Partner | numeric(10,0) | PK | yes |  | Identifies a Business Partner |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `value` | Search Key | character varying(40) |  | yes |  | Search key for the record in the format required - must be unique |
| `name` | Name | character varying(120) |  | yes |  | Alphanumeric identifier of the entity |
| `name2` | Name 2 | character varying(60) |  |  |  | Additional Name |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `issummary` | Summary Level | character(1) |  | yes | `Y` yes, `N` no | This is a summary entity; default `'N'::bpchar` |
| `c_bp_group_id` | Business Partner Group | numeric(10,0) | → [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) | yes |  | Business Partner Group |
| `isonetime` | One time transaction | character(1) |  | yes | `Y` yes, `N` no | One time transaction; default `'N'::bpchar` |
| `isprospect` | Prospect | character(1) |  | yes | `Y` yes, `N` no | Indicates this is a Prospect; default `'N'::bpchar` |
| `isvendor` | Vendor | character(1) |  | yes | `Y` yes, `N` no | Indicates if this Business Partner is a Vendor; default `'N'::bpchar` |
| `iscustomer` | Customer | character(1) |  | yes | `Y` yes, `N` no | Indicates if this Business Partner is a Customer; default `'Y'::bpchar` |
| `isemployee` | Employee | character(1) |  | yes | `Y` yes, `N` no | Indicates if  this Business Partner is an employee; default `'N'::bpchar` |
| `issalesrep` | Sales Representative | character(1) |  | yes | `Y` yes, `N` no | Indicates if  the business partner is a sales representative or company agent; default `'N'::bpchar` |
| `referenceno` | Reference No | character varying(40) |  |  |  | Your customer or vendor number at the Business Partner&#039;s site |
| `duns` | D-U-N-S | character varying(11) |  |  |  | Dun &amp; Bradstreet Number |
| `url` | URL | character varying(120) |  |  |  | Full URL address - e.g. http://www.idempiere.org |
| `ad_language` | Language | character varying(6) | → [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) |  |  | Language for this entity |
| `taxid` | Tax ID | character varying(20) |  |  |  | Tax Identification |
| `istaxexempt` | SO Tax exempt | character(1) |  |  | `Y` yes, `N` no | Business partner is exempt from tax on sales; default `'N'::bpchar` |
| `c_invoiceschedule_id` | Invoice Schedule | numeric(10,0) | → [C_INVOICESCHEDULE](../../../source/data-model/c/c_invoiceschedule.md) |  |  | Schedule for generating Invoices |
| `rating` | Rating | character(1) |  |  |  | Classification or Importance |
| `salesvolume` | Sales Volume in 1.000 | numeric(10,0) |  |  |  | Total Volume of Sales in Thousands of Currency |
| `numberemployees` | Employees | numeric(10,0) |  |  |  | Number of employees |
| `naics` | NAICS/SIC | character varying(6) |  |  |  | Standard Industry Code or its successor NAIC - http://www.osha.gov/oshstats/sicser.html |
| `firstsale` | First Sale | timestamp without time zone |  |  |  | Date of First Sale |
| `acqusitioncost` | Acquisition Cost | numeric |  |  |  | The cost of gaining the prospect as a customer; default `0` |
| `potentiallifetimevalue` | Potential Life Time Value | numeric |  |  |  | Total Revenue expected; default `0` |
| `actuallifetimevalue` | Actual Life Time Value | numeric |  |  |  | Actual Life Time Revenue; default `0` |
| `shareofcustomer` | Share | numeric(10,0) |  |  |  | Share of Customer&#039;s business as a percentage |
| `paymentrule` | Payment Rule | character(1) |  |  | `B` Cash, `D` Direct Debit, `K` Credit Card, [4 more](#codes) | How you pay the invoice |
| `so_creditlimit` | Credit Limit | numeric |  |  |  | Total outstanding invoice amounts allowed; default `0` |
| `so_creditused` | Credit Used | numeric |  |  |  | Current open balance; default `0` |
| `c_paymentterm_id` | Payment Term | numeric(10,0) | → [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) |  |  | The terms of Payment (timing, discount) |
| `m_pricelist_id` | Price List | numeric(10,0) | → [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) |  |  | Unique identifier of a Price List |
| `m_discountschema_id` | Discount Schema | numeric(10,0) | → [M_DISCOUNTSCHEMA](../../../source/data-model/m/m_discountschema.md) |  |  | Schema to calculate the trade discount percentage |
| `c_dunning_id` | Dunning | numeric(10,0) | → [C_DUNNING](../../../source/data-model/c/c_dunning.md) |  |  | Dunning Rules for overdue invoices |
| `isdiscountprinted` | Discount Printed | character(1) |  |  | `Y` yes, `N` no | Print Discount on Invoice and Order; default `'Y'::bpchar` |
| `so_description` | Order Description | character varying(255) |  |  |  | Description to be used on orders |
| `poreference` | Order Reference | character varying(20) |  |  |  | Transaction Reference Number (Sales Order, Purchase Order) of your Business Partner |
| `paymentrulepo` | Payment Rule | character(1) |  |  | `B` Cash, `D` Direct Debit, `K` Credit Card, [4 more](#codes) | Purchase payment option |
| `po_pricelist_id` | Purchase Price List | numeric(10,0) | → [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) (code) |  |  | Price List used by this Business Partner |
| `po_discountschema_id` | PO Discount Schema | numeric(10,0) | → [M_DISCOUNTSCHEMA](../../../source/data-model/m/m_discountschema.md) (code) |  |  | Schema to calculate the purchase trade discount percentage |
| `po_paymentterm_id` | PO Payment Term | numeric(10,0) | → [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) (code) |  |  | Payment rules for a purchase order |
| `documentcopies` | Document Copies | numeric(10,0) |  |  |  | Number of copies to be printed |
| `c_greeting_id` | Greeting | numeric(10,0) | → [C_GREETING](../../../source/data-model/c/c_greeting.md) |  |  | Greeting to print on correspondence |
| `invoicerule` | Invoice Rule | character(1) |  |  | `D` After Delivery, `I` Immediate, `O` After Order delivered, [1 more](#codes) | Frequency and method of invoicing |
| `deliveryrule` | Delivery Rule | character(1) |  |  | `A` Availability, `F` Force, `L` Complete Line, [3 more](#codes) | Defines the timing of Delivery |
| `freightcostrule` | Freight Cost Rule | character(1) |  |  | `C` Calculated, `F` Fix price, `I` Freight included, [2 more](#codes) | Method for charging Freight |
| `deliveryviarule` | Delivery Via | character(1) |  |  | `D` Delivery, `P` Pickup, `S` Shipper | How the order will be delivered |
| `salesrep_id` | Sales Representative | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | Sales Representative or Company Agent |
| `sendemail` | Send EMail | character(1) |  | yes | `Y` yes, `N` no | Enable sending Document EMail; named like personal data (email) but a yes/no flag; default `'N'::bpchar` |
| `bpartner_parent_id` | Partner Parent | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  | Business Partner Parent |
| `invoice_printformat_id` | Invoice Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  | Print Format for printing Invoices |
| `socreditstatus` | Credit Status | character(1) |  |  | `H` Credit Hold, `O` Credit OK, `S` Credit Stop, [2 more](#codes) | Business Partner Credit Status; default `'O'::bpchar` |
| `shelflifeminpct` | Min Shelf Life % | numeric(10,0) |  |  |  | Minimum Shelf Life in percent based on Product Instance Guarantee Date |
| `ad_orgbp_id` | Linked Organization | numeric(10,0) |  |  |  | The Business Partner is another Organization for explicit Inter-Org transactions |
| `flatdiscount` | Flat Discount % | numeric |  |  |  | Flat discount percentage |
| `totalopenbalance` | Open Balance | numeric |  |  |  | Total Open Balance Amount in primary Accounting Currency |
| `dunninggrace` | Dunning Grace Date | timestamp without time zone |  |  |  | Dunning Grace Date |
| `c_taxgroup_id` | Tax Group | numeric(10,0) | → [C_TAXGROUP](../../../source/data-model/c/c_taxgroup.md) |  |  | Tax Group |
| `logo_id` | Logo | numeric(10,0) | → [AD_IMAGE](../../../source/data-model/ad/ad_image.md) |  |  | Logo; default `NULL::numeric` |
| `ispotaxexempt` | PO Tax exempt | character(1) |  | yes | `Y` yes, `N` no | Business partner is exempt from tax on purchases; default `'N'::bpchar` |
| `ismanufacturer` | Is Manufacturer | character(1) |  |  | `Y` yes, `N` no | Indicate role of this Business partner as Manufacturer; default `'N'::bpchar` |
| `c_bpartner_uu` | C_BPartner_UU | character varying(36) |  |  |  | C_BPartner_UU; default `NULL::character varying` |
| `customerprofileid` | Customer Profile ID | character varying(60) |  |  |  | Customer Profile ID; default `NULL::character varying` |
| `default1099box_id` | Default 1099 Box | numeric(10,0) | → [C_1099BOX](../../../source/data-model/c/c_1099box.md) |  |  | Default 1099 Box; default `NULL::numeric` |
| `is1099vendor` | 1099 Vendor | character(1) |  | yes | `Y` yes, `N` no | 1099 Vendor; default `'N'::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `c_bpartner.c_bpartner_is1099vendor_check` | `is1099vendor = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bpartner.c_bpartner_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bpartner.c_bpartner_iscustomer_check` | `iscustomer = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bpartner.c_bpartner_isdiscountprinted_check` | `isdiscountprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bpartner.c_bpartner_isemployee_check` | `isemployee = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bpartner.c_bpartner_ismanufacturer_check` | `ismanufacturer = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bpartner.c_bpartner_isonetime_check` | `isonetime = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bpartner.c_bpartner_ispotaxexempt_check` | `ispotaxexempt = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bpartner.c_bpartner_isprospect_check` | `isprospect = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bpartner.c_bpartner_issalesrep_check` | `issalesrep = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bpartner.c_bpartner_issummary_check` | `issummary = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bpartner.c_bpartner_istaxexempt_check` | `istaxexempt = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bpartner.c_bpartner_isvendor_check` | `isvendor = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_bpartner.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_IMAGE](../../../source/data-model/ad/ad_image.md) | c_bpartner.logo_id → ad_image.ad_image_id | NO ACTION |
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | c_bpartner.ad_language → ad_language.ad_language | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_bpartner.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | c_bpartner.invoice_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_bpartner.salesrep_id → ad_user.ad_user_id | SET NULL |
| [C_1099BOX](../../../source/data-model/c/c_1099box.md) | c_bpartner.default1099box_id → c_1099box.c_1099box_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bpartner.bpartner_parent_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) | c_bpartner.c_bp_group_id → c_bp_group.c_bp_group_id | NO ACTION |
| [C_DUNNING](../../../source/data-model/c/c_dunning.md) | c_bpartner.c_dunning_id → c_dunning.c_dunning_id | NO ACTION |
| [C_GREETING](../../../source/data-model/c/c_greeting.md) | c_bpartner.c_greeting_id → c_greeting.c_greeting_id | NO ACTION |
| [C_INVOICESCHEDULE](../../../source/data-model/c/c_invoiceschedule.md) | c_bpartner.c_invoiceschedule_id → c_invoiceschedule.c_invoiceschedule_id | NO ACTION |
| [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) | c_bpartner.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |
| [C_TAXGROUP](../../../source/data-model/c/c_taxgroup.md) | c_bpartner.c_taxgroup_id → c_taxgroup.c_taxgroup_id | NO ACTION |
| [M_DISCOUNTSCHEMA](../../../source/data-model/m/m_discountschema.md) | c_bpartner.m_discountschema_id → m_discountschema.m_discountschema_id | NO ACTION |
| [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) | c_bpartner.m_pricelist_id → m_pricelist.m_pricelist_id | SET NULL |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_ARCHIVE](../../../source/data-model/ad/ad_archive.md) | ad_archive.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [AD_CLIENTINFO](../../../source/data-model/ad/ad_clientinfo.md) | ad_clientinfo.c_bpartnercashtrx_id → c_bpartner.c_bpartner_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_user.c_bpartner_id → c_bpartner.c_bpartner_id | CASCADE |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_wf_node.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [A_ASSET_CHANGE](../../../source/data-model/a/a_asset_change.md) | a_asset_change.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [A_ASSET_INFO_FIN](../../../source/data-model/a/a_asset_info_fin.md) | a_asset_info_fin.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [A_REGISTRATION](../../../source/data-model/a/a_registration.md) | a_registration.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_ACCTSCHEMA_ELEMENT](../../../source/data-model/c/c_acctschema_element.md) | c_acctschema_element.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_ALLOCATIONLINE](../../../source/data-model/c/c_allocationline.md) | c_allocationline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BANKSTATEMENTLINE](../../../source/data-model/c/c_bankstatementline.md) | c_bankstatementline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BANKTRANSFER](../../../source/data-model/c/c_banktransfer.md) | c_banktransfer.from_c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bpartner.bpartner_parent_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | c_bpartner_location.c_bpartner_id → c_bpartner.c_bpartner_id | CASCADE |
| [C_BPARTNER_PRODUCT](../../../source/data-model/c/c_bpartner_product.md) | c_bpartner_product.c_bpartner_id → c_bpartner.c_bpartner_id | CASCADE |
| [C_BP_BANKACCOUNT](../../../source/data-model/c/c_bp_bankaccount.md) | c_bp_bankaccount.c_bpartner_id → c_bpartner.c_bpartner_id | CASCADE |
| [C_BP_CUSTOMER_ACCT](../../../source/data-model/c/c_bp_customer_acct.md) | c_bp_customer_acct.c_bpartner_id → c_bpartner.c_bpartner_id | CASCADE |
| [C_BP_EDI](../../../source/data-model/c/c_bp_edi.md) | c_bp_edi.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BP_EMPLOYEE_ACCT](../../../source/data-model/c/c_bp_employee_acct.md) | c_bp_employee_acct.c_bpartner_id → c_bpartner.c_bpartner_id | CASCADE |
| [C_BP_RELATION](../../../source/data-model/c/c_bp_relation.md) | c_bp_relation.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BP_SHIPPINGACCT](../../../source/data-model/c/c_bp_shippingacct.md) | c_bp_shippingacct.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BP_VENDOR_ACCT](../../../source/data-model/c/c_bp_vendor_acct.md) | c_bp_vendor_acct.c_bpartner_id → c_bpartner.c_bpartner_id | CASCADE |
| [C_BP_WITHHOLDING](../../../source/data-model/c/c_bp_withholding.md) | c_bp_withholding.c_bpartner_id → c_bpartner.c_bpartner_id | CASCADE |
| [C_CASHPLAN](../../../source/data-model/c/c_cashplan.md) | c_cashplan.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CASHPLANLINE](../../../source/data-model/c/c_cashplanline.md) | c_cashplanline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | c_charge.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_COMMISSION](../../../source/data-model/c/c_commission.md) | c_commission.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_COMMISSIONLINE](../../../source/data-model/c/c_commissionline.md) | c_commissionline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_DUNNINGRUNENTRY](../../../source/data-model/c/c_dunningrunentry.md) | c_dunningrunentry.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_INVOICEBATCHLINE](../../../source/data-model/c/c_invoicebatchline.md) | c_invoicebatchline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_OPPORTUNITY](../../../source/data-model/c/c_opportunity.md) | c_opportunity.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_payment.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) | c_paymenttransaction.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_PAYSELECTIONCHECK](../../../source/data-model/c/c_payselectioncheck.md) | c_payselectioncheck.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_POS](../../../source/data-model/c/c_pos.md) | c_pos.c_bpartnercashtrx_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_project.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_RFQ](../../../source/data-model/c/c_rfq.md) | c_rfq.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_RFQRESPONSE](../../../source/data-model/c/c_rfqresponse.md) | c_rfqresponse.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_RFQ_TOPICSUBSCRIBER](../../../source/data-model/c/c_rfq_topicsubscriber.md) | c_rfq_topicsubscriber.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_SUBSCRIPTION](../../../source/data-model/c/c_subscription.md) | c_subscription.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_TAXDECLARATIONLINE](../../../source/data-model/c/c_taxdeclarationline.md) | c_taxdeclarationline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_TAXDEFINITION](../../../source/data-model/c/c_taxdefinition.md) | c_taxdefinition.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | c_validcombination.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_WITHHOLDING](../../../source/data-model/c/c_withholding.md) | c_withholding.beneficiary → c_bpartner.c_bpartner_id | NO ACTION |
| [DD_ORDER](../../../source/data-model/dd/dd_order.md) | dd_order.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | fact_acct.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [FACT_ACCT_SUMMARY](../../../source/data-model/fact/fact_acct_summary.md) | fact_acct_summary.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [GL_DISTRIBUTION](../../../source/data-model/gl/gl_distribution.md) | gl_distribution.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [GL_DISTRIBUTIONLINE](../../../source/data-model/gl/gl_distributionline.md) | gl_distributionline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [GL_JOURNALGENERATORLINE](../../../source/data-model/gl/gl_journalgeneratorline.md) | gl_journalgeneratorline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [GL_JOURNALLINE](../../../source/data-model/gl/gl_journalline.md) | gl_journalline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [HR_ATTRIBUTE](../../../source/data-model/hr/hr_attribute.md) | hr_attribute.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [HR_CONTRACT](../../../source/data-model/hr/hr_contract.md) | hr_contract.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [HR_EMPLOYEE](../../../source/data-model/hr/hr_employee.md) | hr_employee.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [HR_MOVEMENT](../../../source/data-model/hr/hr_movement.md) | hr_movement.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [HR_PROCESS](../../../source/data-model/hr/hr_process.md) | hr_process.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| `I_ASSET` | i_asset.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| `I_BANKSTATEMENT` | i_bankstatement.c_bpartner_id → c_bpartner.c_bpartner_id | SET NULL |
| `I_BPARTNER` | i_bpartner.c_bpartner_id → c_bpartner.c_bpartner_id | SET NULL |
| `I_FAJOURNAL` | i_fajournal.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| `I_FIXEDASSET` | i_fixedasset.c_bpartnersr_id → c_bpartner.c_bpartner_id | NO ACTION |
| `I_GLJOURNAL` | i_gljournal.c_bpartner_id → c_bpartner.c_bpartner_id | SET NULL |
| `I_HR_MOVEMENT` | i_hr_movement.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| `I_INVOICE` | i_invoice.c_bpartner_id → c_bpartner.c_bpartner_id | SET NULL |
| `I_MOVEMENT` | i_movement.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| `I_ORDER` | i_order.c_bpartner_id → c_bpartner.c_bpartner_id | SET NULL |
| `I_PAYMENT` | i_payment.c_bpartner_id → c_bpartner.c_bpartner_id | SET NULL |
| `I_PRICELIST` | i_pricelist.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| `I_PRODUCT` | i_product.c_bpartner_id → c_bpartner.c_bpartner_id | SET NULL |
| `I_PRODUCTPLANNING` | i_productplanning.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [M_BP_PRICE](../../../source/data-model/m/m_bp_price.md) | m_bp_price.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [M_DISCOUNTSCHEMALINE](../../../source/data-model/m/m_discountschemaline.md) | m_discountschemaline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [M_DISTRIBUTIONLISTLINE](../../../source/data-model/m/m_distributionlistline.md) | m_distributionlistline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [M_DISTRIBUTIONRUN](../../../source/data-model/m/m_distributionrun.md) | m_distributionrun.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_inout.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [M_MOVEMENT](../../../source/data-model/m/m_movement.md) | m_movement.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [M_PRODUCTION](../../../source/data-model/m/m_production.md) | m_production.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [M_PRODUCTPRICEVENDORBREAK](../../../source/data-model/m/m_productpricevendorbreak.md) | m_productpricevendorbreak.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [M_PRODUCT_PO](../../../source/data-model/m/m_product_po.md) | m_product_po.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [M_PROMOTIONPRECONDITION](../../../source/data-model/m/m_promotionprecondition.md) | m_promotionprecondition.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [M_REQUISITIONLINE](../../../source/data-model/m/m_requisitionline.md) | m_requisitionline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [M_RMA](../../../source/data-model/m/m_rma.md) | m_rma.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [M_SHIPPER](../../../source/data-model/m/m_shipper.md) | m_shipper.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [M_SHIPPINGTRANSACTION](../../../source/data-model/m/m_shippingtransaction.md) | m_shippingtransaction.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [PA_GOALRESTRICTION](../../../source/data-model/pa/pa_goalrestriction.md) | pa_goalrestriction.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [PA_REPORTCOLUMN](../../../source/data-model/pa/pa_reportcolumn.md) | pa_reportcolumn.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [PA_REPORTSOURCE](../../../source/data-model/pa/pa_reportsource.md) | pa_reportsource.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [PA_SLA_GOAL](../../../source/data-model/pa/pa_sla_goal.md) | pa_sla_goal.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [PP_MRP](../../../source/data-model/pp/pp_mrp.md) | pp_mrp.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_order_node.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [R_REQUESTACTION](../../../source/data-model/r/r_requestaction.md) | r_requestaction.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [S_TIMEEXPENSE](../../../source/data-model/s/s_timeexpense.md) | s_timeexpense.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [S_TIMEEXPENSELINE](../../../source/data-model/s/s_timeexpenseline.md) | s_timeexpenseline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| `T_AGING` | t_aging.c_bpartner_id → c_bpartner.c_bpartner_id | CASCADE |
| `T_DISTRIBUTIONRUNDETAIL` | t_distributionrundetail.c_bpartner_id → c_bpartner.c_bpartner_id | CASCADE |
| [U_POSTERMINAL](../../../source/data-model/u/u_posterminal.md) | u_posterminal.c_cashbpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [W_ADVERTISEMENT](../../../source/data-model/w/w_advertisement.md) | w_advertisement.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [W_BASKET](../../../source/data-model/w/w_basket.md) | w_basket.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [W_CLICKCOUNT](../../../source/data-model/w/w_clickcount.md) | w_clickcount.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [W_COUNTERCOUNT](../../../source/data-model/w/w_countercount.md) | w_countercount.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_BPARTNER : ""
  AD_IMAGE ||--o{ C_BPARTNER : ""
  AD_LANGUAGE ||--o{ C_BPARTNER : ""
  AD_ORG ||--o{ C_BPARTNER : ""
  AD_PRINTFORMAT ||--o{ C_BPARTNER : ""
  AD_USER ||--o{ C_BPARTNER : ""
  C_1099BOX ||--o{ C_BPARTNER : ""
  C_BPARTNER ||--o{ AD_ARCHIVE : ""
  C_BPARTNER ||--o{ AD_CLIENTINFO : ""
  C_BPARTNER ||--o{ AD_USER : ""
  C_BPARTNER ||--o{ AD_WF_NODE : ""
  C_BPARTNER ||--o{ A_ASSET : ""
  C_BPARTNER ||--o{ A_ASSET_CHANGE : ""
  C_BPARTNER ||--o{ A_ASSET_INFO_FIN : ""
  C_BPARTNER ||--o{ A_REGISTRATION : ""
  C_BPARTNER ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_BPARTNER ||--o{ C_ALLOCATIONLINE : ""
  C_BPARTNER ||--o{ C_BANKSTATEMENTLINE : ""
  C_BPARTNER ||--o{ C_BANKTRANSFER : ""
  C_BPARTNER ||--o{ C_BPARTNER : ""
  C_BPARTNER ||--o{ C_BPARTNER_LOCATION : ""
  C_BPARTNER ||--o{ C_BPARTNER_PRODUCT : ""
  C_BPARTNER ||--o{ C_BP_BANKACCOUNT : ""
  C_BPARTNER ||--o{ C_BP_CUSTOMER_ACCT : ""
  C_BPARTNER ||--o{ C_BP_EDI : ""
  C_BPARTNER ||--o{ C_BP_EMPLOYEE_ACCT : ""
  C_BPARTNER ||--o{ C_BP_RELATION : ""
  C_BPARTNER ||--o{ C_BP_SHIPPINGACCT : ""
  C_BPARTNER ||--o{ C_BP_VENDOR_ACCT : ""
  C_BPARTNER ||--o{ C_BP_WITHHOLDING : ""
  C_BP_GROUP ||--o{ C_BPARTNER : ""
```

88 more neighbour(s) not drawn.

## Codes

The values the application's code names for 7 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `DELIVERYRULE` | `A` | Availability |
| `DELIVERYRULE` | `F` | Force |
| `DELIVERYRULE` | `L` | Complete Line |
| `DELIVERYRULE` | `M` | Manual |
| `DELIVERYRULE` | `O` | Complete Order |
| `DELIVERYRULE` | `R` | After Payment |
| `DELIVERYVIARULE` | `D` | Delivery |
| `DELIVERYVIARULE` | `P` | Pickup |
| `DELIVERYVIARULE` | `S` | Shipper |
| `FREIGHTCOSTRULE` | `C` | Calculated |
| `FREIGHTCOSTRULE` | `F` | Fix price |
| `FREIGHTCOSTRULE` | `I` | Freight included |
| `FREIGHTCOSTRULE` | `L` | Line |
| `FREIGHTCOSTRULE` | `U` | Customer Account |
| `INVOICERULE` | `D` | After Delivery |
| `INVOICERULE` | `I` | Immediate |
| `INVOICERULE` | `O` | After Order delivered |
| `INVOICERULE` | `S` | Customer Schedule after Delivery |
| `PAYMENTRULE` | `B` | Cash |
| `PAYMENTRULE` | `D` | Direct Debit |
| `PAYMENTRULE` | `K` | Credit Card |
| `PAYMENTRULE` | `M` | Mixed POS Payment |
| `PAYMENTRULE` | `P` | On Credit |
| `PAYMENTRULE` | `S` | Check |
| `PAYMENTRULE` | `T` | Direct Deposit |
| `PAYMENTRULEPO` | `B` | Cash |
| `PAYMENTRULEPO` | `D` | Direct Debit |
| `PAYMENTRULEPO` | `K` | Credit Card |
| `PAYMENTRULEPO` | `M` | Mixed POS Payment |
| `PAYMENTRULEPO` | `P` | On Credit |
| `PAYMENTRULEPO` | `S` | Check |
| `PAYMENTRULEPO` | `T` | Direct Deposit |
| `SOCREDITSTATUS` | `H` | Credit Hold |
| `SOCREDITSTATUS` | `O` | Credit OK |
| `SOCREDITSTATUS` | `S` | Credit Stop |
| `SOCREDITSTATUS` | `W` | Credit Watch |
| `SOCREDITSTATUS` | `X` | No Credit Check |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 36 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.callout` |
| component | `org.adempiere.base.process` |
| component | `org.adempiere.ui` |
| component | `org.adempiere.ui.zk` |
| routine | `C_ORDER_HEADER_V` |
| routine | `C_ORDER_HEADER_VT` |
| routine | `M_INOUT_HEADER_V` |
| routine | `M_INOUT_HEADER_VT` |
| routine | `ad_org_v` |
| routine | `c_dunning_header_v` |
| routine | `c_dunning_header_vt` |
| routine | `c_invoice_candidate_v` |
| routine | `c_invoice_header_v` |
| routine | `c_invoice_header_vt` |
| routine | `c_order_header_v` |
| routine | `c_order_header_vt` |
| routine | `c_order_linetax_v` |
| routine | `c_order_linetax_vt` |
| routine | `c_payselection_check_v` |
| routine | `c_payselection_check_vt` |
| routine | `c_project_header_v` |
| routine | `c_project_header_vt` |
| routine | `c_rfqresponse_v` |
| routine | `c_rfqresponse_vt` |
| routine | `dd_order_header_v` |
| routine | `dd_order_header_vt` |
| routine | `m_inout_candidate_v` |
| routine | `m_inout_header_v` |
| routine | `m_inout_header_vt` |
| routine | `rv_bpartner` |
| routine | `rv_c_invoice` |
| routine | `rv_c_invoicetax` |
| routine | `rv_dd_orderdetail` |
| routine | `rv_fact_acct` |
| routine | `rv_fact_adaxa` |

## Schema history

92 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.SO_CreditLimit.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.SO_CreditUsed.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_bpartner.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
