---
title: "ADEMPIERE__QM_SPECIFICATION"
order: 981
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.1bbc2f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__QM_SPECIFICATION

The silver table `silver_ADEMPIERE.QM_SPECIFICATION` holds the source table `ADEMPIERE.QM_SPECIFICATION` cleaned and typed for use: 18 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.QM_SPECIFICATION](../../../source/data-model/qm/qm_specification.md) |
| Bronze | `bronze_idem_ADEMPIERE.QM_SPECIFICATION` |
| Relation | `silver_ADEMPIERE.QM_SPECIFICATION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__QM_SPECIFICATION.sql` |
| Materialized | table |
| Key | QM_SPECIFICATION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `QM_SPECIFICATION_ID` | `bigint` | unique, not_null | [ADEMPIERE.QM_SPECIFICATION.QM_SPECIFICATION_ID](../../../source/data-model/qm/qm_specification.md) | `latest."qm_specification_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.QM_SPECIFICATION.AD_ORG_ID](../../../source/data-model/qm/qm_specification.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.QM_SPECIFICATION.ISACTIVE](../../../source/data-model/qm/qm_specification.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.QM_SPECIFICATION.CREATED](../../../source/data-model/qm/qm_specification.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.QM_SPECIFICATION.CREATEDBY](../../../source/data-model/qm/qm_specification.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.QM_SPECIFICATION.UPDATED](../../../source/data-model/qm/qm_specification.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.QM_SPECIFICATION.UPDATEDBY](../../../source/data-model/qm/qm_specification.md) | `latest."updatedby"` |
| `VALUE` | `varchar` |  | [ADEMPIERE.QM_SPECIFICATION.VALUE](../../../source/data-model/qm/qm_specification.md) | `latest."value"` |
| `NAME` | `varchar` |  | [ADEMPIERE.QM_SPECIFICATION.NAME](../../../source/data-model/qm/qm_specification.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.QM_SPECIFICATION.DESCRIPTION](../../../source/data-model/qm/qm_specification.md) | `latest."description"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.QM_SPECIFICATION.M_PRODUCT_ID](../../../source/data-model/qm/qm_specification.md) | `latest."m_product_id"` |
| `PP_PRODUCT_BOM_ID` | `bigint` | relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID" | [ADEMPIERE.QM_SPECIFICATION.PP_PRODUCT_BOM_ID](../../../source/data-model/qm/qm_specification.md) | `latest."pp_product_bom_id"` |
| `AD_WORKFLOW_ID` | `bigint` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | [ADEMPIERE.QM_SPECIFICATION.AD_WORKFLOW_ID](../../../source/data-model/qm/qm_specification.md) | `latest."ad_workflow_id"` |
| `M_ATTRIBUTESET_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_ATTRIBUTESET."M_ATTRIBUTESET_ID" | [ADEMPIERE.QM_SPECIFICATION.M_ATTRIBUTESET_ID](../../../source/data-model/qm/qm_specification.md) | `latest."m_attributeset_id"` |
| `VALIDFROM` | `timestamp(6)` |  | [ADEMPIERE.QM_SPECIFICATION.VALIDFROM](../../../source/data-model/qm/qm_specification.md) | `latest."validfrom"` |
| `VALIDTO` | `timestamp(6)` |  | [ADEMPIERE.QM_SPECIFICATION.VALIDTO](../../../source/data-model/qm/qm_specification.md) | `latest."validto"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.QM_SPECIFICATION.AD_CLIENT_ID](../../../source/data-model/qm/qm_specification.md) | `latest."ad_client_id"` |
| `QM_SPECIFICATION_UU` | `varchar` |  | [ADEMPIERE.QM_SPECIFICATION.QM_SPECIFICATION_UU](../../../source/data-model/qm/qm_specification.md) | `latest."qm_specification_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `QM_SPECIFICATION_ID` | unique | primary-key | the source's primary key |
| `QM_SPECIFICATION_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_QMSPECIFICATION |
| `PP_PRODUCT_BOM_ID` | relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID" | foreign-key | foreign key PPPRODUCTBOM_QMSPECIFICATION |
| `AD_WORKFLOW_ID` | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID" | foreign-key | foreign key ADWORKFLOW_QMSPECIFICATION |
| `M_ATTRIBUTESET_ID` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTESET_ID` | relationships → ADEMPIERE__M_ATTRIBUTESET."M_ATTRIBUTESET_ID" | foreign-key | foreign key MATTRIBUTESET_QMSPECIFICATION |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='QM_SPECIFICATION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'QM_SPECIFICATION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "QM_SPECIFICATION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "QM_SPECIFICATION_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "VALUE",
    "NAME",
    "DESCRIPTION",
    "M_PRODUCT_ID",
    "PP_PRODUCT_BOM_ID",
    "AD_WORKFLOW_ID",
    "M_ATTRIBUTESET_ID",
    "VALIDFROM",
    "VALIDTO",
    "AD_CLIENT_ID",
    "QM_SPECIFICATION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
