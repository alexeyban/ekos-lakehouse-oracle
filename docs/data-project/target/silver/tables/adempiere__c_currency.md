---
title: "ADEMPIERE__C_CURRENCY"
order: 610
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.191874
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_CURRENCY

|  |  |
|---|---|
| Source | [ADEMPIERE.C_CURRENCY](../../../source/tables/adempiere.c_currency.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_CURRENCY` |
| Relation | `silver_ADEMPIERE.C_CURRENCY` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_CURRENCY.sql` |
| Materialized | table |
| Key | C_CURRENCY_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_CURRENCY_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_CURRENCY.C_CURRENCY_ID](../../../source/tables/adempiere.c_currency.md) | `latest."c_currency_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_CURRENCY.AD_CLIENT_ID](../../../source/tables/adempiere.c_currency.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_CURRENCY.AD_ORG_ID](../../../source/tables/adempiere.c_currency.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_CURRENCY.ISACTIVE](../../../source/tables/adempiere.c_currency.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_CURRENCY.CREATED](../../../source/tables/adempiere.c_currency.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_CURRENCY.CREATEDBY](../../../source/tables/adempiere.c_currency.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_CURRENCY.UPDATED](../../../source/tables/adempiere.c_currency.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_CURRENCY.UPDATEDBY](../../../source/tables/adempiere.c_currency.md) | `latest."updatedby"` |
| `ISO_CODE` | `varchar` |  | not_null | [ADEMPIERE.C_CURRENCY.ISO_CODE](../../../source/tables/adempiere.c_currency.md) | `latest."iso_code"` |
| `CURSYMBOL` | `varchar` |  |  | [ADEMPIERE.C_CURRENCY.CURSYMBOL](../../../source/tables/adempiere.c_currency.md) | `latest."cursymbol"` |
| `DESCRIPTION` | `varchar` |  | not_null | [ADEMPIERE.C_CURRENCY.DESCRIPTION](../../../source/tables/adempiere.c_currency.md) | `latest."description"` |
| `STDPRECISION` | `bigint` |  | not_null | [ADEMPIERE.C_CURRENCY.STDPRECISION](../../../source/tables/adempiere.c_currency.md) | `latest."stdprecision"` |
| `COSTINGPRECISION` | `bigint` |  | not_null | [ADEMPIERE.C_CURRENCY.COSTINGPRECISION](../../../source/tables/adempiere.c_currency.md) | `latest."costingprecision"` |
| `ISEURO` | `boolean` |  | not_null | [ADEMPIERE.C_CURRENCY.ISEURO](../../../source/tables/adempiere.c_currency.md) | `CASE latest."iseuro" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISEMUMEMBER` | `boolean` |  | not_null | [ADEMPIERE.C_CURRENCY.ISEMUMEMBER](../../../source/tables/adempiere.c_currency.md) | `CASE latest."isemumember" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `EMUENTRYDATE` | `timestamp(6)` |  |  | [ADEMPIERE.C_CURRENCY.EMUENTRYDATE](../../../source/tables/adempiere.c_currency.md) | `latest."emuentrydate"` |
| `EMURATE` | `decimal(38,6)` |  |  | [ADEMPIERE.C_CURRENCY.EMURATE](../../../source/tables/adempiere.c_currency.md) | `latest."emurate"` |
| `ROUNDOFFFACTOR` | `decimal(38,10)` |  |  | [ADEMPIERE.C_CURRENCY.ROUNDOFFFACTOR](../../../source/tables/adempiere.c_currency.md) | `latest."roundofffactor"` |
| `C_CURRENCY_UU` | `varchar` |  |  | [ADEMPIERE.C_CURRENCY.C_CURRENCY_UU](../../../source/tables/adempiere.c_currency.md) | `latest."c_currency_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_CURRENCY_ID` | unique | primary-key | the source's primary key | — |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key C_CURRENCYCLIENT | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key C_CURRENCYORG | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISO_CODE` | not_null | not-null | the source column is NOT NULL | — |
| `DESCRIPTION` | not_null | not-null | the source column is NOT NULL | — |
| `STDPRECISION` | not_null | not-null | the source column is NOT NULL | — |
| `COSTINGPRECISION` | not_null | not-null | the source column is NOT NULL | — |
| `ISEURO` | not_null | not-null | the source column is NOT NULL | — |
| `ISEMUMEMBER` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_CURRENCY') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_CURRENCY') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_CURRENCY_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_CURRENCY_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "ISO_CODE",
    "CURSYMBOL",
    "DESCRIPTION",
    "STDPRECISION",
    "COSTINGPRECISION",
    case "ISEURO" when 'Y' then true when 'N' then false end as "ISEURO",
    case "ISEMUMEMBER" when 'Y' then true when 'N' then false end as "ISEMUMEMBER",
    "EMUENTRYDATE",
    "EMURATE",
    "ROUNDOFFFACTOR",
    "C_CURRENCY_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
