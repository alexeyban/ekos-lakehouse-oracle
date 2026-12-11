---
title: "ADEMPIERE__AD_CTXHELPSUGGESTION"
order: 230
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.4da374
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_CTXHELPSUGGESTION

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_CTXHELPSUGGESTION](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_CTXHELPSUGGESTION` |
| Relation | `silver_ADEMPIERE.AD_CTXHELPSUGGESTION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_CTXHELPSUGGESTION.sql` |
| Materialized | table |
| Key | AD_CTXHELPSUGGESTION_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CTXHELPSUGGESTION_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_CTXHELPSUGGESTION.AD_CTXHELPSUGGESTION_ID](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | `latest."ad_ctxhelpsuggestion_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_CTXHELPSUGGESTION.AD_CLIENT_ID](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | `latest."ad_client_id"` |
| `AD_CTXHELP_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID" | [ADEMPIERE.AD_CTXHELPSUGGESTION.AD_CTXHELP_ID](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | `latest."ad_ctxhelp_id"` |
| `AD_CTXHELPMSG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CTXHELPMSG."AD_CTXHELPMSG_ID" | [ADEMPIERE.AD_CTXHELPSUGGESTION.AD_CTXHELPMSG_ID](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | `latest."ad_ctxhelpmsg_id"` |
| `AD_CTXHELPSUGGESTION_UU` | `varchar` |  | not_null | [ADEMPIERE.AD_CTXHELPSUGGESTION.AD_CTXHELPSUGGESTION_UU](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | `latest."ad_ctxhelpsuggestion_uu"` |
| `AD_LANGUAGE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.AD_CTXHELPSUGGESTION.AD_LANGUAGE](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | `latest."ad_language"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_CTXHELPSUGGESTION.AD_ORG_ID](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | `latest."ad_org_id"` |
| `AD_USERCLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_CTXHELPSUGGESTION.AD_USERCLIENT_ID](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | `latest."ad_userclient_id"` |
| `AD_USER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_CTXHELPSUGGESTION.AD_USER_ID](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | `latest."ad_user_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_CTXHELPSUGGESTION.CREATED](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_CTXHELPSUGGESTION.CREATEDBY](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | `latest."createdby"` |
| `MSGTEXT` | `varchar` |  | not_null | [ADEMPIERE.AD_CTXHELPSUGGESTION.MSGTEXT](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | `latest."msgtext"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_CTXHELPSUGGESTION.ISACTIVE](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISAPPROVED` | `boolean` |  | not_null | [ADEMPIERE.AD_CTXHELPSUGGESTION.ISAPPROVED](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | `CASE latest."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.AD_CTXHELPSUGGESTION.PROCESSED](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_CTXHELPSUGGESTION.UPDATED](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_CTXHELPSUGGESTION.UPDATEDBY](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | `latest."updatedby"` |
| `ACCEPTSUGGESTION` | `varchar` |  |  | [ADEMPIERE.AD_CTXHELPSUGGESTION.ACCEPTSUGGESTION](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | `latest."acceptsuggestion"` |
| `REJECTSUGGESTION` | `varchar` |  |  | [ADEMPIERE.AD_CTXHELPSUGGESTION.REJECTSUGGESTION](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | `latest."rejectsuggestion"` |
| `COMPARESUGGESTION` | `varchar` |  |  | [ADEMPIERE.AD_CTXHELPSUGGESTION.COMPARESUGGESTION](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | `latest."comparesuggestion"` |
| `ISSAVEASTENANTCUSTOMIZATION` | `boolean` |  | not_null | [ADEMPIERE.AD_CTXHELPSUGGESTION.ISSAVEASTENANTCUSTOMIZATION](../../../source/tables/adempiere.ad_ctxhelpsuggestion.md) | `CASE latest."issaveastenantcustomization" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CTXHELPSUGGESTION_ID` | unique | primary-key | the source's primary key | — |
| `AD_CTXHELPSUGGESTION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CTXHELP_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CTXHELP_ID` | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID" | foreign-key | foreign key ADCTXHELP_ADCTXHELPSUGGESTION | — |
| `AD_CTXHELPMSG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CTXHELPMSG_ID` | relationships → ADEMPIERE__AD_CTXHELPMSG."AD_CTXHELPMSG_ID" | foreign-key | foreign key ADCTXHELPMSG_ADCTXHELPSUGGESTI | — |
| `AD_CTXHELPSUGGESTION_UU` | not_null | not-null | the source column is NOT NULL | — |
| `AD_LANGUAGE` | not_null | not-null | the source column is NOT NULL | — |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key ADLANGUAGE_ADCTXHELPSUGGESTION | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_USERCLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_USERCLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADUSERCLIENT_ADCTXHELPSUGGESTI | — |
| `AD_USER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADCTXHELPSUGGESTION | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `MSGTEXT` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISSAVEASTENANTCUSTOMIZATION` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_CTXHELPSUGGESTION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_CTXHELPSUGGESTION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_CTXHELPSUGGESTION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CTXHELPSUGGESTION_ID",
    "AD_CLIENT_ID",
    "AD_CTXHELP_ID",
    "AD_CTXHELPMSG_ID",
    "AD_CTXHELPSUGGESTION_UU",
    "AD_LANGUAGE",
    "AD_ORG_ID",
    "AD_USERCLIENT_ID",
    "AD_USER_ID",
    "CREATED",
    "CREATEDBY",
    "MSGTEXT",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "UPDATED",
    "UPDATEDBY",
    "ACCEPTSUGGESTION",
    "REJECTSUGGESTION",
    "COMPARESUGGESTION",
    case "ISSAVEASTENANTCUSTOMIZATION" when 'Y' then true when 'N' then false end as "ISSAVEASTENANTCUSTOMIZATION",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
