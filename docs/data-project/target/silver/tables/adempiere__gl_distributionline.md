---
title: "ADEMPIERE__GL_DISTRIBUTIONLINE"
order: 758
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.229886
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__GL_DISTRIBUTIONLINE

|  |  |
|---|---|
| Source | [ADEMPIERE.GL_DISTRIBUTIONLINE](../../../source/tables/adempiere.gl_distributionline.md) |
| Bronze | `bronze_idem_ADEMPIERE.GL_DISTRIBUTIONLINE` |
| Relation | `silver_ADEMPIERE.GL_DISTRIBUTIONLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__GL_DISTRIBUTIONLINE.sql` |
| Materialized | table |
| Key | GL_DISTRIBUTIONLINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `GL_DISTRIBUTIONLINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.GL_DISTRIBUTIONLINE_ID](../../../source/tables/adempiere.gl_distributionline.md) | `latest."gl_distributionline_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.AD_CLIENT_ID](../../../source/tables/adempiere.gl_distributionline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.GL_DISTRIBUTIONLINE.AD_ORG_ID](../../../source/tables/adempiere.gl_distributionline.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.ISACTIVE](../../../source/tables/adempiere.gl_distributionline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.CREATED](../../../source/tables/adempiere.gl_distributionline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.CREATEDBY](../../../source/tables/adempiere.gl_distributionline.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.UPDATED](../../../source/tables/adempiere.gl_distributionline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.UPDATEDBY](../../../source/tables/adempiere.gl_distributionline.md) | `latest."updatedby"` |
| `GL_DISTRIBUTION_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__GL_DISTRIBUTION."GL_DISTRIBUTION_ID" | [ADEMPIERE.GL_DISTRIBUTIONLINE.GL_DISTRIBUTION_ID](../../../source/tables/adempiere.gl_distributionline.md) | `latest."gl_distribution_id"` |
| `LINE` | `bigint` |  | not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.LINE](../../../source/tables/adempiere.gl_distributionline.md) | `latest."line"` |
| `PERCENT` | `decimal(38,0)` |  | not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.PERCENT](../../../source/tables/adempiere.gl_distributionline.md) | `latest."percent"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.GL_DISTRIBUTIONLINE.DESCRIPTION](../../../source/tables/adempiere.gl_distributionline.md) | `latest."description"` |
| `OVERWRITEORG` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.OVERWRITEORG](../../../source/tables/adempiere.gl_distributionline.md) | `CASE latest."overwriteorg" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ORG_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.GL_DISTRIBUTIONLINE.ORG_ID](../../../source/tables/adempiere.gl_distributionline.md) | `latest."org_id"` |
| `OVERWRITEACCT` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.OVERWRITEACCT](../../../source/tables/adempiere.gl_distributionline.md) | `CASE latest."overwriteacct" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ACCOUNT_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.GL_DISTRIBUTIONLINE.ACCOUNT_ID](../../../source/tables/adempiere.gl_distributionline.md) | `latest."account_id"` |
| `OVERWRITEPRODUCT` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.OVERWRITEPRODUCT](../../../source/tables/adempiere.gl_distributionline.md) | `CASE latest."overwriteproduct" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.GL_DISTRIBUTIONLINE.M_PRODUCT_ID](../../../source/tables/adempiere.gl_distributionline.md) | `latest."m_product_id"` |
| `OVERWRITEBPARTNER` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.OVERWRITEBPARTNER](../../../source/tables/adempiere.gl_distributionline.md) | `CASE latest."overwritebpartner" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.GL_DISTRIBUTIONLINE.C_BPARTNER_ID](../../../source/tables/adempiere.gl_distributionline.md) | `latest."c_bpartner_id"` |
| `OVERWRITEPROJECT` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.OVERWRITEPROJECT](../../../source/tables/adempiere.gl_distributionline.md) | `CASE latest."overwriteproject" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.GL_DISTRIBUTIONLINE.C_PROJECT_ID](../../../source/tables/adempiere.gl_distributionline.md) | `latest."c_project_id"` |
| `OVERWRITECAMPAIGN` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.OVERWRITECAMPAIGN](../../../source/tables/adempiere.gl_distributionline.md) | `CASE latest."overwritecampaign" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_CAMPAIGN_ID` | `bigint` |  | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.GL_DISTRIBUTIONLINE.C_CAMPAIGN_ID](../../../source/tables/adempiere.gl_distributionline.md) | `latest."c_campaign_id"` |
| `OVERWRITEACTIVITY` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.OVERWRITEACTIVITY](../../../source/tables/adempiere.gl_distributionline.md) | `CASE latest."overwriteactivity" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.GL_DISTRIBUTIONLINE.C_ACTIVITY_ID](../../../source/tables/adempiere.gl_distributionline.md) | `latest."c_activity_id"` |
| `OVERWRITESALESREGION` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.OVERWRITESALESREGION](../../../source/tables/adempiere.gl_distributionline.md) | `CASE latest."overwritesalesregion" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_SALESREGION_ID` | `bigint` |  | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | [ADEMPIERE.GL_DISTRIBUTIONLINE.C_SALESREGION_ID](../../../source/tables/adempiere.gl_distributionline.md) | `latest."c_salesregion_id"` |
| `OVERWRITEORGTRX` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.OVERWRITEORGTRX](../../../source/tables/adempiere.gl_distributionline.md) | `CASE latest."overwriteorgtrx" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_ORGTRX_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.GL_DISTRIBUTIONLINE.AD_ORGTRX_ID](../../../source/tables/adempiere.gl_distributionline.md) | `latest."ad_orgtrx_id"` |
| `OVERWRITELOCTO` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.OVERWRITELOCTO](../../../source/tables/adempiere.gl_distributionline.md) | `CASE latest."overwritelocto" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_LOCTO_ID` | `bigint` |  | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.GL_DISTRIBUTIONLINE.C_LOCTO_ID](../../../source/tables/adempiere.gl_distributionline.md) | `latest."c_locto_id"` |
| `OVERWRITELOCFROM` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.OVERWRITELOCFROM](../../../source/tables/adempiere.gl_distributionline.md) | `CASE latest."overwritelocfrom" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_LOCFROM_ID` | `bigint` |  | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.GL_DISTRIBUTIONLINE.C_LOCFROM_ID](../../../source/tables/adempiere.gl_distributionline.md) | `latest."c_locfrom_id"` |
| `OVERWRITEUSER1` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.OVERWRITEUSER1](../../../source/tables/adempiere.gl_distributionline.md) | `CASE latest."overwriteuser1" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `USER1_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.GL_DISTRIBUTIONLINE.USER1_ID](../../../source/tables/adempiere.gl_distributionline.md) | `latest."user1_id"` |
| `OVERWRITEUSER2` | `boolean` |  | not_null | [ADEMPIERE.GL_DISTRIBUTIONLINE.OVERWRITEUSER2](../../../source/tables/adempiere.gl_distributionline.md) | `CASE latest."overwriteuser2" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `USER2_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.GL_DISTRIBUTIONLINE.USER2_ID](../../../source/tables/adempiere.gl_distributionline.md) | `latest."user2_id"` |
| `GL_DISTRIBUTIONLINE_UU` | `varchar` |  |  | [ADEMPIERE.GL_DISTRIBUTIONLINE.GL_DISTRIBUTIONLINE_UU](../../../source/tables/adempiere.gl_distributionline.md) | `latest."gl_distributionline_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `GL_DISTRIBUTIONLINE_ID` | unique | primary-key | the source's primary key | — |
| `GL_DISTRIBUTIONLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_GLDISTLINE | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `GL_DISTRIBUTION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `GL_DISTRIBUTION_ID` | relationships → ADEMPIERE__GL_DISTRIBUTION."GL_DISTRIBUTION_ID" | foreign-key | foreign key GLDISTRIBUTION_GLDISTLINE | — |
| `LINE` | not_null | not-null | the source column is NOT NULL | — |
| `PERCENT` | not_null | not-null | the source column is NOT NULL | — |
| `OVERWRITEORG` | not_null | not-null | the source column is NOT NULL | — |
| `ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGORG_GLDISTLINE | — |
| `OVERWRITEACCT` | not_null | not-null | the source column is NOT NULL | — |
| `ACCOUNT_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CEVALUEACCT_GLDISTLINE | — |
| `OVERWRITEPRODUCT` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_GLDISTLINE | — |
| `OVERWRITEBPARTNER` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_GLDISTLINE | — |
| `OVERWRITEPROJECT` | not_null | not-null | the source column is NOT NULL | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_GLDISTLINE | — |
| `OVERWRITECAMPAIGN` | not_null | not-null | the source column is NOT NULL | — |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_GLDISTLINE | — |
| `OVERWRITEACTIVITY` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_GLDISTLINE | — |
| `OVERWRITESALESREGION` | not_null | not-null | the source column is NOT NULL | — |
| `C_SALESREGION_ID` | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | foreign-key | foreign key CSALESREGION_GLDISTLINE | — |
| `OVERWRITEORGTRX` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_GLDISTLINE | — |
| `OVERWRITELOCTO` | not_null | not-null | the source column is NOT NULL | — |
| `C_LOCTO_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key CLOCTO_GLDISTLINE | — |
| `OVERWRITELOCFROM` | not_null | not-null | the source column is NOT NULL | — |
| `C_LOCFROM_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key CLOCFROM_GLDISTLINE | — |
| `OVERWRITEUSER1` | not_null | not-null | the source column is NOT NULL | — |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CEVALUEUSER1_GLDISTLINE | — |
| `OVERWRITEUSER2` | not_null | not-null | the source column is NOT NULL | — |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CEVALUEUSER2_GLDISTLINE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='GL_DISTRIBUTIONLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'GL_DISTRIBUTIONLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "GL_DISTRIBUTIONLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "GL_DISTRIBUTIONLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "GL_DISTRIBUTION_ID",
    "LINE",
    "PERCENT",
    "DESCRIPTION",
    case "OVERWRITEORG" when 'Y' then true when 'N' then false end as "OVERWRITEORG",
    "ORG_ID",
    case "OVERWRITEACCT" when 'Y' then true when 'N' then false end as "OVERWRITEACCT",
    "ACCOUNT_ID",
    case "OVERWRITEPRODUCT" when 'Y' then true when 'N' then false end as "OVERWRITEPRODUCT",
    "M_PRODUCT_ID",
    case "OVERWRITEBPARTNER" when 'Y' then true when 'N' then false end as "OVERWRITEBPARTNER",
    "C_BPARTNER_ID",
    case "OVERWRITEPROJECT" when 'Y' then true when 'N' then false end as "OVERWRITEPROJECT",
    "C_PROJECT_ID",
    case "OVERWRITECAMPAIGN" when 'Y' then true when 'N' then false end as "OVERWRITECAMPAIGN",
    "C_CAMPAIGN_ID",
    case "OVERWRITEACTIVITY" when 'Y' then true when 'N' then false end as "OVERWRITEACTIVITY",
    "C_ACTIVITY_ID",
    case "OVERWRITESALESREGION" when 'Y' then true when 'N' then false end as "OVERWRITESALESREGION",
    "C_SALESREGION_ID",
    case "OVERWRITEORGTRX" when 'Y' then true when 'N' then false end as "OVERWRITEORGTRX",
    "AD_ORGTRX_ID",
    case "OVERWRITELOCTO" when 'Y' then true when 'N' then false end as "OVERWRITELOCTO",
    "C_LOCTO_ID",
    case "OVERWRITELOCFROM" when 'Y' then true when 'N' then false end as "OVERWRITELOCFROM",
    "C_LOCFROM_ID",
    case "OVERWRITEUSER1" when 'Y' then true when 'N' then false end as "OVERWRITEUSER1",
    "USER1_ID",
    case "OVERWRITEUSER2" when 'Y' then true when 'N' then false end as "OVERWRITEUSER2",
    "USER2_ID",
    "GL_DISTRIBUTIONLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
