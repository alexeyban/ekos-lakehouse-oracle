---
title: "ADEMPIERE__C_COMMISSIONRUN"
order: 602
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.09c53e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_COMMISSIONRUN

The silver table `silver_ADEMPIERE.C_COMMISSIONRUN` holds the source table `ADEMPIERE.C_COMMISSIONRUN` cleaned and typed for use: 17 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_COMMISSIONRUN](../../../source/data-model/c/c_commissionrun.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_COMMISSIONRUN` |
| Relation | `silver_ADEMPIERE.C_COMMISSIONRUN` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_COMMISSIONRUN.sql` |
| Materialized | table |
| Key | C_COMMISSIONRUN_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_COMMISSIONRUN_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_COMMISSIONRUN.C_COMMISSIONRUN_ID](../../../source/data-model/c/c_commissionrun.md) | `latest."c_commissionrun_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_COMMISSIONRUN.AD_CLIENT_ID](../../../source/data-model/c/c_commissionrun.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_COMMISSIONRUN.AD_ORG_ID](../../../source/data-model/c/c_commissionrun.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_COMMISSIONRUN.ISACTIVE](../../../source/data-model/c/c_commissionrun.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_COMMISSIONRUN.CREATED](../../../source/data-model/c/c_commissionrun.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_COMMISSIONRUN.CREATEDBY](../../../source/data-model/c/c_commissionrun.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_COMMISSIONRUN.UPDATED](../../../source/data-model/c/c_commissionrun.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_COMMISSIONRUN.UPDATEDBY](../../../source/data-model/c/c_commissionrun.md) | `latest."updatedby"` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.C_COMMISSIONRUN.DOCUMENTNO](../../../source/data-model/c/c_commissionrun.md) | `latest."documentno"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_COMMISSIONRUN.DESCRIPTION](../../../source/data-model/c/c_commissionrun.md) | `latest."description"` |
| `C_COMMISSION_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_COMMISSION."C_COMMISSION_ID" | [ADEMPIERE.C_COMMISSIONRUN.C_COMMISSION_ID](../../../source/data-model/c/c_commissionrun.md) | `latest."c_commission_id"` |
| `STARTDATE` | `timestamp(6)` | not_null | [ADEMPIERE.C_COMMISSIONRUN.STARTDATE](../../../source/data-model/c/c_commissionrun.md) | `latest."startdate"` |
| `GRANDTOTAL` | `decimal(38,10)` | not_null | [ADEMPIERE.C_COMMISSIONRUN.GRANDTOTAL](../../../source/data-model/c/c_commissionrun.md) | `latest."grandtotal"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.C_COMMISSIONRUN.PROCESSING](../../../source/data-model/c/c_commissionrun.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.C_COMMISSIONRUN.PROCESSED](../../../source/data-model/c/c_commissionrun.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_COMMISSIONRUN_UU` | `varchar` |  | [ADEMPIERE.C_COMMISSIONRUN.C_COMMISSIONRUN_UU](../../../source/data-model/c/c_commissionrun.md) | `latest."c_commissionrun_uu"` |
| `C_INVOICE_ID` | `bigint` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.C_COMMISSIONRUN.C_INVOICE_ID](../../../source/data-model/c/c_commissionrun.md) | `latest."c_invoice_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_COMMISSIONRUN_ID` | unique | primary-key | the source's primary key |
| `C_COMMISSIONRUN_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `C_COMMISSION_ID` | not_null | not-null | the source column is NOT NULL |
| `C_COMMISSION_ID` | relationships → ADEMPIERE__C_COMMISSION."C_COMMISSION_ID" | foreign-key | foreign key CCOMMISSION_CCOMMISSIONRUN |
| `STARTDATE` | not_null | not-null | the source column is NOT NULL |
| `GRANDTOTAL` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_CCOMMISSIONRUN |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_COMMISSIONRUN') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_COMMISSIONRUN') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_COMMISSIONRUN_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_COMMISSIONRUN_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DOCUMENTNO",
    "DESCRIPTION",
    "C_COMMISSION_ID",
    "STARTDATE",
    "GRANDTOTAL",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "C_COMMISSIONRUN_UU",
    "C_INVOICE_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
