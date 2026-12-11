---
title: "ADEMPIERE__PA_HIERARCHY"
order: 941
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.5bbc12
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__PA_HIERARCHY

|  |  |
|---|---|
| Source | [ADEMPIERE.PA_HIERARCHY](../../../source/tables/adempiere.pa_hierarchy.md) |
| Bronze | `bronze_idem_ADEMPIERE.PA_HIERARCHY` |
| Relation | `silver_ADEMPIERE.PA_HIERARCHY` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PA_HIERARCHY.sql` |
| Materialized | table |
| Key | PA_HIERARCHY_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `PA_HIERARCHY_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.PA_HIERARCHY.PA_HIERARCHY_ID](../../../source/tables/adempiere.pa_hierarchy.md) | `latest."pa_hierarchy_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.PA_HIERARCHY.AD_CLIENT_ID](../../../source/tables/adempiere.pa_hierarchy.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.PA_HIERARCHY.AD_ORG_ID](../../../source/tables/adempiere.pa_hierarchy.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.PA_HIERARCHY.ISACTIVE](../../../source/tables/adempiere.pa_hierarchy.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PA_HIERARCHY.CREATED](../../../source/tables/adempiere.pa_hierarchy.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PA_HIERARCHY.CREATEDBY](../../../source/tables/adempiere.pa_hierarchy.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PA_HIERARCHY.UPDATED](../../../source/tables/adempiere.pa_hierarchy.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PA_HIERARCHY.UPDATEDBY](../../../source/tables/adempiere.pa_hierarchy.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.PA_HIERARCHY.NAME](../../../source/tables/adempiere.pa_hierarchy.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.PA_HIERARCHY.DESCRIPTION](../../../source/tables/adempiere.pa_hierarchy.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.PA_HIERARCHY.HELP](../../../source/tables/adempiere.pa_hierarchy.md) | `latest."help"` |
| `AD_TREE_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.PA_HIERARCHY.AD_TREE_ORG_ID](../../../source/tables/adempiere.pa_hierarchy.md) | `latest."ad_tree_org_id"` |
| `AD_TREE_BPARTNER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.PA_HIERARCHY.AD_TREE_BPARTNER_ID](../../../source/tables/adempiere.pa_hierarchy.md) | `latest."ad_tree_bpartner_id"` |
| `AD_TREE_PROJECT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.PA_HIERARCHY.AD_TREE_PROJECT_ID](../../../source/tables/adempiere.pa_hierarchy.md) | `latest."ad_tree_project_id"` |
| `AD_TREE_SALESREGION_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.PA_HIERARCHY.AD_TREE_SALESREGION_ID](../../../source/tables/adempiere.pa_hierarchy.md) | `latest."ad_tree_salesregion_id"` |
| `AD_TREE_PRODUCT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.PA_HIERARCHY.AD_TREE_PRODUCT_ID](../../../source/tables/adempiere.pa_hierarchy.md) | `latest."ad_tree_product_id"` |
| `AD_TREE_CAMPAIGN_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.PA_HIERARCHY.AD_TREE_CAMPAIGN_ID](../../../source/tables/adempiere.pa_hierarchy.md) | `latest."ad_tree_campaign_id"` |
| `AD_TREE_ACTIVITY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.PA_HIERARCHY.AD_TREE_ACTIVITY_ID](../../../source/tables/adempiere.pa_hierarchy.md) | `latest."ad_tree_activity_id"` |
| `AD_TREE_ACCOUNT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.PA_HIERARCHY.AD_TREE_ACCOUNT_ID](../../../source/tables/adempiere.pa_hierarchy.md) | `latest."ad_tree_account_id"` |
| `PA_HIERARCHY_UU` | `varchar` |  |  | [ADEMPIERE.PA_HIERARCHY.PA_HIERARCHY_UU](../../../source/tables/adempiere.pa_hierarchy.md) | `latest."pa_hierarchy_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `PA_HIERARCHY_ID` | unique | primary-key | the source's primary key | — |
| `PA_HIERARCHY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TREE_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TREE_ORG_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREEORG_PAHIERARCHY | — |
| `AD_TREE_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TREE_BPARTNER_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREEBPARTNER_PAHIERARCHY | — |
| `AD_TREE_PROJECT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TREE_PROJECT_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREEPROJECT_PAHIERARCHY | — |
| `AD_TREE_SALESREGION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TREE_SALESREGION_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREESR_PAHIERARCHY | — |
| `AD_TREE_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TREE_PRODUCT_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREEPRODUCT_PAHIERARCHY | — |
| `AD_TREE_CAMPAIGN_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TREE_CAMPAIGN_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREECAMPAIGN_PAHIERARCHY | — |
| `AD_TREE_ACTIVITY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TREE_ACTIVITY_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREEACTIVITY_PAHIERARCHY | — |
| `AD_TREE_ACCOUNT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TREE_ACCOUNT_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREEACCOUNT_PAHIERARCHY | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PA_HIERARCHY') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PA_HIERARCHY') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PA_HIERARCHY_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "PA_HIERARCHY_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "AD_TREE_ORG_ID",
    "AD_TREE_BPARTNER_ID",
    "AD_TREE_PROJECT_ID",
    "AD_TREE_SALESREGION_ID",
    "AD_TREE_PRODUCT_ID",
    "AD_TREE_CAMPAIGN_ID",
    "AD_TREE_ACTIVITY_ID",
    "AD_TREE_ACCOUNT_ID",
    "PA_HIERARCHY_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
