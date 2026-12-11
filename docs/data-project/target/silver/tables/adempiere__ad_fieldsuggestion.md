---
title: "ADEMPIERE__AD_FIELDSUGGESTION"
order: 242
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.67a2dc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_FIELDSUGGESTION

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_FIELDSUGGESTION](../../../source/tables/adempiere.ad_fieldsuggestion.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_FIELDSUGGESTION` |
| Relation | `silver_ADEMPIERE.AD_FIELDSUGGESTION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_FIELDSUGGESTION.sql` |
| Materialized | table |
| Key | AD_FIELDSUGGESTION_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `ACCEPTSUGGESTION` | `varchar` |  |  | [ADEMPIERE.AD_FIELDSUGGESTION.ACCEPTSUGGESTION](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `latest."acceptsuggestion"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_FIELDSUGGESTION.AD_CLIENT_ID](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `latest."ad_client_id"` |
| `AD_FIELD_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_FIELD."AD_FIELD_ID" | [ADEMPIERE.AD_FIELDSUGGESTION.AD_FIELD_ID](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `latest."ad_field_id"` |
| `AD_FIELDSUGGESTION_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_FIELDSUGGESTION.AD_FIELDSUGGESTION_ID](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `latest."ad_fieldsuggestion_id"` |
| `AD_FIELDSUGGESTION_UU` | `varchar` |  | not_null | [ADEMPIERE.AD_FIELDSUGGESTION.AD_FIELDSUGGESTION_UU](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `latest."ad_fieldsuggestion_uu"` |
| `AD_LANGUAGE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.AD_FIELDSUGGESTION.AD_LANGUAGE](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `latest."ad_language"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_FIELDSUGGESTION.AD_ORG_ID](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `latest."ad_org_id"` |
| `AD_USERCLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_FIELDSUGGESTION.AD_USERCLIENT_ID](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `latest."ad_userclient_id"` |
| `AD_USER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_FIELDSUGGESTION.AD_USER_ID](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `latest."ad_user_id"` |
| `COMPARESUGGESTION` | `varchar` |  |  | [ADEMPIERE.AD_FIELDSUGGESTION.COMPARESUGGESTION](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `latest."comparesuggestion"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_FIELDSUGGESTION.CREATED](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_FIELDSUGGESTION.CREATEDBY](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_FIELDSUGGESTION.DESCRIPTION](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `latest."description"` |
| `FIELDSUGGESTIONTARGET` | `varchar` |  | not_null, accepted_values ['E', 'F'] | [ADEMPIERE.AD_FIELDSUGGESTION.FIELDSUGGESTIONTARGET](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `latest."fieldsuggestiontarget"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.AD_FIELDSUGGESTION.HELP](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `latest."help"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_FIELDSUGGESTION.ISACTIVE](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISAPPROVED` | `boolean` |  | not_null | [ADEMPIERE.AD_FIELDSUGGESTION.ISAPPROVED](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `CASE latest."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISUPDATEBASELANGUAGE` | `boolean` |  | not_null | [ADEMPIERE.AD_FIELDSUGGESTION.ISUPDATEBASELANGUAGE](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `CASE latest."isupdatebaselanguage" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` |  |  | [ADEMPIERE.AD_FIELDSUGGESTION.NAME](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `latest."name"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.AD_FIELDSUGGESTION.PROCESSED](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `REJECTSUGGESTION` | `varchar` |  |  | [ADEMPIERE.AD_FIELDSUGGESTION.REJECTSUGGESTION](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `latest."rejectsuggestion"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_FIELDSUGGESTION.UPDATED](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_FIELDSUGGESTION.UPDATEDBY](../../../source/tables/adempiere.ad_fieldsuggestion.md) | `latest."updatedby"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_FIELD_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_FIELD_ID` | relationships → ADEMPIERE__AD_FIELD."AD_FIELD_ID" | foreign-key | foreign key ADFIELD_ADFIELDSUGGESTION | — |
| `AD_FIELDSUGGESTION_ID` | unique | primary-key | the source's primary key | — |
| `AD_FIELDSUGGESTION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_FIELDSUGGESTION_UU` | not_null | not-null | the source column is NOT NULL | — |
| `AD_LANGUAGE` | not_null | not-null | the source column is NOT NULL | — |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key ADLANGUAGE_ADFIELDSUGGESTION | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_USERCLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_USERCLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADUSERCLIENT_ADFIELDSUGGESTION | — |
| `AD_USER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADFIELDSUGGESTION | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `FIELDSUGGESTIONTARGET` | not_null | not-null | the source column is NOT NULL | — |
| `FIELDSUGGESTIONTARGET` | accepted_values ['E', 'F'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL | — |
| `ISUPDATEBASELANGUAGE` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_FIELDSUGGESTION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_FIELDSUGGESTION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_FIELDSUGGESTION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "ACCEPTSUGGESTION",
    "AD_CLIENT_ID",
    "AD_FIELD_ID",
    "AD_FIELDSUGGESTION_ID",
    "AD_FIELDSUGGESTION_UU",
    "AD_LANGUAGE",
    "AD_ORG_ID",
    "AD_USERCLIENT_ID",
    "AD_USER_ID",
    "COMPARESUGGESTION",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "FIELDSUGGESTIONTARGET",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    case "ISUPDATEBASELANGUAGE" when 'Y' then true when 'N' then false end as "ISUPDATEBASELANGUAGE",
    "NAME",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "REJECTSUGGESTION",
    "UPDATED",
    "UPDATEDBY",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
