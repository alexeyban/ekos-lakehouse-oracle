---
title: "ADEMPIERE__C_RFQ"
order: 697
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.68eac3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_RFQ

|  |  |
|---|---|
| Source | [ADEMPIERE.C_RFQ](../../../source/tables/adempiere.c_rfq.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_RFQ` |
| Relation | `silver_ADEMPIERE.C_RFQ` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_RFQ.sql` |
| Materialized | table |
| Key | C_RFQ_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_RFQ_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_RFQ.C_RFQ_ID](../../../source/tables/adempiere.c_rfq.md) | `latest."c_rfq_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_RFQ.AD_CLIENT_ID](../../../source/tables/adempiere.c_rfq.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_RFQ.AD_ORG_ID](../../../source/tables/adempiere.c_rfq.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_RFQ.ISACTIVE](../../../source/tables/adempiere.c_rfq.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_RFQ.CREATED](../../../source/tables/adempiere.c_rfq.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_RFQ.CREATEDBY](../../../source/tables/adempiere.c_rfq.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_RFQ.UPDATED](../../../source/tables/adempiere.c_rfq.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_RFQ.UPDATEDBY](../../../source/tables/adempiere.c_rfq.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_RFQ.NAME](../../../source/tables/adempiere.c_rfq.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_RFQ.DESCRIPTION](../../../source/tables/adempiere.c_rfq.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.C_RFQ.HELP](../../../source/tables/adempiere.c_rfq.md) | `latest."help"` |
| `C_RFQ_TOPIC_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_RFQ_TOPIC."C_RFQ_TOPIC_ID" | [ADEMPIERE.C_RFQ.C_RFQ_TOPIC_ID](../../../source/tables/adempiere.c_rfq.md) | `latest."c_rfq_topic_id"` |
| `C_CURRENCY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_RFQ.C_CURRENCY_ID](../../../source/tables/adempiere.c_rfq.md) | `latest."c_currency_id"` |
| `DATERESPONSE` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_RFQ.DATERESPONSE](../../../source/tables/adempiere.c_rfq.md) | `latest."dateresponse"` |
| `ISRFQRESPONSEACCEPTED` | `boolean` |  | not_null | [ADEMPIERE.C_RFQ.ISRFQRESPONSEACCEPTED](../../../source/tables/adempiere.c_rfq.md) | `CASE latest."isrfqresponseaccepted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DATEWORKSTART` | `timestamp(6)` |  |  | [ADEMPIERE.C_RFQ.DATEWORKSTART](../../../source/tables/adempiere.c_rfq.md) | `latest."dateworkstart"` |
| `DELIVERYDAYS` | `bigint` |  |  | [ADEMPIERE.C_RFQ.DELIVERYDAYS](../../../source/tables/adempiere.c_rfq.md) | `latest."deliverydays"` |
| `DATEWORKCOMPLETE` | `timestamp(6)` |  |  | [ADEMPIERE.C_RFQ.DATEWORKCOMPLETE](../../../source/tables/adempiere.c_rfq.md) | `latest."dateworkcomplete"` |
| `QUOTETYPE` | `varchar` |  | not_null, accepted_values ['A', 'S', 'T'] | [ADEMPIERE.C_RFQ.QUOTETYPE](../../../source/tables/adempiere.c_rfq.md) | `latest."quotetype"` |
| `ISQUOTETOTALAMT` | `boolean` |  | not_null | [ADEMPIERE.C_RFQ.ISQUOTETOTALAMT](../../../source/tables/adempiere.c_rfq.md) | `CASE latest."isquotetotalamt" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISQUOTEALLQTY` | `boolean` |  | not_null | [ADEMPIERE.C_RFQ.ISQUOTEALLQTY](../../../source/tables/adempiere.c_rfq.md) | `CASE latest."isquoteallqty" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSELFSERVICE` | `boolean` | Was entered and/or can be edited by user via Self Service | not_null | [ADEMPIERE.C_RFQ.ISSELFSERVICE](../../../source/tables/adempiere.c_rfq.md) | `CASE latest."isselfservice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINVITEDVENDORSONLY` | `boolean` |  | not_null | [ADEMPIERE.C_RFQ.ISINVITEDVENDORSONLY](../../../source/tables/adempiere.c_rfq.md) | `CASE latest."isinvitedvendorsonly" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_RFQ.C_BPARTNER_ID](../../../source/tables/adempiere.c_rfq.md) | `latest."c_bpartner_id"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.C_RFQ.C_BPARTNER_LOCATION_ID](../../../source/tables/adempiere.c_rfq.md) | `latest."c_bpartner_location_id"` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_RFQ.AD_USER_ID](../../../source/tables/adempiere.c_rfq.md) | `latest."ad_user_id"` |
| `SALESREP_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_RFQ.SALESREP_ID](../../../source/tables/adempiere.c_rfq.md) | `latest."salesrep_id"` |
| `MARGIN` | `decimal(38,0)` |  |  | [ADEMPIERE.C_RFQ.MARGIN](../../../source/tables/adempiere.c_rfq.md) | `latest."margin"` |
| `CREATESO` | `varchar` |  |  | [ADEMPIERE.C_RFQ.CREATESO](../../../source/tables/adempiere.c_rfq.md) | `latest."createso"` |
| `CREATEPO` | `varchar` |  |  | [ADEMPIERE.C_RFQ.CREATEPO](../../../source/tables/adempiere.c_rfq.md) | `latest."createpo"` |
| `PUBLISHRFQ` | `varchar` |  |  | [ADEMPIERE.C_RFQ.PUBLISHRFQ](../../../source/tables/adempiere.c_rfq.md) | `latest."publishrfq"` |
| `C_ORDER_ID` | `bigint` |  | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.C_RFQ.C_ORDER_ID](../../../source/tables/adempiere.c_rfq.md) | `latest."c_order_id"` |
| `COPYLINES` | `varchar` |  |  | [ADEMPIERE.C_RFQ.COPYLINES](../../../source/tables/adempiere.c_rfq.md) | `latest."copylines"` |
| `RANKRFQ` | `varchar` |  |  | [ADEMPIERE.C_RFQ.RANKRFQ](../../../source/tables/adempiere.c_rfq.md) | `latest."rankrfq"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.C_RFQ.PROCESSING](../../../source/tables/adempiere.c_rfq.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.C_RFQ.PROCESSED](../../../source/tables/adempiere.c_rfq.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCUMENTNO` | `varchar` |  | not_null | [ADEMPIERE.C_RFQ.DOCUMENTNO](../../../source/tables/adempiere.c_rfq.md) | `latest."documentno"` |
| `C_RFQ_UU` | `varchar` |  |  | [ADEMPIERE.C_RFQ.C_RFQ_UU](../../../source/tables/adempiere.c_rfq.md) | `latest."c_rfq_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_RFQ_ID` | unique | primary-key | the source's primary key | — |
| `C_RFQ_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `C_RFQ_TOPIC_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_RFQ_TOPIC_ID` | relationships → ADEMPIERE__C_RFQ_TOPIC."C_RFQ_TOPIC_ID" | foreign-key | foreign key CRFQTOPIC_CRFQ | — |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CRFQ | — |
| `DATERESPONSE` | not_null | not-null | the source column is NOT NULL | — |
| `ISRFQRESPONSEACCEPTED` | not_null | not-null | the source column is NOT NULL | — |
| `QUOTETYPE` | not_null | not-null | the source column is NOT NULL | — |
| `QUOTETYPE` | accepted_values ['A', 'S', 'T'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISQUOTETOTALAMT` | not_null | not-null | the source column is NOT NULL | — |
| `ISQUOTEALLQTY` | not_null | not-null | the source column is NOT NULL | — |
| `ISSELFSERVICE` | not_null | not-null | the source column is NOT NULL | — |
| `ISINVITEDVENDORSONLY` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CRFQ | — |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPLOCATION_CRFQ | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_CRFQ | — |
| `SALESREP_ID` | not_null | not-null | the source column is NOT NULL | — |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSERSALESREP_CRFQ | — |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_CRFQ | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_RFQ') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_RFQ') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_RFQ_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_RFQ_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "C_RFQ_TOPIC_ID",
    "C_CURRENCY_ID",
    "DATERESPONSE",
    case "ISRFQRESPONSEACCEPTED" when 'Y' then true when 'N' then false end as "ISRFQRESPONSEACCEPTED",
    "DATEWORKSTART",
    "DELIVERYDAYS",
    "DATEWORKCOMPLETE",
    "QUOTETYPE",
    case "ISQUOTETOTALAMT" when 'Y' then true when 'N' then false end as "ISQUOTETOTALAMT",
    case "ISQUOTEALLQTY" when 'Y' then true when 'N' then false end as "ISQUOTEALLQTY",
    case "ISSELFSERVICE" when 'Y' then true when 'N' then false end as "ISSELFSERVICE",
    case "ISINVITEDVENDORSONLY" when 'Y' then true when 'N' then false end as "ISINVITEDVENDORSONLY",
    "C_BPARTNER_ID",
    "C_BPARTNER_LOCATION_ID",
    "AD_USER_ID",
    "SALESREP_ID",
    "MARGIN",
    "CREATESO",
    "CREATEPO",
    "PUBLISHRFQ",
    "C_ORDER_ID",
    "COPYLINES",
    "RANKRFQ",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "DOCUMENTNO",
    "C_RFQ_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
