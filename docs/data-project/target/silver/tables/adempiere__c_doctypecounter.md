---
title: "ADEMPIERE__C_DOCTYPECOUNTER"
order: 621
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.c0637a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_DOCTYPECOUNTER

|  |  |
|---|---|
| Source | [ADEMPIERE.C_DOCTYPECOUNTER](../../../source/tables/adempiere.c_doctypecounter.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_DOCTYPECOUNTER` |
| Relation | `silver_ADEMPIERE.C_DOCTYPECOUNTER` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_DOCTYPECOUNTER.sql` |
| Materialized | table |
| Key | C_DOCTYPECOUNTER_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_DOCTYPECOUNTER_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_DOCTYPECOUNTER.C_DOCTYPECOUNTER_ID](../../../source/tables/adempiere.c_doctypecounter.md) | `latest."c_doctypecounter_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_DOCTYPECOUNTER.AD_CLIENT_ID](../../../source/tables/adempiere.c_doctypecounter.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_DOCTYPECOUNTER.AD_ORG_ID](../../../source/tables/adempiere.c_doctypecounter.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_DOCTYPECOUNTER.ISACTIVE](../../../source/tables/adempiere.c_doctypecounter.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_DOCTYPECOUNTER.CREATED](../../../source/tables/adempiere.c_doctypecounter.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_DOCTYPECOUNTER.CREATEDBY](../../../source/tables/adempiere.c_doctypecounter.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_DOCTYPECOUNTER.UPDATED](../../../source/tables/adempiere.c_doctypecounter.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_DOCTYPECOUNTER.UPDATEDBY](../../../source/tables/adempiere.c_doctypecounter.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_DOCTYPECOUNTER.NAME](../../../source/tables/adempiere.c_doctypecounter.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_DOCTYPECOUNTER.DESCRIPTION](../../../source/tables/adempiere.c_doctypecounter.md) | `latest."description"` |
| `C_DOCTYPE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.C_DOCTYPECOUNTER.C_DOCTYPE_ID](../../../source/tables/adempiere.c_doctypecounter.md) | `latest."c_doctype_id"` |
| `COUNTER_C_DOCTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.C_DOCTYPECOUNTER.COUNTER_C_DOCTYPE_ID](../../../source/tables/adempiere.c_doctypecounter.md) | `latest."counter_c_doctype_id"` |
| `ISVALID` | `boolean` |  | not_null | [ADEMPIERE.C_DOCTYPECOUNTER.ISVALID](../../../source/tables/adempiere.c_doctypecounter.md) | `CASE latest."isvalid" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.C_DOCTYPECOUNTER.PROCESSING](../../../source/tables/adempiere.c_doctypecounter.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCACTION` | `varchar` |  | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] | [ADEMPIERE.C_DOCTYPECOUNTER.DOCACTION](../../../source/tables/adempiere.c_doctypecounter.md) | `latest."docaction"` |
| `ISCREATECOUNTER` | `boolean` |  | not_null | [ADEMPIERE.C_DOCTYPECOUNTER.ISCREATECOUNTER](../../../source/tables/adempiere.c_doctypecounter.md) | `CASE latest."iscreatecounter" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_DOCTYPECOUNTER_UU` | `varchar` |  |  | [ADEMPIERE.C_DOCTYPECOUNTER.C_DOCTYPECOUNTER_UU](../../../source/tables/adempiere.c_doctypecounter.md) | `latest."c_doctypecounter_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_DOCTYPECOUNTER_ID` | unique | primary-key | the source's primary key | — |
| `C_DOCTYPECOUNTER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_CDOCTYPECOUNTER | — |
| `COUNTER_C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPECOUNT_CDOCTYPECOUNT | — |
| `ISVALID` | not_null | not-null | the source column is NOT NULL | — |
| `DOCACTION` | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISCREATECOUNTER` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_DOCTYPECOUNTER') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_DOCTYPECOUNTER') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_DOCTYPECOUNTER_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_DOCTYPECOUNTER_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "C_DOCTYPE_ID",
    "COUNTER_C_DOCTYPE_ID",
    case "ISVALID" when 'Y' then true when 'N' then false end as "ISVALID",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "DOCACTION",
    case "ISCREATECOUNTER" when 'Y' then true when 'N' then false end as "ISCREATECOUNTER",
    "C_DOCTYPECOUNTER_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
