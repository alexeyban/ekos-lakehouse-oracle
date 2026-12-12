---
title: "ADEMPIERE__C_CONTACTACTIVITY"
order: 603
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.b1a45a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_CONTACTACTIVITY

The silver table `silver_ADEMPIERE.C_CONTACTACTIVITY` holds the source table `ADEMPIERE.C_CONTACTACTIVITY` cleaned and typed for use: 18 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_CONTACTACTIVITY](../../../source/data-model/c/c_contactactivity.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_CONTACTACTIVITY` |
| Relation | `silver_ADEMPIERE.C_CONTACTACTIVITY` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_CONTACTACTIVITY.sql` |
| Materialized | table |
| Key | C_CONTACTACTIVITY_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_CONTACTACTIVITY_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_CONTACTACTIVITY.C_CONTACTACTIVITY_ID](../../../source/data-model/c/c_contactactivity.md) | `latest."c_contactactivity_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_CONTACTACTIVITY.AD_CLIENT_ID](../../../source/data-model/c/c_contactactivity.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_CONTACTACTIVITY.AD_ORG_ID](../../../source/data-model/c/c_contactactivity.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_CONTACTACTIVITY.CREATED](../../../source/data-model/c/c_contactactivity.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_CONTACTACTIVITY.CREATEDBY](../../../source/data-model/c/c_contactactivity.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` | not_null | [ADEMPIERE.C_CONTACTACTIVITY.DESCRIPTION](../../../source/data-model/c/c_contactactivity.md) | `latest."description"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_CONTACTACTIVITY.ISACTIVE](../../../source/data-model/c/c_contactactivity.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_CONTACTACTIVITY.UPDATED](../../../source/data-model/c/c_contactactivity.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_CONTACTACTIVITY.UPDATEDBY](../../../source/data-model/c/c_contactactivity.md) | `latest."updatedby"` |
| `STARTDATE` | `timestamp(6)` | not_null | [ADEMPIERE.C_CONTACTACTIVITY.STARTDATE](../../../source/data-model/c/c_contactactivity.md) | `latest."startdate"` |
| `ENDDATE` | `timestamp(6)` |  | [ADEMPIERE.C_CONTACTACTIVITY.ENDDATE](../../../source/data-model/c/c_contactactivity.md) | `latest."enddate"` |
| `COMMENTS` | `varchar` |  | [ADEMPIERE.C_CONTACTACTIVITY.COMMENTS](../../../source/data-model/c/c_contactactivity.md) | `latest."comments"` |
| `SALESREP_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_CONTACTACTIVITY.SALESREP_ID](../../../source/data-model/c/c_contactactivity.md) | `latest."salesrep_id"` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_CONTACTACTIVITY.AD_USER_ID](../../../source/data-model/c/c_contactactivity.md) | `latest."ad_user_id"` |
| `CONTACTACTIVITYTYPE` | `varchar` | not_null, accepted values `EM` Email, `ME` Meeting, `PC` Phone call, `TA` Task | [ADEMPIERE.C_CONTACTACTIVITY.CONTACTACTIVITYTYPE](../../../source/data-model/c/c_contactactivity.md) | `latest."contactactivitytype"` |
| `ISCOMPLETE` | `boolean` |  | [ADEMPIERE.C_CONTACTACTIVITY.ISCOMPLETE](../../../source/data-model/c/c_contactactivity.md) | `CASE latest."iscomplete" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_OPPORTUNITY_ID` | `bigint` | relationships → ADEMPIERE__C_OPPORTUNITY."C_OPPORTUNITY_ID" | [ADEMPIERE.C_CONTACTACTIVITY.C_OPPORTUNITY_ID](../../../source/data-model/c/c_contactactivity.md) | `latest."c_opportunity_id"` |
| `C_CONTACTACTIVITY_UU` | `varchar` |  | [ADEMPIERE.C_CONTACTACTIVITY.C_CONTACTACTIVITY_UU](../../../source/data-model/c/c_contactactivity.md) | `latest."c_contactactivity_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_CONTACTACTIVITY_ID` | unique | primary-key | the source's primary key |
| `C_CONTACTACTIVITY_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DESCRIPTION` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `STARTDATE` | not_null | not-null | the source column is NOT NULL |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key SALESREP_CCONTACTACTIVITY |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_CCONTACTACTIVITY |
| `CONTACTACTIVITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `CONTACTACTIVITYTYPE` | accepted values `EM` Email, `ME` Meeting, `PC` Phone call, `TA` Task | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_OPPORTUNITY_ID` | relationships → ADEMPIERE__C_OPPORTUNITY."C_OPPORTUNITY_ID" | foreign-key | foreign key COPPORTUNITY_CCONTACTACTIVITY |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_CONTACTACTIVITY') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_CONTACTACTIVITY') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_CONTACTACTIVITY_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_CONTACTACTIVITY_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "UPDATED",
    "UPDATEDBY",
    "STARTDATE",
    "ENDDATE",
    "COMMENTS",
    "SALESREP_ID",
    "AD_USER_ID",
    "CONTACTACTIVITYTYPE",
    case "ISCOMPLETE" when 'Y' then true when 'N' then false end as "ISCOMPLETE",
    "C_OPPORTUNITY_ID",
    "C_CONTACTACTIVITY_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
