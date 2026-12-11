---
title: "ADEMPIERE__AD_LABELPRINTERFUNCTION"
order: 269
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.d585b1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_LABELPRINTERFUNCTION

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_LABELPRINTERFUNCTION](../../../source/tables/adempiere.ad_labelprinterfunction.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_LABELPRINTERFUNCTION` |
| Relation | `silver_ADEMPIERE.AD_LABELPRINTERFUNCTION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_LABELPRINTERFUNCTION.sql` |
| Materialized | table |
| Key | AD_LABELPRINTERFUNCTION_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_LABELPRINTERFUNCTION_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_LABELPRINTERFUNCTION.AD_LABELPRINTERFUNCTION_ID](../../../source/tables/adempiere.ad_labelprinterfunction.md) | `latest."ad_labelprinterfunction_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_LABELPRINTERFUNCTION.AD_CLIENT_ID](../../../source/tables/adempiere.ad_labelprinterfunction.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_LABELPRINTERFUNCTION.AD_ORG_ID](../../../source/tables/adempiere.ad_labelprinterfunction.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_LABELPRINTERFUNCTION.ISACTIVE](../../../source/tables/adempiere.ad_labelprinterfunction.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_LABELPRINTERFUNCTION.CREATED](../../../source/tables/adempiere.ad_labelprinterfunction.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_LABELPRINTERFUNCTION.CREATEDBY](../../../source/tables/adempiere.ad_labelprinterfunction.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_LABELPRINTERFUNCTION.UPDATED](../../../source/tables/adempiere.ad_labelprinterfunction.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_LABELPRINTERFUNCTION.UPDATEDBY](../../../source/tables/adempiere.ad_labelprinterfunction.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_LABELPRINTERFUNCTION.NAME](../../../source/tables/adempiere.ad_labelprinterfunction.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_LABELPRINTERFUNCTION.DESCRIPTION](../../../source/tables/adempiere.ad_labelprinterfunction.md) | `latest."description"` |
| `AD_LABELPRINTER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_LABELPRINTER."AD_LABELPRINTER_ID" | [ADEMPIERE.AD_LABELPRINTERFUNCTION.AD_LABELPRINTER_ID](../../../source/tables/adempiere.ad_labelprinterfunction.md) | `latest."ad_labelprinter_id"` |
| `FUNCTIONPREFIX` | `varchar` |  |  | [ADEMPIERE.AD_LABELPRINTERFUNCTION.FUNCTIONPREFIX](../../../source/tables/adempiere.ad_labelprinterfunction.md) | `latest."functionprefix"` |
| `FUNCTIONSUFFIX` | `varchar` |  |  | [ADEMPIERE.AD_LABELPRINTERFUNCTION.FUNCTIONSUFFIX](../../../source/tables/adempiere.ad_labelprinterfunction.md) | `latest."functionsuffix"` |
| `ISXYPOSITION` | `boolean` |  | not_null | [ADEMPIERE.AD_LABELPRINTERFUNCTION.ISXYPOSITION](../../../source/tables/adempiere.ad_labelprinterfunction.md) | `CASE latest."isxyposition" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `XYSEPARATOR` | `varchar` |  |  | [ADEMPIERE.AD_LABELPRINTERFUNCTION.XYSEPARATOR](../../../source/tables/adempiere.ad_labelprinterfunction.md) | `latest."xyseparator"` |
| `AD_LABELPRINTERFUNCTION_UU` | `varchar` |  |  | [ADEMPIERE.AD_LABELPRINTERFUNCTION.AD_LABELPRINTERFUNCTION_UU](../../../source/tables/adempiere.ad_labelprinterfunction.md) | `latest."ad_labelprinterfunction_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_LABELPRINTERFUNCTION_ID` | unique | primary-key | the source's primary key | — |
| `AD_LABELPRINTERFUNCTION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `AD_LABELPRINTER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_LABELPRINTER_ID` | relationships → ADEMPIERE__AD_LABELPRINTER."AD_LABELPRINTER_ID" | foreign-key | foreign key ADLABELPRINTER_FUNCTION | — |
| `ISXYPOSITION` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_LABELPRINTERFUNCTION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_LABELPRINTERFUNCTION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_LABELPRINTERFUNCTION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_LABELPRINTERFUNCTION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "AD_LABELPRINTER_ID",
    "FUNCTIONPREFIX",
    "FUNCTIONSUFFIX",
    case "ISXYPOSITION" when 'Y' then true when 'N' then false end as "ISXYPOSITION",
    "XYSEPARATOR",
    "AD_LABELPRINTERFUNCTION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
