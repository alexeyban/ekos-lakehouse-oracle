---
title: "ADEMPIERE__AD_REPLICATIONDOCUMENT"
order: 335
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.f78be6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_REPLICATIONDOCUMENT

The silver table `silver_ADEMPIERE.AD_REPLICATIONDOCUMENT` holds the source table `ADEMPIERE.AD_REPLICATIONDOCUMENT` cleaned and typed for use: 14 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_REPLICATIONDOCUMENT](../../../source/data-model/ad/ad_replicationdocument.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_REPLICATIONDOCUMENT` |
| Relation | `silver_ADEMPIERE.AD_REPLICATIONDOCUMENT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_REPLICATIONDOCUMENT.sql` |
| Materialized | table |
| Key | AD_REPLICATIONDOCUMENT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_REPLICATIONDOCUMENT_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_REPLICATIONDOCUMENT.AD_REPLICATIONDOCUMENT_ID](../../../source/data-model/ad/ad_replicationdocument.md) | `latest."ad_replicationdocument_id"` |
| `AD_REPLICATIONSTRATEGY_ID` | `bigint` | not_null | [ADEMPIERE.AD_REPLICATIONDOCUMENT.AD_REPLICATIONSTRATEGY_ID](../../../source/data-model/ad/ad_replicationdocument.md) | `latest."ad_replicationstrategy_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_REPLICATIONDOCUMENT.AD_CLIENT_ID](../../../source/data-model/ad/ad_replicationdocument.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_REPLICATIONDOCUMENT.AD_ORG_ID](../../../source/data-model/ad/ad_replicationdocument.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_REPLICATIONDOCUMENT.ISACTIVE](../../../source/data-model/ad/ad_replicationdocument.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_REPLICATIONDOCUMENT.CREATED](../../../source/data-model/ad/ad_replicationdocument.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_REPLICATIONDOCUMENT.CREATEDBY](../../../source/data-model/ad/ad_replicationdocument.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_REPLICATIONDOCUMENT.UPDATED](../../../source/data-model/ad/ad_replicationdocument.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_REPLICATIONDOCUMENT.UPDATEDBY](../../../source/data-model/ad/ad_replicationdocument.md) | `latest."updatedby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_REPLICATIONDOCUMENT.DESCRIPTION](../../../source/data-model/ad/ad_replicationdocument.md) | `latest."description"` |
| `C_DOCTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.AD_REPLICATIONDOCUMENT.C_DOCTYPE_ID](../../../source/data-model/ad/ad_replicationdocument.md) | `latest."c_doctype_id"` |
| `REPLICATIONTYPE` | `varchar` | not_null, accepted values `B` Broadcast, `L` Local, `M` Merge, `R` Reference | [ADEMPIERE.AD_REPLICATIONDOCUMENT.REPLICATIONTYPE](../../../source/data-model/ad/ad_replicationdocument.md) | `latest."replicationtype"` |
| `AD_TABLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_REPLICATIONDOCUMENT.AD_TABLE_ID](../../../source/data-model/ad/ad_replicationdocument.md) | `latest."ad_table_id"` |
| `AD_REPLICATIONDOCUMENT_UU` | `varchar` |  | [ADEMPIERE.AD_REPLICATIONDOCUMENT.AD_REPLICATIONDOCUMENT_UU](../../../source/data-model/ad/ad_replicationdocument.md) | `latest."ad_replicationdocument_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_REPLICATIONDOCUMENT_ID` | unique | primary-key | the source's primary key |
| `AD_REPLICATIONDOCUMENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_REPLICATIONSTRATEGY_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_ADREPLICATIONDOCUMENT |
| `REPLICATIONTYPE` | not_null | not-null | the source column is NOT NULL |
| `REPLICATIONTYPE` | accepted values `B` Broadcast, `L` Local, `M` Merge, `R` Reference | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADREPLICATIONDOCUMENT |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_REPLICATIONDOCUMENT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_REPLICATIONDOCUMENT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_REPLICATIONDOCUMENT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_REPLICATIONDOCUMENT_ID",
    "AD_REPLICATIONSTRATEGY_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DESCRIPTION",
    "C_DOCTYPE_ID",
    "REPLICATIONTYPE",
    "AD_TABLE_ID",
    "AD_REPLICATIONDOCUMENT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
