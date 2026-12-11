---
title: "ADEMPIERE__C_BPARTNER"
order: 569
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.49e814
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_BPARTNER

|  |  |
|---|---|
| Source | [ADEMPIERE.C_BPARTNER](../../../source/tables/adempiere.c_bpartner.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_BPARTNER` |
| Relation | `silver_ADEMPIERE.C_BPARTNER` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_BPARTNER.sql` |
| Materialized | table |
| Key | C_BPARTNER_ID |
| Read by | [gold__orders_per_customer](../../../target/gold/marts/orders_per_customer.md), [gold__sales_by_month](../../../target/gold/marts/sales_by_month.md) |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_BPARTNER_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../../source/tables/adempiere.c_bpartner.md) | `latest."c_bpartner_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_BPARTNER.AD_CLIENT_ID](../../../source/tables/adempiere.c_bpartner.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_BPARTNER.AD_ORG_ID](../../../source/tables/adempiere.c_bpartner.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_BPARTNER.ISACTIVE](../../../source/tables/adempiere.c_bpartner.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BPARTNER.CREATED](../../../source/tables/adempiere.c_bpartner.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BPARTNER.CREATEDBY](../../../source/tables/adempiere.c_bpartner.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BPARTNER.UPDATED](../../../source/tables/adempiere.c_bpartner.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BPARTNER.UPDATEDBY](../../../source/tables/adempiere.c_bpartner.md) | `latest."updatedby"` |
| `VALUE` | `varchar` |  | not_null | [ADEMPIERE.C_BPARTNER.VALUE](../../../source/tables/adempiere.c_bpartner.md) | `latest."value"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_BPARTNER.NAME](../../../source/tables/adempiere.c_bpartner.md) | `latest."name"` |
| `NAME2` | `varchar` |  |  | [ADEMPIERE.C_BPARTNER.NAME2](../../../source/tables/adempiere.c_bpartner.md) | `latest."name2"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_BPARTNER.DESCRIPTION](../../../source/tables/adempiere.c_bpartner.md) | `latest."description"` |
| `ISSUMMARY` | `boolean` |  | not_null | [ADEMPIERE.C_BPARTNER.ISSUMMARY](../../../source/tables/adempiere.c_bpartner.md) | `CASE latest."issummary" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_BP_GROUP_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID" | [ADEMPIERE.C_BPARTNER.C_BP_GROUP_ID](../../../source/tables/adempiere.c_bpartner.md) | `latest."c_bp_group_id"` |
| `ISONETIME` | `boolean` |  | not_null | [ADEMPIERE.C_BPARTNER.ISONETIME](../../../source/tables/adempiere.c_bpartner.md) | `CASE latest."isonetime" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPROSPECT` | `boolean` |  | not_null | [ADEMPIERE.C_BPARTNER.ISPROSPECT](../../../source/tables/adempiere.c_bpartner.md) | `CASE latest."isprospect" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISVENDOR` | `boolean` |  | not_null | [ADEMPIERE.C_BPARTNER.ISVENDOR](../../../source/tables/adempiere.c_bpartner.md) | `CASE latest."isvendor" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCUSTOMER` | `boolean` |  | not_null | [ADEMPIERE.C_BPARTNER.ISCUSTOMER](../../../source/tables/adempiere.c_bpartner.md) | `CASE latest."iscustomer" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISEMPLOYEE` | `boolean` |  | not_null | [ADEMPIERE.C_BPARTNER.ISEMPLOYEE](../../../source/tables/adempiere.c_bpartner.md) | `CASE latest."isemployee" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSALESREP` | `boolean` |  | not_null | [ADEMPIERE.C_BPARTNER.ISSALESREP](../../../source/tables/adempiere.c_bpartner.md) | `CASE latest."issalesrep" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `REFERENCENO` | `varchar` | Own Custoner or Vendor Number at the Business Partner |  | [ADEMPIERE.C_BPARTNER.REFERENCENO](../../../source/tables/adempiere.c_bpartner.md) | `latest."referenceno"` |
| `DUNS` | `varchar` |  |  | [ADEMPIERE.C_BPARTNER.DUNS](../../../source/tables/adempiere.c_bpartner.md) | `latest."duns"` |
| `URL` | `varchar` |  |  | [ADEMPIERE.C_BPARTNER.URL](../../../source/tables/adempiere.c_bpartner.md) | `latest."url"` |
| `AD_LANGUAGE` | `varchar` |  | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.C_BPARTNER.AD_LANGUAGE](../../../source/tables/adempiere.c_bpartner.md) | `latest."ad_language"` |
| `TAXID` | `varchar` |  |  | [ADEMPIERE.C_BPARTNER.TAXID](../../../source/tables/adempiere.c_bpartner.md) | `latest."taxid"` |
| `ISTAXEXEMPT` | `boolean` |  |  | [ADEMPIERE.C_BPARTNER.ISTAXEXEMPT](../../../source/tables/adempiere.c_bpartner.md) | `CASE latest."istaxexempt" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_INVOICESCHEDULE_ID` | `bigint` |  | relationships → ADEMPIERE__C_INVOICESCHEDULE."C_INVOICESCHEDULE_ID" | [ADEMPIERE.C_BPARTNER.C_INVOICESCHEDULE_ID](../../../source/tables/adempiere.c_bpartner.md) | `latest."c_invoiceschedule_id"` |
| `RATING` | `varchar` | Payment, Delivery Performance, Strategic Partner |  | [ADEMPIERE.C_BPARTNER.RATING](../../../source/tables/adempiere.c_bpartner.md) | `latest."rating"` |
| `SALESVOLUME` | `bigint` |  |  | [ADEMPIERE.C_BPARTNER.SALESVOLUME](../../../source/tables/adempiere.c_bpartner.md) | `latest."salesvolume"` |
| `NUMBEREMPLOYEES` | `bigint` |  |  | [ADEMPIERE.C_BPARTNER.NUMBEREMPLOYEES](../../../source/tables/adempiere.c_bpartner.md) | `latest."numberemployees"` |
| `NAICS` | `varchar` |  |  | [ADEMPIERE.C_BPARTNER.NAICS](../../../source/tables/adempiere.c_bpartner.md) | `latest."naics"` |
| `FIRSTSALE` | `timestamp(6)` |  |  | [ADEMPIERE.C_BPARTNER.FIRSTSALE](../../../source/tables/adempiere.c_bpartner.md) | `latest."firstsale"` |
| `ACQUSITIONCOST` | `decimal(38,0)` |  |  | [ADEMPIERE.C_BPARTNER.ACQUSITIONCOST](../../../source/tables/adempiere.c_bpartner.md) | `latest."acqusitioncost"` |
| `POTENTIALLIFETIMEVALUE` | `decimal(38,0)` |  |  | [ADEMPIERE.C_BPARTNER.POTENTIALLIFETIMEVALUE](../../../source/tables/adempiere.c_bpartner.md) | `latest."potentiallifetimevalue"` |
| `ACTUALLIFETIMEVALUE` | `decimal(38,2)` |  |  | [ADEMPIERE.C_BPARTNER.ACTUALLIFETIMEVALUE](../../../source/tables/adempiere.c_bpartner.md) | `latest."actuallifetimevalue"` |
| `SHAREOFCUSTOMER` | `bigint` |  |  | [ADEMPIERE.C_BPARTNER.SHAREOFCUSTOMER](../../../source/tables/adempiere.c_bpartner.md) | `latest."shareofcustomer"` |
| `PAYMENTRULE` | `varchar` | Check, BACS, Letter of Credit | accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T'] | [ADEMPIERE.C_BPARTNER.PAYMENTRULE](../../../source/tables/adempiere.c_bpartner.md) | `latest."paymentrule"` |
| `SO_CREDITLIMIT` | `decimal(38,0)` |  |  | [ADEMPIERE.C_BPARTNER.SO_CREDITLIMIT](../../../source/tables/adempiere.c_bpartner.md) | `latest."so_creditlimit"` |
| `SO_CREDITUSED` | `decimal(38,2)` |  |  | [ADEMPIERE.C_BPARTNER.SO_CREDITUSED](../../../source/tables/adempiere.c_bpartner.md) | `latest."so_creditused"` |
| `C_PAYMENTTERM_ID` | `bigint` |  | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID" | [ADEMPIERE.C_BPARTNER.C_PAYMENTTERM_ID](../../../source/tables/adempiere.c_bpartner.md) | `latest."c_paymentterm_id"` |
| `M_PRICELIST_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | [ADEMPIERE.C_BPARTNER.M_PRICELIST_ID](../../../source/tables/adempiere.c_bpartner.md) | `latest."m_pricelist_id"` |
| `M_DISCOUNTSCHEMA_ID` | `bigint` |  | relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID" | [ADEMPIERE.C_BPARTNER.M_DISCOUNTSCHEMA_ID](../../../source/tables/adempiere.c_bpartner.md) | `latest."m_discountschema_id"` |
| `C_DUNNING_ID` | `bigint` |  | relationships → ADEMPIERE__C_DUNNING."C_DUNNING_ID" | [ADEMPIERE.C_BPARTNER.C_DUNNING_ID](../../../source/tables/adempiere.c_bpartner.md) | `latest."c_dunning_id"` |
| `ISDISCOUNTPRINTED` | `boolean` |  |  | [ADEMPIERE.C_BPARTNER.ISDISCOUNTPRINTED](../../../source/tables/adempiere.c_bpartner.md) | `CASE latest."isdiscountprinted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SO_DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_BPARTNER.SO_DESCRIPTION](../../../source/tables/adempiere.c_bpartner.md) | `latest."so_description"` |
| `POREFERENCE` | `varchar` |  |  | [ADEMPIERE.C_BPARTNER.POREFERENCE](../../../source/tables/adempiere.c_bpartner.md) | `latest."poreference"` |
| `PAYMENTRULEPO` | `varchar` |  | accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T'] | [ADEMPIERE.C_BPARTNER.PAYMENTRULEPO](../../../source/tables/adempiere.c_bpartner.md) | `latest."paymentrulepo"` |
| `PO_PRICELIST_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | [ADEMPIERE.C_BPARTNER.PO_PRICELIST_ID](../../../source/tables/adempiere.c_bpartner.md) | `latest."po_pricelist_id"` |
| `PO_DISCOUNTSCHEMA_ID` | `bigint` |  | relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID" | [ADEMPIERE.C_BPARTNER.PO_DISCOUNTSCHEMA_ID](../../../source/tables/adempiere.c_bpartner.md) | `latest."po_discountschema_id"` |
| `PO_PAYMENTTERM_ID` | `bigint` |  | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID" | [ADEMPIERE.C_BPARTNER.PO_PAYMENTTERM_ID](../../../source/tables/adempiere.c_bpartner.md) | `latest."po_paymentterm_id"` |
| `DOCUMENTCOPIES` | `bigint` |  |  | [ADEMPIERE.C_BPARTNER.DOCUMENTCOPIES](../../../source/tables/adempiere.c_bpartner.md) | `latest."documentcopies"` |
| `C_GREETING_ID` | `bigint` |  | relationships → ADEMPIERE__C_GREETING."C_GREETING_ID" | [ADEMPIERE.C_BPARTNER.C_GREETING_ID](../../../source/tables/adempiere.c_bpartner.md) | `latest."c_greeting_id"` |
| `INVOICERULE` | `varchar` |  | accepted_values ['D', 'I', 'O', 'S'] | [ADEMPIERE.C_BPARTNER.INVOICERULE](../../../source/tables/adempiere.c_bpartner.md) | `latest."invoicerule"` |
| `DELIVERYRULE` | `varchar` |  | accepted_values ['A', 'F', 'L', 'M', 'O', 'R'] | [ADEMPIERE.C_BPARTNER.DELIVERYRULE](../../../source/tables/adempiere.c_bpartner.md) | `latest."deliveryrule"` |
| `FREIGHTCOSTRULE` | `varchar` |  | accepted_values ['C', 'F', 'I', 'L', 'U'] | [ADEMPIERE.C_BPARTNER.FREIGHTCOSTRULE](../../../source/tables/adempiere.c_bpartner.md) | `latest."freightcostrule"` |
| `DELIVERYVIARULE` | `varchar` |  | accepted_values ['D', 'P', 'S'] | [ADEMPIERE.C_BPARTNER.DELIVERYVIARULE](../../../source/tables/adempiere.c_bpartner.md) | `latest."deliveryviarule"` |
| `SALESREP_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_BPARTNER.SALESREP_ID](../../../source/tables/adempiere.c_bpartner.md) | `latest."salesrep_id"` |
| `SENDEMAIL` | `boolean` |  | not_null | [ADEMPIERE.C_BPARTNER.SENDEMAIL](../../../source/tables/adempiere.c_bpartner.md) | `CASE latest."sendemail" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `BPARTNER_PARENT_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_BPARTNER.BPARTNER_PARENT_ID](../../../source/tables/adempiere.c_bpartner.md) | `latest."bpartner_parent_id"` |
| `INVOICE_PRINTFORMAT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.C_BPARTNER.INVOICE_PRINTFORMAT_ID](../../../source/tables/adempiere.c_bpartner.md) | `latest."invoice_printformat_id"` |
| `SOCREDITSTATUS` | `varchar` |  | accepted_values ['H', 'O', 'S', 'W', 'X'] | [ADEMPIERE.C_BPARTNER.SOCREDITSTATUS](../../../source/tables/adempiere.c_bpartner.md) | `latest."socreditstatus"` |
| `SHELFLIFEMINPCT` | `bigint` |  |  | [ADEMPIERE.C_BPARTNER.SHELFLIFEMINPCT](../../../source/tables/adempiere.c_bpartner.md) | `latest."shelflifeminpct"` |
| `AD_ORGBP_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_BPARTNER.AD_ORGBP_ID](../../../source/tables/adempiere.c_bpartner.md) | `latest."ad_orgbp_id"` |
| `FLATDISCOUNT` | `decimal(38,0)` |  |  | [ADEMPIERE.C_BPARTNER.FLATDISCOUNT](../../../source/tables/adempiere.c_bpartner.md) | `latest."flatdiscount"` |
| `TOTALOPENBALANCE` | `decimal(38,2)` |  |  | [ADEMPIERE.C_BPARTNER.TOTALOPENBALANCE](../../../source/tables/adempiere.c_bpartner.md) | `latest."totalopenbalance"` |
| `DUNNINGGRACE` | `timestamp(6)` |  |  | [ADEMPIERE.C_BPARTNER.DUNNINGGRACE](../../../source/tables/adempiere.c_bpartner.md) | `latest."dunninggrace"` |
| `C_TAXGROUP_ID` | `bigint` |  | relationships → ADEMPIERE__C_TAXGROUP."C_TAXGROUP_ID" | [ADEMPIERE.C_BPARTNER.C_TAXGROUP_ID](../../../source/tables/adempiere.c_bpartner.md) | `latest."c_taxgroup_id"` |
| `LOGO_ID` | `bigint` |  | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | [ADEMPIERE.C_BPARTNER.LOGO_ID](../../../source/tables/adempiere.c_bpartner.md) | `latest."logo_id"` |
| `ISPOTAXEXEMPT` | `boolean` |  | not_null | [ADEMPIERE.C_BPARTNER.ISPOTAXEXEMPT](../../../source/tables/adempiere.c_bpartner.md) | `CASE latest."ispotaxexempt" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISMANUFACTURER` | `boolean` |  |  | [ADEMPIERE.C_BPARTNER.ISMANUFACTURER](../../../source/tables/adempiere.c_bpartner.md) | `CASE latest."ismanufacturer" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_BPARTNER_UU` | `varchar` |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_UU](../../../source/tables/adempiere.c_bpartner.md) | `latest."c_bpartner_uu"` |
| `CUSTOMERPROFILEID` | `varchar` |  |  | [ADEMPIERE.C_BPARTNER.CUSTOMERPROFILEID](../../../source/tables/adempiere.c_bpartner.md) | `latest."customerprofileid"` |
| `DEFAULT1099BOX_ID` | `bigint` |  | relationships → ADEMPIERE__C_1099BOX."C_1099BOX_ID" | [ADEMPIERE.C_BPARTNER.DEFAULT1099BOX_ID](../../../source/tables/adempiere.c_bpartner.md) | `latest."default1099box_id"` |
| `IS1099VENDOR` | `boolean` |  | not_null | [ADEMPIERE.C_BPARTNER.IS1099VENDOR](../../../source/tables/adempiere.c_bpartner.md) | `CASE latest."is1099vendor" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_BPARTNER_ID` | unique | primary-key | the source's primary key | — |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_CBPARTNER | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CBPARTNER | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `VALUE` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISSUMMARY` | not_null | not-null | the source column is NOT NULL | — |
| `C_BP_GROUP_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BP_GROUP_ID` | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID" | foreign-key | foreign key CBPGROUP_CBPARTNER | — |
| `ISONETIME` | not_null | not-null | the source column is NOT NULL | — |
| `ISPROSPECT` | not_null | not-null | the source column is NOT NULL | — |
| `ISVENDOR` | not_null | not-null | the source column is NOT NULL | — |
| `ISCUSTOMER` | not_null | not-null | the source column is NOT NULL | — |
| `ISEMPLOYEE` | not_null | not-null | the source column is NOT NULL | — |
| `ISSALESREP` | not_null | not-null | the source column is NOT NULL | — |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key AD_LANGUAGE_C_BUSPARTNER | — |
| `C_INVOICESCHEDULE_ID` | relationships → ADEMPIERE__C_INVOICESCHEDULE."C_INVOICESCHEDULE_ID" | foreign-key | foreign key CINVOICESCHEDULE_CBPARTNER | — |
| `PAYMENTRULE` | accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `C_PAYMENTTERM_ID` | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID" | foreign-key | foreign key CPAYMENTTERM_CBPARTNER | — |
| `M_PRICELIST_ID` | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | foreign-key | foreign key MPRICELIST_CBPARTNER | — |
| `M_DISCOUNTSCHEMA_ID` | relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID" | foreign-key | foreign key MDISCOUNTS_CBPARTNER | — |
| `C_DUNNING_ID` | relationships → ADEMPIERE__C_DUNNING."C_DUNNING_ID" | foreign-key | foreign key CDUNNING_CBPARTNER | — |
| `PAYMENTRULEPO` | accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `PO_PRICELIST_ID` | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | foreign-key | foreign key MPRICELISTPO_CBUSPARTNER | — |
| `PO_DISCOUNTSCHEMA_ID` | relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID" | foreign-key | foreign key MDISCOUNTSPO_CBPARTNER | — |
| `PO_PAYMENTTERM_ID` | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID" | foreign-key | foreign key CPOPAYMENTTERM_CBPARTNER | — |
| `C_GREETING_ID` | relationships → ADEMPIERE__C_GREETING."C_GREETING_ID" | foreign-key | foreign key CGREETING_CBPARTNER | — |
| `INVOICERULE` | accepted_values ['D', 'I', 'O', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `DELIVERYRULE` | accepted_values ['A', 'F', 'L', 'M', 'O', 'R'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `FREIGHTCOSTRULE` | accepted_values ['C', 'F', 'I', 'L', 'U'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `DELIVERYVIARULE` | accepted_values ['D', 'P', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSERSALESREP_CBPARTNER | — |
| `SENDEMAIL` | not_null | not-null | the source column is NOT NULL | — |
| `BPARTNER_PARENT_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CPBARTNERPARENT | — |
| `INVOICE_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key ADPRINTFORMATINV_CBPARTNER | — |
| `SOCREDITSTATUS` | accepted_values ['H', 'O', 'S', 'W', 'X'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_ORGBP_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CBPARTNERORG | — |
| `C_TAXGROUP_ID` | relationships → ADEMPIERE__C_TAXGROUP."C_TAXGROUP_ID" | foreign-key | foreign key CTAXGROUP_CBPARTNER | — |
| `LOGO_ID` | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | foreign-key | foreign key LOGO_CBPARTNER | — |
| `ISPOTAXEXEMPT` | not_null | not-null | the source column is NOT NULL | — |
| `DEFAULT1099BOX_ID` | relationships → ADEMPIERE__C_1099BOX."C_1099BOX_ID" | foreign-key | foreign key DEFAULT1099BOX_CBPARTNER | — |
| `IS1099VENDOR` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_BPARTNER') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_BPARTNER') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_BPARTNER_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_BPARTNER_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "VALUE",
    "NAME",
    "NAME2",
    "DESCRIPTION",
    case "ISSUMMARY" when 'Y' then true when 'N' then false end as "ISSUMMARY",
    "C_BP_GROUP_ID",
    case "ISONETIME" when 'Y' then true when 'N' then false end as "ISONETIME",
    case "ISPROSPECT" when 'Y' then true when 'N' then false end as "ISPROSPECT",
    case "ISVENDOR" when 'Y' then true when 'N' then false end as "ISVENDOR",
    case "ISCUSTOMER" when 'Y' then true when 'N' then false end as "ISCUSTOMER",
    case "ISEMPLOYEE" when 'Y' then true when 'N' then false end as "ISEMPLOYEE",
    case "ISSALESREP" when 'Y' then true when 'N' then false end as "ISSALESREP",
    "REFERENCENO",
    "DUNS",
    "URL",
    "AD_LANGUAGE",
    "TAXID",
    case "ISTAXEXEMPT" when 'Y' then true when 'N' then false end as "ISTAXEXEMPT",
    "C_INVOICESCHEDULE_ID",
    "RATING",
    "SALESVOLUME",
    "NUMBEREMPLOYEES",
    "NAICS",
    "FIRSTSALE",
    "ACQUSITIONCOST",
    "POTENTIALLIFETIMEVALUE",
    "ACTUALLIFETIMEVALUE",
    "SHAREOFCUSTOMER",
    "PAYMENTRULE",
    "SO_CREDITLIMIT",
    "SO_CREDITUSED",
    "C_PAYMENTTERM_ID",
    "M_PRICELIST_ID",
    "M_DISCOUNTSCHEMA_ID",
    "C_DUNNING_ID",
    case "ISDISCOUNTPRINTED" when 'Y' then true when 'N' then false end as "ISDISCOUNTPRINTED",
    "SO_DESCRIPTION",
    "POREFERENCE",
    "PAYMENTRULEPO",
    "PO_PRICELIST_ID",
    "PO_DISCOUNTSCHEMA_ID",
    "PO_PAYMENTTERM_ID",
    "DOCUMENTCOPIES",
    "C_GREETING_ID",
    "INVOICERULE",
    "DELIVERYRULE",
    "FREIGHTCOSTRULE",
    "DELIVERYVIARULE",
    "SALESREP_ID",
    case "SENDEMAIL" when 'Y' then true when 'N' then false end as "SENDEMAIL",
    "BPARTNER_PARENT_ID",
    "INVOICE_PRINTFORMAT_ID",
    "SOCREDITSTATUS",
    "SHELFLIFEMINPCT",
    "AD_ORGBP_ID",
    "FLATDISCOUNT",
    "TOTALOPENBALANCE",
    "DUNNINGGRACE",
    "C_TAXGROUP_ID",
    "LOGO_ID",
    case "ISPOTAXEXEMPT" when 'Y' then true when 'N' then false end as "ISPOTAXEXEMPT",
    case "ISMANUFACTURER" when 'Y' then true when 'N' then false end as "ISMANUFACTURER",
    "C_BPARTNER_UU",
    "CUSTOMERPROFILEID",
    "DEFAULT1099BOX_ID",
    case "IS1099VENDOR" when 'Y' then true when 'N' then false end as "IS1099VENDOR",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
