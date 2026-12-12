---
title: "ADEMPIERE__C_INTERORG_ACCT"
order: 634
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.872fb0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_INTERORG_ACCT

The silver table `silver_ADEMPIERE.C_INTERORG_ACCT` holds the source table `ADEMPIERE.C_INTERORG_ACCT` cleaned and typed for use: 12 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_INTERORG_ACCT](../../../source/data-model/c/c_interorg_acct.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_INTERORG_ACCT` |
| Relation | `silver_ADEMPIERE.C_INTERORG_ACCT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_INTERORG_ACCT.sql` |
| Materialized | table |
| Key | C_ACCTSCHEMA_ID, AD_ORG_ID, AD_ORGTO_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_ACCTSCHEMA_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.C_INTERORG_ACCT.C_ACCTSCHEMA_ID](../../../source/data-model/c/c_interorg_acct.md) | `latest."c_acctschema_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_INTERORG_ACCT.AD_ORG_ID](../../../source/data-model/c/c_interorg_acct.md) | `latest."ad_org_id"` |
| `AD_ORGTO_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_INTERORG_ACCT.AD_ORGTO_ID](../../../source/data-model/c/c_interorg_acct.md) | `latest."ad_orgto_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_INTERORG_ACCT.AD_CLIENT_ID](../../../source/data-model/c/c_interorg_acct.md) | `latest."ad_client_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_INTERORG_ACCT.ISACTIVE](../../../source/data-model/c/c_interorg_acct.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_INTERORG_ACCT.CREATED](../../../source/data-model/c/c_interorg_acct.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_INTERORG_ACCT.CREATEDBY](../../../source/data-model/c/c_interorg_acct.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_INTERORG_ACCT.UPDATED](../../../source/data-model/c/c_interorg_acct.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_INTERORG_ACCT.UPDATEDBY](../../../source/data-model/c/c_interorg_acct.md) | `latest."updatedby"` |
| `INTERCOMPANYDUETO_ACCT` | `bigint` | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_INTERORG_ACCT.INTERCOMPANYDUETO_ACCT](../../../source/data-model/c/c_interorg_acct.md) | `latest."intercompanydueto_acct"` |
| `INTERCOMPANYDUEFROM_ACCT` | `bigint` | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_INTERORG_ACCT.INTERCOMPANYDUEFROM_ACCT](../../../source/data-model/c/c_interorg_acct.md) | `latest."intercompanyduefrom_acct"` |
| `C_INTERORG_ACCT_UU` | `varchar` |  | [ADEMPIERE.C_INTERORG_ACCT.C_INTERORG_ACCT_UU](../../../source/data-model/c/c_interorg_acct.md) | `latest."c_interorg_acct_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (C_ACCTSCHEMA_ID, AD_ORG_ID, AD_ORGTO_ID) | primary-key | the source's primary key |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_CINTERORGACCT |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CINTERORGACCT |
| `AD_ORGTO_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORGTO_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTO_CINTERORGACCT |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `INTERCOMPANYDUETO_ACCT` | not_null | not-null | the source column is NOT NULL |
| `INTERCOMPANYDUETO_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_INTERCOMPANYDUETO_CINTERORG |
| `INTERCOMPANYDUEFROM_ACCT` | not_null | not-null | the source column is NOT NULL |
| `INTERCOMPANYDUEFROM_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_INTERCOMPANYDUEFROM_CINTERO |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_INTERORG_ACCT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_INTERORG_ACCT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_ACCTSCHEMA_ID", "AD_ORG_ID", "AD_ORGTO_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_ACCTSCHEMA_ID",
    "AD_ORG_ID",
    "AD_ORGTO_ID",
    "AD_CLIENT_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "INTERCOMPANYDUETO_ACCT",
    "INTERCOMPANYDUEFROM_ACCT",
    "C_INTERORG_ACCT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
