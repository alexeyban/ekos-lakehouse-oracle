---
title: "ADEMPIERE__C_BANKSTATEMENTLOADER"
order: 566
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.cc84c5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_BANKSTATEMENTLOADER

The silver table `silver_ADEMPIERE.C_BANKSTATEMENTLOADER` holds the source table `ADEMPIERE.C_BANKSTATEMENTLOADER` cleaned and typed for use: 28 column(s) checked by 12 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_BANKSTATEMENTLOADER](../../../source/data-model/c/c_bankstatementloader.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_BANKSTATEMENTLOADER` |
| Relation | `silver_ADEMPIERE.C_BANKSTATEMENTLOADER` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_BANKSTATEMENTLOADER.sql` |
| Materialized | table |
| Key | C_BANKSTATEMENTLOADER_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_BANKSTATEMENTLOADER_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_BANKSTATEMENTLOADER.C_BANKSTATEMENTLOADER_ID](../../../source/data-model/c/c_bankstatementloader.md) | `latest."c_bankstatementloader_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_BANKSTATEMENTLOADER.AD_CLIENT_ID](../../../source/data-model/c/c_bankstatementloader.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_BANKSTATEMENTLOADER.AD_ORG_ID](../../../source/data-model/c/c_bankstatementloader.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_BANKSTATEMENTLOADER.ISACTIVE](../../../source/data-model/c/c_bankstatementloader.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_BANKSTATEMENTLOADER.CREATED](../../../source/data-model/c/c_bankstatementloader.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_BANKSTATEMENTLOADER.CREATEDBY](../../../source/data-model/c/c_bankstatementloader.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_BANKSTATEMENTLOADER.UPDATED](../../../source/data-model/c/c_bankstatementloader.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_BANKSTATEMENTLOADER.UPDATEDBY](../../../source/data-model/c/c_bankstatementloader.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_BANKSTATEMENTLOADER.NAME](../../../source/data-model/c/c_bankstatementloader.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_BANKSTATEMENTLOADER.DESCRIPTION](../../../source/data-model/c/c_bankstatementloader.md) | `latest."description"` |
| `C_BANKACCOUNT_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | [ADEMPIERE.C_BANKSTATEMENTLOADER.C_BANKACCOUNT_ID](../../../source/data-model/c/c_bankstatementloader.md) | `latest."c_bankaccount_id"` |
| `STMTLOADERCLASS` | `varchar` |  | [ADEMPIERE.C_BANKSTATEMENTLOADER.STMTLOADERCLASS](../../../source/data-model/c/c_bankstatementloader.md) | `latest."stmtloaderclass"` |
| `FINANCIALINSTITUTIONID` | `varchar` |  | [ADEMPIERE.C_BANKSTATEMENTLOADER.FINANCIALINSTITUTIONID](../../../source/data-model/c/c_bankstatementloader.md) | `latest."financialinstitutionid"` |
| `BRANCHID` | `varchar` |  | [ADEMPIERE.C_BANKSTATEMENTLOADER.BRANCHID](../../../source/data-model/c/c_bankstatementloader.md) | `latest."branchid"` |
| `USERID` | `varchar` |  | [ADEMPIERE.C_BANKSTATEMENTLOADER.USERID](../../../source/data-model/c/c_bankstatementloader.md) | `latest."userid"` |
| `PASSWORD` | `varchar` |  | [ADEMPIERE.C_BANKSTATEMENTLOADER.PASSWORD](../../../source/data-model/c/c_bankstatementloader.md) | `latest."password"` |
| `PIN` | `varchar` |  | [ADEMPIERE.C_BANKSTATEMENTLOADER.PIN](../../../source/data-model/c/c_bankstatementloader.md) | `latest."pin"` |
| `ACCOUNTNO` | `varchar` |  | [ADEMPIERE.C_BANKSTATEMENTLOADER.ACCOUNTNO](../../../source/data-model/c/c_bankstatementloader.md) | `latest."accountno"` |
| `HOSTADDRESS` | `varchar` |  | [ADEMPIERE.C_BANKSTATEMENTLOADER.HOSTADDRESS](../../../source/data-model/c/c_bankstatementloader.md) | `latest."hostaddress"` |
| `HOSTPORT` | `bigint` |  | [ADEMPIERE.C_BANKSTATEMENTLOADER.HOSTPORT](../../../source/data-model/c/c_bankstatementloader.md) | `latest."hostport"` |
| `PROXYADDRESS` | `varchar` |  | [ADEMPIERE.C_BANKSTATEMENTLOADER.PROXYADDRESS](../../../source/data-model/c/c_bankstatementloader.md) | `latest."proxyaddress"` |
| `PROXYPORT` | `bigint` |  | [ADEMPIERE.C_BANKSTATEMENTLOADER.PROXYPORT](../../../source/data-model/c/c_bankstatementloader.md) | `latest."proxyport"` |
| `PROXYLOGON` | `varchar` |  | [ADEMPIERE.C_BANKSTATEMENTLOADER.PROXYLOGON](../../../source/data-model/c/c_bankstatementloader.md) | `latest."proxylogon"` |
| `PROXYPASSWORD` | `varchar` |  | [ADEMPIERE.C_BANKSTATEMENTLOADER.PROXYPASSWORD](../../../source/data-model/c/c_bankstatementloader.md) | `latest."proxypassword"` |
| `FILENAME` | `varchar` |  | [ADEMPIERE.C_BANKSTATEMENTLOADER.FILENAME](../../../source/data-model/c/c_bankstatementloader.md) | `latest."filename"` |
| `DATELASTRUN` | `timestamp(6)` |  | [ADEMPIERE.C_BANKSTATEMENTLOADER.DATELASTRUN](../../../source/data-model/c/c_bankstatementloader.md) | `latest."datelastrun"` |
| `DATEFORMAT` | `varchar` |  | [ADEMPIERE.C_BANKSTATEMENTLOADER.DATEFORMAT](../../../source/data-model/c/c_bankstatementloader.md) | `latest."dateformat"` |
| `C_BANKSTATEMENTLOADER_UU` | `varchar` |  | [ADEMPIERE.C_BANKSTATEMENTLOADER.C_BANKSTATEMENTLOADER_UU](../../../source/data-model/c/c_bankstatementloader.md) | `latest."c_bankstatementloader_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_BANKSTATEMENTLOADER_ID` | unique | primary-key | the source's primary key |
| `C_BANKSTATEMENTLOADER_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `C_BANKACCOUNT_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BANKACCOUNT_ID` | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID" | foreign-key | foreign key CBANKACCT_CBANKSTMTLOADER |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_BANKSTATEMENTLOADER') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_BANKSTATEMENTLOADER') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_BANKSTATEMENTLOADER_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_BANKSTATEMENTLOADER_ID",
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
    "STMTLOADERCLASS",
    "FINANCIALINSTITUTIONID",
    "BRANCHID",
    "USERID",
    "PASSWORD",
    "PIN",
    "ACCOUNTNO",
    "HOSTADDRESS",
    "HOSTPORT",
    "PROXYADDRESS",
    "PROXYPORT",
    "PROXYLOGON",
    "PROXYPASSWORD",
    "FILENAME",
    "DATELASTRUN",
    "DATEFORMAT",
    "C_BANKSTATEMENTLOADER_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
