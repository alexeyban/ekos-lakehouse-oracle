---
title: "ADEMPIERE__PA_GOALRESTRICTION"
order: 940
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.0db8f9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PA_GOALRESTRICTION

The silver table `silver_ADEMPIERE.PA_GOALRESTRICTION` holds the source table `ADEMPIERE.PA_GOALRESTRICTION` cleaned and typed for use: 17 column(s) checked by 20 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PA_GOALRESTRICTION](../../../source/data-model/pa/pa_goalrestriction.md) |
| Bronze | `bronze_idem_ADEMPIERE.PA_GOALRESTRICTION` |
| Relation | `silver_ADEMPIERE.PA_GOALRESTRICTION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PA_GOALRESTRICTION.sql` |
| Materialized | table |
| Key | PA_GOALRESTRICTION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `PA_GOALRESTRICTION_ID` | `bigint` | unique, not_null | [ADEMPIERE.PA_GOALRESTRICTION.PA_GOALRESTRICTION_ID](../../../source/data-model/pa/pa_goalrestriction.md) | `latest."pa_goalrestriction_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PA_GOALRESTRICTION.AD_CLIENT_ID](../../../source/data-model/pa/pa_goalrestriction.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.PA_GOALRESTRICTION.AD_ORG_ID](../../../source/data-model/pa/pa_goalrestriction.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PA_GOALRESTRICTION.ISACTIVE](../../../source/data-model/pa/pa_goalrestriction.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_GOALRESTRICTION.CREATED](../../../source/data-model/pa/pa_goalrestriction.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_GOALRESTRICTION.CREATEDBY](../../../source/data-model/pa/pa_goalrestriction.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_GOALRESTRICTION.UPDATED](../../../source/data-model/pa/pa_goalrestriction.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_GOALRESTRICTION.UPDATEDBY](../../../source/data-model/pa/pa_goalrestriction.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.PA_GOALRESTRICTION.NAME](../../../source/data-model/pa/pa_goalrestriction.md) | `latest."name"` |
| `GOALRESTRICTIONTYPE` | `varchar` | not_null, accepted values `B` Business Partner, `C` Product Category, `G` Bus.Partner Group, `O` Organization, `P` Product | [ADEMPIERE.PA_GOALRESTRICTION.GOALRESTRICTIONTYPE](../../../source/data-model/pa/pa_goalrestriction.md) | `latest."goalrestrictiontype"` |
| `PA_GOAL_ID` | `bigint` | not_null, relationships → ADEMPIERE__PA_GOAL."PA_GOAL_ID" | [ADEMPIERE.PA_GOALRESTRICTION.PA_GOAL_ID](../../../source/data-model/pa/pa_goalrestriction.md) | `latest."pa_goal_id"` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.PA_GOALRESTRICTION.C_BPARTNER_ID](../../../source/data-model/pa/pa_goalrestriction.md) | `latest."c_bpartner_id"` |
| `M_PRODUCT_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.PA_GOALRESTRICTION.M_PRODUCT_ID](../../../source/data-model/pa/pa_goalrestriction.md) | `latest."m_product_id"` |
| `ORG_ID` | `bigint` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.PA_GOALRESTRICTION.ORG_ID](../../../source/data-model/pa/pa_goalrestriction.md) | `latest."org_id"` |
| `C_BP_GROUP_ID` | `bigint` | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID" | [ADEMPIERE.PA_GOALRESTRICTION.C_BP_GROUP_ID](../../../source/data-model/pa/pa_goalrestriction.md) | `latest."c_bp_group_id"` |
| `M_PRODUCT_CATEGORY_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | [ADEMPIERE.PA_GOALRESTRICTION.M_PRODUCT_CATEGORY_ID](../../../source/data-model/pa/pa_goalrestriction.md) | `latest."m_product_category_id"` |
| `PA_GOALRESTRICTION_UU` | `varchar` |  | [ADEMPIERE.PA_GOALRESTRICTION.PA_GOALRESTRICTION_UU](../../../source/data-model/pa/pa_goalrestriction.md) | `latest."pa_goalrestriction_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `PA_GOALRESTRICTION_ID` | unique | primary-key | the source's primary key |
| `PA_GOALRESTRICTION_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_PAGOALRESTRICTION |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `GOALRESTRICTIONTYPE` | not_null | not-null | the source column is NOT NULL |
| `GOALRESTRICTIONTYPE` | accepted values `B` Business Partner, `C` Product Category, `G` Bus.Partner Group, `O` Organization, `P` Product | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PA_GOAL_ID` | not_null | not-null | the source column is NOT NULL |
| `PA_GOAL_ID` | relationships → ADEMPIERE__PA_GOAL."PA_GOAL_ID" | foreign-key | foreign key PAGOAL_PAGOALRESTRICTION |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_PAGOALRESTRICTION |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_PAGOALRESTRICTION |
| `ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG2_PAGOALRESTRICTION |
| `C_BP_GROUP_ID` | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID" | foreign-key | foreign key CBPGROUP_PAGOALRESTRICTION |
| `M_PRODUCT_CATEGORY_ID` | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | foreign-key | foreign key MPRODUCTCAT_PAGOALRESTRICTION |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PA_GOALRESTRICTION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PA_GOALRESTRICTION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PA_GOALRESTRICTION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "PA_GOALRESTRICTION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "GOALRESTRICTIONTYPE",
    "PA_GOAL_ID",
    "C_BPARTNER_ID",
    "M_PRODUCT_ID",
    "ORG_ID",
    "C_BP_GROUP_ID",
    "M_PRODUCT_CATEGORY_ID",
    "PA_GOALRESTRICTION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
