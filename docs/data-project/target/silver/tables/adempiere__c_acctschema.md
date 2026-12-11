---
title: "ADEMPIERE__C_ACCTSCHEMA"
order: 548
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.d15ef3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_ACCTSCHEMA

|  |  |
|---|---|
| Source | [ADEMPIERE.C_ACCTSCHEMA](../../../source/tables/adempiere.c_acctschema.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_ACCTSCHEMA` |
| Relation | `silver_ADEMPIERE.C_ACCTSCHEMA` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_ACCTSCHEMA.sql` |
| Materialized | table |
| Key | C_ACCTSCHEMA_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_ACCTSCHEMA_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_ID](../../../source/tables/adempiere.c_acctschema.md) | `bronze."c_acctschema_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_ACCTSCHEMA.AD_CLIENT_ID](../../../source/tables/adempiere.c_acctschema.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_ACCTSCHEMA.AD_ORG_ID](../../../source/tables/adempiere.c_acctschema.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA.ISACTIVE](../../../source/tables/adempiere.c_acctschema.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA.CREATED](../../../source/tables/adempiere.c_acctschema.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA.CREATEDBY](../../../source/tables/adempiere.c_acctschema.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA.UPDATED](../../../source/tables/adempiere.c_acctschema.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA.UPDATEDBY](../../../source/tables/adempiere.c_acctschema.md) | `bronze."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA.NAME](../../../source/tables/adempiere.c_acctschema.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_ACCTSCHEMA.DESCRIPTION](../../../source/tables/adempiere.c_acctschema.md) | `bronze."description"` |
| `GAAP` | `varchar` |  | not_null, accepted_values ['DE', 'FR', 'UN', 'US', 'XX'] | [ADEMPIERE.C_ACCTSCHEMA.GAAP](../../../source/tables/adempiere.c_acctschema.md) | `bronze."gaap"` |
| `ISACCRUAL` | `boolean` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA.ISACCRUAL](../../../source/tables/adempiere.c_acctschema.md) | `CASE bronze."isaccrual" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `COSTINGMETHOD` | `varchar` |  | not_null, accepted_values ['A', 'F', 'I', 'L', 'S', 'U', 'i', 'p', 'x'] | [ADEMPIERE.C_ACCTSCHEMA.COSTINGMETHOD](../../../source/tables/adempiere.c_acctschema.md) | `bronze."costingmethod"` |
| `C_CURRENCY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_ACCTSCHEMA.C_CURRENCY_ID](../../../source/tables/adempiere.c_acctschema.md) | `bronze."c_currency_id"` |
| `AUTOPERIODCONTROL` | `boolean` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA.AUTOPERIODCONTROL](../../../source/tables/adempiere.c_acctschema.md) | `CASE bronze."autoperiodcontrol" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_PERIOD_ID` | `bigint` |  | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | [ADEMPIERE.C_ACCTSCHEMA.C_PERIOD_ID](../../../source/tables/adempiere.c_acctschema.md) | `bronze."c_period_id"` |
| `PERIOD_OPENHISTORY` | `bigint` |  |  | [ADEMPIERE.C_ACCTSCHEMA.PERIOD_OPENHISTORY](../../../source/tables/adempiere.c_acctschema.md) | `bronze."period_openhistory"` |
| `PERIOD_OPENFUTURE` | `bigint` |  |  | [ADEMPIERE.C_ACCTSCHEMA.PERIOD_OPENFUTURE](../../../source/tables/adempiere.c_acctschema.md) | `bronze."period_openfuture"` |
| `SEPARATOR` | `varchar` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA.SEPARATOR](../../../source/tables/adempiere.c_acctschema.md) | `bronze."separator"` |
| `HASALIAS` | `boolean` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA.HASALIAS](../../../source/tables/adempiere.c_acctschema.md) | `CASE bronze."hasalias" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `HASCOMBINATION` | `boolean` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA.HASCOMBINATION](../../../source/tables/adempiere.c_acctschema.md) | `CASE bronze."hascombination" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISTRADEDISCOUNTPOSTED` | `boolean` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA.ISTRADEDISCOUNTPOSTED](../../../source/tables/adempiere.c_acctschema.md) | `CASE bronze."istradediscountposted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDISCOUNTCORRECTSTAX` | `boolean` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA.ISDISCOUNTCORRECTSTAX](../../../source/tables/adempiere.c_acctschema.md) | `CASE bronze."isdiscountcorrectstax" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_COSTTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID" | [ADEMPIERE.C_ACCTSCHEMA.M_COSTTYPE_ID](../../../source/tables/adempiere.c_acctschema.md) | `bronze."m_costtype_id"` |
| `COSTINGLEVEL` | `varchar` |  | not_null, accepted_values ['B', 'C', 'O'] | [ADEMPIERE.C_ACCTSCHEMA.COSTINGLEVEL](../../../source/tables/adempiere.c_acctschema.md) | `bronze."costinglevel"` |
| `ISADJUSTCOGS` | `boolean` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA.ISADJUSTCOGS](../../../source/tables/adempiere.c_acctschema.md) | `CASE bronze."isadjustcogs" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_ORGONLY_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_ACCTSCHEMA.AD_ORGONLY_ID](../../../source/tables/adempiere.c_acctschema.md) | `bronze."ad_orgonly_id"` |
| `ISPOSTSERVICES` | `boolean` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA.ISPOSTSERVICES](../../../source/tables/adempiere.c_acctschema.md) | `CASE bronze."ispostservices" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISEXPLICITCOSTADJUSTMENT` | `boolean` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA.ISEXPLICITCOSTADJUSTMENT](../../../source/tables/adempiere.c_acctschema.md) | `CASE bronze."isexplicitcostadjustment" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `COMMITMENTTYPE` | `varchar` |  | not_null, accepted_values ['A', 'B', 'C', 'N', 'O', 'S'] | [ADEMPIERE.C_ACCTSCHEMA.COMMITMENTTYPE](../../../source/tables/adempiere.c_acctschema.md) | `bronze."commitmenttype"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.C_ACCTSCHEMA.PROCESSING](../../../source/tables/adempiere.c_acctschema.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `TAXCORRECTIONTYPE` | `varchar` |  | accepted_values ['B', 'D', 'N', 'W'] | [ADEMPIERE.C_ACCTSCHEMA.TAXCORRECTIONTYPE](../../../source/tables/adempiere.c_acctschema.md) | `bronze."taxcorrectiontype"` |
| `ISALLOWNEGATIVEPOSTING` | `boolean` |  |  | [ADEMPIERE.C_ACCTSCHEMA.ISALLOWNEGATIVEPOSTING](../../../source/tables/adempiere.c_acctschema.md) | `CASE bronze."isallownegativeposting" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPOSTIFCLEARINGEQUAL` | `boolean` |  |  | [ADEMPIERE.C_ACCTSCHEMA.ISPOSTIFCLEARINGEQUAL](../../../source/tables/adempiere.c_acctschema.md) | `CASE bronze."ispostifclearingequal" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_ACCTSCHEMA_UU` | `varchar` |  |  | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_UU](../../../source/tables/adempiere.c_acctschema.md) | `bronze."c_acctschema_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_ACCTSCHEMA_ID` | unique | primary-key | the source's primary key | — |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key AD_CLIENT_C_ACCTSCHEMA | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key AD_ORG_C_ACCTSCHEMA | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `GAAP` | not_null | not-null | the source column is NOT NULL | — |
| `GAAP` | accepted_values ['DE', 'FR', 'UN', 'US', 'XX'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISACCRUAL` | not_null | not-null | the source column is NOT NULL | — |
| `COSTINGMETHOD` | not_null | not-null | the source column is NOT NULL | — |
| `COSTINGMETHOD` | accepted_values ['A', 'F', 'I', 'L', 'S', 'U', 'i', 'p', 'x'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key C_CURRENCY_C_ACCTSCHEMA | — |
| `AUTOPERIODCONTROL` | not_null | not-null | the source column is NOT NULL | — |
| `C_PERIOD_ID` | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | foreign-key | foreign key CPERIOD_CACCTSCHEMA | — |
| `SEPARATOR` | not_null | not-null | the source column is NOT NULL | — |
| `HASALIAS` | not_null | not-null | the source column is NOT NULL | — |
| `HASCOMBINATION` | not_null | not-null | the source column is NOT NULL | — |
| `ISTRADEDISCOUNTPOSTED` | not_null | not-null | the source column is NOT NULL | — |
| `ISDISCOUNTCORRECTSTAX` | not_null | not-null | the source column is NOT NULL | — |
| `M_COSTTYPE_ID` | relationships → ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID" | foreign-key | foreign key MCOSTTYPE_CACCTSCHEMA | — |
| `COSTINGLEVEL` | not_null | not-null | the source column is NOT NULL | — |
| `COSTINGLEVEL` | accepted_values ['B', 'C', 'O'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISADJUSTCOGS` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORGONLY_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGONLY_CACCTSCHEMA | — |
| `ISPOSTSERVICES` | not_null | not-null | the source column is NOT NULL | — |
| `ISEXPLICITCOSTADJUSTMENT` | not_null | not-null | the source column is NOT NULL | — |
| `COMMITMENTTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `COMMITMENTTYPE` | accepted_values ['A', 'B', 'C', 'N', 'O', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `TAXCORRECTIONTYPE` | accepted_values ['B', 'D', 'N', 'W'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_ACCTSCHEMA') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_ACCTSCHEMA') }}
)

select
    "C_ACCTSCHEMA_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "GAAP",
    case "ISACCRUAL" when 'Y' then true when 'N' then false end as "ISACCRUAL",
    "COSTINGMETHOD",
    "C_CURRENCY_ID",
    case "AUTOPERIODCONTROL" when 'Y' then true when 'N' then false end as "AUTOPERIODCONTROL",
    "C_PERIOD_ID",
    "PERIOD_OPENHISTORY",
    "PERIOD_OPENFUTURE",
    "SEPARATOR",
    case "HASALIAS" when 'Y' then true when 'N' then false end as "HASALIAS",
    case "HASCOMBINATION" when 'Y' then true when 'N' then false end as "HASCOMBINATION",
    case "ISTRADEDISCOUNTPOSTED" when 'Y' then true when 'N' then false end as "ISTRADEDISCOUNTPOSTED",
    case "ISDISCOUNTCORRECTSTAX" when 'Y' then true when 'N' then false end as "ISDISCOUNTCORRECTSTAX",
    "M_COSTTYPE_ID",
    "COSTINGLEVEL",
    case "ISADJUSTCOGS" when 'Y' then true when 'N' then false end as "ISADJUSTCOGS",
    "AD_ORGONLY_ID",
    case "ISPOSTSERVICES" when 'Y' then true when 'N' then false end as "ISPOSTSERVICES",
    case "ISEXPLICITCOSTADJUSTMENT" when 'Y' then true when 'N' then false end as "ISEXPLICITCOSTADJUSTMENT",
    "COMMITMENTTYPE",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "TAXCORRECTIONTYPE",
    case "ISALLOWNEGATIVEPOSTING" when 'Y' then true when 'N' then false end as "ISALLOWNEGATIVEPOSTING",
    case "ISPOSTIFCLEARINGEQUAL" when 'Y' then true when 'N' then false end as "ISPOSTIFCLEARINGEQUAL",
    "C_ACCTSCHEMA_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
