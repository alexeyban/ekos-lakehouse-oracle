---
title: "ADEMPIERE__QM_SPECIFICATIONLINE"
order: 982
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.85df15
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__QM_SPECIFICATIONLINE

The silver table `silver_ADEMPIERE.QM_SPECIFICATIONLINE` holds the source table `ADEMPIERE.QM_SPECIFICATIONLINE` cleaned and typed for use: 17 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.QM_SPECIFICATIONLINE](../../../source/data-model/qm/qm_specificationline.md) |
| Bronze | `bronze_idem_ADEMPIERE.QM_SPECIFICATIONLINE` |
| Relation | `silver_ADEMPIERE.QM_SPECIFICATIONLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__QM_SPECIFICATIONLINE.sql` |
| Materialized | table |
| Key | QM_SPECIFICATIONLINE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `QM_SPECIFICATIONLINE_ID` | `bigint` | unique, not_null | [ADEMPIERE.QM_SPECIFICATIONLINE.QM_SPECIFICATIONLINE_ID](../../../source/data-model/qm/qm_specificationline.md) | `latest."qm_specificationline_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.QM_SPECIFICATIONLINE.AD_ORG_ID](../../../source/data-model/qm/qm_specificationline.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.QM_SPECIFICATIONLINE.ISACTIVE](../../../source/data-model/qm/qm_specificationline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.QM_SPECIFICATIONLINE.CREATED](../../../source/data-model/qm/qm_specificationline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.QM_SPECIFICATIONLINE.CREATEDBY](../../../source/data-model/qm/qm_specificationline.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.QM_SPECIFICATIONLINE.UPDATED](../../../source/data-model/qm/qm_specificationline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.QM_SPECIFICATIONLINE.UPDATEDBY](../../../source/data-model/qm/qm_specificationline.md) | `latest."updatedby"` |
| `SEQNO` | `bigint` |  | [ADEMPIERE.QM_SPECIFICATIONLINE.SEQNO](../../../source/data-model/qm/qm_specificationline.md) | `latest."seqno"` |
| `M_ATTRIBUTE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_ATTRIBUTE."M_ATTRIBUTE_ID" | [ADEMPIERE.QM_SPECIFICATIONLINE.M_ATTRIBUTE_ID](../../../source/data-model/qm/qm_specificationline.md) | `latest."m_attribute_id"` |
| `VALIDFROM` | `varchar` |  | [ADEMPIERE.QM_SPECIFICATIONLINE.VALIDFROM](../../../source/data-model/qm/qm_specificationline.md) | `latest."validfrom"` |
| `VALIDTO` | `timestamp(6)` |  | [ADEMPIERE.QM_SPECIFICATIONLINE.VALIDTO](../../../source/data-model/qm/qm_specificationline.md) | `latest."validto"` |
| `ANDOR` | `varchar` | not_null, accepted values `A` And, `O` Or | [ADEMPIERE.QM_SPECIFICATIONLINE.ANDOR](../../../source/data-model/qm/qm_specificationline.md) | `latest."andor"` |
| `VALUE` | `varchar` |  | [ADEMPIERE.QM_SPECIFICATIONLINE.VALUE](../../../source/data-model/qm/qm_specificationline.md) | `latest."value"` |
| `OPERATION` | `varchar` | not_null, accepted values `!=` !=, `<<` &lt;, `<=` &lt;=, `==` =, `>=` &gt;=, `>>` &gt;, `AB` \|&lt;x&gt;\|, `SQ` sql, `~~` ~ | [ADEMPIERE.QM_SPECIFICATIONLINE.OPERATION](../../../source/data-model/qm/qm_specificationline.md) | `latest."operation"` |
| `QM_SPECIFICATION_ID` | `bigint` | relationships → ADEMPIERE__QM_SPECIFICATION."QM_SPECIFICATION_ID" | [ADEMPIERE.QM_SPECIFICATIONLINE.QM_SPECIFICATION_ID](../../../source/data-model/qm/qm_specificationline.md) | `latest."qm_specification_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.QM_SPECIFICATIONLINE.AD_CLIENT_ID](../../../source/data-model/qm/qm_specificationline.md) | `latest."ad_client_id"` |
| `QM_SPECIFICATIONLINE_UU` | `varchar` |  | [ADEMPIERE.QM_SPECIFICATIONLINE.QM_SPECIFICATIONLINE_UU](../../../source/data-model/qm/qm_specificationline.md) | `latest."qm_specificationline_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `QM_SPECIFICATIONLINE_ID` | unique | primary-key | the source's primary key |
| `QM_SPECIFICATIONLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTE_ID` | relationships → ADEMPIERE__M_ATTRIBUTE."M_ATTRIBUTE_ID" | foreign-key | foreign key MATTRIBUTE_QMSPECIFICATIONLINE |
| `ANDOR` | not_null | not-null | the source column is NOT NULL |
| `ANDOR` | accepted values `A` And, `O` Or | code-list | the application model's list (code-declared; the dictionary can add values) |
| `OPERATION` | not_null | not-null | the source column is NOT NULL |
| `OPERATION` | accepted values `!=` !=, `<<` &lt;, `<=` &lt;=, `==` =, `>=` &gt;=, `>>` &gt;, `AB` \|&lt;x&gt;\|, `SQ` sql, `~~` ~ | code-list | the application model's list (code-declared; the dictionary can add values) |
| `QM_SPECIFICATION_ID` | relationships → ADEMPIERE__QM_SPECIFICATION."QM_SPECIFICATION_ID" | foreign-key | foreign key QMSPECIFICATION_QMSPECIFICATIO |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='QM_SPECIFICATIONLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'QM_SPECIFICATIONLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "QM_SPECIFICATIONLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "QM_SPECIFICATIONLINE_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "SEQNO",
    "M_ATTRIBUTE_ID",
    "VALIDFROM",
    "VALIDTO",
    "ANDOR",
    "VALUE",
    "OPERATION",
    "QM_SPECIFICATION_ID",
    "AD_CLIENT_ID",
    "QM_SPECIFICATIONLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
