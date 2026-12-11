---
title: "ADEMPIERE__C_DUNNINGRUNENTRY"
order: 627
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.f90fd2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_DUNNINGRUNENTRY

|  |  |
|---|---|
| Source | [ADEMPIERE.C_DUNNINGRUNENTRY](../../../source/tables/adempiere.c_dunningrunentry.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_DUNNINGRUNENTRY` |
| Relation | `silver_ADEMPIERE.C_DUNNINGRUNENTRY` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_DUNNINGRUNENTRY.sql` |
| Materialized | table |
| Key | C_DUNNINGRUNENTRY_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_DUNNINGRUNENTRY_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_DUNNINGRUNENTRY.C_DUNNINGRUNENTRY_ID](../../../source/tables/adempiere.c_dunningrunentry.md) | `bronze."c_dunningrunentry_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_DUNNINGRUNENTRY.AD_CLIENT_ID](../../../source/tables/adempiere.c_dunningrunentry.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_DUNNINGRUNENTRY.AD_ORG_ID](../../../source/tables/adempiere.c_dunningrunentry.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_DUNNINGRUNENTRY.ISACTIVE](../../../source/tables/adempiere.c_dunningrunentry.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_DUNNINGRUNENTRY.CREATED](../../../source/tables/adempiere.c_dunningrunentry.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_DUNNINGRUNENTRY.CREATEDBY](../../../source/tables/adempiere.c_dunningrunentry.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_DUNNINGRUNENTRY.UPDATED](../../../source/tables/adempiere.c_dunningrunentry.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_DUNNINGRUNENTRY.UPDATEDBY](../../../source/tables/adempiere.c_dunningrunentry.md) | `bronze."updatedby"` |
| `C_BPARTNER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_DUNNINGRUNENTRY.C_BPARTNER_ID](../../../source/tables/adempiere.c_dunningrunentry.md) | `bronze."c_bpartner_id"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.C_DUNNINGRUNENTRY.C_BPARTNER_LOCATION_ID](../../../source/tables/adempiere.c_dunningrunentry.md) | `bronze."c_bpartner_location_id"` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_DUNNINGRUNENTRY.AD_USER_ID](../../../source/tables/adempiere.c_dunningrunentry.md) | `bronze."ad_user_id"` |
| `C_DUNNINGRUN_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_DUNNINGRUN."C_DUNNINGRUN_ID" | [ADEMPIERE.C_DUNNINGRUNENTRY.C_DUNNINGRUN_ID](../../../source/tables/adempiere.c_dunningrunentry.md) | `bronze."c_dunningrun_id"` |
| `C_CURRENCY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_DUNNINGRUNENTRY.C_CURRENCY_ID](../../../source/tables/adempiere.c_dunningrunentry.md) | `bronze."c_currency_id"` |
| `SALESREP_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_DUNNINGRUNENTRY.SALESREP_ID](../../../source/tables/adempiere.c_dunningrunentry.md) | `bronze."salesrep_id"` |
| `AMT` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_DUNNINGRUNENTRY.AMT](../../../source/tables/adempiere.c_dunningrunentry.md) | `bronze."amt"` |
| `QTY` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_DUNNINGRUNENTRY.QTY](../../../source/tables/adempiere.c_dunningrunentry.md) | `bronze."qty"` |
| `NOTE` | `varchar` |  |  | [ADEMPIERE.C_DUNNINGRUNENTRY.NOTE](../../../source/tables/adempiere.c_dunningrunentry.md) | `bronze."note"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.C_DUNNINGRUNENTRY.PROCESSED](../../../source/tables/adempiere.c_dunningrunentry.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_DUNNINGLEVEL_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_DUNNINGLEVEL."C_DUNNINGLEVEL_ID" | [ADEMPIERE.C_DUNNINGRUNENTRY.C_DUNNINGLEVEL_ID](../../../source/tables/adempiere.c_dunningrunentry.md) | `bronze."c_dunninglevel_id"` |
| `C_DUNNINGRUNENTRY_UU` | `varchar` |  |  | [ADEMPIERE.C_DUNNINGRUNENTRY.C_DUNNINGRUNENTRY_UU](../../../source/tables/adempiere.c_dunningrunentry.md) | `bronze."c_dunningrunentry_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_DUNNINGRUNENTRY_ID` | unique | primary-key | the source's primary key | — |
| `C_DUNNINGRUNENTRY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CDUNNINGRUNENTRY | — |
| `C_BPARTNER_LOCATION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPARTNERLOCATION_CDUNNINGRUNE | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_CDUNNINGRUNENTRY | — |
| `C_DUNNINGRUN_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_DUNNINGRUN_ID` | relationships → ADEMPIERE__C_DUNNINGRUN."C_DUNNINGRUN_ID" | foreign-key | foreign key CDUNNINGRUN_CDUNNINGRUNENTRY | — |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CDUNNINGRUNENTRY | — |
| `SALESREP_ID` | not_null | not-null | the source column is NOT NULL | — |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key SALESREP_CDUNNINGRUNENTRY | — |
| `AMT` | not_null | not-null | the source column is NOT NULL | — |
| `QTY` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `C_DUNNINGLEVEL_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_DUNNINGLEVEL_ID` | relationships → ADEMPIERE__C_DUNNINGLEVEL."C_DUNNINGLEVEL_ID" | foreign-key | foreign key CDUNNINGLEVEL_CDUNNINGRUNENTRY | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_DUNNINGRUNENTRY') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_DUNNINGRUNENTRY') }}
)

select
    "C_DUNNINGRUNENTRY_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_BPARTNER_ID",
    "C_BPARTNER_LOCATION_ID",
    "AD_USER_ID",
    "C_DUNNINGRUN_ID",
    "C_CURRENCY_ID",
    "SALESREP_ID",
    "AMT",
    "QTY",
    "NOTE",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "C_DUNNINGLEVEL_ID",
    "C_DUNNINGRUNENTRY_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
