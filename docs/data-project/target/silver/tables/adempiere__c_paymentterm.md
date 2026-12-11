---
title: "ADEMPIERE__C_PAYMENTTERM"
order: 664
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.f2302a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_PAYMENTTERM

|  |  |
|---|---|
| Source | [ADEMPIERE.C_PAYMENTTERM](../../../source/tables/adempiere.c_paymentterm.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_PAYMENTTERM` |
| Relation | `silver_ADEMPIERE.C_PAYMENTTERM` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_PAYMENTTERM.sql` |
| Materialized | table |
| Key | C_PAYMENTTERM_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_PAYMENTTERM_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_PAYMENTTERM.C_PAYMENTTERM_ID](../../../source/tables/adempiere.c_paymentterm.md) | `latest."c_paymentterm_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_PAYMENTTERM.AD_CLIENT_ID](../../../source/tables/adempiere.c_paymentterm.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_PAYMENTTERM.AD_ORG_ID](../../../source/tables/adempiere.c_paymentterm.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENTTERM.ISACTIVE](../../../source/tables/adempiere.c_paymentterm.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_PAYMENTTERM.CREATED](../../../source/tables/adempiere.c_paymentterm.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_PAYMENTTERM.CREATEDBY](../../../source/tables/adempiere.c_paymentterm.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_PAYMENTTERM.UPDATED](../../../source/tables/adempiere.c_paymentterm.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_PAYMENTTERM.UPDATEDBY](../../../source/tables/adempiere.c_paymentterm.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_PAYMENTTERM.NAME](../../../source/tables/adempiere.c_paymentterm.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTERM.DESCRIPTION](../../../source/tables/adempiere.c_paymentterm.md) | `latest."description"` |
| `DOCUMENTNOTE` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTERM.DOCUMENTNOTE](../../../source/tables/adempiere.c_paymentterm.md) | `latest."documentnote"` |
| `AFTERDELIVERY` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENTTERM.AFTERDELIVERY](../../../source/tables/adempiere.c_paymentterm.md) | `CASE latest."afterdelivery" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDUEFIXED` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENTTERM.ISDUEFIXED](../../../source/tables/adempiere.c_paymentterm.md) | `CASE latest."isduefixed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NETDAYS` | `bigint` |  | not_null | [ADEMPIERE.C_PAYMENTTERM.NETDAYS](../../../source/tables/adempiere.c_paymentterm.md) | `latest."netdays"` |
| `GRACEDAYS` | `bigint` |  | not_null | [ADEMPIERE.C_PAYMENTTERM.GRACEDAYS](../../../source/tables/adempiere.c_paymentterm.md) | `latest."gracedays"` |
| `FIXMONTHCUTOFF` | `bigint` |  |  | [ADEMPIERE.C_PAYMENTTERM.FIXMONTHCUTOFF](../../../source/tables/adempiere.c_paymentterm.md) | `latest."fixmonthcutoff"` |
| `FIXMONTHDAY` | `bigint` |  |  | [ADEMPIERE.C_PAYMENTTERM.FIXMONTHDAY](../../../source/tables/adempiere.c_paymentterm.md) | `latest."fixmonthday"` |
| `FIXMONTHOFFSET` | `bigint` |  |  | [ADEMPIERE.C_PAYMENTTERM.FIXMONTHOFFSET](../../../source/tables/adempiere.c_paymentterm.md) | `latest."fixmonthoffset"` |
| `DISCOUNTDAYS` | `bigint` |  | not_null | [ADEMPIERE.C_PAYMENTTERM.DISCOUNTDAYS](../../../source/tables/adempiere.c_paymentterm.md) | `latest."discountdays"` |
| `DISCOUNT` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_PAYMENTTERM.DISCOUNT](../../../source/tables/adempiere.c_paymentterm.md) | `latest."discount"` |
| `DISCOUNTDAYS2` | `bigint` |  | not_null | [ADEMPIERE.C_PAYMENTTERM.DISCOUNTDAYS2](../../../source/tables/adempiere.c_paymentterm.md) | `latest."discountdays2"` |
| `DISCOUNT2` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_PAYMENTTERM.DISCOUNT2](../../../source/tables/adempiere.c_paymentterm.md) | `latest."discount2"` |
| `ISNEXTBUSINESSDAY` | `boolean` |  |  | [ADEMPIERE.C_PAYMENTTERM.ISNEXTBUSINESSDAY](../../../source/tables/adempiere.c_paymentterm.md) | `CASE latest."isnextbusinessday" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDEFAULT` | `boolean` |  |  | [ADEMPIERE.C_PAYMENTTERM.ISDEFAULT](../../../source/tables/adempiere.c_paymentterm.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `VALUE` | `varchar` |  | not_null | [ADEMPIERE.C_PAYMENTTERM.VALUE](../../../source/tables/adempiere.c_paymentterm.md) | `latest."value"` |
| `NETDAY` | `varchar` |  | accepted_values ['1', '2', '3', '4', '5', '6', '7'] | [ADEMPIERE.C_PAYMENTTERM.NETDAY](../../../source/tables/adempiere.c_paymentterm.md) | `latest."netday"` |
| `ISVALID` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENTTERM.ISVALID](../../../source/tables/adempiere.c_paymentterm.md) | `CASE latest."isvalid" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.C_PAYMENTTERM.PROCESSING](../../../source/tables/adempiere.c_paymentterm.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PAYMENTTERMUSAGE` | `varchar` |  | not_null, accepted_values ['B', 'P', 'S'] | [ADEMPIERE.C_PAYMENTTERM.PAYMENTTERMUSAGE](../../../source/tables/adempiere.c_paymentterm.md) | `latest."paymenttermusage"` |
| `C_PAYMENTTERM_UU` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTTERM.C_PAYMENTTERM_UU](../../../source/tables/adempiere.c_paymentterm.md) | `latest."c_paymentterm_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_PAYMENTTERM_ID` | unique | primary-key | the source's primary key | — |
| `C_PAYMENTTERM_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `AFTERDELIVERY` | not_null | not-null | the source column is NOT NULL | — |
| `ISDUEFIXED` | not_null | not-null | the source column is NOT NULL | — |
| `NETDAYS` | not_null | not-null | the source column is NOT NULL | — |
| `GRACEDAYS` | not_null | not-null | the source column is NOT NULL | — |
| `DISCOUNTDAYS` | not_null | not-null | the source column is NOT NULL | — |
| `DISCOUNT` | not_null | not-null | the source column is NOT NULL | — |
| `DISCOUNTDAYS2` | not_null | not-null | the source column is NOT NULL | — |
| `DISCOUNT2` | not_null | not-null | the source column is NOT NULL | — |
| `VALUE` | not_null | not-null | the source column is NOT NULL | — |
| `NETDAY` | accepted_values ['1', '2', '3', '4', '5', '6', '7'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISVALID` | not_null | not-null | the source column is NOT NULL | — |
| `PAYMENTTERMUSAGE` | not_null | not-null | the source column is NOT NULL | — |
| `PAYMENTTERMUSAGE` | accepted_values ['B', 'P', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_PAYMENTTERM') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_PAYMENTTERM') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_PAYMENTTERM_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_PAYMENTTERM_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "DOCUMENTNOTE",
    case "AFTERDELIVERY" when 'Y' then true when 'N' then false end as "AFTERDELIVERY",
    case "ISDUEFIXED" when 'Y' then true when 'N' then false end as "ISDUEFIXED",
    "NETDAYS",
    "GRACEDAYS",
    "FIXMONTHCUTOFF",
    "FIXMONTHDAY",
    "FIXMONTHOFFSET",
    "DISCOUNTDAYS",
    "DISCOUNT",
    "DISCOUNTDAYS2",
    "DISCOUNT2",
    case "ISNEXTBUSINESSDAY" when 'Y' then true when 'N' then false end as "ISNEXTBUSINESSDAY",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "VALUE",
    "NETDAY",
    case "ISVALID" when 'Y' then true when 'N' then false end as "ISVALID",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "PAYMENTTERMUSAGE",
    "C_PAYMENTTERM_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
