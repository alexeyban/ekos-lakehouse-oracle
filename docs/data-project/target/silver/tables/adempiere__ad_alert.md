---
title: "ADEMPIERE__AD_ALERT"
order: 200
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.e0f2b1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_ALERT

The silver table `silver_ADEMPIERE.AD_ALERT` holds the source table `ADEMPIERE.AD_ALERT` cleaned and typed for use: 18 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_ALERT](../../../source/data-model/ad/ad_alert.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_ALERT` |
| Relation | `silver_ADEMPIERE.AD_ALERT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_ALERT.sql` |
| Materialized | table |
| Key | AD_ALERT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_ALERT_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_ALERT.AD_ALERT_ID](../../../source/data-model/ad/ad_alert.md) | `bronze."ad_alert_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_ALERT.AD_CLIENT_ID](../../../source/data-model/ad/ad_alert.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_ALERT.AD_ORG_ID](../../../source/data-model/ad/ad_alert.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_ALERT.ISACTIVE](../../../source/data-model/ad/ad_alert.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_ALERT.CREATED](../../../source/data-model/ad/ad_alert.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_ALERT.CREATEDBY](../../../source/data-model/ad/ad_alert.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_ALERT.UPDATED](../../../source/data-model/ad/ad_alert.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_ALERT.UPDATEDBY](../../../source/data-model/ad/ad_alert.md) | `bronze."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_ALERT.NAME](../../../source/data-model/ad/ad_alert.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_ALERT.DESCRIPTION](../../../source/data-model/ad/ad_alert.md) | `bronze."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_ALERT.HELP](../../../source/data-model/ad/ad_alert.md) | `bronze."help"` |
| `ALERTMESSAGE` | `varchar` | not_null | [ADEMPIERE.AD_ALERT.ALERTMESSAGE](../../../source/data-model/ad/ad_alert.md) | `bronze."alertmessage"` |
| `ENFORCECLIENTSECURITY` | `boolean` | not_null | [ADEMPIERE.AD_ALERT.ENFORCECLIENTSECURITY](../../../source/data-model/ad/ad_alert.md) | `CASE bronze."enforceclientsecurity" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ENFORCEROLESECURITY` | `boolean` | not_null | [ADEMPIERE.AD_ALERT.ENFORCEROLESECURITY](../../../source/data-model/ad/ad_alert.md) | `CASE bronze."enforcerolesecurity" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_ALERTPROCESSOR_ID` | `bigint` | relationships → ADEMPIERE__AD_ALERTPROCESSOR."AD_ALERTPROCESSOR_ID" | [ADEMPIERE.AD_ALERT.AD_ALERTPROCESSOR_ID](../../../source/data-model/ad/ad_alert.md) | `bronze."ad_alertprocessor_id"` |
| `ISVALID` | `boolean` | not_null | [ADEMPIERE.AD_ALERT.ISVALID](../../../source/data-model/ad/ad_alert.md) | `CASE bronze."isvalid" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_ALERT_UU` | `varchar` |  | [ADEMPIERE.AD_ALERT.AD_ALERT_UU](../../../source/data-model/ad/ad_alert.md) | `bronze."ad_alert_uu"` |
| `ALERTSUBJECT` | `varchar` | not_null | [ADEMPIERE.AD_ALERT.ALERTSUBJECT](../../../source/data-model/ad/ad_alert.md) | `bronze."alertsubject"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_ALERT_ID` | unique | primary-key | the source's primary key |
| `AD_ALERT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `ALERTMESSAGE` | not_null | not-null | the source column is NOT NULL |
| `ENFORCECLIENTSECURITY` | not_null | not-null | the source column is NOT NULL |
| `ENFORCEROLESECURITY` | not_null | not-null | the source column is NOT NULL |
| `AD_ALERTPROCESSOR_ID` | relationships → ADEMPIERE__AD_ALERTPROCESSOR."AD_ALERTPROCESSOR_ID" | foreign-key | foreign key CALERTPROCESSOR_ADALERT |
| `ISVALID` | not_null | not-null | the source column is NOT NULL |
| `ALERTSUBJECT` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_ALERT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_ALERT') }}
)

select
    "AD_ALERT_ID",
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
    "ALERTMESSAGE",
    case "ENFORCECLIENTSECURITY" when 'Y' then true when 'N' then false end as "ENFORCECLIENTSECURITY",
    case "ENFORCEROLESECURITY" when 'Y' then true when 'N' then false end as "ENFORCEROLESECURITY",
    "AD_ALERTPROCESSOR_ID",
    case "ISVALID" when 'Y' then true when 'N' then false end as "ISVALID",
    "AD_ALERT_UU",
    "ALERTSUBJECT",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
