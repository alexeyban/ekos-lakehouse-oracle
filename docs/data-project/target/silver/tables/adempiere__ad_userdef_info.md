---
title: "ADEMPIERE__AD_USERDEF_INFO"
order: 398
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.61be38
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_USERDEF_INFO

The silver table `silver_ADEMPIERE.AD_USERDEF_INFO` holds the source table `ADEMPIERE.AD_USERDEF_INFO` cleaned and typed for use: 21 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_USERDEF_INFO](../../../source/data-model/ad/ad_userdef_info.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_USERDEF_INFO` |
| Relation | `silver_ADEMPIERE.AD_USERDEF_INFO` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_USERDEF_INFO.sql` |
| Materialized | table |
| Key | AD_USERDEF_INFO_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_USERDEF_INFO_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_USERDEF_INFO.AD_USERDEF_INFO_ID](../../../source/data-model/ad/ad_userdef_info.md) | `latest."ad_userdef_info_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_INFO.AD_CLIENT_ID](../../../source/data-model/ad/ad_userdef_info.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_INFO.AD_ORG_ID](../../../source/data-model/ad/ad_userdef_info.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_USERDEF_INFO.ISACTIVE](../../../source/data-model/ad/ad_userdef_info.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERDEF_INFO.CREATED](../../../source/data-model/ad/ad_userdef_info.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_INFO.CREATEDBY](../../../source/data-model/ad/ad_userdef_info.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERDEF_INFO.UPDATED](../../../source/data-model/ad/ad_userdef_info.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_INFO.UPDATEDBY](../../../source/data-model/ad/ad_userdef_info.md) | `latest."updatedby"` |
| `AD_ROLE_ID` | `bigint` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | [ADEMPIERE.AD_USERDEF_INFO.AD_ROLE_ID](../../../source/data-model/ad/ad_userdef_info.md) | `latest."ad_role_id"` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_USERDEF_INFO.AD_USER_ID](../../../source/data-model/ad/ad_userdef_info.md) | `latest."ad_user_id"` |
| `AD_INFOWINDOW_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | [ADEMPIERE.AD_USERDEF_INFO.AD_INFOWINDOW_ID](../../../source/data-model/ad/ad_userdef_info.md) | `latest."ad_infowindow_id"` |
| `NAME` | `varchar` |  | [ADEMPIERE.AD_USERDEF_INFO.NAME](../../../source/data-model/ad/ad_userdef_info.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_USERDEF_INFO.DESCRIPTION](../../../source/data-model/ad/ad_userdef_info.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_USERDEF_INFO.HELP](../../../source/data-model/ad/ad_userdef_info.md) | `latest."help"` |
| `AD_LANGUAGE` | `varchar` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.AD_USERDEF_INFO.AD_LANGUAGE](../../../source/data-model/ad/ad_userdef_info.md) | `latest."ad_language"` |
| `AD_USERDEF_INFO_UU` | `varchar` |  | [ADEMPIERE.AD_USERDEF_INFO.AD_USERDEF_INFO_UU](../../../source/data-model/ad/ad_userdef_info.md) | `latest."ad_userdef_info_uu"` |
| `ISSHOWINDASHBOARD` | `boolean` |  | [ADEMPIERE.AD_USERDEF_INFO.ISSHOWINDASHBOARD](../../../source/data-model/ad/ad_userdef_info.md) | `CASE latest."isshowindashboard" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SEQNO` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_INFO.SEQNO](../../../source/data-model/ad/ad_userdef_info.md) | `latest."seqno"` |
| `IMAGEURL` | `varchar` |  | [ADEMPIERE.AD_USERDEF_INFO.IMAGEURL](../../../source/data-model/ad/ad_userdef_info.md) | `latest."imageurl"` |
| `AD_WINDOW_ID` | `bigint` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_USERDEF_INFO.AD_WINDOW_ID](../../../source/data-model/ad/ad_userdef_info.md) | `latest."ad_window_id"` |
| `PO_WINDOW_ID` | `bigint` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_USERDEF_INFO.PO_WINDOW_ID](../../../source/data-model/ad/ad_userdef_info.md) | `latest."po_window_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_USERDEF_INFO_ID` | unique | primary-key | the source's primary key |
| `AD_USERDEF_INFO_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_ROLE_ID` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | foreign-key | foreign key ADROLE_ADUSERDEFINFO |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADUSERDEFINFO |
| `AD_INFOWINDOW_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_INFOWINDOW_ID` | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | foreign-key | foreign key ADINFOWINDOW_ADUSERDEFINFO |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key ADLANGU_ADUSERDEFINFO |
| `SEQNO` | not_null | not-null | the source column is NOT NULL |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_ADUSERDEFINFO |
| `PO_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key POWINDOW_ADUSERDEFINFO |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_USERDEF_INFO') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_USERDEF_INFO') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_USERDEF_INFO_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_USERDEF_INFO_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_ROLE_ID",
    "AD_USER_ID",
    "AD_INFOWINDOW_ID",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "AD_LANGUAGE",
    "AD_USERDEF_INFO_UU",
    case "ISSHOWINDASHBOARD" when 'Y' then true when 'N' then false end as "ISSHOWINDASHBOARD",
    "SEQNO",
    "IMAGEURL",
    "AD_WINDOW_ID",
    "PO_WINDOW_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
