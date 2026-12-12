---
title: "ADEMPIERE__AD_PRINTGRAPH"
order: 309
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.5cecf3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_PRINTGRAPH

The silver table `silver_ADEMPIERE.AD_PRINTGRAPH` holds the source table `ADEMPIERE.AD_PRINTGRAPH` cleaned and typed for use: 19 column(s) checked by 22 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PRINTGRAPH](../../../source/data-model/ad/ad_printgraph.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PRINTGRAPH` |
| Relation | `silver_ADEMPIERE.AD_PRINTGRAPH` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PRINTGRAPH.sql` |
| Materialized | table |
| Key | AD_PRINTGRAPH_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_PRINTGRAPH_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_PRINTGRAPH.AD_PRINTGRAPH_ID](../../../source/data-model/ad/ad_printgraph.md) | `latest."ad_printgraph_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_PRINTGRAPH.AD_CLIENT_ID](../../../source/data-model/ad/ad_printgraph.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_PRINTGRAPH.AD_ORG_ID](../../../source/data-model/ad/ad_printgraph.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_PRINTGRAPH.ISACTIVE](../../../source/data-model/ad/ad_printgraph.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_PRINTGRAPH.CREATED](../../../source/data-model/ad/ad_printgraph.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_PRINTGRAPH.CREATEDBY](../../../source/data-model/ad/ad_printgraph.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_PRINTGRAPH.UPDATED](../../../source/data-model/ad/ad_printgraph.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_PRINTGRAPH.UPDATEDBY](../../../source/data-model/ad/ad_printgraph.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_PRINTGRAPH.NAME](../../../source/data-model/ad/ad_printgraph.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_PRINTGRAPH.DESCRIPTION](../../../source/data-model/ad/ad_printgraph.md) | `latest."description"` |
| `GRAPHTYPE` | `varchar` | not_null, accepted values `B` Bar Chart, `L` Line Chart, `P` Pie Chart | [ADEMPIERE.AD_PRINTGRAPH.GRAPHTYPE](../../../source/data-model/ad/ad_printgraph.md) | `latest."graphtype"` |
| `DESCRIPTION_PRINTFORMATITEM_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID" | [ADEMPIERE.AD_PRINTGRAPH.DESCRIPTION_PRINTFORMATITEM_ID](../../../source/data-model/ad/ad_printgraph.md) | `latest."description_printformatitem_id"` |
| `DATA_PRINTFORMATITEM_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID" | [ADEMPIERE.AD_PRINTGRAPH.DATA_PRINTFORMATITEM_ID](../../../source/data-model/ad/ad_printgraph.md) | `latest."data_printformatitem_id"` |
| `DATA1_PRINTFORMATITEM_ID` | `bigint` | relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID" | [ADEMPIERE.AD_PRINTGRAPH.DATA1_PRINTFORMATITEM_ID](../../../source/data-model/ad/ad_printgraph.md) | `latest."data1_printformatitem_id"` |
| `DATA2_PRINTFORMATITEM_ID` | `bigint` | relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID" | [ADEMPIERE.AD_PRINTGRAPH.DATA2_PRINTFORMATITEM_ID](../../../source/data-model/ad/ad_printgraph.md) | `latest."data2_printformatitem_id"` |
| `DATA3_PRINTFORMATITEM_ID` | `bigint` | relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID" | [ADEMPIERE.AD_PRINTGRAPH.DATA3_PRINTFORMATITEM_ID](../../../source/data-model/ad/ad_printgraph.md) | `latest."data3_printformatitem_id"` |
| `DATA4_PRINTFORMATITEM_ID` | `bigint` | relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID" | [ADEMPIERE.AD_PRINTGRAPH.DATA4_PRINTFORMATITEM_ID](../../../source/data-model/ad/ad_printgraph.md) | `latest."data4_printformatitem_id"` |
| `AD_PRINTFORMAT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.AD_PRINTGRAPH.AD_PRINTFORMAT_ID](../../../source/data-model/ad/ad_printgraph.md) | `latest."ad_printformat_id"` |
| `AD_PRINTGRAPH_UU` | `varchar` |  | [ADEMPIERE.AD_PRINTGRAPH.AD_PRINTGRAPH_UU](../../../source/data-model/ad/ad_printgraph.md) | `latest."ad_printgraph_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_PRINTGRAPH_ID` | unique | primary-key | the source's primary key |
| `AD_PRINTGRAPH_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `GRAPHTYPE` | not_null | not-null | the source column is NOT NULL |
| `GRAPHTYPE` | accepted values `B` Bar Chart, `L` Line Chart, `P` Pie Chart | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DESCRIPTION_PRINTFORMATITEM_ID` | not_null | not-null | the source column is NOT NULL |
| `DESCRIPTION_PRINTFORMATITEM_ID` | relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID" | foreign-key | foreign key ADPRINTFORMATITEM_GRAPHDESCR |
| `DATA_PRINTFORMATITEM_ID` | not_null | not-null | the source column is NOT NULL |
| `DATA_PRINTFORMATITEM_ID` | relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID" | foreign-key | foreign key ADPRINTFORMATITEM_GRAPHDATA |
| `DATA1_PRINTFORMATITEM_ID` | relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID" | foreign-key | foreign key ADPRINTFORMATITEM_GRAPHDATA1 |
| `DATA2_PRINTFORMATITEM_ID` | relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID" | foreign-key | foreign key ADPRINTFORMATITEM_GRAPHDATA2 |
| `DATA3_PRINTFORMATITEM_ID` | relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID" | foreign-key | foreign key ADPRINTFORMATITEM_GRAPHDATA3 |
| `DATA4_PRINTFORMATITEM_ID` | relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID" | foreign-key | foreign key ADPRINTFORMATITEM_GRAPHDATA4 |
| `AD_PRINTFORMAT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key ADPRINTFORMAT_ADPRINTGRAPH |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PRINTGRAPH') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PRINTGRAPH') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_PRINTGRAPH_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_PRINTGRAPH_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "GRAPHTYPE",
    "DESCRIPTION_PRINTFORMATITEM_ID",
    "DATA_PRINTFORMATITEM_ID",
    "DATA1_PRINTFORMATITEM_ID",
    "DATA2_PRINTFORMATITEM_ID",
    "DATA3_PRINTFORMATITEM_ID",
    "DATA4_PRINTFORMATITEM_ID",
    "AD_PRINTFORMAT_ID",
    "AD_PRINTGRAPH_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
