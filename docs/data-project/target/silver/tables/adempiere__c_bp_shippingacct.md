---
title: "ADEMPIERE__C_BP_SHIPPINGACCT"
order: 579
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.2dc3ef
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_BP_SHIPPINGACCT

The silver table `silver_ADEMPIERE.C_BP_SHIPPINGACCT` holds the source table `ADEMPIERE.C_BP_SHIPPINGACCT` cleaned and typed for use: 15 column(s) checked by 13 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_BP_SHIPPINGACCT](../../../source/data-model/c/c_bp_shippingacct.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_BP_SHIPPINGACCT` |
| Relation | `silver_ADEMPIERE.C_BP_SHIPPINGACCT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_BP_SHIPPINGACCT.sql` |
| Materialized | table |
| Key | C_BP_SHIPPINGACCT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_BP_SHIPPINGACCT.AD_CLIENT_ID](../../../source/data-model/c/c_bp_shippingacct.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_BP_SHIPPINGACCT.AD_ORG_ID](../../../source/data-model/c/c_bp_shippingacct.md) | `latest."ad_org_id"` |
| `C_BP_SHIPPINGACCT_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_BP_SHIPPINGACCT.C_BP_SHIPPINGACCT_ID](../../../source/data-model/c/c_bp_shippingacct.md) | `latest."c_bp_shippingacct_id"` |
| `C_BP_SHIPPINGACCT_UU` | `varchar` |  | [ADEMPIERE.C_BP_SHIPPINGACCT.C_BP_SHIPPINGACCT_UU](../../../source/data-model/c/c_bp_shippingacct.md) | `latest."c_bp_shippingacct_uu"` |
| `C_BPARTNER_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_BP_SHIPPINGACCT.C_BPARTNER_ID](../../../source/data-model/c/c_bp_shippingacct.md) | `latest."c_bpartner_id"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.C_BP_SHIPPINGACCT.C_BPARTNER_LOCATION_ID](../../../source/data-model/c/c_bp_shippingacct.md) | `latest."c_bpartner_location_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_BP_SHIPPINGACCT.CREATED](../../../source/data-model/c/c_bp_shippingacct.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_BP_SHIPPINGACCT.CREATEDBY](../../../source/data-model/c/c_bp_shippingacct.md) | `latest."createdby"` |
| `DUTIESSHIPPERACCOUNT` | `varchar` |  | [ADEMPIERE.C_BP_SHIPPINGACCT.DUTIESSHIPPERACCOUNT](../../../source/data-model/c/c_bp_shippingacct.md) | `latest."dutiesshipperaccount"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_BP_SHIPPINGACCT.ISACTIVE](../../../source/data-model/c/c_bp_shippingacct.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_SHIPPINGPROCESSOR_ID` | `bigint` | relationships → ADEMPIERE__M_SHIPPINGPROCESSOR."M_SHIPPINGPROCESSOR_ID" | [ADEMPIERE.C_BP_SHIPPINGACCT.M_SHIPPINGPROCESSOR_ID](../../../source/data-model/c/c_bp_shippingacct.md) | `latest."m_shippingprocessor_id"` |
| `SHIPPERACCOUNT` | `varchar` |  | [ADEMPIERE.C_BP_SHIPPINGACCT.SHIPPERACCOUNT](../../../source/data-model/c/c_bp_shippingacct.md) | `latest."shipperaccount"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_BP_SHIPPINGACCT.UPDATED](../../../source/data-model/c/c_bp_shippingacct.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_BP_SHIPPINGACCT.UPDATEDBY](../../../source/data-model/c/c_bp_shippingacct.md) | `latest."updatedby"` |
| `SHIPPERMETER` | `varchar` |  | [ADEMPIERE.C_BP_SHIPPINGACCT.SHIPPERMETER](../../../source/data-model/c/c_bp_shippingacct.md) | `latest."shippermeter"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BP_SHIPPINGACCT_ID` | unique | primary-key | the source's primary key |
| `C_BP_SHIPPINGACCT_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CBPSHIPPINGACCT |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPARTNERLOCATION_CBPSHIPPINGA |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `M_SHIPPINGPROCESSOR_ID` | relationships → ADEMPIERE__M_SHIPPINGPROCESSOR."M_SHIPPINGPROCESSOR_ID" | foreign-key | foreign key MSHIPPINGPROCESSOR_CBPSHIPPING |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_BP_SHIPPINGACCT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_BP_SHIPPINGACCT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_BP_SHIPPINGACCT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "C_BP_SHIPPINGACCT_ID",
    "C_BP_SHIPPINGACCT_UU",
    "C_BPARTNER_ID",
    "C_BPARTNER_LOCATION_ID",
    "CREATED",
    "CREATEDBY",
    "DUTIESSHIPPERACCOUNT",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "M_SHIPPINGPROCESSOR_ID",
    "SHIPPERACCOUNT",
    "UPDATED",
    "UPDATEDBY",
    "SHIPPERMETER",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
