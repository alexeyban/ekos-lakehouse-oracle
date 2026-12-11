---
title: "ADEMPIERE__AD_USERDEF_PROC"
order: 401
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.7334c7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_USERDEF_PROC

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_USERDEF_PROC](../../../source/tables/adempiere.ad_userdef_proc.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_USERDEF_PROC` |
| Relation | `silver_ADEMPIERE.AD_USERDEF_PROC` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_USERDEF_PROC.sql` |
| Materialized | table |
| Key | AD_USERDEF_PROC_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_USERDEF_PROC_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_USERDEF_PROC.AD_USERDEF_PROC_ID](../../../source/tables/adempiere.ad_userdef_proc.md) | `latest."ad_userdef_proc_id"` |
| `AD_USERDEF_PROC_UU` | `varchar` |  |  | [ADEMPIERE.AD_USERDEF_PROC.AD_USERDEF_PROC_UU](../../../source/tables/adempiere.ad_userdef_proc.md) | `latest."ad_userdef_proc_uu"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_USERDEF_PROC.AD_CLIENT_ID](../../../source/tables/adempiere.ad_userdef_proc.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_USERDEF_PROC.AD_ORG_ID](../../../source/tables/adempiere.ad_userdef_proc.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_USERDEF_PROC.ISACTIVE](../../../source/tables/adempiere.ad_userdef_proc.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_USERDEF_PROC.CREATED](../../../source/tables/adempiere.ad_userdef_proc.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_USERDEF_PROC.CREATEDBY](../../../source/tables/adempiere.ad_userdef_proc.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_USERDEF_PROC.UPDATED](../../../source/tables/adempiere.ad_userdef_proc.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_USERDEF_PROC.UPDATEDBY](../../../source/tables/adempiere.ad_userdef_proc.md) | `latest."updatedby"` |
| `AD_ROLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | [ADEMPIERE.AD_USERDEF_PROC.AD_ROLE_ID](../../../source/tables/adempiere.ad_userdef_proc.md) | `latest."ad_role_id"` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_USERDEF_PROC.AD_USER_ID](../../../source/tables/adempiere.ad_userdef_proc.md) | `latest."ad_user_id"` |
| `NAME` | `varchar` |  |  | [ADEMPIERE.AD_USERDEF_PROC.NAME](../../../source/tables/adempiere.ad_userdef_proc.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_USERDEF_PROC.DESCRIPTION](../../../source/tables/adempiere.ad_userdef_proc.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.AD_USERDEF_PROC.HELP](../../../source/tables/adempiere.ad_userdef_proc.md) | `latest."help"` |
| `AD_LANGUAGE` | `varchar` |  | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.AD_USERDEF_PROC.AD_LANGUAGE](../../../source/tables/adempiere.ad_userdef_proc.md) | `latest."ad_language"` |
| `ISUSERUPDATEABLE` | `boolean` |  |  | [ADEMPIERE.AD_USERDEF_PROC.ISUSERUPDATEABLE](../../../source/tables/adempiere.ad_userdef_proc.md) | `CASE latest."isuserupdateable" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_PROCESS_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.AD_USERDEF_PROC.AD_PROCESS_ID](../../../source/tables/adempiere.ad_userdef_proc.md) | `latest."ad_process_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_USERDEF_PROC_ID` | unique | primary-key | the source's primary key | — |
| `AD_USERDEF_PROC_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ROLE_ID` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | foreign-key | foreign key ADROLE_ADUSERDEFPROC | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADUSERDEFPROC | — |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key ADLANGUAGE_ADUSERDEFPROC | — |
| `AD_PROCESS_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_ADUSERDEFPROC | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_USERDEF_PROC') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_USERDEF_PROC') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_USERDEF_PROC_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_USERDEF_PROC_ID",
    "AD_USERDEF_PROC_UU",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_ROLE_ID",
    "AD_USER_ID",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "AD_LANGUAGE",
    case "ISUSERUPDATEABLE" when 'Y' then true when 'N' then false end as "ISUSERUPDATEABLE",
    "AD_PROCESS_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
