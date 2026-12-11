---
title: "ADEMPIERE__R_ISSUEKNOWN"
order: 989
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.0943af
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__R_ISSUEKNOWN

|  |  |
|---|---|
| Source | [ADEMPIERE.R_ISSUEKNOWN](../../../source/tables/adempiere.r_issueknown.md) |
| Bronze | `bronze_idem_ADEMPIERE.R_ISSUEKNOWN` |
| Relation | `silver_ADEMPIERE.R_ISSUEKNOWN` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__R_ISSUEKNOWN.sql` |
| Materialized | table |
| Key | R_ISSUEKNOWN_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `R_ISSUEKNOWN_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.R_ISSUEKNOWN.R_ISSUEKNOWN_ID](../../../source/tables/adempiere.r_issueknown.md) | `latest."r_issueknown_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.R_ISSUEKNOWN.AD_CLIENT_ID](../../../source/tables/adempiere.r_issueknown.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.R_ISSUEKNOWN.AD_ORG_ID](../../../source/tables/adempiere.r_issueknown.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.R_ISSUEKNOWN.ISACTIVE](../../../source/tables/adempiere.r_issueknown.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.R_ISSUEKNOWN.CREATED](../../../source/tables/adempiere.r_issueknown.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.R_ISSUEKNOWN.CREATEDBY](../../../source/tables/adempiere.r_issueknown.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.R_ISSUEKNOWN.UPDATED](../../../source/tables/adempiere.r_issueknown.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.R_ISSUEKNOWN.UPDATEDBY](../../../source/tables/adempiere.r_issueknown.md) | `latest."updatedby"` |
| `ISSUESUMMARY` | `varchar` |  | not_null | [ADEMPIERE.R_ISSUEKNOWN.ISSUESUMMARY](../../../source/tables/adempiere.r_issueknown.md) | `latest."issuesummary"` |
| `RELEASENO` | `varchar` |  | not_null | [ADEMPIERE.R_ISSUEKNOWN.RELEASENO](../../../source/tables/adempiere.r_issueknown.md) | `latest."releaseno"` |
| `SOURCECLASSNAME` | `varchar` |  |  | [ADEMPIERE.R_ISSUEKNOWN.SOURCECLASSNAME](../../../source/tables/adempiere.r_issueknown.md) | `latest."sourceclassname"` |
| `SOURCEMETHODNAME` | `varchar` |  |  | [ADEMPIERE.R_ISSUEKNOWN.SOURCEMETHODNAME](../../../source/tables/adempiere.r_issueknown.md) | `latest."sourcemethodname"` |
| `LOGGERNAME` | `varchar` |  |  | [ADEMPIERE.R_ISSUEKNOWN.LOGGERNAME](../../../source/tables/adempiere.r_issueknown.md) | `latest."loggername"` |
| `LINENO` | `bigint` |  |  | [ADEMPIERE.R_ISSUEKNOWN.LINENO](../../../source/tables/adempiere.r_issueknown.md) | `latest."lineno"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.R_ISSUEKNOWN.DESCRIPTION](../../../source/tables/adempiere.r_issueknown.md) | `latest."description"` |
| `ISSUESTATUS` | `varchar` |  |  | [ADEMPIERE.R_ISSUEKNOWN.ISSUESTATUS](../../../source/tables/adempiere.r_issueknown.md) | `latest."issuestatus"` |
| `R_ISSUESTATUS_ID` | `bigint` |  | relationships → ADEMPIERE__R_ISSUESTATUS."R_ISSUESTATUS_ID" | [ADEMPIERE.R_ISSUEKNOWN.R_ISSUESTATUS_ID](../../../source/tables/adempiere.r_issueknown.md) | `latest."r_issuestatus_id"` |
| `R_REQUEST_ID` | `bigint` |  | relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID" | [ADEMPIERE.R_ISSUEKNOWN.R_REQUEST_ID](../../../source/tables/adempiere.r_issueknown.md) | `latest."r_request_id"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.R_ISSUEKNOWN.PROCESSING](../../../source/tables/adempiere.r_issueknown.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `R_ISSUERECOMMENDATION_ID` | `bigint` |  | relationships → ADEMPIERE__R_ISSUERECOMMENDATION."R_ISSUERECOMMENDATION_ID" | [ADEMPIERE.R_ISSUEKNOWN.R_ISSUERECOMMENDATION_ID](../../../source/tables/adempiere.r_issueknown.md) | `latest."r_issuerecommendation_id"` |
| `R_ISSUEKNOWN_UU` | `varchar` |  |  | [ADEMPIERE.R_ISSUEKNOWN.R_ISSUEKNOWN_UU](../../../source/tables/adempiere.r_issueknown.md) | `latest."r_issueknown_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `R_ISSUEKNOWN_ID` | unique | primary-key | the source's primary key | — |
| `R_ISSUEKNOWN_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISSUESUMMARY` | not_null | not-null | the source column is NOT NULL | — |
| `RELEASENO` | not_null | not-null | the source column is NOT NULL | — |
| `R_ISSUESTATUS_ID` | relationships → ADEMPIERE__R_ISSUESTATUS."R_ISSUESTATUS_ID" | foreign-key | foreign key RISSUESTATUS_RISSUEKNOWN | — |
| `R_REQUEST_ID` | relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID" | foreign-key | foreign key RREQUEST_RISSUEKNOWN | — |
| `R_ISSUERECOMMENDATION_ID` | relationships → ADEMPIERE__R_ISSUERECOMMENDATION."R_ISSUERECOMMENDATION_ID" | foreign-key | foreign key RISSUERECOMMENDATION_RISSUEKNO | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='R_ISSUEKNOWN') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'R_ISSUEKNOWN') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "R_ISSUEKNOWN_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "R_ISSUEKNOWN_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "ISSUESUMMARY",
    "RELEASENO",
    "SOURCECLASSNAME",
    "SOURCEMETHODNAME",
    "LOGGERNAME",
    "LINENO",
    "DESCRIPTION",
    "ISSUESTATUS",
    "R_ISSUESTATUS_ID",
    "R_REQUEST_ID",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "R_ISSUERECOMMENDATION_ID",
    "R_ISSUEKNOWN_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
