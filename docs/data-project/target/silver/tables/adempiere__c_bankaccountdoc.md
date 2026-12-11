---
title: "ADEMPIERE__C_BANKACCOUNTDOC"
order: 561
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.547948
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_BANKACCOUNTDOC

|  |  |
|---|---|
| Source | [ADEMPIERE.C_BANKACCOUNTDOC](../../../source/tables/adempiere.c_bankaccountdoc.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_BANKACCOUNTDOC` |
| Relation | `silver_ADEMPIERE.C_BANKACCOUNTDOC` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_BANKACCOUNTDOC.sql` |
| Materialized | table |
| Key | C_BANKACCOUNTDOC_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_BANKACCOUNTDOC_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_BANKACCOUNTDOC.C_BANKACCOUNTDOC_ID](../../../source/tables/adempiere.c_bankaccountdoc.md) | `bronze."c_bankaccountdoc_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_BANKACCOUNTDOC.AD_CLIENT_ID](../../../source/tables/adempiere.c_bankaccountdoc.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_BANKACCOUNTDOC.AD_ORG_ID](../../../source/tables/adempiere.c_bankaccountdoc.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_BANKACCOUNTDOC.ISACTIVE](../../../source/tables/adempiere.c_bankaccountdoc.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BANKACCOUNTDOC.CREATED](../../../source/tables/adempiere.c_bankaccountdoc.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BANKACCOUNTDOC.CREATEDBY](../../../source/tables/adempiere.c_bankaccountdoc.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_BANKACCOUNTDOC.UPDATED](../../../source/tables/adempiere.c_bankaccountdoc.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_BANKACCOUNTDOC.UPDATEDBY](../../../source/tables/adempiere.c_bankaccountdoc.md) | `bronze."updatedby"` |
| `C_BANKACCOUNT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | [ADEMPIERE.C_BANKACCOUNTDOC.C_BANKACCOUNT_ID](../../../source/tables/adempiere.c_bankaccountdoc.md) | `bronze."c_bankaccount_id"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_BANKACCOUNTDOC.NAME](../../../source/tables/adempiere.c_bankaccountdoc.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_BANKACCOUNTDOC.DESCRIPTION](../../../source/tables/adempiere.c_bankaccountdoc.md) | `bronze."description"` |
| `PAYMENTRULE` | `varchar` |  | not_null, accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T'] | [ADEMPIERE.C_BANKACCOUNTDOC.PAYMENTRULE](../../../source/tables/adempiere.c_bankaccountdoc.md) | `bronze."paymentrule"` |
| `CURRENTNEXT` | `bigint` |  | not_null | [ADEMPIERE.C_BANKACCOUNTDOC.CURRENTNEXT](../../../source/tables/adempiere.c_bankaccountdoc.md) | `bronze."currentnext"` |
| `CHECK_PRINTFORMAT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.C_BANKACCOUNTDOC.CHECK_PRINTFORMAT_ID](../../../source/tables/adempiere.c_bankaccountdoc.md) | `bronze."check_printformat_id"` |
| `C_BANKACCOUNTDOC_UU` | `varchar` |  |  | [ADEMPIERE.C_BANKACCOUNTDOC.C_BANKACCOUNTDOC_UU](../../../source/tables/adempiere.c_bankaccountdoc.md) | `bronze."c_bankaccountdoc_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_BANKACCOUNTDOC_ID` | unique | primary-key | the source's primary key | — |
| `C_BANKACCOUNTDOC_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_BANKACCOUNT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BANKACCOUNT_ID` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | foreign-key | foreign key CBANKACCOUNT_CBADOC | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `PAYMENTRULE` | not_null | not-null | the source column is NOT NULL | — |
| `PAYMENTRULE` | accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `CURRENTNEXT` | not_null | not-null | the source column is NOT NULL | — |
| `CHECK_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key ADPRINTFORMAT_CBANKACCOUNTDOC | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_BANKACCOUNTDOC') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_BANKACCOUNTDOC') }}
)

select
    "C_BANKACCOUNTDOC_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_BANKACCOUNT_ID",
    "NAME",
    "DESCRIPTION",
    "PAYMENTRULE",
    "CURRENTNEXT",
    "CHECK_PRINTFORMAT_ID",
    "C_BANKACCOUNTDOC_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
