---
title: "ADEMPIERE__C_CHARGE"
order: 592
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.14a40d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_CHARGE

The silver table `silver_ADEMPIERE.C_CHARGE` holds the source table `ADEMPIERE.C_CHARGE` cleaned and typed for use: 18 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_CHARGE](../../../source/data-model/c/c_charge.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_CHARGE` |
| Relation | `silver_ADEMPIERE.C_CHARGE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_CHARGE.sql` |
| Materialized | table |
| Key | C_CHARGE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_CHARGE_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_CHARGE.C_CHARGE_ID](../../../source/data-model/c/c_charge.md) | `latest."c_charge_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_CHARGE.AD_CLIENT_ID](../../../source/data-model/c/c_charge.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_CHARGE.AD_ORG_ID](../../../source/data-model/c/c_charge.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_CHARGE.ISACTIVE](../../../source/data-model/c/c_charge.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_CHARGE.CREATED](../../../source/data-model/c/c_charge.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_CHARGE.CREATEDBY](../../../source/data-model/c/c_charge.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_CHARGE.UPDATED](../../../source/data-model/c/c_charge.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_CHARGE.UPDATEDBY](../../../source/data-model/c/c_charge.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_CHARGE.NAME](../../../source/data-model/c/c_charge.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_CHARGE.DESCRIPTION](../../../source/data-model/c/c_charge.md) | `latest."description"` |
| `CHARGEAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.C_CHARGE.CHARGEAMT](../../../source/data-model/c/c_charge.md) | `latest."chargeamt"` |
| `ISSAMETAX` | `boolean` | not_null | [ADEMPIERE.C_CHARGE.ISSAMETAX](../../../source/data-model/c/c_charge.md) | `CASE latest."issametax" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSAMECURRENCY` | `boolean` | not_null | [ADEMPIERE.C_CHARGE.ISSAMECURRENCY](../../../source/data-model/c/c_charge.md) | `CASE latest."issamecurrency" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_TAXCATEGORY_ID` | `bigint` | relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID" | [ADEMPIERE.C_CHARGE.C_TAXCATEGORY_ID](../../../source/data-model/c/c_charge.md) | `latest."c_taxcategory_id"` |
| `ISTAXINCLUDED` | `boolean` | not_null | [ADEMPIERE.C_CHARGE.ISTAXINCLUDED](../../../source/data-model/c/c_charge.md) | `CASE latest."istaxincluded" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_CHARGE.C_BPARTNER_ID](../../../source/data-model/c/c_charge.md) | `latest."c_bpartner_id"` |
| `C_CHARGETYPE_ID` | `bigint` | relationships → ADEMPIERE__C_CHARGETYPE."C_CHARGETYPE_ID" | [ADEMPIERE.C_CHARGE.C_CHARGETYPE_ID](../../../source/data-model/c/c_charge.md) | `latest."c_chargetype_id"` |
| `C_CHARGE_UU` | `varchar` |  | [ADEMPIERE.C_CHARGE.C_CHARGE_UU](../../../source/data-model/c/c_charge.md) | `latest."c_charge_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_CHARGE_ID` | unique | primary-key | the source's primary key |
| `C_CHARGE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `CHARGEAMT` | not_null | not-null | the source column is NOT NULL |
| `ISSAMETAX` | not_null | not-null | the source column is NOT NULL |
| `ISSAMECURRENCY` | not_null | not-null | the source column is NOT NULL |
| `C_TAXCATEGORY_ID` | relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID" | foreign-key | foreign key CTAXCATEGORY_CCHARGE |
| `ISTAXINCLUDED` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CCHARGE |
| `C_CHARGETYPE_ID` | relationships → ADEMPIERE__C_CHARGETYPE."C_CHARGETYPE_ID" | foreign-key | foreign key CCHARGETYPE_CCHARGE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_CHARGE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_CHARGE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_CHARGE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_CHARGE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "CHARGEAMT",
    case "ISSAMETAX" when 'Y' then true when 'N' then false end as "ISSAMETAX",
    case "ISSAMECURRENCY" when 'Y' then true when 'N' then false end as "ISSAMECURRENCY",
    "C_TAXCATEGORY_ID",
    case "ISTAXINCLUDED" when 'Y' then true when 'N' then false end as "ISTAXINCLUDED",
    "C_BPARTNER_ID",
    "C_CHARGETYPE_ID",
    "C_CHARGE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
