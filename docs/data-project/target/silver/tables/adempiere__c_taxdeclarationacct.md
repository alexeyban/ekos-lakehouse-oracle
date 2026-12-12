---
title: "ADEMPIERE__C_TAXDECLARATIONACCT"
order: 722
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.85b5f2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_TAXDECLARATIONACCT

The silver table `silver_ADEMPIERE.C_TAXDECLARATIONACCT` holds the source table `ADEMPIERE.C_TAXDECLARATIONACCT` cleaned and typed for use: 14 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_TAXDECLARATIONACCT](../../../source/data-model/c/c_taxdeclarationacct.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_TAXDECLARATIONACCT` |
| Relation | `silver_ADEMPIERE.C_TAXDECLARATIONACCT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_TAXDECLARATIONACCT.sql` |
| Materialized | table |
| Key | C_TAXDECLARATIONACCT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_TAXDECLARATIONACCT_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_TAXDECLARATIONACCT.C_TAXDECLARATIONACCT_ID](../../../source/data-model/c/c_taxdeclarationacct.md) | `latest."c_taxdeclarationacct_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_TAXDECLARATIONACCT.AD_CLIENT_ID](../../../source/data-model/c/c_taxdeclarationacct.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_TAXDECLARATIONACCT.AD_ORG_ID](../../../source/data-model/c/c_taxdeclarationacct.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_TAXDECLARATIONACCT.ISACTIVE](../../../source/data-model/c/c_taxdeclarationacct.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_TAXDECLARATIONACCT.CREATED](../../../source/data-model/c/c_taxdeclarationacct.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_TAXDECLARATIONACCT.CREATEDBY](../../../source/data-model/c/c_taxdeclarationacct.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_TAXDECLARATIONACCT.UPDATED](../../../source/data-model/c/c_taxdeclarationacct.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_TAXDECLARATIONACCT.UPDATEDBY](../../../source/data-model/c/c_taxdeclarationacct.md) | `latest."updatedby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_TAXDECLARATIONACCT.DESCRIPTION](../../../source/data-model/c/c_taxdeclarationacct.md) | `latest."description"` |
| `C_TAXDECLARATION_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_TAXDECLARATION."C_TAXDECLARATION_ID" | [ADEMPIERE.C_TAXDECLARATIONACCT.C_TAXDECLARATION_ID](../../../source/data-model/c/c_taxdeclarationacct.md) | `latest."c_taxdeclaration_id"` |
| `FACT_ACCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__FACT_ACCT."FACT_ACCT_ID" | [ADEMPIERE.C_TAXDECLARATIONACCT.FACT_ACCT_ID](../../../source/data-model/c/c_taxdeclarationacct.md) | `latest."fact_acct_id"` |
| `C_ACCTSCHEMA_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.C_TAXDECLARATIONACCT.C_ACCTSCHEMA_ID](../../../source/data-model/c/c_taxdeclarationacct.md) | `latest."c_acctschema_id"` |
| `LINE` | `bigint` |  | [ADEMPIERE.C_TAXDECLARATIONACCT.LINE](../../../source/data-model/c/c_taxdeclarationacct.md) | `latest."line"` |
| `C_TAXDECLARATIONACCT_UU` | `varchar` |  | [ADEMPIERE.C_TAXDECLARATIONACCT.C_TAXDECLARATIONACCT_UU](../../../source/data-model/c/c_taxdeclarationacct.md) | `latest."c_taxdeclarationacct_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_TAXDECLARATIONACCT_ID` | unique | primary-key | the source's primary key |
| `C_TAXDECLARATIONACCT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_TAXDECLARATION_ID` | not_null | not-null | the source column is NOT NULL |
| `C_TAXDECLARATION_ID` | relationships → ADEMPIERE__C_TAXDECLARATION."C_TAXDECLARATION_ID" | foreign-key | foreign key CTAXDECL_CTAXDECLACCT |
| `FACT_ACCT_ID` | not_null | not-null | the source column is NOT NULL |
| `FACT_ACCT_ID` | relationships → ADEMPIERE__FACT_ACCT."FACT_ACCT_ID" | foreign-key | foreign key FACTACCT_CTAXDECLACCT |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_CTAXDECLACCT |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_TAXDECLARATIONACCT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_TAXDECLARATIONACCT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_TAXDECLARATIONACCT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_TAXDECLARATIONACCT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DESCRIPTION",
    "C_TAXDECLARATION_ID",
    "FACT_ACCT_ID",
    "C_ACCTSCHEMA_ID",
    "LINE",
    "C_TAXDECLARATIONACCT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
