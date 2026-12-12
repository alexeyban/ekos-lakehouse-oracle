---
title: "ADEMPIERE__C_PAYSELECTION"
order: 668
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.024b26
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_PAYSELECTION

The silver table `silver_ADEMPIERE.C_PAYSELECTION` holds the source table `ADEMPIERE.C_PAYSELECTION` cleaned and typed for use: 20 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

Default values for PaySelectionLine

|  |  |
|---|---|
| Source | [ADEMPIERE.C_PAYSELECTION](../../../source/data-model/c/c_payselection.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_PAYSELECTION` |
| Relation | `silver_ADEMPIERE.C_PAYSELECTION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_PAYSELECTION.sql` |
| Materialized | table |
| Key | C_PAYSELECTION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_PAYSELECTION_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_PAYSELECTION.C_PAYSELECTION_ID](../../../source/data-model/c/c_payselection.md) | `bronze."c_payselection_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_PAYSELECTION.AD_CLIENT_ID](../../../source/data-model/c/c_payselection.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_PAYSELECTION.AD_ORG_ID](../../../source/data-model/c/c_payselection.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_PAYSELECTION.ISACTIVE](../../../source/data-model/c/c_payselection.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_PAYSELECTION.CREATED](../../../source/data-model/c/c_payselection.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_PAYSELECTION.CREATEDBY](../../../source/data-model/c/c_payselection.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_PAYSELECTION.UPDATED](../../../source/data-model/c/c_payselection.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_PAYSELECTION.UPDATEDBY](../../../source/data-model/c/c_payselection.md) | `bronze."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_PAYSELECTION.NAME](../../../source/data-model/c/c_payselection.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_PAYSELECTION.DESCRIPTION](../../../source/data-model/c/c_payselection.md) | `bronze."description"` |
| `C_BANKACCOUNT_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | [ADEMPIERE.C_PAYSELECTION.C_BANKACCOUNT_ID](../../../source/data-model/c/c_payselection.md) | `bronze."c_bankaccount_id"` |
| `PAYDATE` | `timestamp(6)` | not_null | [ADEMPIERE.C_PAYSELECTION.PAYDATE](../../../source/data-model/c/c_payselection.md) | `bronze."paydate"` |
| `ISAPPROVED` | `boolean` | not_null | [ADEMPIERE.C_PAYSELECTION.ISAPPROVED](../../../source/data-model/c/c_payselection.md) | `CASE bronze."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `TOTALAMT` | `decimal(38,1)` | not_null | [ADEMPIERE.C_PAYSELECTION.TOTALAMT](../../../source/data-model/c/c_payselection.md) | `bronze."totalamt"` |
| `CREATEFROM` | `varchar` |  | [ADEMPIERE.C_PAYSELECTION.CREATEFROM](../../../source/data-model/c/c_payselection.md) | `bronze."createfrom"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.C_PAYSELECTION.PROCESSING](../../../source/data-model/c/c_payselection.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.C_PAYSELECTION.PROCESSED](../../../source/data-model/c/c_payselection.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_PAYSELECTION_UU` | `varchar` |  | [ADEMPIERE.C_PAYSELECTION.C_PAYSELECTION_UU](../../../source/data-model/c/c_payselection.md) | `bronze."c_payselection_uu"` |
| `ISONEPAYMENTPERINVOICE` | `boolean` |  | [ADEMPIERE.C_PAYSELECTION.ISONEPAYMENTPERINVOICE](../../../source/data-model/c/c_payselection.md) | `CASE bronze."isonepaymentperinvoice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `REVERSEPREPAREPAYMENT` | `varchar` |  | [ADEMPIERE.C_PAYSELECTION.REVERSEPREPAREPAYMENT](../../../source/data-model/c/c_payselection.md) | `bronze."reversepreparepayment"` |

Description is given for 1 of 20 rows only: `C_BANKACCOUNT_ID` (Default Value for Lines).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_PAYSELECTION_ID` | unique | primary-key | the source's primary key |
| `C_PAYSELECTION_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `C_BANKACCOUNT_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BANKACCOUNT_ID` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | foreign-key | foreign key CBANKACCOUNT_CPAYSELECTION |
| `PAYDATE` | not_null | not-null | the source column is NOT NULL |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `TOTALAMT` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_PAYSELECTION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_PAYSELECTION') }}
)

select
    "C_PAYSELECTION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "C_BANKACCOUNT_ID",
    "PAYDATE",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    "TOTALAMT",
    "CREATEFROM",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "C_PAYSELECTION_UU",
    case "ISONEPAYMENTPERINVOICE" when 'Y' then true when 'N' then false end as "ISONEPAYMENTPERINVOICE",
    "REVERSEPREPAREPAYMENT",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
