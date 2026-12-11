---
title: "C_BPARTNER"
order: 25
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8ba33b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_BPARTNER

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BPartner`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_bpartner_id` | numeric(10,0) | PK | yes | Business Partner |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `value` | character varying(40) |  | yes | Search Key |  |  |  |
| `name` | character varying(120) |  | yes | Name |  |  |  |
| `name2` | character varying(60) |  |  | Name 2 |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `issummary` | character(1) |  | yes | Summary Level |  |  |  |
| `c_bp_group_id` | numeric(10,0) |  | yes | Business Partner Group | [C_BP_GROUP](../../../source/data-model/c/c_bp_group.md) |  |  |
| `isonetime` | character(1) |  | yes | One time transaction |  |  |  |
| `isprospect` | character(1) |  | yes | Prospect |  |  |  |
| `isvendor` | character(1) |  | yes | Vendor |  |  |  |
| `iscustomer` | character(1) |  | yes | Customer |  |  |  |
| `isemployee` | character(1) |  | yes | Employee |  |  |  |
| `issalesrep` | character(1) |  | yes | Sales Representative |  |  |  |
| `referenceno` | character varying(40) |  |  | Reference No |  |  |  |
| `duns` | character varying(11) |  |  | D-U-N-S |  |  |  |
| `url` | character varying(120) |  |  | URL |  |  |  |
| `ad_language` | character varying(6) |  |  | Language |  |  |  |
| `taxid` | character varying(20) |  |  | Tax ID |  |  |  |
| `istaxexempt` | character(1) |  |  | SO Tax exempt |  |  |  |
| `c_invoiceschedule_id` | numeric(10,0) |  |  | Invoice Schedule | [C_INVOICESCHEDULE](../../../source/data-model/c/c_invoiceschedule.md) |  |  |
| `rating` | character(1) |  |  | Rating |  |  |  |
| `salesvolume` | numeric(10,0) |  |  | Sales Volume in 1.000 |  |  |  |
| `numberemployees` | numeric(10,0) |  |  | Employees |  |  |  |
| `naics` | character varying(6) |  |  | NAICS/SIC |  |  |  |
| `firstsale` | timestamp without time zone |  |  | First Sale |  |  |  |
| `acqusitioncost` | numeric |  |  | Acquisition Cost |  |  |  |
| `potentiallifetimevalue` | numeric |  |  | Potential Life Time Value |  |  |  |
| `actuallifetimevalue` | numeric |  |  | Actual Life Time Value |  |  |  |
| `shareofcustomer` | numeric(10,0) |  |  | Share |  |  |  |
| `paymentrule` | character(1) |  |  | Payment Rule |  |  |  |
| `so_creditlimit` | numeric |  |  | Credit Limit |  |  |  |
| `so_creditused` | numeric |  |  | Credit Used |  |  |  |
| `c_paymentterm_id` | numeric(10,0) |  |  | Payment Term | [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) |  |  |
| `m_pricelist_id` | numeric(10,0) |  |  | Price List | [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) |  |  |
| `m_discountschema_id` | numeric(10,0) |  |  | Discount Schema | [M_DISCOUNTSCHEMA](../../../source/data-model/m/m_discountschema.md) |  |  |
| `c_dunning_id` | numeric(10,0) |  |  | Dunning | [C_DUNNING](../../../source/data-model/c/c_dunning.md) |  |  |
| `isdiscountprinted` | character(1) |  |  | Discount Printed |  |  |  |
| `so_description` | character varying(255) |  |  | Order Description |  |  |  |
| `poreference` | character varying(20) |  |  | Order Reference |  |  |  |
| `paymentrulepo` | character(1) |  |  | Payment Rule |  |  |  |
| `po_pricelist_id` | numeric(10,0) |  |  | Purchase Price List | [M_PRICELIST](../../../source/data-model/m/m_pricelist.md) |  |  |
| `po_discountschema_id` | numeric(10,0) |  |  | PO Discount Schema | [M_DISCOUNTSCHEMA](../../../source/data-model/m/m_discountschema.md) |  |  |
| `po_paymentterm_id` | numeric(10,0) |  |  | PO Payment Term | [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) |  |  |
| `documentcopies` | numeric(10,0) |  |  | Document Copies |  |  |  |
| `c_greeting_id` | numeric(10,0) |  |  | Greeting | [C_GREETING](../../../source/data-model/c/c_greeting.md) |  |  |
| `invoicerule` | character(1) |  |  | Invoice Rule |  |  |  |
| `deliveryrule` | character(1) |  |  | Delivery Rule |  |  |  |
| `freightcostrule` | character(1) |  |  | Freight Cost Rule |  |  |  |
| `deliveryviarule` | character(1) |  |  | Delivery Via |  |  |  |
| `salesrep_id` | numeric(10,0) |  |  | Sales Representative | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `sendemail` | character(1) |  | yes | Send EMail |  |  |  |
| `bpartner_parent_id` | numeric(10,0) |  |  | Partner Parent |  |  |  |
| `invoice_printformat_id` | numeric(10,0) |  |  | Invoice Print Format | [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  |
| `socreditstatus` | character(1) |  |  | Credit Status |  |  |  |
| `shelflifeminpct` | numeric(10,0) |  |  | Min Shelf Life % |  |  |  |
| `ad_orgbp_id` | numeric(10,0) |  |  | Linked Organization |  |  |  |
| `flatdiscount` | numeric |  |  | Flat Discount % |  |  |  |
| `totalopenbalance` | numeric |  |  | Open Balance |  |  |  |
| `dunninggrace` | timestamp without time zone |  |  | Dunning Grace Date |  |  |  |
| `c_taxgroup_id` | numeric(10,0) |  |  | Tax Group | [C_TAXGROUP](../../../source/data-model/c/c_taxgroup.md) |  |  |
| `logo_id` | numeric(10,0) |  |  | Logo |  |  |  |
| `ispotaxexempt` | character(1) |  | yes | PO Tax exempt |  |  |  |
| `ismanufacturer` | character(1) |  |  | Is Manufacturer |  |  |  |
| `c_bpartner_uu` | character varying(36) |  |  | C_BPartner_UU |  |  |  |
| `customerprofileid` | character varying(60) |  |  | Customer Profile ID |  |  |  |
| `default1099box_id` | numeric(10,0) |  |  | Default 1099 Box | [C_1099BOX](../../../source/data-model/c/c_1099box.md) |  |  |
| `is1099vendor` | character(1) |  | yes | 1099 Vendor |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.callout` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | `C_ORDER_HEADER_V` | read |  |  |
| routine | `C_ORDER_HEADER_VT` | read |  |  |
| routine | `M_INOUT_HEADER_V` | read |  |  |
| routine | `M_INOUT_HEADER_VT` | read |  |  |
| routine | `ad_org_v` | read |  |  |
| routine | `c_dunning_header_v` | read |  |  |
| routine | `c_dunning_header_vt` | read |  |  |
| routine | `c_invoice_candidate_v` | read |  |  |
| routine | `c_invoice_header_v` | read |  |  |
| routine | `c_invoice_header_vt` | read |  |  |
| routine | `c_order_header_v` | read |  |  |
| routine | `c_order_header_vt` | read |  |  |
| routine | `c_order_linetax_v` | read |  |  |
| routine | `c_order_linetax_vt` | read |  |  |
| routine | `c_payselection_check_v` | read |  |  |
| routine | `c_payselection_check_vt` | read |  |  |
| routine | `c_project_header_v` | read |  |  |
| routine | `c_project_header_vt` | read |  |  |
| routine | `c_rfqresponse_v` | read |  |  |
| routine | `c_rfqresponse_vt` | read |  |  |
| routine | `dd_order_header_v` | read |  |  |
| routine | `dd_order_header_vt` | read |  |  |
| routine | `m_inout_candidate_v` | read |  |  |
| routine | `m_inout_header_v` | read |  |  |
| routine | `m_inout_header_vt` | read |  |  |
| routine | `rv_bpartner` | read |  |  |
| routine | `rv_c_invoice` | read |  |  |
| routine | `rv_c_invoicetax` | read |  |  |
| routine | `rv_dd_orderdetail` | read |  |  |
| routine | `rv_fact_acct` | read |  |  |
| routine | `rv_fact_adaxa` | read |  |  |

## Schema history

92 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.SO_CreditLimit.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.SO_CreditUsed.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.c_bpartner.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
