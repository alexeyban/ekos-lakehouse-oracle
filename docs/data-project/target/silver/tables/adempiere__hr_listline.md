---
title: "ADEMPIERE__HR_LISTLINE"
order: 776
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.170eae
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__HR_LISTLINE

The silver table `silver_ADEMPIERE.HR_LISTLINE` holds the source table `ADEMPIERE.HR_LISTLINE` cleaned and typed for use: 21 column(s) checked by 12 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.HR_LISTLINE](../../../source/data-model/hr/hr_listline.md) |
| Bronze | `bronze_idem_ADEMPIERE.HR_LISTLINE` |
| Relation | `silver_ADEMPIERE.HR_LISTLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__HR_LISTLINE.sql` |
| Materialized | table |
| Key | HR_LISTLINE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `NAME` | `varchar` |  | [ADEMPIERE.HR_LISTLINE.NAME](../../../source/data-model/hr/hr_listline.md) | `latest."name"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.HR_LISTLINE.AD_ORG_ID](../../../source/data-model/hr/hr_listline.md) | `latest."ad_org_id"` |
| `COL_1` | `decimal(38,10)` |  | [ADEMPIERE.HR_LISTLINE.COL_1](../../../source/data-model/hr/hr_listline.md) | `latest."col_1"` |
| `COL_2` | `decimal(38,10)` |  | [ADEMPIERE.HR_LISTLINE.COL_2](../../../source/data-model/hr/hr_listline.md) | `latest."col_2"` |
| `COL_3` | `decimal(38,10)` |  | [ADEMPIERE.HR_LISTLINE.COL_3](../../../source/data-model/hr/hr_listline.md) | `latest."col_3"` |
| `COL_4` | `decimal(38,10)` |  | [ADEMPIERE.HR_LISTLINE.COL_4](../../../source/data-model/hr/hr_listline.md) | `latest."col_4"` |
| `COL_5` | `decimal(38,10)` |  | [ADEMPIERE.HR_LISTLINE.COL_5](../../../source/data-model/hr/hr_listline.md) | `latest."col_5"` |
| `COL_6` | `decimal(38,10)` |  | [ADEMPIERE.HR_LISTLINE.COL_6](../../../source/data-model/hr/hr_listline.md) | `latest."col_6"` |
| `COL_7` | `decimal(38,10)` |  | [ADEMPIERE.HR_LISTLINE.COL_7](../../../source/data-model/hr/hr_listline.md) | `latest."col_7"` |
| `COL_8` | `decimal(38,10)` |  | [ADEMPIERE.HR_LISTLINE.COL_8](../../../source/data-model/hr/hr_listline.md) | `latest."col_8"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.HR_LISTLINE.CREATED](../../../source/data-model/hr/hr_listline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.HR_LISTLINE.CREATEDBY](../../../source/data-model/hr/hr_listline.md) | `latest."createdby"` |
| `HR_LISTLINE_ID` | `bigint` | unique, not_null | [ADEMPIERE.HR_LISTLINE.HR_LISTLINE_ID](../../../source/data-model/hr/hr_listline.md) | `latest."hr_listline_id"` |
| `HR_LISTVERSION_ID` | `bigint` | relationships → ADEMPIERE__HR_LISTVERSION."HR_LISTVERSION_ID" | [ADEMPIERE.HR_LISTLINE.HR_LISTVERSION_ID](../../../source/data-model/hr/hr_listline.md) | `latest."hr_listversion_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.HR_LISTLINE.ISACTIVE](../../../source/data-model/hr/hr_listline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `MAXVALUE` | `decimal(38,10)` | not_null | [ADEMPIERE.HR_LISTLINE.MAXVALUE](../../../source/data-model/hr/hr_listline.md) | `latest."maxvalue"` |
| `MINVALUE` | `decimal(38,10)` | not_null | [ADEMPIERE.HR_LISTLINE.MINVALUE](../../../source/data-model/hr/hr_listline.md) | `latest."minvalue"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.HR_LISTLINE.UPDATED](../../../source/data-model/hr/hr_listline.md) | `latest."updated"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.HR_LISTLINE.AD_CLIENT_ID](../../../source/data-model/hr/hr_listline.md) | `latest."ad_client_id"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.HR_LISTLINE.UPDATEDBY](../../../source/data-model/hr/hr_listline.md) | `latest."updatedby"` |
| `HR_LISTLINE_UU` | `varchar` |  | [ADEMPIERE.HR_LISTLINE.HR_LISTLINE_UU](../../../source/data-model/hr/hr_listline.md) | `latest."hr_listline_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `HR_LISTLINE_ID` | unique | primary-key | the source's primary key |
| `HR_LISTLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `HR_LISTVERSION_ID` | relationships → ADEMPIERE__HR_LISTVERSION."HR_LISTVERSION_ID" | foreign-key | foreign key HRLISTVERSION_HRLISTLINE |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `MAXVALUE` | not_null | not-null | the source column is NOT NULL |
| `MINVALUE` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='HR_LISTLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'HR_LISTLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "HR_LISTLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "NAME",
    "AD_ORG_ID",
    "COL_1",
    "COL_2",
    "COL_3",
    "COL_4",
    "COL_5",
    "COL_6",
    "COL_7",
    "COL_8",
    "CREATED",
    "CREATEDBY",
    "HR_LISTLINE_ID",
    "HR_LISTVERSION_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "MAXVALUE",
    "MINVALUE",
    "UPDATED",
    "AD_CLIENT_ID",
    "UPDATEDBY",
    "HR_LISTLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
