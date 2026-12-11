---
title: "ADEMPIERE__C_OPPORTUNITY"
order: 651
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.ca3e3e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_OPPORTUNITY

|  |  |
|---|---|
| Source | [ADEMPIERE.C_OPPORTUNITY](../../../source/tables/adempiere.c_opportunity.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_OPPORTUNITY` |
| Relation | `silver_ADEMPIERE.C_OPPORTUNITY` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_OPPORTUNITY.sql` |
| Materialized | table |
| Key | C_OPPORTUNITY_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_OPPORTUNITY_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_OPPORTUNITY.C_OPPORTUNITY_ID](../../../source/tables/adempiere.c_opportunity.md) | `latest."c_opportunity_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_OPPORTUNITY.AD_CLIENT_ID](../../../source/tables/adempiere.c_opportunity.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_OPPORTUNITY.AD_ORG_ID](../../../source/tables/adempiere.c_opportunity.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_OPPORTUNITY.CREATED](../../../source/tables/adempiere.c_opportunity.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_OPPORTUNITY.CREATEDBY](../../../source/tables/adempiere.c_opportunity.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_OPPORTUNITY.DESCRIPTION](../../../source/tables/adempiere.c_opportunity.md) | `latest."description"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_OPPORTUNITY.ISACTIVE](../../../source/tables/adempiere.c_opportunity.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_OPPORTUNITY.UPDATED](../../../source/tables/adempiere.c_opportunity.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_OPPORTUNITY.UPDATEDBY](../../../source/tables/adempiere.c_opportunity.md) | `latest."updatedby"` |
| `DOCUMENTNO` | `varchar` |  | not_null | [ADEMPIERE.C_OPPORTUNITY.DOCUMENTNO](../../../source/tables/adempiere.c_opportunity.md) | `latest."documentno"` |
| `C_BPARTNER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_OPPORTUNITY.C_BPARTNER_ID](../../../source/tables/adempiere.c_opportunity.md) | `latest."c_bpartner_id"` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_OPPORTUNITY.AD_USER_ID](../../../source/tables/adempiere.c_opportunity.md) | `latest."ad_user_id"` |
| `C_CAMPAIGN_ID` | `bigint` |  | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.C_OPPORTUNITY.C_CAMPAIGN_ID](../../../source/tables/adempiere.c_opportunity.md) | `latest."c_campaign_id"` |
| `CLOSEDATE` | `timestamp(6)` |  |  | [ADEMPIERE.C_OPPORTUNITY.CLOSEDATE](../../../source/tables/adempiere.c_opportunity.md) | `latest."closedate"` |
| `EXPECTEDCLOSEDATE` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_OPPORTUNITY.EXPECTEDCLOSEDATE](../../../source/tables/adempiere.c_opportunity.md) | `latest."expectedclosedate"` |
| `SALESREP_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_OPPORTUNITY.SALESREP_ID](../../../source/tables/adempiere.c_opportunity.md) | `latest."salesrep_id"` |
| `OPPORTUNITYAMT` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_OPPORTUNITY.OPPORTUNITYAMT](../../../source/tables/adempiere.c_opportunity.md) | `latest."opportunityamt"` |
| `COMMENTS` | `varchar` |  |  | [ADEMPIERE.C_OPPORTUNITY.COMMENTS](../../../source/tables/adempiere.c_opportunity.md) | `latest."comments"` |
| `C_CURRENCY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_OPPORTUNITY.C_CURRENCY_ID](../../../source/tables/adempiere.c_opportunity.md) | `latest."c_currency_id"` |
| `COST` | `decimal(38,10)` |  |  | [ADEMPIERE.C_OPPORTUNITY.COST](../../../source/tables/adempiere.c_opportunity.md) | `latest."cost"` |
| `C_SALESSTAGE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_SALESSTAGE."C_SALESSTAGE_ID" | [ADEMPIERE.C_OPPORTUNITY.C_SALESSTAGE_ID](../../../source/tables/adempiere.c_opportunity.md) | `latest."c_salesstage_id"` |
| `PROBABILITY` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_OPPORTUNITY.PROBABILITY](../../../source/tables/adempiere.c_opportunity.md) | `latest."probability"` |
| `C_ORDER_ID` | `bigint` |  | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.C_OPPORTUNITY.C_ORDER_ID](../../../source/tables/adempiere.c_opportunity.md) | `latest."c_order_id"` |
| `C_OPPORTUNITY_UU` | `varchar` |  |  | [ADEMPIERE.C_OPPORTUNITY.C_OPPORTUNITY_UU](../../../source/tables/adempiere.c_opportunity.md) | `latest."c_opportunity_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_OPPORTUNITY_ID` | unique | primary-key | the source's primary key | — |
| `C_OPPORTUNITY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_COPPORTUNITY | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_COPPORTUNITY | — |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_COPPORTUNITY | — |
| `EXPECTEDCLOSEDATE` | not_null | not-null | the source column is NOT NULL | — |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key SALESREP_COPPORTUNITY | — |
| `OPPORTUNITYAMT` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_COPPORTUNITY | — |
| `C_SALESSTAGE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_SALESSTAGE_ID` | relationships → ADEMPIERE__C_SALESSTAGE."C_SALESSTAGE_ID" | foreign-key | foreign key CSALESSTAGE_COPPORTUNITY | — |
| `PROBABILITY` | not_null | not-null | the source column is NOT NULL | — |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_COPPORTUNITY | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_OPPORTUNITY') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_OPPORTUNITY') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_OPPORTUNITY_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_OPPORTUNITY_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "UPDATED",
    "UPDATEDBY",
    "DOCUMENTNO",
    "C_BPARTNER_ID",
    "AD_USER_ID",
    "C_CAMPAIGN_ID",
    "CLOSEDATE",
    "EXPECTEDCLOSEDATE",
    "SALESREP_ID",
    "OPPORTUNITYAMT",
    "COMMENTS",
    "C_CURRENCY_ID",
    "COST",
    "C_SALESSTAGE_ID",
    "PROBABILITY",
    "C_ORDER_ID",
    "C_OPPORTUNITY_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
