---
title: "ADEMPIERE__C_INVOICEBATCH"
order: 636
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.0075a9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_INVOICEBATCH

The silver table `silver_ADEMPIERE.C_INVOICEBATCH` holds the source table `ADEMPIERE.C_INVOICEBATCH` cleaned and typed for use: 20 column(s) checked by 20 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_INVOICEBATCH](../../../source/data-model/c/c_invoicebatch.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_INVOICEBATCH` |
| Relation | `silver_ADEMPIERE.C_INVOICEBATCH` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_INVOICEBATCH.sql` |
| Materialized | table |
| Key | C_INVOICEBATCH_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_INVOICEBATCH_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_INVOICEBATCH.C_INVOICEBATCH_ID](../../../source/data-model/c/c_invoicebatch.md) | `bronze."c_invoicebatch_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_INVOICEBATCH.AD_CLIENT_ID](../../../source/data-model/c/c_invoicebatch.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_INVOICEBATCH.AD_ORG_ID](../../../source/data-model/c/c_invoicebatch.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_INVOICEBATCH.ISACTIVE](../../../source/data-model/c/c_invoicebatch.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_INVOICEBATCH.CREATED](../../../source/data-model/c/c_invoicebatch.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_INVOICEBATCH.CREATEDBY](../../../source/data-model/c/c_invoicebatch.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_INVOICEBATCH.UPDATED](../../../source/data-model/c/c_invoicebatch.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_INVOICEBATCH.UPDATEDBY](../../../source/data-model/c/c_invoicebatch.md) | `bronze."updatedby"` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.C_INVOICEBATCH.DOCUMENTNO](../../../source/data-model/c/c_invoicebatch.md) | `bronze."documentno"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_INVOICEBATCH.DESCRIPTION](../../../source/data-model/c/c_invoicebatch.md) | `bronze."description"` |
| `DATEDOC` | `timestamp(6)` | not_null | [ADEMPIERE.C_INVOICEBATCH.DATEDOC](../../../source/data-model/c/c_invoicebatch.md) | `bronze."datedoc"` |
| `ISSOTRX` | `boolean` | not_null | [ADEMPIERE.C_INVOICEBATCH.ISSOTRX](../../../source/data-model/c/c_invoicebatch.md) | `CASE bronze."issotrx" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SALESREP_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_INVOICEBATCH.SALESREP_ID](../../../source/data-model/c/c_invoicebatch.md) | `bronze."salesrep_id"` |
| `C_CURRENCY_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_INVOICEBATCH.C_CURRENCY_ID](../../../source/data-model/c/c_invoicebatch.md) | `bronze."c_currency_id"` |
| `C_CONVERSIONTYPE_ID` | `bigint` | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | [ADEMPIERE.C_INVOICEBATCH.C_CONVERSIONTYPE_ID](../../../source/data-model/c/c_invoicebatch.md) | `bronze."c_conversiontype_id"` |
| `CONTROLAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_INVOICEBATCH.CONTROLAMT](../../../source/data-model/c/c_invoicebatch.md) | `bronze."controlamt"` |
| `DOCUMENTAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_INVOICEBATCH.DOCUMENTAMT](../../../source/data-model/c/c_invoicebatch.md) | `bronze."documentamt"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.C_INVOICEBATCH.PROCESSING](../../../source/data-model/c/c_invoicebatch.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.C_INVOICEBATCH.PROCESSED](../../../source/data-model/c/c_invoicebatch.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_INVOICEBATCH_UU` | `varchar` |  | [ADEMPIERE.C_INVOICEBATCH.C_INVOICEBATCH_UU](../../../source/data-model/c/c_invoicebatch.md) | `bronze."c_invoicebatch_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_INVOICEBATCH_ID` | unique | primary-key | the source's primary key |
| `C_INVOICEBATCH_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `DATEDOC` | not_null | not-null | the source column is NOT NULL |
| `ISSOTRX` | not_null | not-null | the source column is NOT NULL |
| `SALESREP_ID` | not_null | not-null | the source column is NOT NULL |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_CINVOICEBATCH |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CINVOICEBATCH |
| `C_CONVERSIONTYPE_ID` | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | foreign-key | foreign key CCONVENTIONTYPE_CINVOICEBATCH |
| `CONTROLAMT` | not_null | not-null | the source column is NOT NULL |
| `DOCUMENTAMT` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_INVOICEBATCH') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_INVOICEBATCH') }}
)

select
    "C_INVOICEBATCH_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DOCUMENTNO",
    "DESCRIPTION",
    "DATEDOC",
    case "ISSOTRX" when 'Y' then true when 'N' then false end as "ISSOTRX",
    "SALESREP_ID",
    "C_CURRENCY_ID",
    "C_CONVERSIONTYPE_ID",
    "CONTROLAMT",
    "DOCUMENTAMT",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "C_INVOICEBATCH_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
