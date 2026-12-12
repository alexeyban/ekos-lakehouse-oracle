---
title: "ADEMPIERE__AD_WF_RESPONSIBLE"
order: 429
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.b5ffbb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_WF_RESPONSIBLE

The silver table `silver_ADEMPIERE.AD_WF_RESPONSIBLE` holds the source table `ADEMPIERE.AD_WF_RESPONSIBLE` cleaned and typed for use: 15 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_WF_RESPONSIBLE](../../../source/data-model/ad/ad_wf_responsible.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_WF_RESPONSIBLE` |
| Relation | `silver_ADEMPIERE.AD_WF_RESPONSIBLE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_WF_RESPONSIBLE.sql` |
| Materialized | table |
| Key | AD_WF_RESPONSIBLE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_WF_RESPONSIBLE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_WF_RESPONSIBLE.AD_WF_RESPONSIBLE_ID](../../../source/data-model/ad/ad_wf_responsible.md) | `latest."ad_wf_responsible_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_WF_RESPONSIBLE.AD_CLIENT_ID](../../../source/data-model/ad/ad_wf_responsible.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_WF_RESPONSIBLE.AD_ORG_ID](../../../source/data-model/ad/ad_wf_responsible.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_WF_RESPONSIBLE.ISACTIVE](../../../source/data-model/ad/ad_wf_responsible.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_WF_RESPONSIBLE.CREATED](../../../source/data-model/ad/ad_wf_responsible.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_WF_RESPONSIBLE.CREATEDBY](../../../source/data-model/ad/ad_wf_responsible.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_WF_RESPONSIBLE.UPDATED](../../../source/data-model/ad/ad_wf_responsible.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_WF_RESPONSIBLE.UPDATEDBY](../../../source/data-model/ad/ad_wf_responsible.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_WF_RESPONSIBLE.NAME](../../../source/data-model/ad/ad_wf_responsible.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_WF_RESPONSIBLE.DESCRIPTION](../../../source/data-model/ad/ad_wf_responsible.md) | `latest."description"` |
| `RESPONSIBLETYPE` | `varchar` | not_null, accepted values `H` Human, `M` Manual, `O` Organization, `R` Role, `S` System Resource | [ADEMPIERE.AD_WF_RESPONSIBLE.RESPONSIBLETYPE](../../../source/data-model/ad/ad_wf_responsible.md) | `latest."responsibletype"` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_WF_RESPONSIBLE.AD_USER_ID](../../../source/data-model/ad/ad_wf_responsible.md) | `latest."ad_user_id"` |
| `AD_ROLE_ID` | `bigint` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | [ADEMPIERE.AD_WF_RESPONSIBLE.AD_ROLE_ID](../../../source/data-model/ad/ad_wf_responsible.md) | `latest."ad_role_id"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_WF_RESPONSIBLE.ENTITYTYPE](../../../source/data-model/ad/ad_wf_responsible.md) | `latest."entitytype"` |
| `AD_WF_RESPONSIBLE_UU` | `varchar` |  | [ADEMPIERE.AD_WF_RESPONSIBLE.AD_WF_RESPONSIBLE_UU](../../../source/data-model/ad/ad_wf_responsible.md) | `latest."ad_wf_responsible_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_WF_RESPONSIBLE_ID` | unique | primary-key | the source's primary key |
| `AD_WF_RESPONSIBLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_ADWFRESPONSIBLE |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `RESPONSIBLETYPE` | not_null | not-null | the source column is NOT NULL |
| `RESPONSIBLETYPE` | accepted values `H` Human, `M` Manual, `O` Organization, `R` Role, `S` System Resource | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADWFRESPONSIBLE |
| `AD_ROLE_ID` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | foreign-key | foreign key ADROLE_ADWFRESPONSIBLE |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADWFRESPONSIBLE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_WF_RESPONSIBLE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_WF_RESPONSIBLE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_WF_RESPONSIBLE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_WF_RESPONSIBLE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "RESPONSIBLETYPE",
    "AD_USER_ID",
    "AD_ROLE_ID",
    "ENTITYTYPE",
    "AD_WF_RESPONSIBLE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
