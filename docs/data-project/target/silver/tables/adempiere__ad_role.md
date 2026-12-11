---
title: "ADEMPIERE__AD_ROLE"
order: 342
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.deff1b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_ROLE

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_ROLE](../../../source/tables/adempiere.ad_role.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_ROLE` |
| Relation | `silver_ADEMPIERE.AD_ROLE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_ROLE.sql` |
| Materialized | table |
| Key | AD_ROLE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_ROLE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../../source/tables/adempiere.ad_role.md) | `latest."ad_role_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_ROLE.AD_CLIENT_ID](../../../source/tables/adempiere.ad_role.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_ROLE.AD_ORG_ID](../../../source/tables/adempiere.ad_role.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ISACTIVE](../../../source/tables/adempiere.ad_role.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_ROLE.CREATED](../../../source/tables/adempiere.ad_role.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_ROLE.CREATEDBY](../../../source/tables/adempiere.ad_role.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_ROLE.UPDATED](../../../source/tables/adempiere.ad_role.md) | `latest."updated"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_ROLE.NAME](../../../source/tables/adempiere.ad_role.md) | `latest."name"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_ROLE.UPDATEDBY](../../../source/tables/adempiere.ad_role.md) | `latest."updatedby"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_ROLE.DESCRIPTION](../../../source/tables/adempiere.ad_role.md) | `latest."description"` |
| `USERLEVEL` | `varchar` |  | not_null, accepted_values ['  O', ' C ', ' CO', 'S  '] | [ADEMPIERE.AD_ROLE.USERLEVEL](../../../source/tables/adempiere.ad_role.md) | `latest."userlevel"` |
| `C_CURRENCY_ID` | `bigint` |  | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.AD_ROLE.C_CURRENCY_ID](../../../source/tables/adempiere.ad_role.md) | `latest."c_currency_id"` |
| `AMTAPPROVAL` | `decimal(38,0)` |  |  | [ADEMPIERE.AD_ROLE.AMTAPPROVAL](../../../source/tables/adempiere.ad_role.md) | `latest."amtapproval"` |
| `AD_TREE_MENU_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.AD_ROLE.AD_TREE_MENU_ID](../../../source/tables/adempiere.ad_role.md) | `latest."ad_tree_menu_id"` |
| `ISMANUAL` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ISMANUAL](../../../source/tables/adempiere.ad_role.md) | `CASE latest."ismanual" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSHOWACCT` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ISSHOWACCT](../../../source/tables/adempiere.ad_role.md) | `CASE latest."isshowacct" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPERSONALLOCK` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ISPERSONALLOCK](../../../source/tables/adempiere.ad_role.md) | `CASE latest."ispersonallock" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPERSONALACCESS` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ISPERSONALACCESS](../../../source/tables/adempiere.ad_role.md) | `CASE latest."ispersonalaccess" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCANEXPORT` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ISCANEXPORT](../../../source/tables/adempiere.ad_role.md) | `CASE latest."iscanexport" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCANREPORT` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ISCANREPORT](../../../source/tables/adempiere.ad_role.md) | `CASE latest."iscanreport" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SUPERVISOR_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_ROLE.SUPERVISOR_ID](../../../source/tables/adempiere.ad_role.md) | `latest."supervisor_id"` |
| `ISCANAPPROVEOWNDOC` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ISCANAPPROVEOWNDOC](../../../source/tables/adempiere.ad_role.md) | `CASE latest."iscanapproveowndoc" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISACCESSALLORGS` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ISACCESSALLORGS](../../../source/tables/adempiere.ad_role.md) | `CASE latest."isaccessallorgs" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCHANGELOG` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ISCHANGELOG](../../../source/tables/adempiere.ad_role.md) | `CASE latest."ischangelog" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PREFERENCETYPE` | `varchar` |  | not_null, accepted_values ['C', 'N', 'O', 'U'] | [ADEMPIERE.AD_ROLE.PREFERENCETYPE](../../../source/tables/adempiere.ad_role.md) | `latest."preferencetype"` |
| `OVERWRITEPRICELIMIT` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.OVERWRITEPRICELIMIT](../../../source/tables/adempiere.ad_role.md) | `CASE latest."overwritepricelimit" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISUSEUSERORGACCESS` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ISUSEUSERORGACCESS](../../../source/tables/adempiere.ad_role.md) | `CASE latest."isuseuserorgaccess" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_TREE_ORG_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.AD_ROLE.AD_TREE_ORG_ID](../../../source/tables/adempiere.ad_role.md) | `latest."ad_tree_org_id"` |
| `CONFIRMQUERYRECORDS` | `bigint` |  | not_null | [ADEMPIERE.AD_ROLE.CONFIRMQUERYRECORDS](../../../source/tables/adempiere.ad_role.md) | `latest."confirmqueryrecords"` |
| `MAXQUERYRECORDS` | `bigint` |  | not_null | [ADEMPIERE.AD_ROLE.MAXQUERYRECORDS](../../../source/tables/adempiere.ad_role.md) | `latest."maxqueryrecords"` |
| `CONNECTIONPROFILE` | `varchar` |  |  | [ADEMPIERE.AD_ROLE.CONNECTIONPROFILE](../../../source/tables/adempiere.ad_role.md) | `latest."connectionprofile"` |
| `ALLOW_INFO_ACCOUNT` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ALLOW_INFO_ACCOUNT](../../../source/tables/adempiere.ad_role.md) | `CASE latest."allow_info_account" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ALLOW_INFO_ASSET` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ALLOW_INFO_ASSET](../../../source/tables/adempiere.ad_role.md) | `CASE latest."allow_info_asset" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ALLOW_INFO_BPARTNER` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ALLOW_INFO_BPARTNER](../../../source/tables/adempiere.ad_role.md) | `CASE latest."allow_info_bpartner" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ALLOW_INFO_CASHJOURNAL` | `varchar` |  | not_null | [ADEMPIERE.AD_ROLE.ALLOW_INFO_CASHJOURNAL](../../../source/tables/adempiere.ad_role.md) | `latest."allow_info_cashjournal"` |
| `ALLOW_INFO_INOUT` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ALLOW_INFO_INOUT](../../../source/tables/adempiere.ad_role.md) | `CASE latest."allow_info_inout" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ALLOW_INFO_INVOICE` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ALLOW_INFO_INVOICE](../../../source/tables/adempiere.ad_role.md) | `CASE latest."allow_info_invoice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ALLOW_INFO_ORDER` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ALLOW_INFO_ORDER](../../../source/tables/adempiere.ad_role.md) | `CASE latest."allow_info_order" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ALLOW_INFO_PAYMENT` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ALLOW_INFO_PAYMENT](../../../source/tables/adempiere.ad_role.md) | `CASE latest."allow_info_payment" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ALLOW_INFO_PRODUCT` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ALLOW_INFO_PRODUCT](../../../source/tables/adempiere.ad_role.md) | `CASE latest."allow_info_product" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ALLOW_INFO_RESOURCE` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ALLOW_INFO_RESOURCE](../../../source/tables/adempiere.ad_role.md) | `CASE latest."allow_info_resource" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ALLOW_INFO_SCHEDULE` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ALLOW_INFO_SCHEDULE](../../../source/tables/adempiere.ad_role.md) | `CASE latest."allow_info_schedule" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `USERDISCOUNT` | `decimal(22,2)` |  |  | [ADEMPIERE.AD_ROLE.USERDISCOUNT](../../../source/tables/adempiere.ad_role.md) | `latest."userdiscount"` |
| `ALLOW_INFO_MRP` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ALLOW_INFO_MRP](../../../source/tables/adempiere.ad_role.md) | `CASE latest."allow_info_mrp" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ALLOW_INFO_CRP` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ALLOW_INFO_CRP](../../../source/tables/adempiere.ad_role.md) | `CASE latest."allow_info_crp" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDISCOUNTUPTOLIMITPRICE` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ISDISCOUNTUPTOLIMITPRICE](../../../source/tables/adempiere.ad_role.md) | `CASE latest."isdiscountuptolimitprice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDISCOUNTALLOWEDONTOTAL` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ISDISCOUNTALLOWEDONTOTAL](../../../source/tables/adempiere.ad_role.md) | `CASE latest."isdiscountallowedontotal" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AMTAPPROVALACCUM` | `bigint` |  |  | [ADEMPIERE.AD_ROLE.AMTAPPROVALACCUM](../../../source/tables/adempiere.ad_role.md) | `latest."amtapprovalaccum"` |
| `DAYSAPPROVALACCUM` | `bigint` |  |  | [ADEMPIERE.AD_ROLE.DAYSAPPROVALACCUM](../../../source/tables/adempiere.ad_role.md) | `latest."daysapprovalaccum"` |
| `AD_ROLE_UU` | `varchar` |  |  | [ADEMPIERE.AD_ROLE.AD_ROLE_UU](../../../source/tables/adempiere.ad_role.md) | `latest."ad_role_uu"` |
| `ISMENUAUTOEXPAND` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ISMENUAUTOEXPAND](../../../source/tables/adempiere.ad_role.md) | `CASE latest."ismenuautoexpand" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISMASTERROLE` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ISMASTERROLE](../../../source/tables/adempiere.ad_role.md) | `CASE latest."ismasterrole" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISACCESSADVANCED` | `boolean` |  |  | [ADEMPIERE.AD_ROLE.ISACCESSADVANCED](../../../source/tables/adempiere.ad_role.md) | `CASE latest."isaccessadvanced" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ROLETYPE` | `varchar` |  | accepted_values ['E1', 'E2', 'E3', 'E4', 'E5', 'MO', 'SS', 'SW', 'WS', 'ZK'] | [ADEMPIERE.AD_ROLE.ROLETYPE](../../../source/tables/adempiere.ad_role.md) | `latest."roletype"` |
| `ISCLIENTADMINISTRATOR` | `boolean` |  | not_null | [ADEMPIERE.AD_ROLE.ISCLIENTADMINISTRATOR](../../../source/tables/adempiere.ad_role.md) | `CASE latest."isclientadministrator" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PREDEFINEDCONTEXTVARIABLES` | `varchar` |  |  | [ADEMPIERE.AD_ROLE.PREDEFINEDCONTEXTVARIABLES](../../../source/tables/adempiere.ad_role.md) | `latest."predefinedcontextvariables"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_ROLE_ID` | unique | primary-key | the source's primary key | — |
| `AD_ROLE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key AD_ROLECLIENT | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key AD_ROLEORG | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `USERLEVEL` | not_null | not-null | the source column is NOT NULL | — |
| `USERLEVEL` | accepted_values ['  O', ' C ', ' CO', 'S  '] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key C_CURRENCY_AD_ROLE | — |
| `AD_TREE_MENU_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREE_ADROLE | — |
| `ISMANUAL` | not_null | not-null | the source column is NOT NULL | — |
| `ISSHOWACCT` | not_null | not-null | the source column is NOT NULL | — |
| `ISPERSONALLOCK` | not_null | not-null | the source column is NOT NULL | — |
| `ISPERSONALACCESS` | not_null | not-null | the source column is NOT NULL | — |
| `ISCANEXPORT` | not_null | not-null | the source column is NOT NULL | — |
| `ISCANREPORT` | not_null | not-null | the source column is NOT NULL | — |
| `SUPERVISOR_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSERSUPERVISOR_ADROLE | — |
| `ISCANAPPROVEOWNDOC` | not_null | not-null | the source column is NOT NULL | — |
| `ISACCESSALLORGS` | not_null | not-null | the source column is NOT NULL | — |
| `ISCHANGELOG` | not_null | not-null | the source column is NOT NULL | — |
| `PREFERENCETYPE` | not_null | not-null | the source column is NOT NULL | — |
| `PREFERENCETYPE` | accepted_values ['C', 'N', 'O', 'U'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `OVERWRITEPRICELIMIT` | not_null | not-null | the source column is NOT NULL | — |
| `ISUSEUSERORGACCESS` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TREE_ORG_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREEORG_ADROLE | — |
| `CONFIRMQUERYRECORDS` | not_null | not-null | the source column is NOT NULL | — |
| `MAXQUERYRECORDS` | not_null | not-null | the source column is NOT NULL | — |
| `ALLOW_INFO_ACCOUNT` | not_null | not-null | the source column is NOT NULL | — |
| `ALLOW_INFO_ASSET` | not_null | not-null | the source column is NOT NULL | — |
| `ALLOW_INFO_BPARTNER` | not_null | not-null | the source column is NOT NULL | — |
| `ALLOW_INFO_CASHJOURNAL` | not_null | not-null | the source column is NOT NULL | — |
| `ALLOW_INFO_INOUT` | not_null | not-null | the source column is NOT NULL | — |
| `ALLOW_INFO_INVOICE` | not_null | not-null | the source column is NOT NULL | — |
| `ALLOW_INFO_ORDER` | not_null | not-null | the source column is NOT NULL | — |
| `ALLOW_INFO_PAYMENT` | not_null | not-null | the source column is NOT NULL | — |
| `ALLOW_INFO_PRODUCT` | not_null | not-null | the source column is NOT NULL | — |
| `ALLOW_INFO_RESOURCE` | not_null | not-null | the source column is NOT NULL | — |
| `ALLOW_INFO_SCHEDULE` | not_null | not-null | the source column is NOT NULL | — |
| `ALLOW_INFO_MRP` | not_null | not-null | the source column is NOT NULL | — |
| `ALLOW_INFO_CRP` | not_null | not-null | the source column is NOT NULL | — |
| `ISDISCOUNTUPTOLIMITPRICE` | not_null | not-null | the source column is NOT NULL | — |
| `ISDISCOUNTALLOWEDONTOTAL` | not_null | not-null | the source column is NOT NULL | — |
| `ISMENUAUTOEXPAND` | not_null | not-null | the source column is NOT NULL | — |
| `ISMASTERROLE` | not_null | not-null | the source column is NOT NULL | — |
| `ROLETYPE` | accepted_values ['E1', 'E2', 'E3', 'E4', 'E5', 'MO', 'SS', 'SW', 'WS', 'ZK'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISCLIENTADMINISTRATOR` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_ROLE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_ROLE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_ROLE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_ROLE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "NAME",
    "UPDATEDBY",
    "DESCRIPTION",
    "USERLEVEL",
    "C_CURRENCY_ID",
    "AMTAPPROVAL",
    "AD_TREE_MENU_ID",
    case "ISMANUAL" when 'Y' then true when 'N' then false end as "ISMANUAL",
    case "ISSHOWACCT" when 'Y' then true when 'N' then false end as "ISSHOWACCT",
    case "ISPERSONALLOCK" when 'Y' then true when 'N' then false end as "ISPERSONALLOCK",
    case "ISPERSONALACCESS" when 'Y' then true when 'N' then false end as "ISPERSONALACCESS",
    case "ISCANEXPORT" when 'Y' then true when 'N' then false end as "ISCANEXPORT",
    case "ISCANREPORT" when 'Y' then true when 'N' then false end as "ISCANREPORT",
    "SUPERVISOR_ID",
    case "ISCANAPPROVEOWNDOC" when 'Y' then true when 'N' then false end as "ISCANAPPROVEOWNDOC",
    case "ISACCESSALLORGS" when 'Y' then true when 'N' then false end as "ISACCESSALLORGS",
    case "ISCHANGELOG" when 'Y' then true when 'N' then false end as "ISCHANGELOG",
    "PREFERENCETYPE",
    case "OVERWRITEPRICELIMIT" when 'Y' then true when 'N' then false end as "OVERWRITEPRICELIMIT",
    case "ISUSEUSERORGACCESS" when 'Y' then true when 'N' then false end as "ISUSEUSERORGACCESS",
    "AD_TREE_ORG_ID",
    "CONFIRMQUERYRECORDS",
    "MAXQUERYRECORDS",
    "CONNECTIONPROFILE",
    case "ALLOW_INFO_ACCOUNT" when 'Y' then true when 'N' then false end as "ALLOW_INFO_ACCOUNT",
    case "ALLOW_INFO_ASSET" when 'Y' then true when 'N' then false end as "ALLOW_INFO_ASSET",
    case "ALLOW_INFO_BPARTNER" when 'Y' then true when 'N' then false end as "ALLOW_INFO_BPARTNER",
    "ALLOW_INFO_CASHJOURNAL",
    case "ALLOW_INFO_INOUT" when 'Y' then true when 'N' then false end as "ALLOW_INFO_INOUT",
    case "ALLOW_INFO_INVOICE" when 'Y' then true when 'N' then false end as "ALLOW_INFO_INVOICE",
    case "ALLOW_INFO_ORDER" when 'Y' then true when 'N' then false end as "ALLOW_INFO_ORDER",
    case "ALLOW_INFO_PAYMENT" when 'Y' then true when 'N' then false end as "ALLOW_INFO_PAYMENT",
    case "ALLOW_INFO_PRODUCT" when 'Y' then true when 'N' then false end as "ALLOW_INFO_PRODUCT",
    case "ALLOW_INFO_RESOURCE" when 'Y' then true when 'N' then false end as "ALLOW_INFO_RESOURCE",
    case "ALLOW_INFO_SCHEDULE" when 'Y' then true when 'N' then false end as "ALLOW_INFO_SCHEDULE",
    "USERDISCOUNT",
    case "ALLOW_INFO_MRP" when 'Y' then true when 'N' then false end as "ALLOW_INFO_MRP",
    case "ALLOW_INFO_CRP" when 'Y' then true when 'N' then false end as "ALLOW_INFO_CRP",
    case "ISDISCOUNTUPTOLIMITPRICE" when 'Y' then true when 'N' then false end as "ISDISCOUNTUPTOLIMITPRICE",
    case "ISDISCOUNTALLOWEDONTOTAL" when 'Y' then true when 'N' then false end as "ISDISCOUNTALLOWEDONTOTAL",
    "AMTAPPROVALACCUM",
    "DAYSAPPROVALACCUM",
    "AD_ROLE_UU",
    case "ISMENUAUTOEXPAND" when 'Y' then true when 'N' then false end as "ISMENUAUTOEXPAND",
    case "ISMASTERROLE" when 'Y' then true when 'N' then false end as "ISMASTERROLE",
    case "ISACCESSADVANCED" when 'Y' then true when 'N' then false end as "ISACCESSADVANCED",
    "ROLETYPE",
    case "ISCLIENTADMINISTRATOR" when 'Y' then true when 'N' then false end as "ISCLIENTADMINISTRATOR",
    "PREDEFINEDCONTEXTVARIABLES",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
