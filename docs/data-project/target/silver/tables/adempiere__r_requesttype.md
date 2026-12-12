---
title: "ADEMPIERE__R_REQUESTTYPE"
order: 1002
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.3a9521
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__R_REQUESTTYPE

The silver table `silver_ADEMPIERE.R_REQUESTTYPE` holds the source table `ADEMPIERE.R_REQUESTTYPE` cleaned and typed for use: 25 column(s) checked by 22 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.R_REQUESTTYPE](../../../source/data-model/r/r_requesttype.md) |
| Bronze | `bronze_idem_ADEMPIERE.R_REQUESTTYPE` |
| Relation | `silver_ADEMPIERE.R_REQUESTTYPE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__R_REQUESTTYPE.sql` |
| Materialized | table |
| Key | R_REQUESTTYPE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `R_REQUESTTYPE_ID` | `bigint` | unique, not_null | [ADEMPIERE.R_REQUESTTYPE.R_REQUESTTYPE_ID](../../../source/data-model/r/r_requesttype.md) | `latest."r_requesttype_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.R_REQUESTTYPE.AD_CLIENT_ID](../../../source/data-model/r/r_requesttype.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.R_REQUESTTYPE.AD_ORG_ID](../../../source/data-model/r/r_requesttype.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.R_REQUESTTYPE.ISACTIVE](../../../source/data-model/r/r_requesttype.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.R_REQUESTTYPE.CREATED](../../../source/data-model/r/r_requesttype.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.R_REQUESTTYPE.CREATEDBY](../../../source/data-model/r/r_requesttype.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.R_REQUESTTYPE.UPDATED](../../../source/data-model/r/r_requesttype.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.R_REQUESTTYPE.UPDATEDBY](../../../source/data-model/r/r_requesttype.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.R_REQUESTTYPE.NAME](../../../source/data-model/r/r_requesttype.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.R_REQUESTTYPE.DESCRIPTION](../../../source/data-model/r/r_requesttype.md) | `latest."description"` |
| `ISDEFAULT` | `boolean` | not_null | [ADEMPIERE.R_REQUESTTYPE.ISDEFAULT](../../../source/data-model/r/r_requesttype.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSELFSERVICE` | `boolean` | not_null | [ADEMPIERE.R_REQUESTTYPE.ISSELFSERVICE](../../../source/data-model/r/r_requesttype.md) | `CASE latest."isselfservice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DUEDATETOLERANCE` | `bigint` | not_null | [ADEMPIERE.R_REQUESTTYPE.DUEDATETOLERANCE](../../../source/data-model/r/r_requesttype.md) | `latest."duedatetolerance"` |
| `ISEMAILWHENOVERDUE` | `boolean` | not_null | [ADEMPIERE.R_REQUESTTYPE.ISEMAILWHENOVERDUE](../../../source/data-model/r/r_requesttype.md) | `CASE latest."isemailwhenoverdue" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISEMAILWHENDUE` | `boolean` | not_null | [ADEMPIERE.R_REQUESTTYPE.ISEMAILWHENDUE](../../../source/data-model/r/r_requesttype.md) | `CASE latest."isemailwhendue" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINVOICED` | `boolean` |  | [ADEMPIERE.R_REQUESTTYPE.ISINVOICED](../../../source/data-model/r/r_requesttype.md) | `CASE latest."isinvoiced" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AUTODUEDATEDAYS` | `bigint` |  | [ADEMPIERE.R_REQUESTTYPE.AUTODUEDATEDAYS](../../../source/data-model/r/r_requesttype.md) | `latest."autoduedatedays"` |
| `CONFIDENTIALTYPE` | `varchar` | not_null, accepted values `A` Public Information, `C` Partner Confidential, `I` Internal, `P` Private Information | [ADEMPIERE.R_REQUESTTYPE.CONFIDENTIALTYPE](../../../source/data-model/r/r_requesttype.md) | `latest."confidentialtype"` |
| `ISAUTOCHANGEREQUEST` | `boolean` | not_null | [ADEMPIERE.R_REQUESTTYPE.ISAUTOCHANGEREQUEST](../../../source/data-model/r/r_requesttype.md) | `CASE latest."isautochangerequest" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCONFIDENTIALINFO` | `boolean` | not_null | [ADEMPIERE.R_REQUESTTYPE.ISCONFIDENTIALINFO](../../../source/data-model/r/r_requesttype.md) | `CASE latest."isconfidentialinfo" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `R_STATUSCATEGORY_ID` | `bigint` | not_null, relationships → ADEMPIERE__R_STATUSCATEGORY."R_STATUSCATEGORY_ID" | [ADEMPIERE.R_REQUESTTYPE.R_STATUSCATEGORY_ID](../../../source/data-model/r/r_requesttype.md) | `latest."r_statuscategory_id"` |
| `ISINDEXED` | `boolean` | not_null | [ADEMPIERE.R_REQUESTTYPE.ISINDEXED](../../../source/data-model/r/r_requesttype.md) | `CASE latest."isindexed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `R_REQUESTTYPE_UU` | `varchar` |  | [ADEMPIERE.R_REQUESTTYPE.R_REQUESTTYPE_UU](../../../source/data-model/r/r_requesttype.md) | `latest."r_requesttype_uu"` |
| `HEADERCOLOR` | `varchar` |  | [ADEMPIERE.R_REQUESTTYPE.HEADERCOLOR](../../../source/data-model/r/r_requesttype.md) | `latest."headercolor"` |
| `CONTENTCOLOR` | `varchar` |  | [ADEMPIERE.R_REQUESTTYPE.CONTENTCOLOR](../../../source/data-model/r/r_requesttype.md) | `latest."contentcolor"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `R_REQUESTTYPE_ID` | unique | primary-key | the source's primary key |
| `R_REQUESTTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL |
| `ISSELFSERVICE` | not_null | not-null | the source column is NOT NULL |
| `DUEDATETOLERANCE` | not_null | not-null | the source column is NOT NULL |
| `ISEMAILWHENOVERDUE` | not_null | not-null | the source column is NOT NULL |
| `ISEMAILWHENDUE` | not_null | not-null | the source column is NOT NULL |
| `CONFIDENTIALTYPE` | not_null | not-null | the source column is NOT NULL |
| `CONFIDENTIALTYPE` | accepted values `A` Public Information, `C` Partner Confidential, `I` Internal, `P` Private Information | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISAUTOCHANGEREQUEST` | not_null | not-null | the source column is NOT NULL |
| `ISCONFIDENTIALINFO` | not_null | not-null | the source column is NOT NULL |
| `R_STATUSCATEGORY_ID` | not_null | not-null | the source column is NOT NULL |
| `R_STATUSCATEGORY_ID` | relationships → ADEMPIERE__R_STATUSCATEGORY."R_STATUSCATEGORY_ID" | foreign-key | foreign key RSTATUSCATEGORY_RREQUESTTYPE |
| `ISINDEXED` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='R_REQUESTTYPE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'R_REQUESTTYPE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "R_REQUESTTYPE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "R_REQUESTTYPE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    case "ISSELFSERVICE" when 'Y' then true when 'N' then false end as "ISSELFSERVICE",
    "DUEDATETOLERANCE",
    case "ISEMAILWHENOVERDUE" when 'Y' then true when 'N' then false end as "ISEMAILWHENOVERDUE",
    case "ISEMAILWHENDUE" when 'Y' then true when 'N' then false end as "ISEMAILWHENDUE",
    case "ISINVOICED" when 'Y' then true when 'N' then false end as "ISINVOICED",
    "AUTODUEDATEDAYS",
    "CONFIDENTIALTYPE",
    case "ISAUTOCHANGEREQUEST" when 'Y' then true when 'N' then false end as "ISAUTOCHANGEREQUEST",
    case "ISCONFIDENTIALINFO" when 'Y' then true when 'N' then false end as "ISCONFIDENTIALINFO",
    "R_STATUSCATEGORY_ID",
    case "ISINDEXED" when 'Y' then true when 'N' then false end as "ISINDEXED",
    "R_REQUESTTYPE_UU",
    "HEADERCOLOR",
    "CONTENTCOLOR",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
