---
title: "ADEMPIERE__PA_DOCUMENTSTATUS"
order: 936
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.4088d0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__PA_DOCUMENTSTATUS

|  |  |
|---|---|
| Source | [ADEMPIERE.PA_DOCUMENTSTATUS](../../../source/tables/adempiere.pa_documentstatus.md) |
| Bronze | `bronze_idem_ADEMPIERE.PA_DOCUMENTSTATUS` |
| Relation | `silver_ADEMPIERE.PA_DOCUMENTSTATUS` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PA_DOCUMENTSTATUS.sql` |
| Materialized | table |
| Key | PA_DOCUMENTSTATUS_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `PA_DOCUMENTSTATUS_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.PA_DOCUMENTSTATUS.PA_DOCUMENTSTATUS_ID](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."pa_documentstatus_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.PA_DOCUMENTSTATUS.AD_CLIENT_ID](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.PA_DOCUMENTSTATUS.AD_ORG_ID](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."ad_org_id"` |
| `AD_ROLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | [ADEMPIERE.PA_DOCUMENTSTATUS.AD_ROLE_ID](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."ad_role_id"` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.PA_DOCUMENTSTATUS.AD_USER_ID](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."ad_user_id"` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.PA_DOCUMENTSTATUS.C_PROJECT_ID](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."c_project_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PA_DOCUMENTSTATUS.CREATED](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PA_DOCUMENTSTATUS.CREATEDBY](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PA_DOCUMENTSTATUS.UPDATED](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PA_DOCUMENTSTATUS.UPDATEDBY](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.PA_DOCUMENTSTATUS.NAME](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.PA_DOCUMENTSTATUS.DESCRIPTION](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."description"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.PA_DOCUMENTSTATUS.ISACTIVE](../../../source/tables/adempiere.pa_documentstatus.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SEQNO` | `bigint` |  | not_null | [ADEMPIERE.PA_DOCUMENTSTATUS.SEQNO](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."seqno"` |
| `NAME_PRINTCOLOR_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | [ADEMPIERE.PA_DOCUMENTSTATUS.NAME_PRINTCOLOR_ID](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."name_printcolor_id"` |
| `NAME_PRINTFONT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID" | [ADEMPIERE.PA_DOCUMENTSTATUS.NAME_PRINTFONT_ID](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."name_printfont_id"` |
| `NUMBER_PRINTCOLOR_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | [ADEMPIERE.PA_DOCUMENTSTATUS.NUMBER_PRINTCOLOR_ID](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."number_printcolor_id"` |
| `NUMBER_PRINTFONT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID" | [ADEMPIERE.PA_DOCUMENTSTATUS.NUMBER_PRINTFONT_ID](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."number_printfont_id"` |
| `AD_TABLE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.PA_DOCUMENTSTATUS.AD_TABLE_ID](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."ad_table_id"` |
| `WHERECLAUSE` | `varchar` |  |  | [ADEMPIERE.PA_DOCUMENTSTATUS.WHERECLAUSE](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."whereclause"` |
| `AD_WINDOW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.PA_DOCUMENTSTATUS.AD_WINDOW_ID](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."ad_window_id"` |
| `AD_FORM_ID` | `bigint` |  | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | [ADEMPIERE.PA_DOCUMENTSTATUS.AD_FORM_ID](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."ad_form_id"` |
| `PA_DOCUMENTSTATUS_UU` | `varchar` |  |  | [ADEMPIERE.PA_DOCUMENTSTATUS.PA_DOCUMENTSTATUS_UU](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."pa_documentstatus_uu"` |
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.PA_DOCUMENTSTATUS.ENTITYTYPE](../../../source/tables/adempiere.pa_documentstatus.md) | `latest."entitytype"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `PA_DOCUMENTSTATUS_ID` | unique | primary-key | the source's primary key | — |
| `PA_DOCUMENTSTATUS_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ROLE_ID` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | foreign-key | foreign key ADROLE_PADOCUMENTSTATUS | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_PADOCUMENTSTATUS | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_PADOCUMENTSTATUS | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `SEQNO` | not_null | not-null | the source column is NOT NULL | — |
| `NAME_PRINTCOLOR_ID` | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | foreign-key | foreign key NAMEPRINTCOLOR_PADOCUMENTSTATU | — |
| `NAME_PRINTFONT_ID` | relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID" | foreign-key | foreign key NAMEPRINTFONT_PADOCUMENTSTATUS | — |
| `NUMBER_PRINTCOLOR_ID` | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | foreign-key | foreign key NUMBERPRINTCOLOR_PADOCUMENTSTA | — |
| `NUMBER_PRINTFONT_ID` | relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID" | foreign-key | foreign key NUMBERPRINTFONT_PADOCUMENTSTAT | — |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_PADOCUMENTSTATUS | — |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_PADOCUMENTSTATUS | — |
| `AD_FORM_ID` | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | foreign-key | foreign key ADFORM_PADOCUMENTSTATUS | — |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYTYPE_PADOCUMENTSTATUS | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PA_DOCUMENTSTATUS') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PA_DOCUMENTSTATUS') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PA_DOCUMENTSTATUS_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "PA_DOCUMENTSTATUS_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_ROLE_ID",
    "AD_USER_ID",
    "C_PROJECT_ID",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "SEQNO",
    "NAME_PRINTCOLOR_ID",
    "NAME_PRINTFONT_ID",
    "NUMBER_PRINTCOLOR_ID",
    "NUMBER_PRINTFONT_ID",
    "AD_TABLE_ID",
    "WHERECLAUSE",
    "AD_WINDOW_ID",
    "AD_FORM_ID",
    "PA_DOCUMENTSTATUS_UU",
    "ENTITYTYPE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
