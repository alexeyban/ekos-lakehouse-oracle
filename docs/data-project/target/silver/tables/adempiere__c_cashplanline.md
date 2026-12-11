---
title: "ADEMPIERE__C_CASHPLANLINE"
order: 590
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.e680c0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_CASHPLANLINE

|  |  |
|---|---|
| Source | [ADEMPIERE.C_CASHPLANLINE](../../../source/tables/adempiere.c_cashplanline.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_CASHPLANLINE` |
| Relation | `silver_ADEMPIERE.C_CASHPLANLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_CASHPLANLINE.sql` |
| Materialized | table |
| Key | C_CASHPLANLINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_CASHPLANLINE.AD_CLIENT_ID](../../../source/tables/adempiere.c_cashplanline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_CASHPLANLINE.AD_ORG_ID](../../../source/tables/adempiere.c_cashplanline.md) | `latest."ad_org_id"` |
| `AD_ORGTRX_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_CASHPLANLINE.AD_ORGTRX_ID](../../../source/tables/adempiere.c_cashplanline.md) | `latest."ad_orgtrx_id"` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.C_CASHPLANLINE.C_ACTIVITY_ID](../../../source/tables/adempiere.c_cashplanline.md) | `latest."c_activity_id"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_CASHPLANLINE.C_BPARTNER_ID](../../../source/tables/adempiere.c_cashplanline.md) | `latest."c_bpartner_id"` |
| `C_CAMPAIGN_ID` | `bigint` |  | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.C_CASHPLANLINE.C_CAMPAIGN_ID](../../../source/tables/adempiere.c_cashplanline.md) | `latest."c_campaign_id"` |
| `C_CASHPLAN_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CASHPLAN."C_CASHPLAN_ID" | [ADEMPIERE.C_CASHPLANLINE.C_CASHPLAN_ID](../../../source/tables/adempiere.c_cashplanline.md) | `latest."c_cashplan_id"` |
| `C_CASHPLANLINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_CASHPLANLINE.C_CASHPLANLINE_ID](../../../source/tables/adempiere.c_cashplanline.md) | `latest."c_cashplanline_id"` |
| `C_CHARGE_ID` | `bigint` |  | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.C_CASHPLANLINE.C_CHARGE_ID](../../../source/tables/adempiere.c_cashplanline.md) | `latest."c_charge_id"` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.C_CASHPLANLINE.C_PROJECT_ID](../../../source/tables/adempiere.c_cashplanline.md) | `latest."c_project_id"` |
| `C_PROJECTPHASE_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | [ADEMPIERE.C_CASHPLANLINE.C_PROJECTPHASE_ID](../../../source/tables/adempiere.c_cashplanline.md) | `latest."c_projectphase_id"` |
| `C_PROJECTTASK_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID" | [ADEMPIERE.C_CASHPLANLINE.C_PROJECTTASK_ID](../../../source/tables/adempiere.c_cashplanline.md) | `latest."c_projecttask_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_CASHPLANLINE.CREATED](../../../source/tables/adempiere.c_cashplanline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_CASHPLANLINE.CREATEDBY](../../../source/tables/adempiere.c_cashplanline.md) | `latest."createdby"` |
| `DATETRX` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_CASHPLANLINE.DATETRX](../../../source/tables/adempiere.c_cashplanline.md) | `latest."datetrx"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_CASHPLANLINE.DESCRIPTION](../../../source/tables/adempiere.c_cashplanline.md) | `latest."description"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_CASHPLANLINE.ISACTIVE](../../../source/tables/adempiere.c_cashplanline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LINE` | `bigint` |  | not_null | [ADEMPIERE.C_CASHPLANLINE.LINE](../../../source/tables/adempiere.c_cashplanline.md) | `latest."line"` |
| `LINETOTALAMT` | `decimal(38,10)` |  |  | [ADEMPIERE.C_CASHPLANLINE.LINETOTALAMT](../../../source/tables/adempiere.c_cashplanline.md) | `latest."linetotalamt"` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.C_CASHPLANLINE.M_PRODUCT_ID](../../../source/tables/adempiere.c_cashplanline.md) | `latest."m_product_id"` |
| `NAME` | `varchar` |  |  | [ADEMPIERE.C_CASHPLANLINE.NAME](../../../source/tables/adempiere.c_cashplanline.md) | `latest."name"` |
| `PROBABILITY` | `decimal(38,10)` |  |  | [ADEMPIERE.C_CASHPLANLINE.PROBABILITY](../../../source/tables/adempiere.c_cashplanline.md) | `latest."probability"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.C_CASHPLANLINE.PROCESSED](../../../source/tables/adempiere.c_cashplanline.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `QTYENTERED` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_CASHPLANLINE.QTYENTERED](../../../source/tables/adempiere.c_cashplanline.md) | `latest."qtyentered"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_CASHPLANLINE.UPDATED](../../../source/tables/adempiere.c_cashplanline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_CASHPLANLINE.UPDATEDBY](../../../source/tables/adempiere.c_cashplanline.md) | `latest."updatedby"` |
| `USER1_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_CASHPLANLINE.USER1_ID](../../../source/tables/adempiere.c_cashplanline.md) | `latest."user1_id"` |
| `USER2_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_CASHPLANLINE.USER2_ID](../../../source/tables/adempiere.c_cashplanline.md) | `latest."user2_id"` |
| `C_CASHPLANLINE_UU` | `varchar` |  |  | [ADEMPIERE.C_CASHPLANLINE.C_CASHPLANLINE_UU](../../../source/tables/adempiere.c_cashplanline.md) | `latest."c_cashplanline_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_CCASHPLANLINE | — |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_CCASHPLANLINE | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CCASHPLANLINE | — |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_CCASHPLANLINE | — |
| `C_CASHPLAN_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CASHPLAN_ID` | relationships → ADEMPIERE__C_CASHPLAN."C_CASHPLAN_ID" | foreign-key | foreign key CCASHPLAN_CCASHPLANLINE | — |
| `C_CASHPLANLINE_ID` | unique | primary-key | the source's primary key | — |
| `C_CASHPLANLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_CCASHPLANLINE | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_CCASHPLANLINE | — |
| `C_PROJECTPHASE_ID` | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | foreign-key | foreign key CPROJECTPHASE_CCASHPLANLINE | — |
| `C_PROJECTTASK_ID` | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID" | foreign-key | foreign key CPROJECTTASK_CCASHPLANLINE | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `DATETRX` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `LINE` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_CCASHPLANLINE | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `QTYENTERED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key USER1_CCASHPLANLINE | — |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key USER2_CCASHPLANLINE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_CASHPLANLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_CASHPLANLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_CASHPLANLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_ORGTRX_ID",
    "C_ACTIVITY_ID",
    "C_BPARTNER_ID",
    "C_CAMPAIGN_ID",
    "C_CASHPLAN_ID",
    "C_CASHPLANLINE_ID",
    "C_CHARGE_ID",
    "C_PROJECT_ID",
    "C_PROJECTPHASE_ID",
    "C_PROJECTTASK_ID",
    "CREATED",
    "CREATEDBY",
    "DATETRX",
    "DESCRIPTION",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "LINE",
    "LINETOTALAMT",
    "M_PRODUCT_ID",
    "NAME",
    "PROBABILITY",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "QTYENTERED",
    "UPDATED",
    "UPDATEDBY",
    "USER1_ID",
    "USER2_ID",
    "C_CASHPLANLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
