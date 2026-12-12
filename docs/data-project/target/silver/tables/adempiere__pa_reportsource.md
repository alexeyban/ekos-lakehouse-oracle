---
title: "ADEMPIERE__PA_REPORTSOURCE"
order: 954
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.456b9f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PA_REPORTSOURCE

The silver table `silver_ADEMPIERE.PA_REPORTSOURCE` holds the source table `ADEMPIERE.PA_REPORTSOURCE` cleaned and typed for use: 36 column(s) checked by 35 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PA_REPORTSOURCE](../../../source/data-model/pa/pa_reportsource.md) |
| Bronze | `bronze_idem_ADEMPIERE.PA_REPORTSOURCE` |
| Relation | `silver_ADEMPIERE.PA_REPORTSOURCE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PA_REPORTSOURCE.sql` |
| Materialized | table |
| Key | PA_REPORTSOURCE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `PA_REPORTSOURCE_ID` | `bigint` | unique, not_null | [ADEMPIERE.PA_REPORTSOURCE.PA_REPORTSOURCE_ID](../../../source/data-model/pa/pa_reportsource.md) | `latest."pa_reportsource_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PA_REPORTSOURCE.AD_CLIENT_ID](../../../source/data-model/pa/pa_reportsource.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.PA_REPORTSOURCE.AD_ORG_ID](../../../source/data-model/pa/pa_reportsource.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PA_REPORTSOURCE.ISACTIVE](../../../source/data-model/pa/pa_reportsource.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_REPORTSOURCE.CREATED](../../../source/data-model/pa/pa_reportsource.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_REPORTSOURCE.CREATEDBY](../../../source/data-model/pa/pa_reportsource.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_REPORTSOURCE.UPDATED](../../../source/data-model/pa/pa_reportsource.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_REPORTSOURCE.UPDATEDBY](../../../source/data-model/pa/pa_reportsource.md) | `latest."updatedby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.PA_REPORTSOURCE.DESCRIPTION](../../../source/data-model/pa/pa_reportsource.md) | `latest."description"` |
| `PA_REPORTLINE_ID` | `bigint` | not_null, relationships → ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID" | [ADEMPIERE.PA_REPORTSOURCE.PA_REPORTLINE_ID](../../../source/data-model/pa/pa_reportsource.md) | `latest."pa_reportline_id"` |
| `ELEMENTTYPE` | `varchar` | not_null, accepted values `AC` Account, `AY` Activity, `BP` BPartner, `CO` Combination, `LF` Location From, `LT` Location To, `MC` Campaign, `OO` Organization, `OT` Org Trx, `PJ` Project, `PR` Product, `SA` Sub Account, `SR` Sales Region, `U1` User Element List 1, `U2` User Element List 2, `X1` User Column 1, `X2` User Column 2 | [ADEMPIERE.PA_REPORTSOURCE.ELEMENTTYPE](../../../source/data-model/pa/pa_reportsource.md) | `latest."elementtype"` |
| `ORG_ID` | `bigint` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.PA_REPORTSOURCE.ORG_ID](../../../source/data-model/pa/pa_reportsource.md) | `latest."org_id"` |
| `C_ELEMENTVALUE_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.PA_REPORTSOURCE.C_ELEMENTVALUE_ID](../../../source/data-model/pa/pa_reportsource.md) | `latest."c_elementvalue_id"` |
| `C_PROJECT_ID` | `bigint` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.PA_REPORTSOURCE.C_PROJECT_ID](../../../source/data-model/pa/pa_reportsource.md) | `latest."c_project_id"` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.PA_REPORTSOURCE.C_BPARTNER_ID](../../../source/data-model/pa/pa_reportsource.md) | `latest."c_bpartner_id"` |
| `M_PRODUCT_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.PA_REPORTSOURCE.M_PRODUCT_ID](../../../source/data-model/pa/pa_reportsource.md) | `latest."m_product_id"` |
| `C_CAMPAIGN_ID` | `bigint` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.PA_REPORTSOURCE.C_CAMPAIGN_ID](../../../source/data-model/pa/pa_reportsource.md) | `latest."c_campaign_id"` |
| `C_LOCATION_ID` | `bigint` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.PA_REPORTSOURCE.C_LOCATION_ID](../../../source/data-model/pa/pa_reportsource.md) | `latest."c_location_id"` |
| `C_SALESREGION_ID` | `bigint` | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | [ADEMPIERE.PA_REPORTSOURCE.C_SALESREGION_ID](../../../source/data-model/pa/pa_reportsource.md) | `latest."c_salesregion_id"` |
| `C_ACTIVITY_ID` | `bigint` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.PA_REPORTSOURCE.C_ACTIVITY_ID](../../../source/data-model/pa/pa_reportsource.md) | `latest."c_activity_id"` |
| `USERELEMENT1_ID` | `bigint` |  | [ADEMPIERE.PA_REPORTSOURCE.USERELEMENT1_ID](../../../source/data-model/pa/pa_reportsource.md) | `latest."userelement1_id"` |
| `USERELEMENT2_ID` | `bigint` |  | [ADEMPIERE.PA_REPORTSOURCE.USERELEMENT2_ID](../../../source/data-model/pa/pa_reportsource.md) | `latest."userelement2_id"` |
| `ISINCLUDENULLSORG` | `boolean` | not_null | [ADEMPIERE.PA_REPORTSOURCE.ISINCLUDENULLSORG](../../../source/data-model/pa/pa_reportsource.md) | `CASE latest."isincludenullsorg" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDENULLSELEMENTVALUE` | `boolean` | not_null | [ADEMPIERE.PA_REPORTSOURCE.ISINCLUDENULLSELEMENTVALUE](../../../source/data-model/pa/pa_reportsource.md) | `CASE latest."isincludenullselementvalue" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDENULLSBPARTNER` | `boolean` | not_null | [ADEMPIERE.PA_REPORTSOURCE.ISINCLUDENULLSBPARTNER](../../../source/data-model/pa/pa_reportsource.md) | `CASE latest."isincludenullsbpartner" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDENULLSPRODUCT` | `boolean` | not_null | [ADEMPIERE.PA_REPORTSOURCE.ISINCLUDENULLSPRODUCT](../../../source/data-model/pa/pa_reportsource.md) | `CASE latest."isincludenullsproduct" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDENULLSLOCATION` | `boolean` | not_null | [ADEMPIERE.PA_REPORTSOURCE.ISINCLUDENULLSLOCATION](../../../source/data-model/pa/pa_reportsource.md) | `CASE latest."isincludenullslocation" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDENULLSPROJECT` | `boolean` | not_null | [ADEMPIERE.PA_REPORTSOURCE.ISINCLUDENULLSPROJECT](../../../source/data-model/pa/pa_reportsource.md) | `CASE latest."isincludenullsproject" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDENULLSSALESREGION` | `boolean` | not_null | [ADEMPIERE.PA_REPORTSOURCE.ISINCLUDENULLSSALESREGION](../../../source/data-model/pa/pa_reportsource.md) | `CASE latest."isincludenullssalesregion" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDENULLSACTIVITY` | `boolean` | not_null | [ADEMPIERE.PA_REPORTSOURCE.ISINCLUDENULLSACTIVITY](../../../source/data-model/pa/pa_reportsource.md) | `CASE latest."isincludenullsactivity" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDENULLSCAMPAIGN` | `boolean` | not_null | [ADEMPIERE.PA_REPORTSOURCE.ISINCLUDENULLSCAMPAIGN](../../../source/data-model/pa/pa_reportsource.md) | `CASE latest."isincludenullscampaign" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDENULLSUSERELEMENT1` | `boolean` | not_null | [ADEMPIERE.PA_REPORTSOURCE.ISINCLUDENULLSUSERELEMENT1](../../../source/data-model/pa/pa_reportsource.md) | `CASE latest."isincludenullsuserelement1" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDENULLSUSERELEMENT2` | `boolean` | not_null | [ADEMPIERE.PA_REPORTSOURCE.ISINCLUDENULLSUSERELEMENT2](../../../source/data-model/pa/pa_reportsource.md) | `CASE latest."isincludenullsuserelement2" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINCLUDENULLSORGTRX` | `boolean` | not_null | [ADEMPIERE.PA_REPORTSOURCE.ISINCLUDENULLSORGTRX](../../../source/data-model/pa/pa_reportsource.md) | `CASE latest."isincludenullsorgtrx" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_ORGTRX_ID` | `bigint` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.PA_REPORTSOURCE.AD_ORGTRX_ID](../../../source/data-model/pa/pa_reportsource.md) | `latest."ad_orgtrx_id"` |
| `PA_REPORTSOURCE_UU` | `varchar` |  | [ADEMPIERE.PA_REPORTSOURCE.PA_REPORTSOURCE_UU](../../../source/data-model/pa/pa_reportsource.md) | `latest."pa_reportsource_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `PA_REPORTSOURCE_ID` | unique | primary-key | the source's primary key |
| `PA_REPORTSOURCE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `PA_REPORTLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `PA_REPORTLINE_ID` | relationships → ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID" | foreign-key | foreign key PAREPORTLINE_PAREPORTSOURCE |
| `ELEMENTTYPE` | not_null | not-null | the source column is NOT NULL |
| `ELEMENTTYPE` | accepted values `AC` Account, `AY` Activity, `BP` BPartner, `CO` Combination, `LF` Location From, `LT` Location To, `MC` Campaign, `OO` Organization, `OT` Org Trx, `PJ` Project, `PR` Product, `SA` Sub Account, `SR` Sales Region, `U1` User Element List 1, `U2` User Element List 2, `X1` User Column 1, `X2` User Column 2 | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_PAREPORTSOURCE |
| `C_ELEMENTVALUE_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUE_PAREPORTSOURCE |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_PAREPORTSOURCE |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_PAREPORTSOURCE |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_PAREPORTSOURCE |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_PAREPORTSOURCE |
| `C_LOCATION_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key CLOCATION_PAREPORTSOURCE |
| `C_SALESREGION_ID` | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID" | foreign-key | foreign key CSALESREGION_PAREPORTSOURCE |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_PAREPORTSOURCE |
| `ISINCLUDENULLSORG` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDENULLSELEMENTVALUE` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDENULLSBPARTNER` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDENULLSPRODUCT` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDENULLSLOCATION` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDENULLSPROJECT` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDENULLSSALESREGION` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDENULLSACTIVITY` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDENULLSCAMPAIGN` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDENULLSUSERELEMENT1` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDENULLSUSERELEMENT2` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDENULLSORGTRX` | not_null | not-null | the source column is NOT NULL |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_PAREPORTSOURCE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PA_REPORTSOURCE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PA_REPORTSOURCE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PA_REPORTSOURCE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "PA_REPORTSOURCE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DESCRIPTION",
    "PA_REPORTLINE_ID",
    "ELEMENTTYPE",
    "ORG_ID",
    "C_ELEMENTVALUE_ID",
    "C_PROJECT_ID",
    "C_BPARTNER_ID",
    "M_PRODUCT_ID",
    "C_CAMPAIGN_ID",
    "C_LOCATION_ID",
    "C_SALESREGION_ID",
    "C_ACTIVITY_ID",
    "USERELEMENT1_ID",
    "USERELEMENT2_ID",
    case "ISINCLUDENULLSORG" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSORG",
    case "ISINCLUDENULLSELEMENTVALUE" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSELEMENTVALUE",
    case "ISINCLUDENULLSBPARTNER" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSBPARTNER",
    case "ISINCLUDENULLSPRODUCT" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSPRODUCT",
    case "ISINCLUDENULLSLOCATION" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSLOCATION",
    case "ISINCLUDENULLSPROJECT" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSPROJECT",
    case "ISINCLUDENULLSSALESREGION" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSSALESREGION",
    case "ISINCLUDENULLSACTIVITY" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSACTIVITY",
    case "ISINCLUDENULLSCAMPAIGN" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSCAMPAIGN",
    case "ISINCLUDENULLSUSERELEMENT1" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSUSERELEMENT1",
    case "ISINCLUDENULLSUSERELEMENT2" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSUSERELEMENT2",
    case "ISINCLUDENULLSORGTRX" when 'Y' then true when 'N' then false end as "ISINCLUDENULLSORGTRX",
    "AD_ORGTRX_ID",
    "PA_REPORTSOURCE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
