---
title: "ADEMPIERE__W_STORE"
order: 1047
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.7c08b0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__W_STORE

|  |  |
|---|---|
| Source | [ADEMPIERE.W_STORE](../../../source/tables/adempiere.w_store.md) |
| Bronze | `bronze_idem_ADEMPIERE.W_STORE` |
| Relation | `silver_ADEMPIERE.W_STORE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__W_STORE.sql` |
| Materialized | table |
| Key | W_STORE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `W_STORE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.W_STORE.W_STORE_ID](../../../source/tables/adempiere.w_store.md) | `latest."w_store_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.W_STORE.AD_CLIENT_ID](../../../source/tables/adempiere.w_store.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.W_STORE.AD_ORG_ID](../../../source/tables/adempiere.w_store.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.W_STORE.ISACTIVE](../../../source/tables/adempiere.w_store.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.W_STORE.CREATED](../../../source/tables/adempiere.w_store.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.W_STORE.CREATEDBY](../../../source/tables/adempiere.w_store.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.W_STORE.UPDATED](../../../source/tables/adempiere.w_store.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.W_STORE.UPDATEDBY](../../../source/tables/adempiere.w_store.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.W_STORE.NAME](../../../source/tables/adempiere.w_store.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.W_STORE.DESCRIPTION](../../../source/tables/adempiere.w_store.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.W_STORE.HELP](../../../source/tables/adempiere.w_store.md) | `latest."help"` |
| `WSTOREEMAIL` | `varchar` |  |  | [ADEMPIERE.W_STORE.WSTOREEMAIL](../../../source/tables/adempiere.w_store.md) | `latest."wstoreemail"` |
| `WSTOREUSER` | `varchar` |  |  | [ADEMPIERE.W_STORE.WSTOREUSER](../../../source/tables/adempiere.w_store.md) | `latest."wstoreuser"` |
| `WSTOREUSERPW` | `varchar` |  |  | [ADEMPIERE.W_STORE.WSTOREUSERPW](../../../source/tables/adempiere.w_store.md) | `latest."wstoreuserpw"` |
| `WEBINFO` | `varchar` |  |  | [ADEMPIERE.W_STORE.WEBINFO](../../../source/tables/adempiere.w_store.md) | `latest."webinfo"` |
| `WEBPARAM1` | `varchar` |  |  | [ADEMPIERE.W_STORE.WEBPARAM1](../../../source/tables/adempiere.w_store.md) | `latest."webparam1"` |
| `WEBPARAM2` | `varchar` |  |  | [ADEMPIERE.W_STORE.WEBPARAM2](../../../source/tables/adempiere.w_store.md) | `latest."webparam2"` |
| `WEBPARAM3` | `varchar` |  |  | [ADEMPIERE.W_STORE.WEBPARAM3](../../../source/tables/adempiere.w_store.md) | `latest."webparam3"` |
| `WEBPARAM4` | `varchar` |  |  | [ADEMPIERE.W_STORE.WEBPARAM4](../../../source/tables/adempiere.w_store.md) | `latest."webparam4"` |
| `WEBPARAM5` | `varchar` |  |  | [ADEMPIERE.W_STORE.WEBPARAM5](../../../source/tables/adempiere.w_store.md) | `latest."webparam5"` |
| `WEBPARAM6` | `varchar` |  |  | [ADEMPIERE.W_STORE.WEBPARAM6](../../../source/tables/adempiere.w_store.md) | `latest."webparam6"` |
| `ISMENUASSETS` | `boolean` |  | not_null | [ADEMPIERE.W_STORE.ISMENUASSETS](../../../source/tables/adempiere.w_store.md) | `CASE latest."ismenuassets" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISMENUORDERS` | `boolean` |  | not_null | [ADEMPIERE.W_STORE.ISMENUORDERS](../../../source/tables/adempiere.w_store.md) | `CASE latest."ismenuorders" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISMENUINVOICES` | `boolean` |  | not_null | [ADEMPIERE.W_STORE.ISMENUINVOICES](../../../source/tables/adempiere.w_store.md) | `CASE latest."ismenuinvoices" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISMENUSHIPMENTS` | `varchar` |  | not_null | [ADEMPIERE.W_STORE.ISMENUSHIPMENTS](../../../source/tables/adempiere.w_store.md) | `latest."ismenushipments"` |
| `ISMENUPAYMENTS` | `varchar` |  | not_null | [ADEMPIERE.W_STORE.ISMENUPAYMENTS](../../../source/tables/adempiere.w_store.md) | `latest."ismenupayments"` |
| `ISMENURFQS` | `boolean` |  | not_null | [ADEMPIERE.W_STORE.ISMENURFQS](../../../source/tables/adempiere.w_store.md) | `CASE latest."ismenurfqs" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISMENUREQUESTS` | `boolean` |  | not_null | [ADEMPIERE.W_STORE.ISMENUREQUESTS](../../../source/tables/adempiere.w_store.md) | `CASE latest."ismenurequests" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISMENUINTERESTS` | `boolean` |  | not_null | [ADEMPIERE.W_STORE.ISMENUINTERESTS](../../../source/tables/adempiere.w_store.md) | `CASE latest."ismenuinterests" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISMENUREGISTRATIONS` | `boolean` |  | not_null | [ADEMPIERE.W_STORE.ISMENUREGISTRATIONS](../../../source/tables/adempiere.w_store.md) | `CASE latest."ismenuregistrations" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISMENUCONTACT` | `boolean` |  | not_null | [ADEMPIERE.W_STORE.ISMENUCONTACT](../../../source/tables/adempiere.w_store.md) | `CASE latest."ismenucontact" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `EMAILHEADER` | `varchar` |  |  | [ADEMPIERE.W_STORE.EMAILHEADER](../../../source/tables/adempiere.w_store.md) | `latest."emailheader"` |
| `EMAILFOOTER` | `varchar` |  |  | [ADEMPIERE.W_STORE.EMAILFOOTER](../../../source/tables/adempiere.w_store.md) | `latest."emailfooter"` |
| `SALESREP_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.W_STORE.SALESREP_ID](../../../source/tables/adempiere.w_store.md) | `latest."salesrep_id"` |
| `M_WAREHOUSE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.W_STORE.M_WAREHOUSE_ID](../../../source/tables/adempiere.w_store.md) | `latest."m_warehouse_id"` |
| `M_PRICELIST_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | [ADEMPIERE.W_STORE.M_PRICELIST_ID](../../../source/tables/adempiere.w_store.md) | `latest."m_pricelist_id"` |
| `WEBCONTEXT` | `varchar` |  | not_null | [ADEMPIERE.W_STORE.WEBCONTEXT](../../../source/tables/adempiere.w_store.md) | `latest."webcontext"` |
| `WEBORDEREMAIL` | `varchar` |  |  | [ADEMPIERE.W_STORE.WEBORDEREMAIL](../../../source/tables/adempiere.w_store.md) | `latest."weborderemail"` |
| `C_PAYMENTTERM_ID` | `bigint` |  | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID" | [ADEMPIERE.W_STORE.C_PAYMENTTERM_ID](../../../source/tables/adempiere.w_store.md) | `latest."c_paymentterm_id"` |
| `ISDEFAULT` | `varchar` |  | not_null | [ADEMPIERE.W_STORE.ISDEFAULT](../../../source/tables/adempiere.w_store.md) | `latest."isdefault"` |
| `URL` | `varchar` |  | not_null | [ADEMPIERE.W_STORE.URL](../../../source/tables/adempiere.w_store.md) | `latest."url"` |
| `STYLESHEET` | `varchar` |  |  | [ADEMPIERE.W_STORE.STYLESHEET](../../../source/tables/adempiere.w_store.md) | `latest."stylesheet"` |
| `W_STORE_UU` | `varchar` |  |  | [ADEMPIERE.W_STORE.W_STORE_UU](../../../source/tables/adempiere.w_store.md) | `latest."w_store_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `W_STORE_ID` | unique | primary-key | the source's primary key | — |
| `W_STORE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_WSTORE | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISMENUASSETS` | not_null | not-null | the source column is NOT NULL | — |
| `ISMENUORDERS` | not_null | not-null | the source column is NOT NULL | — |
| `ISMENUINVOICES` | not_null | not-null | the source column is NOT NULL | — |
| `ISMENUSHIPMENTS` | not_null | not-null | the source column is NOT NULL | — |
| `ISMENUPAYMENTS` | not_null | not-null | the source column is NOT NULL | — |
| `ISMENURFQS` | not_null | not-null | the source column is NOT NULL | — |
| `ISMENUREQUESTS` | not_null | not-null | the source column is NOT NULL | — |
| `ISMENUINTERESTS` | not_null | not-null | the source column is NOT NULL | — |
| `ISMENUREGISTRATIONS` | not_null | not-null | the source column is NOT NULL | — |
| `ISMENUCONTACT` | not_null | not-null | the source column is NOT NULL | — |
| `SALESREP_ID` | not_null | not-null | the source column is NOT NULL | — |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key SALESREP_WSTORE | — |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_WSTORE | — |
| `M_PRICELIST_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRICELIST_ID` | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | foreign-key | foreign key MPRICELIST_WSTORE | — |
| `WEBCONTEXT` | not_null | not-null | the source column is NOT NULL | — |
| `C_PAYMENTTERM_ID` | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID" | foreign-key | foreign key CPAYMENTTERM_WSTORE | — |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL | — |
| `URL` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='W_STORE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'W_STORE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "W_STORE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "W_STORE_ID",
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
    "WSTOREEMAIL",
    "WSTOREUSER",
    "WSTOREUSERPW",
    "WEBINFO",
    "WEBPARAM1",
    "WEBPARAM2",
    "WEBPARAM3",
    "WEBPARAM4",
    "WEBPARAM5",
    "WEBPARAM6",
    case "ISMENUASSETS" when 'Y' then true when 'N' then false end as "ISMENUASSETS",
    case "ISMENUORDERS" when 'Y' then true when 'N' then false end as "ISMENUORDERS",
    case "ISMENUINVOICES" when 'Y' then true when 'N' then false end as "ISMENUINVOICES",
    "ISMENUSHIPMENTS",
    "ISMENUPAYMENTS",
    case "ISMENURFQS" when 'Y' then true when 'N' then false end as "ISMENURFQS",
    case "ISMENUREQUESTS" when 'Y' then true when 'N' then false end as "ISMENUREQUESTS",
    case "ISMENUINTERESTS" when 'Y' then true when 'N' then false end as "ISMENUINTERESTS",
    case "ISMENUREGISTRATIONS" when 'Y' then true when 'N' then false end as "ISMENUREGISTRATIONS",
    case "ISMENUCONTACT" when 'Y' then true when 'N' then false end as "ISMENUCONTACT",
    "EMAILHEADER",
    "EMAILFOOTER",
    "SALESREP_ID",
    "M_WAREHOUSE_ID",
    "M_PRICELIST_ID",
    "WEBCONTEXT",
    "WEBORDEREMAIL",
    "C_PAYMENTTERM_ID",
    "ISDEFAULT",
    "URL",
    "STYLESHEET",
    "W_STORE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
