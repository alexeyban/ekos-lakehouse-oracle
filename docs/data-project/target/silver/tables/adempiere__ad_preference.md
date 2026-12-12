---
title: "ADEMPIERE__AD_PREFERENCE"
order: 300
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.09695d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_PREFERENCE

The silver table `silver_ADEMPIERE.AD_PREFERENCE` holds the source table `ADEMPIERE.AD_PREFERENCE` cleaned and typed for use: 17 column(s) checked by 20 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PREFERENCE](../../../source/data-model/ad/ad_preference.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PREFERENCE` |
| Relation | `silver_ADEMPIERE.AD_PREFERENCE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PREFERENCE.sql` |
| Materialized | table |
| Key | AD_PREFERENCE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_PREFERENCE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_PREFERENCE.AD_PREFERENCE_ID](../../../source/data-model/ad/ad_preference.md) | `bronze."ad_preference_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_PREFERENCE.AD_CLIENT_ID](../../../source/data-model/ad/ad_preference.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_PREFERENCE.AD_ORG_ID](../../../source/data-model/ad/ad_preference.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_PREFERENCE.ISACTIVE](../../../source/data-model/ad/ad_preference.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_PREFERENCE.CREATED](../../../source/data-model/ad/ad_preference.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_PREFERENCE.CREATEDBY](../../../source/data-model/ad/ad_preference.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_PREFERENCE.UPDATED](../../../source/data-model/ad/ad_preference.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_PREFERENCE.UPDATEDBY](../../../source/data-model/ad/ad_preference.md) | `bronze."updatedby"` |
| `AD_WINDOW_ID` | `bigint` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_PREFERENCE.AD_WINDOW_ID](../../../source/data-model/ad/ad_preference.md) | `bronze."ad_window_id"` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_PREFERENCE.AD_USER_ID](../../../source/data-model/ad/ad_preference.md) | `bronze."ad_user_id"` |
| `ATTRIBUTE` | `varchar` | not_null | [ADEMPIERE.AD_PREFERENCE.ATTRIBUTE](../../../source/data-model/ad/ad_preference.md) | `bronze."attribute"` |
| `VALUE` | `varchar` | not_null | [ADEMPIERE.AD_PREFERENCE.VALUE](../../../source/data-model/ad/ad_preference.md) | `bronze."value"` |
| `AD_PREFERENCE_UU` | `varchar` |  | [ADEMPIERE.AD_PREFERENCE.AD_PREFERENCE_UU](../../../source/data-model/ad/ad_preference.md) | `bronze."ad_preference_uu"` |
| `AD_PROCESS_ID` | `bigint` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.AD_PREFERENCE.AD_PROCESS_ID](../../../source/data-model/ad/ad_preference.md) | `bronze."ad_process_id"` |
| `PREFERENCEFOR` | `varchar` | not_null, accepted values `I` Info Window, `P` Process, `W` Window, `X` Form | [ADEMPIERE.AD_PREFERENCE.PREFERENCEFOR](../../../source/data-model/ad/ad_preference.md) | `bronze."preferencefor"` |
| `AD_INFOWINDOW_ID` | `bigint` | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | [ADEMPIERE.AD_PREFERENCE.AD_INFOWINDOW_ID](../../../source/data-model/ad/ad_preference.md) | `bronze."ad_infowindow_id"` |
| `AD_FORM_ID` | `bigint` | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | [ADEMPIERE.AD_PREFERENCE.AD_FORM_ID](../../../source/data-model/ad/ad_preference.md) | `bronze."ad_form_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_PREFERENCE_ID` | unique | primary-key | the source's primary key |
| `AD_PREFERENCE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key AD_PREFERENCE_CLIENT |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key AD_PREFERENCE_ORG |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key AD_WINDOW_PREFERENCE |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key AD_USER_PREFERENCE |
| `ATTRIBUTE` | not_null | not-null | the source column is NOT NULL |
| `VALUE` | not_null | not-null | the source column is NOT NULL |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key AD_PROCESS_PREFERENCE |
| `PREFERENCEFOR` | not_null | not-null | the source column is NOT NULL |
| `PREFERENCEFOR` | accepted values `I` Info Window, `P` Process, `W` Window, `X` Form | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_INFOWINDOW_ID` | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | foreign-key | foreign key AD_INFOWINDOW_PREFERENCE |
| `AD_FORM_ID` | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID" | foreign-key | foreign key ADFORM_ADPREFERENCE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PREFERENCE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PREFERENCE') }}
)

select
    "AD_PREFERENCE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_WINDOW_ID",
    "AD_USER_ID",
    "ATTRIBUTE",
    "VALUE",
    "AD_PREFERENCE_UU",
    "AD_PROCESS_ID",
    "PREFERENCEFOR",
    "AD_INFOWINDOW_ID",
    "AD_FORM_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
