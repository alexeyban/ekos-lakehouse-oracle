---
title: "ADEMPIERE__M_WAREHOUSE_ACCT"
order: 927
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.1eaf0b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_WAREHOUSE_ACCT

The silver table `silver_ADEMPIERE.M_WAREHOUSE_ACCT` holds the source table `ADEMPIERE.M_WAREHOUSE_ACCT` cleaned and typed for use: 14 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_WAREHOUSE_ACCT](../../../source/data-model/m/m_warehouse_acct.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_WAREHOUSE_ACCT` |
| Relation | `silver_ADEMPIERE.M_WAREHOUSE_ACCT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_WAREHOUSE_ACCT.sql` |
| Materialized | table |
| Key | M_WAREHOUSE_ID, C_ACCTSCHEMA_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_WAREHOUSE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.M_WAREHOUSE_ACCT.M_WAREHOUSE_ID](../../../source/data-model/m/m_warehouse_acct.md) | `bronze."m_warehouse_id"` |
| `C_ACCTSCHEMA_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.M_WAREHOUSE_ACCT.C_ACCTSCHEMA_ID](../../../source/data-model/m/m_warehouse_acct.md) | `bronze."c_acctschema_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_WAREHOUSE_ACCT.AD_CLIENT_ID](../../../source/data-model/m/m_warehouse_acct.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_WAREHOUSE_ACCT.AD_ORG_ID](../../../source/data-model/m/m_warehouse_acct.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_WAREHOUSE_ACCT.ISACTIVE](../../../source/data-model/m/m_warehouse_acct.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_WAREHOUSE_ACCT.CREATED](../../../source/data-model/m/m_warehouse_acct.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_WAREHOUSE_ACCT.CREATEDBY](../../../source/data-model/m/m_warehouse_acct.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_WAREHOUSE_ACCT.UPDATED](../../../source/data-model/m/m_warehouse_acct.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_WAREHOUSE_ACCT.UPDATEDBY](../../../source/data-model/m/m_warehouse_acct.md) | `bronze."updatedby"` |
| `W_INVENTORY_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_WAREHOUSE_ACCT.W_INVENTORY_ACCT](../../../source/data-model/m/m_warehouse_acct.md) | `bronze."w_inventory_acct"` |
| `W_INVACTUALADJUST_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_WAREHOUSE_ACCT.W_INVACTUALADJUST_ACCT](../../../source/data-model/m/m_warehouse_acct.md) | `bronze."w_invactualadjust_acct"` |
| `W_DIFFERENCES_ACCT` | `bigint` | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_WAREHOUSE_ACCT.W_DIFFERENCES_ACCT](../../../source/data-model/m/m_warehouse_acct.md) | `bronze."w_differences_acct"` |
| `W_REVALUATION_ACCT` | `bigint` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.M_WAREHOUSE_ACCT.W_REVALUATION_ACCT](../../../source/data-model/m/m_warehouse_acct.md) | `bronze."w_revaluation_acct"` |
| `M_WAREHOUSE_ACCT_UU` | `varchar` |  | [ADEMPIERE.M_WAREHOUSE_ACCT.M_WAREHOUSE_ACCT_UU](../../../source/data-model/m/m_warehouse_acct.md) | `bronze."m_warehouse_acct_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (M_WAREHOUSE_ID, C_ACCTSCHEMA_ID) | primary-key | the source's primary key |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key M_WAREHOUSE_WAREHOUSE_ACCT |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_MWAREHOUSEACCT |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `W_INVENTORY_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_WINVENTORY_MWAREHOUSE |
| `W_INVACTUALADJUST_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_WINVACTUALADJUST_MWAREHOUSE |
| `W_DIFFERENCES_ACCT` | not_null | not-null | the source column is NOT NULL |
| `W_DIFFERENCES_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_WDIFFERENCES_MWAREHOUSE |
| `W_REVALUATION_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_WREVALUATION_MWAREHOUSE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_WAREHOUSE_ACCT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_WAREHOUSE_ACCT') }}
)

select
    "M_WAREHOUSE_ID",
    "C_ACCTSCHEMA_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "W_INVENTORY_ACCT",
    "W_INVACTUALADJUST_ACCT",
    "W_DIFFERENCES_ACCT",
    "W_REVALUATION_ACCT",
    "M_WAREHOUSE_ACCT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
